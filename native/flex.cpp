#include <jni.h>
#include <android/log.h>
#include <android/looper.h>
#include <sys/system_properties.h>
#include <dlfcn.h>
#include <link.h>
#include <math.h>
#include <pthread.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include <stdlib.h>
#include <atomic>

namespace {
using P=void*;
using SP=void* const*;
using Start=P(*)(P,SP,SP);
using Stop=P(*)(P,SP,int);
using Callback=void(*)(const char*,P);
struct API { unsigned version; int (*hook)(P,P,P*); int (*undo)(P); };
struct Stretch {float w,h,x,y,mx,my,l,t,r,b;};
static_assert(sizeof(P)==8 && sizeof(Stretch)==40);
struct System {
    P (*create)(); void (*destroy)(P); void (*retain)(P); void (*release)(P);
    P (*rotate)(P,SP,float,float,float,float,float,float,float,float,float,float);
    P (*stretch)(P,SP,const Stretch*);
    int (*apply)(P,bool,bool); int (*layer)(P);
    P (*choreo)(); void (*post)(P,void(*)(int64_t,P),P);
} sys;
Start original,adjust; Stop stop;
using Config=unsigned long long;
std::atomic<Config> setting{0};
constexpr int bound(int x,int a,int b){return x<a?a:x>b?b:x;}
Config pack(int a,int d,int s,int duration=75,int pivot=90,int roll=-1,int rt=150){return (Config(bound(rt,80,200))<<48)| (Config(bound(roll<0?(bound(a,0,20)*31+50)/100:roll,0,15))<<40)| (Config(bound(pivot,65,120))<<32)| (unsigned(bound(duration,50,100))<<24)|bound(a,0,20)|(bound(d,85,160)<<8)|(bound(s,0,100)<<16);}
constexpr Config percentFlag=1ULL<<63;
Config pct(int a,int d,int s,int speed,int pivot,int roll,int rt){int v[]={a,d,s,speed,pivot,roll,rt};Config out=percentFlag;for(int i=0;i<7;i++)out|=Config(bound(v[i],0,200))<<(8*i);return out;}
Config parse(const char* text){
 bool normalized=*text=='P';if(normalized)++text;
 int v[7]={0,0,0,75,90,-1,150};
 for(int n=0;n<7;n++){
  if(*text<'0'||*text>'9')break;
  int a=0;while(*text>='0'&&*text<='9'){a=a*10+(*text++-'0');if(a>999)return pack(15,100,0);}v[n]=a;
  if(!*text&&n==6&&normalized)return pct(v[0],v[1],v[2],v[3],v[4],v[5],v[6]);
  if(!*text&&n>=2)return pack(v[0],v[1],v[2],v[3],v[4],v[5],v[6]);
  if(*text!=',')break;
  ++text;
 }return pack(15,100,0);
}
Config config(){
    Config v=setting.load(); if(v)return v;
    char text[PROP_VALUE_MAX]={}; __system_property_get("debug.flexmotion.config",text);return text[0]=='P'?parse(text):pct(100,100,100,100,100,100,100);
}
int64_t now(){timespec t; clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec*1000000000LL+t.tv_nsec;}
template<class T>T readAt(const void* p,size_t offset){T v;memcpy(&v,(const char*)p+offset,sizeof v);return v;}
struct Pair {float from,to;};
struct Motion {float x,y,w,h,damping,response,angle,depth,stretch;bool opening;bool icon;float iw,ih;float refW=0,refH=0;bool byWidth=false;float duration=1;float pivot=1;float rt=1.5f;float roll=0;float peak=0,finish=0;float pos=1;};
// ABI pinned below. Walk the tree without constructing an STL object or borrowing any data past the call.
void iconBasis(P p,Motion& m){
 if(!m.icon)return;
 size_t n=readAt<size_t>(p,56);if(!n||n>48)return;
 P stack[16],cur=readAt<P>(p,48);int top=0;
 while(cur||top){if(!cur){cur=stack[--top];continue;}
 if(!n--||top>=16||(uintptr_t(cur)&7))return;
 auto name=(const char*)cur+33;auto tag=readAt<unsigned char>(cur,32);float val=readAt<float>(cur,56);
 if(tag==16&&!memcmp(name,"tileType",8))m.byWidth=val>=1;
 if(val>=16&&val<=4096){if(tag==28&&!memcmp(name,"validIconWidth",14))m.refW=val;
 if(tag==30&&!memcmp(name,"validIconHeight",15))m.refH=val;}
 P right=readAt<P>(cur,8);if(right)stack[top++]=right;cur=readAt<P>(cur,0);
 }
}
float layerScale(const Motion& s,float q){
 float h=s.ih+(s.h-s.ih)*q,w=s.iw+(s.w-s.iw)*q;
 if(!s.icon)return fmaxf(w/s.w,h/s.h);
 return s.byWidth?w/(s.refW>0?s.refW:s.iw):h/(s.refH>0?s.refH:s.ih);
}
float progress(float,float,float);
float crossing(float p,float z,float r){float lo=0,hi=.75f;for(int i=0;i<16;i++){float mid=(lo+hi)*.5f;if(progress(mid,z,r)<p)lo=mid;else hi=mid;}return hi;}
bool decode(P p,Config cfg,Motion& m){
    if(!p || (readAt<int>(p,64)!=2 && readAt<int>(p,64)!=1) || !(cfg&0xff0000ff00ffULL))return false;
    size_t n=readAt<size_t>(p,32); if(n<4||n>96)return false;
    P todo[16],node=readAt<P>(p,24);int top=0,mask=0;
    Pair a[4]={};float damping=0,response=0;
    const char* keys[]={"centerX","centerY","width","height"};
    while(node || top){
        if(!node){node=todo[--top];continue;}
        if(!n-- || top>=16 || (uintptr_t(node)&7))return false;
        unsigned tag=readAt<unsigned char>(node,32);
        for(int i=0;i<4;i++){
            size_t len=strlen(keys[i]);
            if(tag!=len*2 || memcmp((char*)node+33,keys[i],len))continue;
            P prop=readAt<P>(node,56); if(!prop || (mask&(1<<i)))return false;
            mask|=1<<i;a[i]=readAt<Pair>(prop,16);
            if(!(fabsf(a[i].from)<32768 && fabsf(a[i].to)<32768))return false;
            if(i>=2){
                if(fminf(a[i].from,a[i].to)<1)return false;
                float d=readAt<float>(prop,32),r=readAt<float>(prop,36);
                if(!(d>=.1f&&d<=3&&r>=.05f&&r<=3))return false;
                damping+=d*.5f;response+=r*.5f;
            }
        }
        P right=readAt<P>(node,8);if(right)todo[top++]=right;
        node=readAt<P>(node,0);
    }
    if(n||mask!=15)return false;
    float before=a[2].from*a[3].from,after=a[2].to*a[3].to;
    bool open=after>before;
    if(fmaxf(before,after)<1.1f*fminf(before,after))return false;
    float dx=(a[0].from-a[0].to)*(open?1:-1),dy=(a[1].from-a[1].to)*(open?1:-1);
    const float rawDist=hypotf(dx,dy);
    if(rawDist<2.f){dx=0.f;dy=-1.f;}
    float len=fmaxf(hypotf(dx,dy),2.f);
    float w=fmaxf(a[2].to,a[2].from),h=fmaxf(a[3].to,a[3].from);
    len=fmaxf(len,.18f*fminf(w,h));
    m={dx/len,dy/len,w,h,damping,response,(cfg&255)*.01745329252f,(1.25f*fmaxf(w,h)*100.f/float((cfg>>8)&255)),((cfg>>16)&255)*.0022f,open,readAt<int>(p,64)==1,fminf(a[2].from,a[2].to),fminf(a[3].from,a[3].to)};m.rt=((cfg>>48)&255)*.01f;m.roll=((cfg>>40)&255)*.01745329252f;m.pos=fminf(1.f,rawDist/fmaxf(1.f,.5f*hypotf(w,h)))*.65f+.35f;m.pivot=((cfg>>32)&255)*.01f;m.duration=((cfg>>24)&255)*.01f;m.peak=crossing(.45f,damping,response);m.finish=crossing(.90f,damping,response);if(cfg&percentFlag){
 auto ratio=[&](int i){return float((cfg>>(8*i))&255)/100.f;};
 m.angle=15.f*ratio(0)*.01745329252f;m.roll=3.f*ratio(5)*.01745329252f;
 m.depth=1.25f*fmaxf(w,h)*100.f/fmaxf(.01f,140.f*ratio(1));
 m.stretch=65.f*ratio(2)*.0022f;m.duration=.5f*ratio(3);
 m.pivot=fmaxf(.01f,.65f*ratio(4));m.rt=fmaxf(.01f,1.70f*ratio(6));
 }iconBasis(p,m);
    return true;
}
// Analytical zero-velocity step used only as a clock. Stop on first crossing, not on settling.
float progress(float time,float damping,float response){
    float u=time*6.2831853f/response,z=damping;
    if(fabsf(z-1)<.001f)return 1-(1+u)*expf(-u);
    float q=sqrtf(fabsf(1-z*z));
    if(z<1){if(q*u>=3.14159265f)return 1;return 1-expf(-z*u)*(cosf(q*u)+z/q*sinf(q*u));}
    return 1-((z+q)*expf((q-z)*u)-(z-q)*expf((-q-z)*u))/(2*q);
}
float envelope(float p){float v=fminf(1,fmaxf(0,p/.90f));float u=4*v*(1-v);return u*u*(2-u*u);}
float tiltClock(float t,const Motion& m){float at=m.peak*m.pivot;return t<at?t/m.pivot:m.peak+(t-at)/m.rt;}
float turnBase(float,float,const Motion&);
float turn(float t,float p,const Motion& m){
 if(t<=0||p>=.90f)return 0;
 if(m.duration<.5f)return 2*m.duration*turnBase(t,p,m);
 return turnBase(t,p,m);
}
float turnBase(float t,float p,const Motion& m){
 float x=t<m.peak?t/fmaxf(.00001f,m.peak):(m.finish-t)/fmaxf(.00001f,m.finish-m.peak);
 x=fminf(1,fmaxf(0,x));constexpr float ramp=.14f;
 float soft=(x<ramp?x*x/(2*ramp):x>1-ramp?1-ramp-(1-x)*(1-x)/(2*ramp):x-ramp*.5f)/(1-ramp);
 float blend=fminf(1,fmaxf(0,2*(1-m.duration)));
 if(m.opening && t<m.peak){
    // Nonzero initial slope, zero slope at peak. No delayed start or time shift.
    float slope=1.75f-.65f*blend;
    return x*(slope+x*((3.f-2.f*slope)+(slope-2.f)*x));
 }
 float gain=(1-blend)*envelope(p)+blend*soft;
 // Keep the early icon rise visible with slow turn rates; both layers use the same gain.
 float edge=m.opening?p:.9f-p;
 if(!m.opening && edge>=0 && edge<.28f){float r=1-edge/.28f;gain+=.55f*blend*r*r*gain*(1-gain);}
 return gain;
}
struct Pose{float x,y,z,depth;};
struct Slot {P sc;int layer,id;Motion m;int64_t begin;unsigned rev;bool cancel;int retries; bool inherited;bool reversing;Pose last,from;int64_t seen,blendStart;};
Slot slots[8];
pthread_mutex_t lock=PTHREAD_MUTEX_INITIALIZER;
std::atomic<ALooper*> loop{nullptr};
unsigned sequence;
void submit(P sc,int id,const Motion* m,bool stopping=false){
    ALooper* l=loop.load(); if(!l || !sc)return;
    int key=sys.layer(sc); if(key<0)return;
    pthread_mutex_lock(&lock);
    Slot* empty=nullptr;
    for(auto& s:slots){
        if(!s.sc){empty=&s;continue;}
        if(s.layer!=key)continue;
        if(stopping && id!=s.id && id>=0){pthread_mutex_unlock(&lock);return;}
        empty=&s;break;
    }
    if(empty){
        Slot& s=*empty;
        if(m){
            if(!s.sc){sys.retain(sc);s.sc=sc;}
            bool keep=s.sc && !s.cancel && s.id==id && m->opening==s.m.opening && s.m.icon==m->icon && (s.inherited||m->icon) && now()-s.begin<350000000;
            if(keep){pthread_mutex_unlock(&lock);return;}
            auto stampNow=now();
            bool bridge=s.last.depth>0 && s.m.icon==m->icon && stampNow-s.seen<65000000 && stampNow>=s.seen;
            s.reversing=bridge && (s.m.opening!=m->opening || s.reversing);s.from=bridge?s.last:Pose{};s.blendStart=bridge?stampNow:0;
            s.inherited=false;
            s.layer=key;s.id=id;s.begin=now();s.cancel=false;s.retries=0;
            Motion next=*m;
            // A replacement must also neutralize channels owned by its predecessor.
            if(s.m.stretch && !next.stretch)next.stretch=-1;
            s.m=next;s.rev=++sequence;
        }else if(s.sc){s.cancel=true;s.rev=++sequence;}
    }
    pthread_mutex_unlock(&lock);ALooper_wake(l);
}
float rollFor(float tilt,float x){return tilt*x/fmaxf(.32f,fabsf(x));}
P onStart(P tx,SP sc,SP params){
    P result=original(tx,sc,params);
    if(sc && *sc && params && *params){Motion m{};bool ok=decode(*params,config(),m);
        static std::atomic<unsigned> logs{0};
        if(logs++<100)__android_log_print(ANDROID_LOG_INFO,"FlexMotion","111 type=%d accepted=%d opening=%d",readAt<int>(*params,64),int(ok),int(m.opening));
        submit(*sc,readAt<int>(*params,72),ok?&m:nullptr);}
    return result;
}
P onAdjust(P tx,SP sc,SP params){
    P result=adjust(tx,sc,params);
    if(sc && *sc && params && *params){
        Motion m{}; if(decode(*params,config(),m))submit(*sc,readAt<int>(*params,72),&m);
    }
    return result;
}
P onStop(P tx,SP sc,int id){P result=stop(tx,sc,id);if(sc)submit(*sc,id,nullptr,true);return result;}
// Single writer. Hooks never wait for Binder. Only this thread releases retained controls.
void tick(int64_t stamp){
    Slot batch[8];bool ended[8]={};
    pthread_mutex_lock(&lock);for(int i=0;i<8;i++)batch[i]=slots[i];pthread_mutex_unlock(&lock);
    int mate[8];for(int& x:mate)x=-1;
    for(;;){
        int ii=-1,jj=-1;double best=1e10;
        for(int i=0;i<8;i++)for(int j=0;j<8;j++){
            auto& x=batch[i];auto& y=batch[j];
            if(!x.sc||!y.sc||x.cancel||y.cancel||!x.m.icon||y.m.icon||mate[i]>=0||mate[j]>=0||x.m.opening!=y.m.opening)continue;
            double dt=fabs(double(x.begin-y.begin))*1e-6;
            float dir=hypotf(x.m.x-y.m.x,x.m.y-y.m.y);
            if(dt>(x.m.opening?110:65)||dir>.27f||fabsf(x.m.h-y.m.h)>.15f*y.m.h||fabsf(x.m.w-y.m.w)>.15f*y.m.w)continue;
            double score=dt+80*dir+(x.id==y.id && x.id>0?0:20);
            if(score<best){best=score;ii=i;jj=j;}
        }
        if(ii<0)break;
        mate[ii]=jj;mate[jj]=ii;
        Slot& icon=batch[ii];Slot& card=batch[jj];
        bool iconFirst=icon.begin<=card.begin;
        Slot& lead=iconFirst?icon:card;
        Slot& follow=iconFirst?card:icon;
        int dst=iconFirst?jj:ii;
        if(!follow.inherited){
            follow.begin=lead.begin;
            auto &c=follow.m;auto &a=lead.m;
            c.x=a.x;c.y=a.y;c.angle=a.angle;c.roll=a.roll;c.depth=a.depth;c.damping=a.damping;c.response=a.response;c.duration=a.duration;c.pivot=a.pivot;c.rt=a.rt;c.peak=a.peak;c.finish=a.finish;c.stretch=a.stretch;c.pos=a.pos;
            follow.inherited=true;
            pthread_mutex_lock(&lock);
            if(slots[jj].rev==card.rev && slots[ii].rev==icon.rev){slots[dst].m=c;slots[dst].begin=follow.begin;slots[dst].inherited=true;}
            pthread_mutex_unlock(&lock);
        }
    }
    for(int i=0;i<8;i++)if(mate[i]>=0){auto &x=batch[i];auto &y=batch[mate[i]];
        if(y.blendStart>x.blendStart){x.blendStart=y.blendStart;x.from=y.from;x.reversing=y.reversing;
        pthread_mutex_lock(&lock);if(slots[i].rev==x.rev){slots[i].blendStart=x.blendStart;slots[i].from=x.from;slots[i].reversing=x.reversing;}pthread_mutex_unlock(&lock);}}
    Pose output[8]{};
    P tx=sys.create();int err=-1;
    for(int i=0;i<8;i++){
        Slot& s=batch[i]; if(!s.sc)continue;
        bool paired=mate[i]>=0;
        const Slot& anchor=(s.m.icon&&paired)?batch[mate[i]]:s;
        Motion m=anchor.m;int64_t start=anchor.begin;
        float t=fmaxf(0,(stamp-start)*1e-9f),p=progress(t,m.damping,m.response);
        float tiltTime=tiltClock(t,m);
        float phase=progress(tiltTime,m.damping,m.response);
        bool end=s.cancel||phase>=.90f||t>=.75f;ended[i]=end;
        float v=end?0:turn(tiltTime,phase,m);
        if(tx){
            float a=m.angle*v*m.pos, q=m.opening?p:1.f-p;
            float scale=layerScale(s.m,q);
            float pulse=fmaxf(0,m.stretch)*v*cosf(phase*3.4906585f);
            float depth=m.depth*(1.f-pulse);
            float roll=end?0:rollFor(m.roll*v*m.pos,m.x);
            static std::atomic<unsigned> samples{0};
            if(s.m.icon && fabsf(roll)>.01f && samples++<80)__android_log_print(ANDROID_LOG_INFO,"FlexMotion","111 icon paired=%d progress=%.3f tilt=%.2f roll=%.2f",int(paired),q,a*57.29578,roll*57.29578);
            Pose out{-m.y*a,m.x*a,roll,depth};
            const Slot& src=paired && batch[mate[i]].blendStart>s.blendStart?batch[mate[i]]:s;
            if(!end && src.blendStart){
                float window=fminf(src.reversing?.115f:.085f,m.finish*.76f);
                float u=fminf(1,fmaxf(0,float(stamp-src.blendStart)*1e-9f/fmaxf(.001f,window)));
                float k=(1-u)*(1-u)*(1+2*u);
                if(src.reversing){
                    // During rapid reversal settle the existing tilt instead of launching another peak.
                    out={0,0,0,m.depth};
                }
                out.x+=(src.from.x-out.x)*k;out.y+=(src.from.y-out.y)*k;
                out.z+=(src.from.z-out.z)*k;out.depth+=(src.from.depth-out.depth)*k;
            }
            output[i]=out;
            if(fabsf(out.x)+fabsf(out.y)+fabsf(out.z)>1e-5f)
                if(end){
                sys.rotate(tx,&s.sc,0,0,0,0,0,0,0,0,0,0);
            }else if(fabsf(out.x)+fabsf(out.y)+fabsf(out.z)>1e-5f){
                sys.rotate(tx,&s.sc,out.x,out.y,out.z,0,0,0,0,0,45,out.depth/fmaxf(.02f,scale));
            }
        }
    }
    if(tx){
        bool fresh=true;pthread_mutex_lock(&lock);
        for(int i=0;i<8;i++)if(batch[i].sc&&slots[i].rev!=batch[i].rev)fresh=false;
        pthread_mutex_unlock(&lock);
        if(!fresh){sys.destroy(tx);return;}
        err=sys.apply(tx,false,false);sys.destroy(tx);
        if(!err){pthread_mutex_lock(&lock);
            for(int i=0;i<8;i++)if(batch[i].sc&&slots[i].rev==batch[i].rev){slots[i].last=output[i];slots[i].seen=now();}
            pthread_mutex_unlock(&lock);}
    }
    for(int i=0;i<8;i++){
        Slot& slot=slots[i];Slot& s=batch[i];if(!s.sc)continue;bool end=ended[i];
        if(!end && !err)continue;
        P drop=nullptr;
        pthread_mutex_lock(&lock);
        if(slot.rev==s.rev){
            if(err && slot.retries++<2)slot.cancel=true;
            else {drop=slot.sc;slot={};}
        }
        pthread_mutex_unlock(&lock);
        if(drop)sys.release(drop);
    }
}
bool active(){bool any=false;pthread_mutex_lock(&lock);for(auto& s:slots)any|=s.sc!=nullptr;pthread_mutex_unlock(&lock);return any;}
int64_t frame;
void pulse(int64_t ns,P){frame=ns;}
P run(P){
    pthread_setname_np(pthread_self(),"FlexMotion");
    ALooper* l=ALooper_prepare(ALOOPER_PREPARE_ALLOW_NON_CALLBACKS);if(!l)return nullptr;
    P ch=sys.choreo&&sys.post?sys.choreo():nullptr;loop.store(l);
    bool pending=false;int64_t deadline=0;
    for(;;){
        if(!active()){ALooper_pollOnce(-1,nullptr,nullptr,nullptr);continue;}
        if(ch&&!pending){frame=0;pending=true;deadline=now()+42000000;sys.post(ch,pulse,nullptr);}
        if(!ch && !deadline)deadline=now()+12000000;
        int64_t dt=deadline-now();
        if(!frame && dt>0){ALooper_pollOnce(int((dt+999999)/1000000),nullptr,nullptr,nullptr);continue;}
        int64_t n=now();
        if(!frame)ch=nullptr;
        tick(frame>0 && frame<=n && n-frame<32000000?frame:n);
        pending=false;frame=deadline=0;
    }
}
// Exact system image only: no guessing private ABI after OTA, no private dlopen dependency.
int findGui(struct dl_phdr_info* info,size_t,void* out){
    const char* n=info->dlpi_name;
    if(n && strstr(n,"libgui.so")){ *static_cast<uintptr_t*>(out)=info->dlpi_addr; return 1; }
    return 0;
}
static void* guiH=nullptr;
// 优先按导出符号名解析，找不到才回退到本机偏移
static P guiSym(const char* name,uintptr_t base,uintptr_t off){
    if(!guiH) guiH=dlopen("libgui.so",RTLD_NOLOAD|RTLD_NOW);
    if(guiH){ P s=dlsym(guiH,name); if(s) return s; }
    return base? reinterpret_cast<P>(base+off): nullptr;
}
uintptr_t resolve(){
    P h=dlopen("libandroid.so",RTLD_NOW|RTLD_LOCAL);if(!h)return 0;
    uintptr_t b=0;dl_iterate_phdr(findGui,&b);
#define LOAD(field,name) sys.field=reinterpret_cast<decltype(sys.field)>(dlsym(h,name))
    LOAD(create,"ASurfaceTransaction_create");LOAD(destroy,"ASurfaceTransaction_delete");
    LOAD(retain,"ASurfaceControl_acquire");LOAD(release,"ASurfaceControl_release");
    LOAD(choreo,"AChoreographer_getInstance");LOAD(post,"AChoreographer_postFrameCallback64");
#undef LOAD
    sys.rotate=(decltype(sys.rotate))guiSym("_ZN7android21SurfaceComposerClient11Transaction18setSurfaceRotationERKNS_2spINS_14SurfaceControlEEEffffffffff",b,0x1b6968);
    sys.stretch=(decltype(sys.stretch))guiSym("_ZN7android21SurfaceComposerClient11Transaction16setStretchEffectERKNS_2spINS_14SurfaceControlEEERKNS_13StretchEffectE",b,0x1b65c0);
    sys.apply=(decltype(sys.apply))guiSym("_ZN7android21SurfaceComposerClient11Transaction5applyEbb",b,0x11af48);
    sys.layer=(decltype(sys.layer))guiSym("_ZNK7android14SurfaceControl10getLayerIdEv",b,0x1b2124);
    if(!(sys.create&&sys.destroy&&sys.retain&&sys.release&&sys.rotate&&sys.apply&&sys.layer))return 0;
    return b?b:1;
}
void loaded(const char*,P){}
std::atomic_flag once=ATOMIC_FLAG_INIT;
}
extern "C" JNIEXPORT void JNICALL Java_cn_ultraelysia_flexmotion_Entry_setConfig(JNIEnv*,jclass,jint a,jint d,jint s,jint duration,jint pivot,jint roll,jint rt){setting.store(pct(a,d,s,duration,pivot,roll,rt));}
extern "C" JNIEXPORT Callback native_init(const API* api){
    if(!api||!api->hook||strcmp(getprogname(),"com.miui.home")||once.test_and_set())return loaded;
    uintptr_t b=resolve();
    if(!b){ __android_log_print(ANDROID_LOG_WARN,"FlexMotion","disabled: libgui symbols unavailable");return loaded; }
    P pStart=guiSym("_ZN7android21SurfaceComposerClient11Transaction16startSFAnimationERKNS_2spINS_14SurfaceControlEEERKNS2_INS_3gui17SfAnimationParamsEEE",b,0x1b7564);
    P pStop =guiSym("_ZN7android21SurfaceComposerClient11Transaction15stopSFAnimationERKNS_2spINS_14SurfaceControlEEEi",b,0x1b765c);
    P pAdj  =guiSym("_ZN7android21SurfaceComposerClient11Transaction17adjustSFAnimationERKNS_2spINS_14SurfaceControlEEERKNS2_INS_3gui17SfAnimationParamsEEE",b,0x1b75d8);
    if(!pStart || api->hook(pStart,(P)onStart,(P*)&original)!=0){
        __android_log_print(ANDROID_LOG_WARN,"FlexMotion","disabled: GUI ABI or start hook unavailable");return loaded;
    }
    int st=pStop?api->hook(pStop,(P)onStop,(P*)&stop):-1;
    int ad=pAdj?api->hook(pAdj,(P)onAdjust,(P*)&adjust):-1;
    pthread_t t;int rc=pthread_create(&t,nullptr,run,nullptr);if(!rc)pthread_detach(t);
    __android_log_print(ANDROID_LOG_INFO,"FlexMotion","start=0 stop=%d adjust=%d thread=%d",st,ad,rc);
    return loaded;
}

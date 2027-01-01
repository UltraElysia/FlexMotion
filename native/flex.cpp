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
#include <stdarg.h>
#include <stdio.h>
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
    int (*apply)(P,bool,bool); int (*layer)(P); void (*hide)(P,SP);
    P (*choreo)(); void (*post)(P,void(*)(int64_t,P),P);
    P (*matrix)(P,SP,float,float,float,float); void (*setPos)(P,SP,float,float); void (*show)(P,SP); void (*setLayer)(P,SP,int);
} sys;
Start original,adjust; Stop stop;
struct SpRet{void* v[4];};
using GetDefault=SpRet(*)();
using MirrorSf=SpRet(*)(void*,void*,void*,void*);
using GetParenting=SpRet(*)(void*);
GetParenting getParenting=nullptr;
using CtorEv=void(*)(void*);
using StrCtor=void(*)(void*,const char*);
using CreateChecked=int(*)(void*,void*,unsigned,unsigned,int,void**,int,void*,void*,unsigned*);
CtorEv layerMetaCtor=nullptr; StrCtor string8Ctor=nullptr; CreateChecked createChecked=nullptr;
static void* containerSp[2]={nullptr,nullptr};
GetDefault getDef=nullptr; MirrorSf mirrorSf=nullptr;
static bool bendTest=false; struct Strips { P sc[16];int n,frames;unsigned rev;float peak,delta;};
static Strips strips[8]{};
static P (*stripAlpha)(P,SP,float);
static P (*cropStrip)(P,SP,const int*);
using Config=unsigned long long;
std::atomic<Config> setting{0};
constexpr int bound(int x,int a,int b){return x<a?a:x>b?b:x;}
Config pack(int a,int d,int s,int duration=75,int pivot=90,int roll=-1,int rt=150){return (Config(bound(rt,80,200))<<48)| (Config(bound(roll<0?(bound(a,0,20)*31+50)/100:roll,0,15))<<40)| (Config(bound(pivot,65,120))<<32)| (unsigned(bound(duration,50,100))<<24)|bound(a,0,20)|(bound(d,85,160)<<8)|(bound(s,0,100)<<16);}
constexpr Config percentFlag=1ULL<<63;
Config pct(int a,int d,int s,int speed,int pivot,int roll,int rt,int iconRot=1){int v[]={a,d,s,speed,pivot,roll,rt};Config out=percentFlag;for(int i=0;i<7;i++)out|=Config(bound(v[i],0,200))<<(8*i);if(iconRot)out|=Config(1)<<56;return out;}
Config parse(const char* text){
 bool normalized=*text=='P';if(normalized)++text;
 int v[8]={0,0,0,75,90,-1,150,1};
 int n=0;
 for(;n<8;n++){
  if(*text<'0'||*text>'9')break;
  int a=0;while(*text>='0'&&*text<='9'){a=a*10+(*text++-'0');if(a>999)return pack(15,100,0);}v[n]=a;
  if(!*text){++n;break;}
  if(*text!=',')break;
  ++text;
 }
 if(normalized){
  if(n>=7)return pct(v[0],v[1],v[2],v[3],v[4],v[5],v[6],v[7]);
  if(n>=3)return pct(v[0],v[1],v[2],v[3],v[4],v[5],v[6]);
 }else if(n>=3)return pack(v[0],v[1],v[2],v[3],v[4],v[5],v[6]);
 return pack(15,100,0);
}
Config config(){
    Config v=setting.load(); if(v)return v;
    char text[PROP_VALUE_MAX]={}; __system_property_get("debug.flexmotion.config",text);return text[0]=='P'?parse(text):pct(100,100,100,100,100,100,100);
}
int64_t now(){timespec t; clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec*1000000000LL+t.tv_nsec;}
static void flog(const char* fmt,...){
    FILE* f=fopen("/data/user/0/com.miui.home/files/flexbend.log","a");if(!f)return;
    struct timespec ts;clock_gettime(CLOCK_MONOTONIC,&ts);
    fprintf(f,"[%ld.%03ld] ",(long)ts.tv_sec,(long)(ts.tv_nsec/1000000));
    va_list ap;va_start(ap,fmt);vfprintf(f,fmt,ap);va_end(ap);fputs("\n",f);fclose(f);
}
template<class T>T readAt(const void* p,size_t offset){T v;memcpy(&v,(const char*)p+offset,sizeof v);return v;}
struct Pair {float from,to;};
#include "radii.hpp"
static bool safeCorners(const Radii& c,float lo,float hi){return c.ready()&&lo>0.f&&hi<=4096.f&&lo<=hi;}
struct Vec{uintptr_t vt;float x,y;};struct R{uintptr_t vt;Vec a[4];};static_assert(sizeof(R)==72);
P (*setter)(P,SP,const R*);uintptr_t rv,vv;
static std::atomic<int> amplitude{100};
std::atomic<bool> enabled{false};
static bool traceMotion=false;
#define DIAG(...) if(traceMotion) __android_log_print(ANDROID_LOG_INFO,"FlexCorners",__VA_ARGS__)
struct Motion {float x,y,w,h,damping,response,angle,depth,stretch;bool opening;bool icon;float iw,ih;float refW=0,refH=0;bool byWidth=false;bool iconRot=false;float duration=1;float pivot=1;float rt=1.5f;float roll=0;float peak=0,finish=0;float pos=1;float grid=0;Radii corners{};float cx0,cx1,cy0,cy1,gw0,gw1,gh0,gh1;float wd=0,wr=0,hd=0,hr=0;};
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
    Pair a[4]={};float axisD[2]={},axisR[2]={};float damping=0,response=0;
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
                axisD[i-2]=d;axisR[i-2]=r;damping+=d*.5f;response+=r*.5f;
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
    m={dx/len,dy/len,w,h,damping,response,(cfg&255)*.01745329252f,(1.25f*fmaxf(w,h)*100.f/float((cfg>>8)&255)),((cfg>>16)&255)*.0022f,open,readAt<int>(p,64)==1,fminf(a[2].from,a[2].to),fminf(a[3].from,a[3].to)};m.cx0=a[0].from;m.cx1=a[0].to;m.cy0=a[1].from;m.cy1=a[1].to;m.gw0=a[2].from;m.gw1=a[2].to;m.gh0=a[3].from;m.gh1=a[3].to;m.rt=((cfg>>48)&255)*.01f;m.roll=((cfg>>40)&255)*.01745329252f;m.pos=fminf(1.f,rawDist/fmaxf(1.f,.5f*hypotf(w,h)))*.65f+.35f;m.pivot=((cfg>>32)&255)*.01f;m.duration=((cfg>>24)&255)*.01f;m.peak=crossing(.45f,damping,response);m.finish=crossing(open?.97f:.90f,damping,response);if(cfg&percentFlag){
 auto ratio=[&](int i){return float((cfg>>(8*i))&255)/100.f;};
 m.iconRot=(cfg>>56)&1;m.angle=15.f*ratio(0)*.01745329252f;m.roll=3.f*ratio(5)*.01745329252f;
 m.depth=1.25f*fmaxf(w,h)*100.f/fmaxf(.01f,140.f*ratio(1));
 m.stretch=65.f*ratio(2)*.0022f;m.duration=.5f*ratio(3);
 m.pivot=fmaxf(.01f,.65f*ratio(4));m.rt=fmaxf(.01f,1.70f*ratio(6));
 }
 float gx=fminf(1,2*fabsf(dx)/w),gy=fminf(1,2*fabsf(dy)/h);
 m.grid=rawDist<2?0:.7f*fmaxf(gx,gy)+.3f*sqrtf(.5f*(gx*gx+gy*gy));
 m.wd=axisD[0];m.wr=axisR[0];m.hd=axisD[1];m.hr=axisR[1];
 iconBasis(p,m);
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
// Use the same clock for both layers. Reserve the final part of opening for native motion.
float innerWeight(float g){
 float u=fminf(1.f,fmaxf(0.f,(g-.5f)/.35f));
 return 1.f-u*u*(3.f-2.f*u);
}
float gridClock(float t,const Motion& m){
 if(!m.opening){
   float rise=fmaxf(m.peak*m.pivot,fminf(.125f,fmaxf(.085f,.52f*m.finish)));
   return t<rise?m.peak*t/rise:m.peak+(t-rise)/fmaxf(.01f,m.rt);
 }
 float start=fminf(m.peak*m.pivot,.60f*m.finish);
 float edge=fminf(1.f,fmaxf(0.f,(m.grid-.5f)*2.f));
 edge=edge*edge*(3.f-2.f*edge);
 start-=start*.22f*edge+.06f*start*innerWeight(m.grid);
 if(t<start)return m.peak*t/fmaxf(.000001f,start);
 // Keep the original rise. Tail follows the remaining spring displacement.
 float a=progress(start,m.damping,m.response);
 float rem=fminf(1.f,fmaxf(0.f,(1.f-progress(t,m.damping,m.response))/fmaxf(.00001f,1.f-a)));
 float exponent=fminf(1.f,fmaxf(.4f,1.f/(.7f+.48f*m.rt)));
 float tail=fminf(1.f,fmaxf(0.f,(.35f-rem)/.30f));
 tail=tail*tail*(3.f-2.f*tail);
 float u=1.f-powf(rem,exponent+.18f*tail);
 return m.peak+(m.finish-m.peak)*u;
}
float turnBase(float,float,const Motion&);
float turn(float t,float p,const Motion& m){
 if(t<=0||t>=m.finish)return 0;
 float gain=fminf(1.f,2*m.duration);
 if(!m.opening && t<m.peak){float u=t/m.peak;return gain*u*u*(3-2*u);}
 if(m.opening && t>=m.peak){
   float u=(t-m.peak)/fmaxf(.00001f,m.finish-m.peak);
   // Spring displacement drives return; zero slope at peak.
   return gain*fmaxf(0.f,1.f-u*u);
 }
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
static std::atomic<int64_t> lastClose{0};
static bool allowRadius(bool opening,int64_t start,int64_t close){return opening&&(!close||start-close>350000000LL);}
struct Slot {P sc;int layer,id;Motion m;int64_t begin;unsigned rev;bool cancel;int retries; bool inherited;bool reversing;Pose last,from;int64_t seen,blendStart;bool dirty;Radii saved;float lastP;Pose velocity,tangent;float trough,returnP;bool expanding;int64_t adjusted;float baseH;float fullH;bool dimmed;float lastDim;int64_t stopped;};
// Only undo our own override, never drive a cancelled transition to its endpoint.
static float restoreAt(const Slot& s,float u){
 if(!s.dirty||!s.saved.ready()||s.begin>s.seen)return -1.f;
 if(s.cancel||s.reversing||!s.m.corners.ready())return s.lastP;
 return u;
}
static bool sameRun(int a,int b){return a>=0&&a==b;}
static bool competing(const Slot* list,int i){
 const auto& a=list[i];
 for(int k=0;k<8;k++)if(k!=i&&list[k].sc&&!list[k].cancel&&list[k].m.icon==a.m.icon&&list[k].m.opening==a.m.opening)return true;
 return false;
}
static float legacyCloseFade(float p){float x=fminf(1.f,fmaxf(0.f,(p-.42f)/.40f));return (1-x)*(1-x)*(1+2*x);}
static float closeFade(float p){
 // Portrait: settle with predicted remaining travel, not a second time envelope.
 float u=fminf(1.f,fmaxf(0.f,(p-.42f)/.58f));
 return (1-u)*(1+u);
}
static bool handoff(const Slot& x,const Slot& y,double dt,float dir){
 if(sameRun(x.id,y.id))return dt<=(x.m.opening?110:120)&&dir<=.27f;
 return !x.m.opening&&!y.m.opening&&dt<=80&&dir<.08f&&fabsf(x.m.iw-y.m.iw)<8&&fabsf(x.m.ih-y.m.ih)<8&&fabsf(x.m.grid-y.m.grid)<.035f;
}
Slot slots[8];
pthread_mutex_t lock=PTHREAD_MUTEX_INITIALIZER;
std::atomic<ALooper*> loop{nullptr};
unsigned sequence;
void submit(P sc,int id,const Motion* m,bool stopping=false){
    ALooper* l=loop.load(); if(!l || !sc)return;
    if(m&&!m->opening)lastClose.store(now());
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
            if(keep){if(enabled.load()){s.m.corners=m->corners;s.rev=++sequence;}pthread_mutex_unlock(&lock);return;}
            auto stampNow=now();
            bool resume=s.stopped && s.layer==key && s.m.icon==m->icon && s.m.opening!=m->opening && s.id>=0 && id>s.id && id-s.id==1 && stampNow-s.stopped<=110000000LL && s.last.depth>0;
            s.stopped=0;
            bool bridge=resume || sameRun(s.id,id)&&!s.cancel&&s.last.depth>0 && s.m.icon==m->icon && stampNow-s.seen<65000000 && stampNow>=s.seen;
            s.reversing=bridge && (s.m.opening!=m->opening || (s.reversing && stampNow-s.blendStart<85000000));s.tangent=bridge?s.velocity:Pose{};if(!bridge)s.velocity={};s.from=bridge?s.last:Pose{};s.blendStart=bridge?stampNow:0;
            if(s.sc && (s.cancel || s.id!=id || s.m.opening!=m->opening || s.m.icon!=m->icon)){
                if(s.dirty)DIAG("discard old radius layer=%d id=%d next=%d",key,s.id,id);
                s.dirty=false;s.saved={};s.lastP=0;
            }
            s.adjusted=0;s.baseH=0;
            if(m->opening || s.layer!=key || !s.seen || stampNow-s.seen>250000000LL)s.fullH=m->h;
            else s.fullH=fmaxf(s.fullH,m->h);
            s.returnP=0;s.trough=1.f;s.expanding=false;s.inherited=false;
            s.layer=key;s.id=id;s.begin=now();s.cancel=false;s.retries=0;
            Motion next=*m;
            // A replacement must also neutralize channels owned by its predecessor.
            if(s.m.stretch && !next.stretch)next.stretch=-1;
            s.m=next;s.rev=++sequence;
        }else if(s.sc){if(stopping && !s.cancel && s.last.depth>0 && s.m.h>s.m.w)s.stopped=now();s.cancel=true;s.rev=++sequence;}
    }
    pthread_mutex_unlock(&lock);ALooper_wake(l);
}
float rollFor(float tilt,float x){return tilt*x/fmaxf(.32f,fabsf(x));}
// Observe requests only. Never retain SurfaceControl or assume a queued change committed.
static Start linkOriginal=nullptr;
static bool validEdge(int child,int parent){return child>=0&&child!=parent&&parent>=-1;}
// Retained animation-parent handles keyed by child layer id. Captured from launcher reparent requests.
struct ParentRef { int child=-1,parent=-1; P sc=nullptr; unsigned stamp=0; };
static ParentRef parentRefs[16];
static void setParent(int child,int parent,P sc){
 pthread_mutex_lock(&lock);
 ParentRef* slot=nullptr;ParentRef* oldest=&parentRefs[0];
 for(auto& e:parentRefs){
  if(e.child==child){slot=&e;break;}
  if(!e.sc && !slot)slot=&e;
  if(e.sc && e.stamp<oldest->stamp)oldest=&e;
 }
 if(!slot)slot=oldest;
 if(slot->sc){sys.release(slot->sc);slot->sc=nullptr;}
 slot->child=child;slot->parent=parent;slot->stamp=++sequence;
 if(sc){sys.retain(sc);slot->sc=sc;}
 pthread_mutex_unlock(&lock);
}
static P getParent(int child){
 P out=nullptr;pthread_mutex_lock(&lock);
 for(auto& e:parentRefs)if(e.child==child&&e.sc){out=e.sc;break;}
 pthread_mutex_unlock(&lock);return out;
}
static void clearParent(int child){
 pthread_mutex_lock(&lock);
 for(auto& e:parentRefs)if(e.child==child){if(e.sc){sys.release(e.sc);e.sc=nullptr;}e.child=-1;e.parent=-1;break;}
 pthread_mutex_unlock(&lock);
}
static P observeLink(P tx,SP child,SP parent){
 int c=child&&*child?sys.layer(*child):-1;
 int p=parent&&*parent?sys.layer(*parent):-1;
 P ret=linkOriginal(tx,child,parent);
 if(ret==tx&&validEdge(c,p)){
  if(p>=0){P raw=*parent;setParent(c,p,raw);DIAG("held parent child=%d parent=%d ptr=%p",c,p,raw);}
  else clearParent(c);
  __android_log_print(ANDROID_LOG_INFO,"FlexParent","queued child=%d parent=%d",c,p);
 }
 return ret;
}
static std::atomic<int> joinOpt[7]={{30},{100},{100},{100},{100},{100},{100}};
P onStart(P tx,SP sc,SP params){
    char txt[PROP_VALUE_MAX]={};int vals[7];
    if(__system_property_get("debug.flexmotion.join",txt)>0 && sscanf(txt,"%d,%d,%d,%d,%d,%d,%d",vals,vals+1,vals+2,vals+3,vals+4,vals+5,vals+6)==7){
        const int lo[]={15,75,0,0,0,60,60},hi[]={65,100,100,100,100,180,180};for(int k=0;k<7;k++)joinOpt[k].store(bound(vals[k],lo[k],hi[k]));
    }
    P result=original(tx,sc,params);
    if(sc && *sc && params && *params){Motion m{};bool ok=decode(*params,config(),m);
        if(traceMotion&&ok)__android_log_print(ANDROID_LOG_INFO,"FlexParent","start child=%d id=%d icon=%d open=%d",sys.layer(*sc),readAt<int>(*params,72),int(m.icon),int(m.opening));
        if(traceMotion&&ok&&!m.icon)__android_log_print(ANDROID_LOG_INFO,"FlexSpring","%d %d %d",int(m.opening),int(m.damping*10000+.5f),int(m.response*10000+.5f));
        submit(*sc,readAt<int>(*params,72),ok?&m:nullptr);}
    return result;
}
P onAdjust(P tx,SP sc,SP params){
    P result=adjust(tx,sc,params);
    if(sc && *sc && params && *params){
        Motion m{}; if(decode(*params,config(),m)){if(traceMotion&&m.opening&&!m.icon)__android_log_print(ANDROID_LOG_INFO,"FlexReverse","adjust open");submit(*sc,readAt<int>(*params,72),&m);}
        else if(readAt<int>(*params,64)==-1){
            int id=readAt<int>(*params,72),key=sys.layer(*sc);auto at=now();
            pthread_mutex_lock(&lock);
            for(auto& x:slots)if(x.sc && x.layer==key && !x.m.opening && x.m.h>x.m.w && x.id>=0 && id>x.id && id-x.id==1 && at-x.begin<1100000000LL){
                if(x.cancel && (!x.stopped || at-x.stopped>110000000LL || x.retries))continue;
                x.cancel=false;x.stopped=0;
                x.id=id;x.adjusted=at;x.baseH=0;x.rev=++sequence;x.m.corners={};
                if(traceMotion&&!x.m.icon)__android_log_print(ANDROID_LOG_INFO,"FlexLate","matched id=%d age=%lld",id,(long long)((at-x.begin)/1000000));
            }
            pthread_mutex_unlock(&lock);
        }
        else if(enabled.load()){pthread_mutex_lock(&lock);for(auto& x:slots)if(x.sc==*sc){x.m.corners={};x.rev=++sequence;}pthread_mutex_unlock(&lock);}
    }
    return result;
}
P onStop(P tx,SP sc,int id){P result=stop(tx,sc,id);if(sc)submit(*sc,id,nullptr,true);return result;}
struct LiveBox {int id;int64_t at;float x,y,w,h;};
static LiveBox boxes[16]{};
static pthread_mutex_t liveLock=PTHREAD_MUTEX_INITIALIZER;
static void (*homeOrig)(P,P,int);
static void inspectHome(P self,P params,int id){
 if(params&&id>=0){
  float f[8];memcpy(f,(char*)params+8,sizeof f);
  LiveBox v{id,now(),f[0],f[2],f[4],f[6]};
  if(v.w>=20&&v.w<=1202&&v.h>=20&&v.h<=2610&&v.x>=0&&v.x<=1200&&v.y>=0&&v.y<=2608){
   pthread_mutex_lock(&liveLock);auto& dst=boxes[id%16];if(v.at>dst.at)dst=v;pthread_mutex_unlock(&liveLock);
  }
 }
 homeOrig(self,params,id);
}
static void retireStrips(Strips& g){
    if(!g.n)return;
    P t=sys.create(),nil=nullptr;int rc=-1;
    if(t){for(int j=0;j<g.n;j++){sys.hide(t,&g.sc[j]);linkOriginal(t,&g.sc[j],&nil);}rc=sys.apply(t,false,false);sys.destroy(t);}
    DIAG("strips retire=%d frames=%d rc=%d",g.n,g.frames,rc);
    for(int j=0;j<g.n;j++)sys.release(g.sc[j]);
    g={};
}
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
            if(competing(batch,i)||competing(batch,j))continue;
            double dt=fabs(double(x.begin-y.begin))*1e-6;
            float dir=hypotf(x.m.x-y.m.x,x.m.y-y.m.y);
            if(!handoff(x,y,dt,dir)||fabsf(x.m.h-y.m.h)>.15f*y.m.h||fabsf(x.m.w-y.m.w)>.15f*y.m.w)continue;
            double score=dt+80*dir+(x.id==y.id && x.id>0?0:20);
            if(score<best){best=score;ii=i;jj=j;}
        }
        if(ii<0)break;
        mate[ii]=jj;mate[jj]=ii;
        Slot& icon=batch[ii];Slot& card=batch[jj];
        bool iconFirst=icon.m.opening&&icon.begin<=card.begin;
        Slot& lead=iconFirst?icon:card;
        Slot& follow=iconFirst?card:icon;
        int dst=iconFirst?jj:ii;
        if(!follow.inherited){
            follow.begin=lead.begin;
            auto &c=follow.m;auto &a=lead.m;
            c.x=a.x;c.y=a.y;c.angle=a.angle;c.roll=a.roll;c.depth=a.depth;c.damping=a.damping;c.response=a.response;c.duration=a.duration;c.pivot=a.pivot;c.rt=a.rt;c.peak=a.peak;c.finish=a.finish;c.stretch=a.stretch;c.pos=a.pos;c.grid=a.grid;c.iconRot=a.iconRot;
            follow.inherited=true;
            pthread_mutex_lock(&lock);
            if(slots[jj].rev==card.rev && slots[ii].rev==icon.rev){slots[dst].m=c;slots[dst].begin=follow.begin;slots[dst].inherited=true;}
            pthread_mutex_unlock(&lock);
        }
    }
    for(int i=0;i<8;i++)if(mate[i]>=0){auto &x=batch[i];auto &y=batch[mate[i]];
        if(y.blendStart>x.blendStart){x.blendStart=y.blendStart;x.from=y.from;x.tangent=y.tangent;x.reversing=y.reversing;
        pthread_mutex_lock(&lock);if(slots[i].rev==x.rev){slots[i].blendStart=x.blendStart;slots[i].from=x.from;slots[i].tangent=x.tangent;slots[i].reversing=x.reversing;}pthread_mutex_unlock(&lock);}}
    LiveBox frame[16];
    pthread_mutex_lock(&liveLock);memcpy(frame,boxes,sizeof frame);pthread_mutex_unlock(&liveLock);
    const auto frameNow=now();
    const auto closeStamp=lastClose.load();
    Pose output[8]{};
    bool hasOps=bendTest;P tx=sys.create();int err=-1;
    for(int i=0;i<8;i++){
        Slot& s=batch[i]; if(!s.sc){retireStrips(strips[i]);continue;}
        bool paired=mate[i]>=0;
        if(s.cancel && s.stopped && frameNow-s.stopped<180000000LL && !s.retries){
            if(s.dimmed && tx && stripAlpha){hasOps=true;stripAlpha(tx,&s.sc,1.f);s.dimmed=false;}
            if(frameNow-s.stopped<110000000LL){output[i]=s.last;ended[i]=false;continue;}
        }
        const Slot& anchor=(s.m.icon&&paired)?batch[mate[i]]:s;
        Motion m=anchor.m;int64_t start=anchor.begin;
        float t=fmaxf(0,(stamp-start)*1e-9f),p=progress(t,m.damping,m.response);
        float tiltTime=gridClock(t,m);
        const bool portraitClose=!m.opening && m.h>=m.w;
        bool reopen=m.opening && (anchor.reversing || s.reversing || (closeStamp>0 && start>=closeStamp && start-closeStamp<300000000LL && m.gw0>m.gw1*.20f));
        bool nativeClose=false;float measured=-1.f;float openP=p;float low=anchor.trough;bool expanding=anchor.expanding;
        if(portraitClose && anchor.adjusted && anchor.id>=0 && !s.cancel){
            const auto& b=frame[anchor.id%16];
            if(b.id==anchor.id && b.at>=anchor.adjusted && frameNow-b.at<50000000LL){
                float base=anchor.baseH>0?fminf(anchor.baseH,b.h):b.h;
                batch[i].baseH=base;
                if(b.h>base+12 && b.h>m.gh1*1.18f && anchor.fullH>base+64){
                    pthread_mutex_lock(&lock);
                    for(int j=0;j<8;j++)if((j==i||j==mate[i]) && slots[j].rev==batch[j].rev && slots[j].id==anchor.id && slots[j].adjusted){
                        auto& z=slots[j];auto& a=z.m;
                        a.opening=true;a.gh0=base;a.gh1=anchor.fullH;a.h=a.gh1;a.gw0=b.w;a.gw1=a.w;
                        a.damping=1.1f;a.response=.30f;a.peak=crossing(.45f,a.damping,a.response);a.finish=crossing(.97f,a.damping,a.response);
                        z.returnP=0;z.begin=frameNow;z.adjusted=0;z.reversing=true;z.from=z.last;z.tangent=z.velocity;z.blendStart=frameNow;z.rev=++sequence;
                        if(traceMotion&&!a.icon)__android_log_print(ANDROID_LOG_INFO,"FlexReverse","adjust resumed id=%d h=%.0f:%.0f",z.id,base,b.h);
                    }
                    pthread_mutex_unlock(&lock);
                }
            }
        }
        if((portraitClose||reopen) && anchor.id>=0 && !s.cancel){
            const auto &b=frame[anchor.id%16];
            float dw=m.gw0-m.gw1,dh=m.gh0-m.gh1;
            if(b.id==anchor.id && b.at>=start && frameNow-b.at<50000000LL && (reopen?(dw< -32 && dh< -32):(dw>32 && dh>32))){
                float x=(b.w-m.gw1)/dw,y=(b.h-m.gh1)/dh;
                if(x>=-.08f && y>=-.08f && x<=1.1f && y<=1.1f && fabsf(x-y)<.45f){
                    float rem=fminf(1.f,fmaxf(0.f,fmaxf(x,y)));
                    if(reopen){
                        // Bound correction when callback and local spring disagree.
                        measured=1.f-rem;float d=1.f-rem-p;
                        openP=p+fminf(.035f,fmaxf(-.035f,d))*fminf(1.f,20.f*fminf(p,1.f-p));
                    }else{
                        low=fminf(low,rem);
                        if(!expanding && low<.88f && rem>low+.025f){
                            expanding=true;
                            if(traceMotion&&!s.m.icon)__android_log_print(ANDROID_LOG_INFO,"FlexReverse","size reversal id=%d",anchor.id);
                        }
                        p=1.f-rem;nativeClose=true;
                    }
                }
            }
        }
        if(nativeClose){batch[i].trough=low;batch[i].expanding=expanding;}
        if(portraitClose){
            float rise=fminf(1.f,fmaxf(0.f,p/.56f));
            tiltTime=m.peak*rise;
        }
        if(reopen){
            float u=fminf(1.f,fmaxf(0.f,openP));
            // One smooth peak; avoid resetting the full tilt on a short remaining path.
            float rise=fminf(1.f,u/.52f);
            float tail=fmaxf(0.f,(u-.52f)/.48f);
            tiltTime=u<.52f?m.peak*rise*rise*(3.f-2.f*rise):m.peak+(m.finish-m.peak)*tail;
        }
        float phase=progress(tiltTime,m.damping,m.response);
        bool pending=portraitClose && anchor.adjusted && frameNow-anchor.adjusted<100000000LL;
        bool end=s.cancel||(!portraitClose&&!m.opening&&(tiltTime>=m.finish||phase>=.90f))||(t>=(portraitClose?1.10f:.75f)&&!pending);ended[i]=end;
        static SpRet cached{};
        auto& g=strips[i];
        LiveBox live{};
        if(bendTest&&paired&&!m.opening&&!s.m.icon&&s.id>=0&&!end&&!s.reversing){
            pthread_mutex_lock(&liveLock);live=boxes[s.id%16];pthread_mutex_unlock(&liveLock);
        }
        bool ready=live.at>0&&live.id==s.id&&live.at>=start&&now()-live.at<25000000LL;
        static unsigned blocked[8]{};
        if(g.n && !ready && g.rev==s.rev)blocked[i]=s.rev;
        if(g.n && (!ready||g.rev!=s.rev||s.m.icon)) retireStrips(g);
        if(ready&&blocked[i]!=s.rev&&tx&&!end&&!s.reversing&&m.w>300&&m.w<=1202&&m.h>m.w&&m.h<=2610&&bendTest&&paired&&!s.m.icon&&getDef&&mirrorSf&&linkOriginal&&stripAlpha&&cropStrip&&sys.matrix&&sys.setLayer&&sys.setPos&&sys.show&&sys.hide&&!g.n){
            if(!cached.v[0])cached=getDef();
            P client=cached.v[0];
            if(client&&!containerSp[0]&&layerMetaCtor&&string8Ctor&&createChecked){
                alignas(16) unsigned char md[256]={0};layerMetaCtor(md);
                alignas(16) unsigned char s8[64]={0};string8Ctor(s8,"flexbend");
                void* outsp[2]={nullptr,nullptr};void* parentSp=nullptr;unsigned hint=0;
                int rc=createChecked(client,s8,1200,2608,1,outsp,0,&parentSp,md,&hint);
                if(!rc&&outsp[0]){containerSp[0]=outsp[0];DIAG("container rc=%d layer=%d hint=%u",rc,sys.layer(containerSp[0]),hint);}
                else DIAG("container fail rc=%d out=%p",rc,outsp[0]);
            }
            if(client&&containerSp[0]){
                g.rev=s.rev;auto before=now();
                for(int j=0;j<16;j++){
                    P sc=mirrorSf(client,s.sc,nullptr,nullptr).v[0];
                    if(!sc)break;
                    g.sc[g.n++]=sc;
                }
                DIAG("strips created=%d us=%lld src=%d wh=%.1f,%.1f",g.n,(long long)((now()-before)/1000),s.layer,m.w,m.h);
                if(g.n!=16){retireStrips(g);bendTest=false;}
            }
        }
        if(tx&&g.n==16&&!end){
            P root=containerSp[0];
            if(!g.frames){sys.show(tx,&root);sys.setLayer(tx,&root,100);}

            float z=fmaxf(live.w/1200.f,live.h/2608.f);
            float cx=live.x,cy=live.y;
            float visibleH=live.h/z;
            if(!g.frames){static unsigned reports=0;if(reports++<12)__android_log_print(ANDROID_LOG_INFO,"FlexCoords","matched open=%d id=%d ageUs=%lld",int(m.opening),s.id,(long long)((now()-live.at)/1000));}
            visibleH=fminf(2608.f,fmaxf(16.f,visibleH));
            auto smooth=[](float a,float b,float x){float v=fminf(1.f,fmaxf(0.f,(x-a)/(b-a)));return v*v*(3.f-2.f*v);};
            // Use actual card size, not a synthetic spring, for handoff.
            float size=fminf(1.f,fmaxf(0.f,(live.w-m.iw)/fmaxf(1.f,m.w-m.iw)));
            // Width drives only the envelope. Never reposition or retime the source.
            float travel=m.opening?size:1.f-size;
            g.peak=fmaxf(g.peak,travel);
            float r=g.peak;
            float fade=m.opening?smooth(.25f,.55f,r)*(1-smooth(.90f,.975f,r)):
                                 smooth(.02f,.15f,r)*(1-smooth(.42f,.79f,r));
            float shape=m.opening?smooth(.42f,.70f,r)*(1-smooth(.74f,.92f,r)):
                                  smooth(.10f,.33f,r)*(1-smooth(.42f,.71f,r));
            float target=fminf(76.f,120*z)*shape;
            // Limit opening jumps without filtering the actual card coordinates.
            g.delta=m.opening?g.delta+fminf(9.f,fmaxf(-9.f,target-g.delta)):target;
            float amp=(m.x<0?-1.f:1.f)*g.delta;
            if(g.frames%3==0){static unsigned checks=0;if(checks++<160)__android_log_print(ANDROID_LOG_INFO,"FlexCoords","1422 open=%d f=%d size=%.3f alpha=%.3f amp=%.1f",int(m.opening),g.frames,size,fade,amp);}
            if(g.frames%8==0)DIAG("track open=%d f=%d xy=%.1f,%.1f z=%.3f endpoints=%.1f,%.1f:%.1f,%.1f",int(m.opening),g.frames,cx,cy,z,m.cx0,m.cy0,m.cx1,m.cy1);
            // Opening leash already transforms the child. Slice in display space.
            const bool display=m.opening;
            const float scale=display?1.f:z;
            const float top=display?0.f:cy-.5f*visibleH*z;
            const float left=display?0.f:cx-600*z;
            // The opening leash can swap its child to a full-screen buffer.
            // Bound every strip to the current card, never to the full display.
            const int xMin=display?int(ceilf(fmaxf(0.f,cx-live.w*.5f))):0;
            const int xMax=display?int(floorf(fminf(1200.f,cx+live.w*.5f))):1200;
            const int yMin=display?int(ceilf(fmaxf(0.f,cy-live.h*.5f))):0;
            const int yMax=display?int(floorf(fminf(2608.f,cy+live.h*.5f))):int(visibleH+.5f);
            const bool valid=xMax>xMin&&yMax-yMin>=16;
            const float span=valid?float(yMax-yMin):16.f;
            for(int j=0;j<16;j++){
                P sc=g.sc[j];int y=yMin+int(span*j/16+.5f),bottom=yMin+int(span*(j+1)/16+.5f);
                if(!g.frames){linkOriginal(tx,&sc,&root);sys.setLayer(tx,&sc,j+1);sys.show(tx,&sc);}
                if(!valid){stripAlpha(tx,&sc,0.f);continue;}
                // Only extrude the outer 6 source pixels; never mirror the control area.
                if(xMax-xMin<120||j<2||j>13||fade<.01f||fabsf(amp)<.5f){stripAlpha(tx,&sc,0.f);continue;}
                const bool right=amp>0;
                // Opening: sample just inside the card and anchor the inner edge.
                const int inset=display?8:0;
                const int lo=right?xMax-inset-6:xMin+inset,hi=lo+6;
                int rect[4]={lo,y,hi,bottom};cropStrip(tx,&sc,rect);
                const float edge=right?xMax:xMin;
                const float source=right?hi:lo;
                const float t0=(j-2)/12.f,t1=(j-1)/12.f;
                const float cap=fminf(display?14.f:26.f,live.w*.035f);
                const float a=fminf(cap,fabsf(amp)*.34f)*(right?1.f:-1.f);
                auto profile=[&](float t){float q=4*t*(1-t);return a*q*q;};
                float x0=profile(t0),x1=profile(t1);
                float overlap=display?22.f:6.f*scale;
                float k=(x1-x0)/(bottom-y),sx=(overlap+fmaxf(fabsf(x0),fabsf(x1)))/6.f;
                sys.matrix(tx,&sc,sx,0,k,scale);sys.setPos(tx,&sc,left+scale*edge-sx*source+x0-k*y,top);
                float gate=display?smooth(.52f,.68f,size)*(1-smooth(.81f,.91f,size)):1.f;
                stripAlpha(tx,&sc,fade*gate*fminf(1.f,fabsf(a)/4.f));
            }
            if(g.frames==2)DIAG("strips amplitude=%.2f",amp);
        }
        float v=end?0:turn(tiltTime,phase,m);
        if(tx){
            if(m.opening)m.pos*=1.f+.05f*innerWeight(m.grid);
            if(reopen) v*=.75f+.25f*sqrtf(fminf(1.f,fmaxf(0.f,1.f-m.gh0/fmaxf(1.f,m.gh1))));
            if(!end && nativeClose && expanding){
                float u=fminf(1.f,fmaxf(0.f,(1.f-p-low)/fmaxf(.12f,1.f-low)));
                float w=4.f*u*(1.f-u);
                v+=(fminf(1.f,2.f*m.duration)-v)*w*w;
            }
            float a=m.angle*v*m.pos, q=m.opening?p:1.f-p;
            // Landscape close: project both layers from the same visible box.
            // Keep the icon's own texture basis, not its separate spring endpoints.
            const bool wideClose=!m.opening && m.w>m.h && m.iconRot;
            float scale=layerScale(s.m,q);
            float boxW=m.iw+(m.w-m.iw)*q,boxH=m.ih+(m.h-m.ih)*q;
            if((m.w>m.h || portraitClose) && m.iconRot && paired){
                if(m.wr>0 && m.hr>0 && !anchor.reversing){
                    float w=m.gw0+(m.gw1-m.gw0)*progress(t,m.wd,m.wr);
                    float h=m.gh0+(m.gh1-m.gh0)*progress(t,m.hd,m.hr);
                    if(w>=1 && h>=1 && w<=m.w*1.1f && h<=m.h*1.1f){boxW=w;boxH=h;}
                }
                if(portraitClose && nativeClose){const auto& b=frame[anchor.id%16];boxW=b.w;boxH=b.h;}
                if(s.m.icon){
                    const float ref=s.m.byWidth?(s.m.refW>0?s.m.refW:s.m.iw):(s.m.refH>0?s.m.refH:s.m.ih);
                    if(ref>0)scale=(s.m.byWidth?boxW:boxH)/ref;
                    // M261DB trace: centered narrow icon crop before native width-fit handoff.
                    if(portraitClose && nativeClose && s.m.byWidth && s.m.refH>0 && boxW>0 && boxH>2.18f*boxW && boxH<2.4f*boxW)
                        scale=boxH/s.m.refH;
                }else if(portraitClose && fabsf(m.w/m.h-1120.f/2436.f)<.025f && m.w<=1121.f){
                    // M261DB: task leash scales the fullscreen source, not the gesture release bounds.
                    scale=fmaxf(boxW/1120.f,boxH/2436.f);
                }else scale=fmaxf(boxW/m.w,boxH/m.h);
            }
            float pulse=fmaxf(0,m.stretch)*v*cosf(phase*3.4906585f);
            float depth=m.depth*(1.f-pulse);
            // M261DB test: normalize camera to display height independent of release size.
            if(portraitClose && m.iconRot && m.h>0 && fabsf(m.w/m.h-1120.f/2436.f)<.025f)
                depth*=fminf(2.5f,fmaxf(1.f,2436.f/m.h));
            // Paired landscape close only: soften perspective during overlap.
            if(wideClose && paired && !end && !s.reversing && !batch[mate[i]].reversing){
                float x=(q-.66f)/.13f;
                float w=fmaxf(0.f,1.f-x*x);
                depth*=1.f+.09f*w*w;
            }
            float roll=end?0:rollFor(m.roll*v*m.pos,m.x);
            Pose out{-m.y*a,m.x*a,roll,depth};
            const Slot& src=paired && batch[mate[i]].blendStart>s.blendStart?batch[mate[i]]:anchor;
            if(!end && src.blendStart && !src.reversing){
                float window=fminf(reopen?.092f:.085f,m.finish*.76f);
                float u=fminf(1,fmaxf(0,float(stamp-src.blendStart)*1e-9f/fmaxf(.001f,window)));
                float k=(1-u)*(1-u)*(1+2*u);
                out.x+=(src.from.x-out.x)*k;out.y+=(src.from.y-out.y)*k;
                out.z+=(src.from.z-out.z)*k;out.depth+=(src.from.depth-out.depth)*k;
            }
            if(!m.opening){
                float fade=portraitClose?closeFade(p):legacyCloseFade(p);
                if(portraitClose)fade=1.f;
                if(portraitClose && p>.56f){
                    float r=fmaxf(0.f,(1.f-p)/.44f);
                    fade=sqrtf(r)*(1.5f-.5f*r);
                }
                // Settle before the launcher crossfade; use card phase on both surfaces.
                if(wideClose){
                    const float u=fminf(1.f,fmaxf(0.f,(p-.26f)/.36f));
                    fade=(1.f-u)*(1.f-u)*(1.f+2.f*u);
                }
                if(s.m.icon&&!paired&&!s.inherited)fade=0;
                out.x*=fade;out.y*=fade;out.z*=fade;
            }
            // Preserve the close curve; opening uses the original immediate icon rise.
            if(wideClose){
                float u=fminf(1.f,fmaxf(0.f,(q-.52f)/.28f));
                float gate=u*u*(3.f-2.f*u);
                out.x*=gate;out.y*=gate;out.z*=gate;
            }
            if(!end && src.reversing && src.blendStart && (!s.m.icon||paired||s.inherited)){
                float window=fminf(reopen?.092f:.085f,fmaxf(.025f,m.finish*.60f));
                float u=fminf(1.f,fmaxf(0.f,float(stamp-src.blendStart)*1e-9f/window));
                float k=(1-u)*(1-u)*(1+2*u),h=window*u*(1-u)*(1-u);
                auto blend=[&](float a,float b,float v){return a*k+b*(1-k)+v*h;};
                out={blend(src.from.x,out.x,src.tangent.x),blend(src.from.y,out.y,src.tangent.y),blend(src.from.z,out.z,src.tangent.z),blend(src.from.depth,out.depth,0)};
            }
            if(reopen && src.reversing && src.blendStart && !end && !s.cancel && m.h>=m.w && src.from.depth>0 && hypotf(src.from.x,src.from.y)>.0035f){
                // Use remaining expansion rather than elapsed time. Keep the inherited axis.
                float prev=anchor.returnP;
                float goal=measured>=0?measured:openP;
                float step=fminf(.25f,fmaxf(.055f,float(frameNow-anchor.seen)*1e-9f*10.f));
                float u=fminf(1.f,fmaxf(prev,fminf(prev+step,goal)));
                batch[i].returnP=u;
                float k=(1-u)*(1+.6f*u);
                float keep=fminf(1.f,fmaxf(0.f,(hypotf(src.from.x,src.from.y)-.035f)/.052f));
                keep=keep*keep*(3.f-2.f*keep);
                out.x+=keep*(src.from.x*k-out.x);
                out.y+=keep*(src.from.y*k-out.y);
                out.z+=keep*(src.from.z*k-out.z);
            }
            if(!end && pending && s.last.depth>0)out=s.last;
            if(s.cancel && s.stopped && !s.retries && frameNow-s.stopped<180000000LL){float u=(frameNow-s.stopped-110000000LL)/70000000.f;float k=(1-u)*(1-u)*(1+2*u);out=s.last;out.x*=k;out.y*=k;out.z*=k;end=ended[i]=false;}
            if(portraitClose && paired && m.iconRot && !end && !s.cancel && !pending){
                float lo=joinOpt[0].load()*.01f,hi=joinOpt[1].load()*.01f;
                float u=fminf(1.f,fmaxf(0.f,(p-lo)/(hi-lo)));
                // Preserve peak at p=.56, then ease out only during the final handoff.
                float edge=fminf(1.f,fmaxf(0.f,(p-fmaxf(lo,.60f))/fmaxf(.01f,hi-fmaxf(lo,.60f))));
                float w=edge*edge*(3.f-2.f*edge)*.01f;
                out.x*=1-w*joinOpt[2].load();out.y*=1-w*joinOpt[3].load();out.z*=1-w*joinOpt[4].load();
                out.depth*=1+w*(joinOpt[s.m.icon?5:6].load()-100);
            }
            if(stripAlpha && (s.m.icon || s.dimmed)){
                float alpha=1.f;
                if(s.m.icon && portraitClose && paired && nativeClose && !pending && !s.cancel && !end && !expanding && s.id==anchor.id && boxW>0 && m.iw>0 && m.ih>0){
                    float ratio=boxH/boxW*m.iw/m.ih;
                    float u=fminf(1.f,fmaxf(0.f,(ratio-1.48f)/.38f));
                    alpha=1.f-.80f*u*u*(3.f-2.f*u);
                }
                // Keep coverage through a reversal, including the interval before the new size stream arrives.
                if(s.m.icon && paired && !end && !s.cancel && m.h>=m.w && (pending || (reopen && anchor.reversing) || (portraitClose && s.reversing && !nativeClose)) && anchor.id>=0){
                    const auto& liveBox=frame[anchor.id%16];
                    if(liveBox.id==anchor.id && frameNow-liveBox.at<50000000LL && liveBox.w>0 && m.ih>0){
                        float ratio=liveBox.h/liveBox.w*m.iw/m.ih;
                        float u=fminf(1.f,fmaxf(0.f,(ratio-1.48f)/.38f));
                        alpha=1.f-.80f*u*u*(3.f-2.f*u);
                    }else if(s.dimmed && t<.45f)alpha=s.lastDim;
                }
                s.lastDim=alpha;
                if(alpha<1.f || s.dimmed){hasOps=true;stripAlpha(tx,&s.sc,alpha);}
                s.dimmed=alpha<1.f;
            }
            output[i]=out;
            if(traceMotion) __android_log_print(ANDROID_LOG_INFO,"FlexMotionTrace","%s id=%d layer=%d icon=%d rev=%u reverse=%d blend=%d gain=%.3f phase=%.3f damping=%.3f response=%.3f depth=%.1f ms=%.1f grid=%.2f estimated=%.3f tiltDeg=%.2f rollDeg=%.2f paired=%d end=%d cancel=%d",m.opening?"open":"close",s.id,s.layer,int(s.m.icon),s.rev,int(s.reversing),int(src.blendStart!=0),v,phase,m.damping,m.response,out.depth,t*1000,m.grid,p,hypotf(out.x,out.y)*57.29578f,out.z*57.29578f,int(paired),int(end),int(s.cancel));
            if(m.iconRot && (end||fabsf(out.x)+fabsf(out.y)+fabsf(out.z)<=1e-5f) && (fabsf(s.last.x)+fabsf(s.last.y)+fabsf(s.last.z)>1e-5f)){{hasOps=true;sys.rotate(tx,&s.sc,0,0,0,0,0,0,0,0,0,0);}}
            else if(m.iconRot){
                // 开启：完全等同 v1.1.27——零旋转不提交，无收尾清零
                if(fabsf(out.x)+fabsf(out.y)+fabsf(out.z)>1e-5f)
                    {hasOps=true;sys.rotate(tx,&s.sc,out.x,out.y,out.z,0,0,0,0,0,45,out.depth/fmaxf(.02f,scale));}
            }else if(s.m.icon){
                // 关闭：图标层不参与旋转，避免边缘白线
            }else if(end){
                {hasOps=true;sys.rotate(tx,&s.sc,0,0,0,0,0,0,0,0,0,0);}
            }else{
                {hasOps=true;sys.rotate(tx,&s.sc,out.x,out.y,out.z,0,0,0,0,0,45,out.depth/fmaxf(.02f,scale));}
            }
        }
    }
    if(tx){
        bool fresh=true;pthread_mutex_lock(&lock);
        for(int i=0;i<8;i++)if(batch[i].sc&&slots[i].rev!=batch[i].rev)fresh=false;
        pthread_mutex_unlock(&lock);
        if(!fresh||closeStamp!=lastClose.load()){DIAG("skip stale transaction");sys.destroy(tx);return;}
        err=hasOps?sys.apply(tx,false,false):0;if(err)DIAG("apply error=%d",int(err));sys.destroy(tx);
        if(!err){pthread_mutex_lock(&lock);
            for(int i=0;i<8;i++)if(batch[i].sc&&slots[i].sc==batch[i].sc&&batch[i].sc){
                auto& slot=slots[i];
                slot.dimmed=batch[i].dimmed;slot.lastDim=batch[i].lastDim;
                if(slot.rev!=batch[i].rev)continue;
                
                if(slot.cancel&&slot.stopped&&!ended[i])continue;auto at=now();float dt=float(at-slot.seen)*1e-9f;
                auto speed=[&](float a,float b){return fmaxf(-2.f,fminf(2.f,(b-a)/dt));};
                slot.velocity=slot.last.depth>0 && dt>=.003f && dt<=.05f ? Pose{speed(slot.last.x,output[i].x),speed(slot.last.y,output[i].y),speed(slot.last.z,output[i].z),0}:Pose{};
                slot.baseH=batch[i].baseH;slot.returnP=batch[i].returnP;slot.trough=batch[i].trough;slot.expanding=batch[i].expanding;slot.last=output[i];slot.seen=at;}
            pthread_mutex_unlock(&lock);}
    }
    for(int i=0;i<8;i++){
        Slot& slot=slots[i];Slot& s=batch[i];if(!s.sc)continue;bool end=ended[i];
        if(strips[i].n){if(end||err)retireStrips(strips[i]);else strips[i].frames++;}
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
static bool strictBuild=false;
int findGui(dl_phdr_info* info,size_t,P out){
    const char* name=info->dlpi_name;if(!name)return 0;
    const char* base=strrchr(name,'/');if(strcmp(base?base+1:name,"libgui.so"))return 0;
    uintptr_t addr=info->dlpi_addr;
    if(!strictBuild){*static_cast<uintptr_t*>(out)=addr;return 1;}
    constexpr unsigned char id[]={0x8c,0x0b,0xc2,0xc8,0xce,0xb8,0x63,0xe5,0xcf,0xd5,0x83,0x5a,0xfb,0xa1,0xf1,0xab};
    for(int i=0;i<info->dlpi_phnum;i++){
        auto& h=info->dlpi_phdr[i];
        if(h.p_type==PT_NOTE && h.p_vaddr<=0x358 && h.p_vaddr+h.p_memsz>=0x368 && readAt<unsigned>( (P)addr,0x348)==4 && readAt<unsigned>((P)addr,0x34c)==16 && readAt<unsigned>((P)addr,0x350)==3 && !memcmp((P)(addr+0x354),"GNU",4) && !memcmp((P)(addr+0x358),id,16)){
            *static_cast<uintptr_t*>(out)=addr;return 1;
        }
    }return 0;
}
static P guiSym(const char* name,uintptr_t b){
 static P h=nullptr;if(!h)h=dlopen("libgui.so",RTLD_NOLOAD|RTLD_NOW);
 P p=h&&b?dlsym(h,name):nullptr;Dl_info info{};
 return p&&dladdr(p,&info)&&uintptr_t(info.dli_fbase)==b?p:nullptr;
}
uintptr_t resolve(){
    P h=dlopen("libandroid.so",RTLD_NOW|RTLD_LOCAL);if(!h)return 0;
    uintptr_t b=0;dl_iterate_phdr(findGui,&b);
#define LOAD(field,name) sys.field=reinterpret_cast<decltype(sys.field)>(dlsym(h,name))
    LOAD(create,"ASurfaceTransaction_create");LOAD(destroy,"ASurfaceTransaction_delete");
    LOAD(retain,"ASurfaceControl_acquire");LOAD(release,"ASurfaceControl_release");
    LOAD(choreo,"AChoreographer_getInstance");LOAD(post,"AChoreographer_postFrameCallback64");
#undef LOAD
    sys.rotate=(decltype(sys.rotate))guiSym("_ZN7android21SurfaceComposerClient11Transaction18setSurfaceRotationERKNS_2spINS_14SurfaceControlEEEffffffffff",b);
    sys.stretch=(decltype(sys.stretch))guiSym("_ZN7android21SurfaceComposerClient11Transaction16setStretchEffectERKNS_2spINS_14SurfaceControlEEERKNS_13StretchEffectE",b);
    sys.apply=(decltype(sys.apply))guiSym("_ZN7android21SurfaceComposerClient11Transaction5applyEbb",b);
    sys.layer=(decltype(sys.layer))guiSym("_ZNK7android14SurfaceControl10getLayerIdEv",b);
    stripAlpha=(decltype(stripAlpha))guiSym("_ZN7android21SurfaceComposerClient11Transaction8setAlphaERKNS_2spINS_14SurfaceControlEEEf",b);
    cropStrip=(decltype(cropStrip))guiSym("_ZN7android21SurfaceComposerClient11Transaction7setCropERKNS_2spINS_14SurfaceControlEEERKNS_4RectE",b);
    sys.matrix=(decltype(sys.matrix))guiSym("_ZN7android21SurfaceComposerClient11Transaction9setMatrixERKNS_2spINS_14SurfaceControlEEEffff",b);
    sys.hide=(decltype(sys.hide))guiSym("_ZN7android21SurfaceComposerClient11Transaction4hideERKNS_2spINS_14SurfaceControlEEE",b);
    sys.setPos=(decltype(sys.setPos))guiSym("_ZN7android21SurfaceComposerClient11Transaction11setPositionERKNS_2spINS_14SurfaceControlEEEff",b);
    sys.show=(decltype(sys.show))guiSym("_ZN7android21SurfaceComposerClient11Transaction4showERKNS_2spINS_14SurfaceControlEEE",b);
    sys.setLayer=(decltype(sys.setLayer))guiSym("_ZN7android21SurfaceComposerClient11Transaction8setLayerERKNS_2spINS_14SurfaceControlEEEi",b);
    if(!(sys.create&&sys.destroy&&sys.retain&&sys.release&&sys.rotate&&sys.apply&&sys.layer))return 0;
    getDef=(GetDefault)guiSym("_ZN7android21SurfaceComposerClient10getDefaultEv",b);
    mirrorSf=(MirrorSf)guiSym("_ZN7android21SurfaceComposerClient13mirrorSurfaceEPNS_14SurfaceControlES2_S2_",b);
    getParenting=(GetParenting)guiSym("_ZN7android14SurfaceControl17getParentingLayerEv",b);
    layerMetaCtor=(CtorEv)guiSym("_ZN7android3gui13LayerMetadataC1Ev",b);
    string8Ctor=(StrCtor)dlsym(RTLD_DEFAULT,"_ZN7android7String8C1EPKc");
    createChecked=(CreateChecked)guiSym("_ZN7android21SurfaceComposerClient20createSurfaceCheckedERKNS_7String8EjjiPNS_2spINS_14SurfaceControlEEEiRKNS4_INS_7IBinderEEERKNS_3gui13LayerMetadataEPj",b);
    return b?b:1;
}
void loaded(const char*,P){}
std::atomic_flag once=ATOMIC_FLAG_INIT;
}
extern "C" JNIEXPORT void JNICALL Java_cn_ultraelysia_flexmotion_Entry_setConfig(JNIEnv*,jclass,jint a,jint d,jint s,jint duration,jint pivot,jint roll,jint rt,jint iconRot){setting.store(pct(a,d,s,duration,pivot,roll,rt,iconRot));}
extern "C" JNIEXPORT Callback native_init(const API* api){
    if(!api||!api->hook||strcmp(getprogname(),"com.miui.home")||once.test_and_set())return loaded;
    char compat[PROP_VALUE_MAX]={};int cn=__system_property_get("debug.flexmotion.compat",compat);
    strictBuild=cn>0&&compat[0]=='0';
    char bend[PROP_VALUE_MAX]={};__system_property_get("debug.flexmotion.bend",bend);bendTest=bend[0]=='1';
    uintptr_t b=resolve();
    if(!b){ __android_log_print(ANDROID_LOG_WARN,"FlexMotion","disabled: libgui symbols unavailable");return loaded; }
    {
        uintptr_t verified=0;bool prev=strictBuild;strictBuild=true;dl_iterate_phdr(findGui,&verified);strictBuild=prev;
        P fn=verified==b?guiSym("_ZN7android19SFAnimationListener23onSFAnimationHomeParamsENS_3gui14CallAnimParamsEi",b):nullptr;

        int rc=fn?api->hook(fn,(P)inspectHome,(P*)&homeOrig):-1;
        __android_log_print(ANDROID_LOG_INFO,"FlexCoords","live rc=%d",rc);
        if(rc)bendTest=false;
    }
    P pStart=guiSym("_ZN7android21SurfaceComposerClient11Transaction16startSFAnimationERKNS_2spINS_14SurfaceControlEEERKNS2_INS_3gui17SfAnimationParamsEEE",b);
    P pStop =guiSym("_ZN7android21SurfaceComposerClient11Transaction15stopSFAnimationERKNS_2spINS_14SurfaceControlEEEi",b);
    P pAdj  =guiSym("_ZN7android21SurfaceComposerClient11Transaction17adjustSFAnimationERKNS_2spINS_14SurfaceControlEEERKNS2_INS_3gui17SfAnimationParamsEEE",b);
    if(!pStart || api->hook(pStart,(P)onStart,(P*)&original)!=0){
        __android_log_print(ANDROID_LOG_WARN,"FlexMotion","disabled: GUI ABI or start hook unavailable");return loaded;
    }
    int st=pStop?api->hook(pStop,(P)onStop,(P*)&stop):-1;
    int ad=pAdj?api->hook(pAdj,(P)onAdjust,(P*)&adjust):-1;
    char dbg[PROP_VALUE_MAX]={};__system_property_get("debug.flexmotion.logs",dbg);traceMotion=dbg[0]=='1';
    if((traceMotion||bendTest)&&!st&&!ad){
      P link=guiSym("_ZN7android21SurfaceComposerClient11Transaction8reparentERKNS_2spINS_14SurfaceControlEEES6_",b);
      if(!traceMotion){linkOriginal=(Start)link;}else{
      int status=link?api->hook(link,(P)observeLink,(P*)&linkOriginal):-1;
      __android_log_print(ANDROID_LOG_INFO,"FlexParent","observer=%d",status);
      }
    }
    pthread_t t;int rc=pthread_create(&t,nullptr,run,nullptr);if(!rc)pthread_detach(t);
    __android_log_print(ANDROID_LOG_INFO,"FlexMotion","start=0 stop=%d adjust=%d thread=%d",st,ad,rc);
    return loaded;
}
extern "C" JNIEXPORT void JNICALL Java_cn_ultraelysia_flexmotion_Demo_sample(JNIEnv* e,jobject,jfloat t,jboolean open,jfloat grid,jintArray cfg,jfloatArray result){
 jint v[15];e->GetIntArrayRegion(cfg,0,15,v);Motion m{};m.opening=open;m.grid=grid;int j=open?11:13;m.damping=v[j]*.0001f;m.response=v[j+1]*.0001f;m.pivot=fmaxf(.01f,.0065f*v[4]);m.rt=fmaxf(.01f,.017f*v[6]);m.duration=.005f*v[3];m.peak=crossing(.45f,m.damping,m.response);m.finish=crossing(open?.97f:.90f,m.damping,m.response);
 float p=progress(t,m.damping,m.response),u=gridClock(t,m),q=progress(u,m.damping,m.response),g=turn(u,q,m);float f[3]={open?p:1-p,g*(.35f+.65f*grid)*(open?1+.05f*innerWeight(grid):1),q};e->SetFloatArrayRegion(result,0,3,f);
}

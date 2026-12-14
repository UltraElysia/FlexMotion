#include <initializer_list>
#include "flex.cpp"
#include <stdio.h>
#include <assert.h>
int main(){
 for(float z:{.3f,.8f,1.f,1.3f})for(float pivot:{.01f,.221f,.65f,1.3f})for(float rt:{.01f,1.7f,2.125f,3.4f}){
 Motion a{};a.opening=true;a.peak=crossing(.45f,z,.4f);a.finish=crossing(.9f,z,.4f);a.pivot=pivot;a.rt=rt;float last=0;
 for(int i=0;i<=10;i++){a.grid=i*.1f;float lo=0,hi=a.finish;for(int k=0;k<24;k++){float t=(lo+hi)/2;if(gridClock(t,a)<a.finish)lo=t;else hi=t;}assert(hi>last&&hi<=a.finish&&progress(hi,z,.4f)<.901f);last=hi;if(z==.8f&&pivot==.221f&&rt==2.125f&&i%5==0)printf("grid %.1f %.2f ms\n",a.grid,hi*1000);}}
 puts("grid PASS");
    P h=dlopen("./libflex.so",RTLD_NOW);if(!h){puts(dlerror());return 1;}
    assert(dlsym(h,"native_init")&&dlsym(h,"Java_cn_ultraelysia_flexmotion_Entry_setConfig"));
    auto b=resolve();assert(b);P tx=sys.create();assert(tx);sys.destroy(tx);
    printf("Android load, GUI build ID, transaction lifetime OK; vsync=%d\n",!!sys.post);
    assert(parse("30,10,120")==pack(20,85,100));assert(parse("1,2,x")==pack(15,100,0));
    Java_cn_ultraelysia_flexmotion_Entry_setConfig(nullptr,nullptr,-1,170,42,75,90,0,150,0);assert(config()==pct(0,170,42,75,90,0,150,0));
    struct Node{P left,right,parent;long flags;char name[24];P prop;} nodes[4]={};
    struct Params{long header[2];P begin,root;size_t count;long unused[3];int type,pad,id;} p={{},nodes,nodes,4,{},2,0,123};
    float props[4][10]={};const char* keys[]={"centerX","centerY","width","height"};
    for(int i=0;i<4;i++){auto& n=nodes[i];if(i<3)n.right=&nodes[i+1];n.name[0]=2*strlen(keys[i]);strcpy(n.name+1,keys[i]);n.prop=props[i];props[i][4]=100;props[i][5]=500+i*250;props[i][8]=.8f;props[i][9]=.4f;}
    assert(parse("15,120,75,150")==pack(15,120,75,150));assert(parse("15,120,100")==pack(15,120,100,75));
    for(int pct:{100,75,50}){Motion r{};r.duration=pct*.01f;r.peak=crossing(.45f,.8f,.4f);r.finish=crossing(.9f,.8f,.4f);float last=0,up=0,down=0;for(int j=0;j<=210;j++){float t=j*.001f,v=turn(t,progress(t,.8f,.4f),r);up=fmaxf(up,v-last);down=fmaxf(down,last-v);last=v;}assert(last==0&&turn(r.peak,.45f,r)>.999f);printf("%d peak %.2f end %.2f speed %.1f %.1f deg/s\n",pct,r.peak*1000,r.finish*1000,up*15000,down*15000);}
    for(int speed:{50,75,100}){
        Motion r{};r.opening=true;r.duration=speed*.01f;r.peak=crossing(.45f,.8f,.4f);r.finish=crossing(.9f,.8f,.4f);
        float prev=0;for(int i=0;i<=100;i++){float t=r.peak*i/100.f;float v=turn(t,progress(t,.8f,.4f),r);assert(v>=prev-.00001f&&v<=1.00001f);if(i==1)assert(v>0);prev=v;}
        assert(prev>.999f);printf("opening %d%% at 8ms %.2f deg at 20deg max\n",speed,20*turn(.008f,progress(.008f,.8f,.4f),r));
    }
    {float a=crossing(.45f,.8f,.4f),b=crossing(.9f,.8f,.4f);printf("return %.1f -> %.1f ms\n",1000*(b-a),1350*(b-a));}
    for(int n:{65,90,100,120}){Motion r{};r.rt=1.35f;r.peak=.088f;r.pivot=n*.01f;float at=r.peak*r.pivot;assert(fabsf(tiltClock(at,r)-r.peak)<.00001f);assert(fabsf(tiltClock(at+.135f,r)-.188f)<.00001f);printf("pivot %d%% %.1fms PASS\n",n,at*1000);}
    assert(parse("20,140,65,50,85")==pack(20,140,65,50,85));
    Motion m{};assert(decode(&p,pack(15,100,80),m)&&m.opening&&m.x<0&&m.y<0);
    Motion solo{};assert(decode(&p,parse("0,100,0,75,90,12"),solo)&&solo.angle==0&&solo.roll>.20f);assert(decode(&p,parse("20,100,0,75,85,0"),solo)&&solo.angle>.34f&&solo.roll==0);
    {Motion edge{};assert(decode(&p,pack(15,100,0,75,90,5,150),edge));assert(edge.pos>.9f);
     float sx=props[0][4],sy=props[1][4];
     props[0][4]=props[0][5];props[1][4]=props[1][5];
     Motion center{};assert(decode(&p,pack(15,100,0,75,90,5,150),center));assert(fabsf(center.pos-.35f)<.001f);
     props[0][4]=sx;props[1][4]=sy;
     printf("radial: edge %.2f center %.2f\n",edge.pos,center.pos);}
puts("independent axes PASS");
    for(int n:{80,135,150,200}){Motion r{};assert(decode(&p,pack(15,100,0,75,90,5,n),r));float at=r.peak*r.pivot;assert(fabsf(tiltClock(at,r)-r.peak)<.00001f);assert(fabsf(tiltClock(at+.001f*n,r)-r.peak-.1f)<.00001f);}
    assert(parse("15,100,0,75,90,5,180")==pack(15,100,0,75,90,5,180));puts("return time PASS");
    Motion before{},after{};assert(decode(&p,pack(15,140,65,50,65,3,170),before));assert(decode(&p,parse("P100,100,100,100,100,100,100"),after));
    assert(fabsf(before.angle-after.angle)<1e-6&&fabsf(before.roll-after.roll)<1e-6&&fabsf(before.depth-after.depth)<.01f&&fabsf(before.stretch-after.stretch)<1e-6&&fabsf(before.duration-after.duration)<1e-6&&fabsf(before.pivot-after.pivot)<1e-6&&fabsf(before.rt-after.rt)<1e-6);
    for(int i=0;i<=200;i++){Motion r{};assert(decode(&p,pct(100,i,i,i,i,i,i),r));assert(isfinite(r.depth)&&isfinite(tiltClock(.12f,r)));}puts("baseline and 0..200 PASS");
    Motion strong{};assert(decode(&p,pack(20,160,100),strong));assert(strong.depth<m.depth && strong.stretch>m.stretch);
    assert(envelope(.60f)>.95f&&envelope(0)==0);
    p.type=1;assert(decode(&p,config(),m)&&m.icon);p.type=3;assert(!decode(&p,config(),m));p.type=2;
    nodes[3].right=nodes;assert(!decode(&p,config(),m));nodes[3].right=nullptr;
    for(int i=0;i<4;i++){float tmp=props[i][4];props[i][4]=props[i][5];props[i][5]=tmp;}
    assert(decode(&p,config(),m)&&!m.opening&&m.x<0&&m.y<0);
    assert(envelope(.90f)==0 && envelope(.45f)>.99f && envelope(1)==0);
    int ms=0;while(progress(ms*.001f,.8f,.4f)<.9f)ms++;printf("config, map, dual-layer decode, direction, envelope OK; cutoff=%d ms\n",ms);
    loop=ALooper_prepare(1);
    P ch=sys.choreo();assert(ch);sys.post(ch,pulse,nullptr);
    for(int k=0;k<20&&!frame;k++)ALooper_pollOnce(20,nullptr,nullptr,nullptr);
    assert(frame>0);puts("real choreographer callback OK");
    static int refs=0,errors=0;static float angle;
    sys.layer=[](P){return 7;};sys.retain=[](P){refs++;};sys.release=[](P){refs--;};
    sys.rotate=[](P t,SP,float x,float,float,float,float,float,float,float,float,float){angle=x;return t;};sys.stretch=nullptr;
    sys.apply=[](P,bool,bool){return errors;};m.angle=.2f;m.roll=.06f;
    submit(&p,1,&m);tick(now()+80000000);assert(refs==1&&angle!=0);
    submit(&p,2,&m);submit(&p,1,nullptr,true);assert(!slots[0].cancel&&refs==1);
    submit(&p,2,nullptr,true);tick(now());assert(!refs&&!active()&&angle==0);
    static int calls=0,commits=0;static float first;
    static P nodesKey;nodesKey=nodes;sys.layer=[](P ptr){return ptr==nodesKey?8:7;};
    sys.rotate=[](P t,SP,float x,float,float,float,float,float,float,float,float,float){if(!calls)first=x;else assert(first==x);calls++;return t;};
    sys.apply=[](P,bool,bool){++commits;return errors;};
    static int count=0;static Stretch firstEffect;
    sys.stretch=[](P t,SP sc,const Stretch* e){assert(*sc!=nodesKey);if(!count)firstEffect=*e;else assert(e->x==firstEffect.x&&e->y==firstEffect.y);count++;return t;};
    m.opening=true;m.stretch=.22f;
    Motion probe=m;probe.icon=true;probe.refW=160;probe.refH=200;
    assert(fabsf(layerScale(probe,.5f)*200-(m.ih+m.h)*.5f)<.001f);probe.byWidth=true;
    assert(fabsf(layerScale(probe,.5f)*160-(m.iw+m.w)*.5f)<.001f);
    puts("icon scale bases OK");
    for(int i=0;i<=100;i++){float a=.35f*i/100;assert(fabsf(rollFor(a,1)-a)<.00001f && rollFor(a,-1)==-rollFor(a,1));}
    puts("synchronized roll and tilt PASS");
    static float r0=0;
    sys.rotate=[](P t,SP,float x,float,float z,float,float,float,float,float,float,float){if(!calls){first=x;r0=z;}else {assert(first==x);assert(r0==z);}calls++;return t;};
    m.iconRot=true;Motion icon=m;icon.icon=true;submit(&p,10,&m);submit(nodes,11,&icon);tick(now()+100000000);assert(count==0);count=0;assert(commits==1&&calls==2&&first!=0);calls=0;tick(now()+900000000);assert(!refs);assert(count==0);sys.stretch=nullptr;puts("legacy stretch disabled, reset, paired angles and single commit OK");
    calls=0;submit(nodes,21,&icon);int64_t base=now();
    for(auto& s:slots)if(s.sc)s.begin=base-50000000;
    tick(base);assert(calls==1&&first!=0&&r0!=0);
    Motion later=m;later.response=.61f;later.angle=.13f;submit(&p,22,&later);tick(base);assert(calls==3);
    submit(nodes,21,nullptr,true);calls=0;
    sys.rotate=[](P t,SP sc,float x,float,float,float,float,float,float,float,float,float){if(*sc!=nodesKey)angle=x;return t;};
    tick(base);assert(first==angle&&refs==1);tick(base+900000000);assert(!refs);puts("icon-first 50ms delayed card + icon exit: PASS");
    static float ia=0,ca=0;
    sys.rotate=[](P t,SP sc,float x,float,float,float,float,float,float,float,float,float){if(*sc==nodesKey)ia=x;else ca=x;return t;};
    icon.opening=m.opening=false;icon.duration=m.duration=.5f;
    submit(nodes,30,&icon);tick(now()+50000000);assert(ia!=0);tick(now()+900000000);assert(!refs);
    submit(&p,31,&m);base=now();for(auto& s:slots)if(s.sc)s.begin=base-40000000;
    submit(nodes,32,&icon);tick(base);assert(ia==ca&&ia!=0);float held=ia;
    submit(&p,31,nullptr,true);tick(base);assert(ia==held&&ca==0);tick(base+900000000);assert(!refs);puts("solo icon + card to icon continuity PASS");
    sys.rotate=[](P t,SP,float,float,float,float,float,float,float,float,float,float){return t;};
    sys.rotate=[](P t,SP,float x,float,float,float,float,float,float,float,float,float){angle=x;return t;};
    m.opening=true;submit(&p,41,&m);tick(now()+65000000);float prevAngle=angle;assert(prevAngle!=0);
    for(int j=0;j<6;j++){m.opening=!m.opening;submit(&p,42+j,&m);int64_t start=0;for(auto& s:slots)if(s.sc)start=s.begin;
    tick(start);assert(fabsf(angle-prevAngle)<.001f);tick(start+25000000);assert(fabsf(angle)<=fabsf(prevAngle)+.001f);prevAngle=angle;}
    tick(now()+900000000);assert(!refs&&angle==0);puts("6 reversals continuity + reset PASS");
    errors=-1;submit(&p,3,&m);for(int i=0;i<3;i++)tick(now());assert(!refs&&!active());
    puts("mock interruption, stale stop, reset, failure retry and release OK");
}

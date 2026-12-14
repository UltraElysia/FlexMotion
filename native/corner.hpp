#pragma once
namespace corner {
// i: TL TR BL BR. Icon direction relative to center (+right,+down).
// p is openness, traversed backwards for closing. base is current stock radius.
inline float radius(float base,int i,float dx,float dy,float p){
 if(!(p>0 && p<1))return base;
 float norm=(dx<0?-dx:dx)+(dy<0?-dy:dy);
 if(!(norm>0))return base;
 float near=((i&1?dx:-dx)+(i&2?dy:-dy))/norm;
 float w=4*p*(1-p);
 return base*(1+0.5f*near*w*w);
}
}

namespace corner {
inline float weight(float q){if(!(q>0&&q<1))return 0;float t=4*q*(1-q);return t*t*(1.35f-.7f*q);}
inline float pull(float base,int j,float x,float y,float q,float amp=1.f){
 float ax=x<0?-x:x,ay=y<0?-y:y;if(ax+ay<.001f)return base;
 float dx=(j/2&1)?x:-x,dy=(j/2&2)?y:-y;
 float lead=(dx+dy)/(ax+ay),axis=(j&1?dy:dx)/(ax+ay);
 float factor=weight(q)*(.66f*lead+.28f*axis+.12f*lead*(1-2*q));
 float delta=amp*(factor<-.8f?-.8f:factor>.85f?.85f:factor);
 return base*(1+(delta<-.95f?-.95f:delta));
}
}

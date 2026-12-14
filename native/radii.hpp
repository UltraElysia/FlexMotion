#pragma once
#include "corner.hpp"
struct Radii {
 Pair v[8]{};unsigned mask=0;
 void add(int j,Pair a){
  if(mask&(1u<<j)||!(a.from>=0&&a.to>=0&&a.from<=4096&&a.to<=4096))mask|=256;
  mask|=1u<<j;v[j]=a;
 }
 bool ready()const{return mask==255;}
 float value(int j,float p,bool open,float x,float y,bool mod)const{
  auto a=v[j];float b=p<=0?a.from:p>=1?a.to:a.from+(a.to-a.from)*p;
  return mod?corner::radius(b,j/2,x,y,open?p:1-p):b;
 }
};

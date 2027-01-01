import zipfile,struct,os,zlib
SRC=os.environ['SRC']; OUT='unsigned.apk'
src=zipfile.ZipFile(SRC);man=src.read('AndroidManifest.xml')
a=b'\x06\0'+'1.5.15'.encode('utf-16le')+bytes(2); b=struct.pack('<I',10515)
assert man.count(a)==man.count(b)==1
man=man.replace(a,b'\x05\0'+'1.6.1'.encode('utf-16le')+bytes(4)).replace(b,struct.pack('<I',10601))
repl={'classes3.dex':open('motion.dex','rb').read(),'AndroidManifest.xml':man,'classes2.dex':open('updated.dex','rb').read(),'lib/arm64-v8a/libflex.so':open('native/libflex.so','rb').read()}
def dostime(dt):
    y,m,d,h,mi,s=dt
    return ((h<<11)|(mi<<5)|(s>>1)), (((y-1980)<<9)|(m<<5)|d)
fout=open(OUT,'wb'); off=0; cd=[]
sf=open(SRC,'rb')
for zi in src.infolist():
    n=zi.filename
    if n.startswith('META-INF/') and (n.endswith('.RSA') or n.endswith('.SF') or n.endswith('.MF')):
        continue
    if n in repl:
        data=repl[n]; crc=zlib.crc32(data)&0xffffffff; usize=len(data)
        if zi.compress_type==zipfile.ZIP_STORED:
            raw=data; ctype=0
        else:
            co=zlib.compressobj(6,zlib.DEFLATED,-15); raw=co.compress(data)+co.flush(); ctype=8
        csize=len(raw)
    else:
        sf.seek(zi.header_offset+26)
        nl,el=struct.unpack('<HH',sf.read(4))
        sf.seek(zi.header_offset+30+nl+el)
        raw=sf.read(zi.compress_size)
        crc=zi.CRC; csize=zi.compress_size; usize=zi.file_size; ctype=zi.compress_type
    nl=n.encode(); tm,dt=dostime(zi.date_time)
    pad=1
    if ctype==0: pad=16384 if n.endswith('.so') else 4
    el=(-(off+30+len(nl)))%pad if pad>1 else 0
    extra=b'\0'*el
    flag=zi.flag_bits&~0x08
    fout.write(struct.pack('<IHHHHHIIIHH',0x04034b50,20,flag,ctype,tm,dt,crc,csize,usize,len(nl),len(extra)))
    fout.write(nl); fout.write(extra); fout.write(raw)
    cd.append((n,zi,nl,flag,ctype,tm,dt,crc,csize,usize,off))
    off+=30+len(nl)+len(extra)+csize
cdstart=off
for (n,zi,nl,flag,ctype,tm,dt,crc,csize,usize,lho) in cd:
    fout.write(struct.pack('<IHHHHHHIIIHHHHHII',0x02014b50,20,20,flag,ctype,tm,dt,crc,csize,usize,len(nl),0,0,0,0,0,lho))
    fout.write(nl)
cdsize=fout.tell()-cdstart
fout.write(struct.pack('<IHHHHIIH',0x06054b50,0,0,len(cd),len(cd),cdsize,cdstart,0))
fout.close(); sf.close()
print('wrote',OUT,os.path.getsize(OUT),len(cd),'entries')

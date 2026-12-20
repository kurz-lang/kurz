const m=new Map(); let x=42; function next(){ const hi=Math.floor(x/65536), lo=x%65536; return ((hi*1103515245%32768*65536)+lo*1103515245+12345)%2147483648 }
for(let i=0;i<2000000;i++){ x=next(); const k=`word${Math.floor(x/1000)%50000}`; m.set(k,(m.get(k)??0)+1) }
let b=0; for(const v of m.values()) if(v>b) b=v; console.log(m.size,b)

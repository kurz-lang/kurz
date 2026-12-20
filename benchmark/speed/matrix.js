const S=300; const make=k=>Array.from({length:S},(_,i)=>Array.from({length:S},(_,j)=>(i*j+k)%10));
function main(){ const a=make(1),b=make(2); let t=0; for(let i=0;i<S;i++)for(let j=0;j<S;j++){let s=0;for(let k=0;k<S;k++)s+=a[i][k]*b[k][j];t+=s} console.log(t.toFixed(1)) } main()

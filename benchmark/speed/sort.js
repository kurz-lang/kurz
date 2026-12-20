let x=42n; const a=[]; for(let i=0;i<1000000;i++){ x=(x*1103515245n+12345n)%2147483648n; a.push(Number(x)) }
a.sort((p,q)=>p-q); console.log(a[0],a[500000],a[a.length-1])

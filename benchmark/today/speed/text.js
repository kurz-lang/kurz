const l=[]; for(let i=1;i<=300000;i++) l.push(`${i},name${i%100},${i*7%1000}`); const d=l.join("\n"); let t=0,n=0;
for(const x of d.split("\n")){ const p=x.split(","); t+=parseInt(p[2]); if(p[1].toUpperCase().replace("NAME","")==="42") n++ } console.log(d.length,t,n)

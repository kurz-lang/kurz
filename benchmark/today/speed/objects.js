class Tree{ constructor(l,r){this.left=l;this.right=r} }
const make=d=>d===0?new Tree([],[]):new Tree([make(d-1)],[make(d-1)]);
const count=t=>t.left.length===0?1:1+count(t.left[0])+count(t.right[0]);
let total=0; for(let i=0;i<40;i++) total+=count(make(15)); console.log(total)

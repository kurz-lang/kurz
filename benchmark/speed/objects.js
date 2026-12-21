class Tree{ constructor(l=null,r=null){this.left=l;this.right=r} }
const make=d=>d===0?new Tree():new Tree(make(d-1),make(d-1));
const count=t=>t.left?1+count(t.left)+count(t.right):1;
let total=0; for(let i=0;i<40;i++) total+=count(make(15)); console.log(total)

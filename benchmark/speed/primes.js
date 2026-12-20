function isPrime(n){ if(n<2) return false; for(let d=2;d*d<=n;d++) if(n%d===0) return false; return true }
let count=0; for(let n=1;n<1500000;n++) if(isPrime(n)) count++; console.log(count)

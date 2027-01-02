"""Random Kurz programs, each compared with the same program in Python. A difference is a mistake of Kurz or of this file.

python -X utf8 tests/random_programs.py 200          200 programs with new numbers
python -X utf8 tests/random_programs.py 20 1000      the programs 1000 to 1019 again
A third word is the compiler, if it is not the one in this folder. Programs that differ stay in cache/random/."""
import os, subprocess, time
from concurrent.futures import ThreadPoolExecutor
import random, sys
class G:
    def __init__(s,seed): s.r=random.Random(seed); s.k=[]; s.p=[]; s.n=0; s.vars=[{}]; s.fns=[]; s.loop=0; s.depth=0
    def name(s,c="v"): s.n+=1; return f"{c}{s.n}"
    def emit(s,ind,k,p=None): s.k.append("    "*ind+k); s.p.append("    "*ind+(p if p is not None else k))
    def pick(s,t):
        c=[n for sc in s.vars for n,x in sc.items() if x==t]; return s.r.choice(c) if c else None
    # an expression of type t: (kurz, python)
    def ex(s,t,d=0):
        r=s.r; v=s.pick(t)
        if v and r.random()<(.35 if d<2 else .7): return v,v
        if d>=3 or r.random()<.2:
            if t=="int": x=r.randint(-20,40); return (f"({x})" if x<0 else str(x),)*2
            if t=="text": x=r.choice(["","a","ab","abc","b","é","x y","cab","zz","hello"]); return f'"{x}"',f'"{x}"'
            if t=="bool": x=r.random()<.5; return ("true","True") if x else ("false","False")
            if t=="[int]": x=[r.randint(-5,9) for _ in range(r.randint(1,5))]; return str(x),str(x)
            if t=="[text]": x=[r.choice(["a","b","ab","é","zz"]) for _ in range(r.randint(1,4))]; q="["+", ".join(f'"{y}"' for y in x)+"]"; return q,q
            if t=="{text: int}": x={r.choice(["a","b","ab","q"]):r.randint(0,9) for _ in range(r.randint(1,3))}; return "{"+", ".join(f'"{a}" = {b}' for a,b in x.items())+"}","{"+", ".join(f'"{a}": {b}' for a,b in x.items())+"}"
            if t=="float": x=r.choice([0.5,1.25,-2.75,3.0,10.1,0.1,7.0]); return (f"({x})",)*2
            if t=="[[int]]": x=[[r.randint(0,5) for _ in range(r.randint(1,3))] for _ in range(r.randint(1,3))]; return str(x),str(x)
            if t=="(int, text)": a,b=s.ex("int",3),s.ex("text",3); return f"({a[0]}, {b[0]})",f"({a[1]}, {b[1]})"
            if t=="{int: text}": x={r.randint(-3,5):r.choice(["a","bb","é"]) for _ in range(r.randint(1,3))}; return "{"+", ".join(f'{a} = "{b}"' if a>=0 else f'({a}) = "{b}"' for a,b in x.items())+"}","{"+", ".join(f'{a}: "{b}"' for a,b in x.items())+"}"
            if t=="S":
                a=s.ex("int",3)
                if r.random()<.3: return "Empty","Empty()"
                if r.random()<.5: return f"Dot({a[0]})",f"Dot({a[1]})"
                b=s.ex("P",3); return f"Pair({a[0]}, {b[0]})",f"Pair({a[1]}, {b[1]})"
            if t=="[S]": a=[s.ex("S",3) for _ in range(r.randint(1,3))]; return "["+", ".join(x[0] for x in a)+"]","["+", ".join(x[1] for x in a)+"]"
            if t=="N": a,b,c=s.ex("P",3),s.ex("[P]",3),s.ex("S",3); return f"N({a[0]}, {b[0]}, {c[0]})",f"N({a[1]}, {b[1]}, {c[1]})"
            if t=="P": a,b=s.ex("int",3),s.ex("text",3); return f"P({a[0]}, {b[0]})",f"P({a[1]}, {b[1]})"
            if t=="[P]": a=[s.ex("P",3) for _ in range(r.randint(1,3))]; return "["+", ".join(x[0] for x in a)+"]","["+", ".join(x[1] for x in a)+"]"
        e=lambda t: s.ex(t,d+1)
        if t=="float":
            o=r.randint(0,6); a=e("float")
            if o<3: b=e("float"); q=r.choice("+-*"); return f"near({a[0]} {q} {b[0]})",f"near({a[1]} {q} {b[1]})"
            if o==3: b=e("int"); return f"({b[0]} / 4)",f"({b[1]} / 4)"
            if o==4: b=e("int"); return f"({a[0]} + {b[0]})",f"({a[1]} + {b[1]})"
            if o==5: b=e("[int]"); v=s.name("x"); return f"near({b[0]}.sum({v} => {v} * 0.5))",f"near(float(sum({v} * 0.5 for {v} in {b[1]})))"
            b=e("float"); return f"max({a[0]}, {b[0]})",f"max({a[1]}, {b[1]})"
        if t=="[[int]]":
            o=r.randint(0,4); l=e(t); v=s.name("x")
            if o==0: return f"{l[0]}.sort()",f"sorted({l[1]})"
            if o==1: return f"{l[0]}.map({v} => {v}.sort())",f"[sorted({v}) for {v} in {l[1]}]"
            if o==2: n=r.randint(1,4); b=e("[int]"); return f"(0..<{n}).map({v} => {b[0]})",f"[{b[1]} for {v} in range({n})]"
            if o==3: b=e("int"); return f"{l[0]}.where({v} => {v}.length > 1 and {v}.sum() != {b[0]})",f"[{v} for {v} in {l[1]} if len({v}) > 1 and sum({v}) != {b[1]}]"
            return f"{l[0]}.reverse()",f"{l[1]}[::-1]"
        if t=="(int, text)": a,b=e("int"),e("text"); return f"({a[0]}, {b[0]})",f"({a[1]}, {b[1]})"
        if t=="{int: text}":
            m=e(t); l=e("[int]"); v=s.name("x"); b=e("text")
            return (f"{m[0]}.sort()",f"dict(sorted({m[1]}.items()))") if r.random()<.5 else (f"{m[0]}.map((k, {v}) => {v} + {b[0]}[..<2])",f"{{k: {v} + {b[1]}[:2] for k,{v} in {m[1]}.items()}}")
        if t=="S":
            l=e("[S]"); a=e("S"); return f"(if {l[0]}.length > 1: {a[0]} else: Empty)",f"({a[1]} if len({l[1]}) > 1 else Empty())"
        if t=="[S]":
            l,m=e(t),e(t); return (f"{l[0]}.reverse()",f"{l[1]}[::-1]") if r.random()<.5 else (f"({l[0]} + {m[0]})[..<20]",f"({l[1]} + {m[1]})[:20]")
        if t=="N": a,b,c=e("P"),e("[P]"),e("S"); return f"N({a[0]}, {b[0]}, {c[0]})",f"N({a[1]}, {b[1]}, {c[1]})"
        if t=="int" and r.random()<.3:
            o=r.randint(0,7)
            if o==0: a=e("S"); return f"size({a[0]})",f"size({a[1]})"
            if o==1: a=e("(int, text)"); return f"{a[0]}[0]",f"{a[1]}[0]"
            if o==2: a=e("[[int]]"); v=s.name("x"); return f"{a[0]}.sum({v} => {v}.length)",f"sum(len({v}) for {v} in {a[1]})"
            if o==3: a=e("N"); return f"{a[0]}.p.a",f"{a[1]}.p.a"
            if o==4: a=e("[S]"); v=s.name("x"); return f"{a[0]}.sum({v} => size({v}))",f"sum(size({v}) for {v} in {a[1]})"
            if o==5: a,b=e("int"),e("int"); return f"risky({a[0]}, {b[0]})",f"risky({a[1]}, {b[1]})"
            if o==6: a=e("float"); return f"floor({a[0]})",f"math.floor({a[1]})"
            a=e("{int: text}"); b=e("int"); return f"{a[0]}.get({b[0]}, \"none\").length",f"len({a[1]}.get({b[1]}, \"none\"))"
        if t=="text" and r.random()<.3:
            o=r.randint(0,4)
            if o==0: a=e("float"); n=r.randint(0,3); return f"fixed{n}({a[0]})",f"fixed{n}({a[1]})"
            if o==1: a=e("int"); n=r.randint(1,6); return f"wide({a[0]}, {n})",f"wide({a[1]}, {n})"
            if o==2: a=e("(int, text)"); return f"{a[0]}[1]",f"{a[1]}[1]"
            if o==3: a=e("text"); b=e("int"); return f"caught({a[0]}, {b[0]})",f"caught({a[1]}, {b[1]})"
            a=e("[P]"); return f"cut({a[0]}.map(.b).join(\"+\"))",f"cut(\"+\".join(x.b for x in {a[1]}))"
        if t=="bool" and r.random()<.35:
            t2=r.choice(["S","[S]","N","[[int]]","(int, text)","{int: text}","float","N","[S]"]); a,b=e(t2),e(t2); q=r.choice(["==","!="]); 
            if r.random()<.3 and t2!="float": b=a
            return f"({a[0]} {q} {b[0]})",f"({a[1]} {q} {b[1]})"
        if t=="int":
            o=r.randint(0,17); a=e("int")
            if o<4: b=e("int"); q=r.choice("+-"); return f"({a[0]} {q} {b[0]})",f"({a[1]} {q} {b[1]})"
            if o==4: b=e("int"); return f"({a[0]} % 1000 * ({b[0]} % 100))",f"({a[1]} % 1000 * ({b[1]} % 100))"
            if o==5: n=r.choice([2,3,7,8,10,-3]); return f"({a[0]} // ({n}))",f"({a[1]} // ({n}))"
            if o==6: n=r.choice([2,3,7,8,10,-3]); return f"({a[0]} % ({n}))",f"({a[1]} % ({n}))"
            if o==7: l=e("[int]"); return f"{l[0]}.sum()",f"sum({l[1]})"
            if o==8: l=e(r.choice(["[int]","[text]","text","[P]","{text: int}"])); return f"{l[0]}.length",f"len({l[1]})"
            if o==9: m,k=e("{text: int}"),e("text"); return f"{m[0]}.get({k[0]}, {a[0]})",f"{m[1]}.get({k[1]}, {a[1]})"
            if o==10: c,b=e("bool"),e("int"); return f"(if {c[0]}: {a[0]} else: {b[0]})",f"({a[1]} if {c[1]} else {b[1]})"
            if o==11: x=e("P"); return f"{x[0]}.a",f"{x[1]}.a"
            if o==12: b=e("int"); return f"min({a[0]}, {b[0]})",f"min({a[1]}, {b[1]})"
            if o==13: l=e("[int]"); v=s.name("x"); return f"{l[0]}.count({v} => {v} > {a[0]})",f"sum(1 for {v} in {l[1]} if {v} > {a[1]})"
            if o==14: l=e("[int]"); return f"{l[0]}.find({a[0]})",f"find({l[1]}, {a[1]})"
            if o==15: x,y=e("text"),e("text"); return f"{x[0]}.find({y[0]})",f"{x[1]}.find({y[1]})"
            if o==16: n=r.choice([1,3,255]); return f"({a[0]} & {n})",f"({a[1]} & {n})"
            if s.fns and s.loop==0: f=r.choice(s.fns); b,c=e("int"),e("text"); return f"{f}({b[0]}, {c[0]})",f"{f}({b[1]}, {c[1]})"
            return a
        if t=="text":
            o=r.randint(0,11); a=e("text")
            if o<2: b=e("text"); return f"cut({a[0]} + {b[0]})",f"cut({a[1]} + {b[1]})"
            if o==2: b=e("int"); return f'"{{{b[0]}}}|{{{a[0]}}}"'.replace('{"','{("').replace('"}','")}') if False else f'cut(text({b[0]}) + "|" + {a[0]})',f'cut(str({b[1]}) + "|" + {a[1]})'
            if o==3: i,j=r.randint(0,4),r.randint(0,5); return f"{a[0]}[{i}..<{i+j}]",f"{a[1]}[{i}:{i+j}]"
            if o==4: return f"{a[0]}.upper()",f"{a[1]}.upper()"
            if o==5: b=r.choice(["a","b","é"]); return f'{a[0]}.replace_all("{b}", "Z")',f'{a[1]}.replace("{b}", "Z")'
            if o==6: l=e("[text]"); return f'cut({l[0]}.join("-"))',f'cut("-".join({l[1]}))'
            if o==7: l=e("[int]"); return f'cut({l[0]}.join(","))',f'cut(",".join(map(str, {l[1]})))'
            if o==8: c,b=e("bool"),e("text"); return f"(if {c[0]}: {a[0]} else: {b[0]})",f"({a[1]} if {c[1]} else {b[1]})"
            if o==9: x=e("P"); return f"{x[0]}.b",f"{x[1]}.b"
            if o==10: return f"{a[0]}.reverse()",f"{a[1]}[::-1]"
            return f"{a[0]}.trim()",f"{a[1]}.strip()"
        if t=="bool":
            o=r.randint(0,9); q=r.choice(["==","!=","<","<=",">",">="])
            if o<3: a,b=e("int"),e("int"); return f"({a[0]} {q} {b[0]})",f"({a[1]} {q} {b[1]})"
            if o==3: a,b=e("text"),e("text"); return f"({a[0]} {q} {b[0]})",f"({a[1]} {q} {b[1]})"
            if o==4: w=r.choice(["and","or"]); a,b=e("bool"),e("bool"); return f"({a[0]} {w} {b[0]})",f"({a[1]} {w} {b[1]})"
            if o==5: a=e("bool"); return f"(not {a[0]})",f"(not {a[1]})"
            if o==6: t2=r.choice(["[int]","[text]","P","[P]","{text: int}"]); a,b=e(t2),e(t2); q=r.choice(["==","!="]); return f"({a[0]} {q} {b[0]})",f"({a[1]} {q} {b[1]})"
            if o==7: a,l=e("int"),e("[int]"); return f"({a[0]} in {l[0]})",f"({a[1]} in {l[1]})"
            if o==8: a,l=e("text"),e("{text: int}"); return f"({a[0]} in {l[0]})",f"({a[1]} in {l[1]})"
            l=e("[int]"); a=e("int"); v=s.name("x"); w=r.choice(["any","all"]); return f"{l[0]}.{w}({v} => {v} < {a[0]})",f"{w}({v} < {a[1]} for {v} in {l[1]})"
        if t=="[int]":
            o=r.randint(0,10); l=e("[int]"); v=s.name("x")
            if o<2: s.vars.append({v:"int"}); b=e("int"); s.vars.pop(); return f"{l[0]}.map({v} => {b[0]})",f"[{b[1]} for {v} in {l[1]}]"
            if o==2: s.vars.append({v:"int"}); b=e("bool"); s.vars.pop(); return f"{l[0]}.where({v} => {b[0]})",f"[{v} for {v} in {l[1]} if {b[1]}]"
            if o==3: return f"{l[0]}.sort()",f"sorted({l[1]})"
            if o==4: return f"{l[0]}.reverse()",f"{l[1]}[::-1]"
            if o==5: return f"{l[0]}.unique()",f"uniq({l[1]})"
            if o==6: i,j=r.randint(0,3),r.randint(0,4); return f"{l[0]}[{i}..<{i+j}]",f"{l[1]}[{i}:{i+j}]"
            if o==7: b=e("[int]"); return f"short({l[0]} + {b[0]})",f"short({l[1]} + {b[1]})"
            if o==8: m=e("{text: int}"); return f"{m[0]}.values()",f"list({m[1]}.values())"
            if o==9: p=e("[P]"); return f"{p[0]}.map(.a)",f"[x.a for x in {p[1]}]"
            n=r.randint(1,6); return f"(1..{n}).map({v} => {v} * {v})",f"[{v} * {v} for {v} in range(1, {n+1})]"
        if t=="[text]":
            o=r.randint(0,5); l=e("[text]")
            if o==0: return f"{l[0]}.sort()",f"sorted({l[1]})"
            if o==1: a=e("text"); return f'{a[0]}.split("a")',f'{a[1]}.split("a")'
            if o==2: a=e("text"); return f"{a[0]}.characters()",f"list({a[1]})"
            if o==3: m=e("{text: int}"); return f"{m[0]}.keys()",f"list({m[1]}.keys())"
            if o==4: return f"{l[0]}.unique()",f"uniq({l[1]})"
            p=e("[P]"); return f"{p[0]}.map(.b)",f"[x.b for x in {p[1]}]"
        if t=="{text: int}":
            o=r.randint(0,2); m=e(t)
            if o==0: l=e("[text]"); return f"{l[0]}.count()",f"count({l[1]})"
            if o==1: return f"{m[0]}.copy()",f"dict({m[1]})"
            return f"{m[0]}.sort()",f"dict(sorted({m[1]}.items()))"
        if t=="P": a,b=e("int"),e("text"); return f"P({a[0]}, {b[0]})",f"P({a[1]}, {b[1]})"
        if t=="[P]":
            o=r.randint(0,2); l=e("[P]"); b=e("int")
            if o==0: return f"{l[0]}.sort(.a)",f"sorted({l[1]}, key=lambda x: x.a)"
            if o==1: return f"{l[0]}.where(x => x.a > {b[0]})",f"[x for x in {l[1]} if x.a > {b[1]}]"
            return f"{l[0]}.sort(x => (-x.a, x.b))",f"sorted({l[1]}, key=lambda x: (-x.a, x.b))"
    TY=["int","int","text","text","bool","[int]","[text]","{text: int}","P","[P]","float","[[int]]","(int, text)","{int: text}","S","[S]","N"]
    def stmt(s,ind):
        r=s.r; own=s.vars[-1]
        if s.pick("int") and r.random()<.35:
            o=r.randint(0,9); free=lambda t: (lambda v: v if v and not v.startswith(("i","x")) else None)(s.pick(t))
            if o==0:
                v=free("[int]")
                if v: s.emit(ind,f"if {v}.length > 1: {v}.remove_last()",f"if len({v}) > 1: {v}.pop()")
            elif o==1:
                v=free("[int]"); k,p=s.ex("int",2)
                if v: s.emit(ind,f"if {v}.length < 60: {v}.insert(0, {k})",f"if len({v}) < 60: {v}.insert(0, {p})")
            elif o==2:
                v=free("{text: int}"); k,p=s.ex("text",2)
                if v: s.emit(ind,f"{v}.remove({k})",f"{v}.pop({p}, None)")
            elif o==3:
                v=free("{text: int}"); k,p=s.ex("text",2)
                if v: s.emit(ind,f"{v}[{k}] += 1",f"{v}[{p}] = {v}.get({p}, 0) + 1")
            elif o==4 and s.depth<3:
                l=s.ex("{text: int}"); a,b=s.name("i"),s.name("i"); s.loop+=1; s.emit(ind,f"for {a}, {b} in {l[0]}.copy():",f"for {a}, {b} in list(({l[1]}).items()):"); s.block(ind+1,{a:"text",b:"int"}); s.loop-=1
            elif o==5 and s.depth<3:
                l=s.ex("[text]"); a,b=s.name("i"),s.name("i"); s.loop+=1; s.emit(ind,f"for {a}, {b} in {l[0]}:",f"for {a}, {b} in enumerate({l[1]}):"); s.block(ind+1,{a:"int",b:"text"})
                c=s.ex("bool",1); w=r.choice(["break","continue"]); s.emit(ind+1,f"if {c[0]}: {w}",f"if {c[1]}: {w}"); s.stmt(ind+1) if False else None; s.loop-=1
            elif o==6 and s.depth<3:
                n=s.name("i"); own[n]="int"; s.emit(ind,f"{n} := {r.randint(1,6)}",None) if False else (s.k.append("    "*ind+f"{n} := 5"),s.p.append("    "*ind+f"{n} = 5"))
                c=s.ex("bool",1); s.loop+=1; s.emit(ind,f"while {n} > 0 and ({c[0]} or {n} > 2):",f"while {n} > 0 and ({c[1]} or {n} > 2):"); s.emit(ind+1,f"{n} -= 1"); s.block(ind+1); s.loop-=1
            elif o==7:
                a,b=free("int"),free("int")
                if a and b and a!=b: s.emit(ind,f"{a}, {b} = {b}, {a}")
            elif o==8:
                v=free("[[int]]"); k,p=s.ex("int",2)
                if v: s.emit(ind,f"if {v}.length > 0 and {v}[0].length > 0: {v}[0][0] = {k}",f"if len({v}) > 0 and len({v}[0]) > 0: {v}[0][0] = {p}")
            else:
                v=free("N"); k,p=s.ex("text",2)
                if v: s.emit(ind,f"{v}.p.b = {k}",f"{v}.p.b = {p}")
            return
        o=r.randint(0,15)
        if o<4 or not s.pick("int"):
            t=r.choice(s.TY) if o else "int"; k,p=s.ex(t); n=s.name(); s.emit(ind,f"{n} := {k}",f"{n} = {p}"); own[n]=t; return
        if o==4:
            t=r.choice(["int","text","bool","[int]","[text]"]); v=s.pick(t)
            if v and not v.startswith(("i","x")): k,p=s.ex(t); s.emit(ind,f"{v} = {k}",f"{v} = {p}")
            return
        if o==5:
            v=s.pick("int")
            if not v.startswith(("i","x")): k,p=s.ex("int"); s.emit(ind,f"{v} = ({v} + {k}) % 100000",f"{v} = ({v} + {p}) % 100000")
            return
        if o==6:
            v=s.pick("[int]")
            if v: k,p=s.ex("int",1); s.emit(ind,f"if {v}.length < 60: {v}.add({k})",f"if len({v}) < 60: {v}.append({p})")
            return
        if o==7:
            v=s.pick("{text: int}")
            if v: a=s.ex("text",1); k,p=s.ex("int",2); s.emit(ind,f"{v}[{a[0]}] = {k}",f"{v}[{a[1]}] = {p}")
            return
        if o==8:
            v=s.pick("text")
            if v and not v.startswith("i"): k,p=s.ex("text",1); s.emit(ind,f"{v} += {k}",f"{v} += {p}"); s.emit(ind,f"{v} = cut({v})")
            return
        if o==9:
            v=s.pick("P")
            if v: k,p=s.ex("int",1); s.emit(ind,f"{v}.a = {k}",f"{v}.a = {p}")
            return
        if o==10:
            v=s.pick("[int]")
            if v: k,p=s.ex("int",1); i=r.randint(0,3); s.emit(ind,f"if {v}.length > {i}: {v}[{i}] = {k}",f"if len({v}) > {i}: {v}[{i}] = {p}")
            return
        if o in (11,12) and s.depth<3:
            c=s.ex("bool"); s.emit(ind,f"if {c[0]}:",f"if {c[1]}:"); s.block(ind+1)
            if r.random()<.5: s.emit(ind,"else:"); s.block(ind+1)
            return
        if o in (13,14) and s.depth<3:
            i=s.name("i"); q=r.randint(0,3); s.loop+=1
            if q==0: n=r.randint(1,6); s.emit(ind,f"for {i} in 0..<{n}:",f"for {i} in range({n}):"); t="int"
            elif q==1: l=s.ex("[int]"); s.emit(ind,f"for {i} in {l[0]}:",f"for {i} in {l[1]}:"); t="int"
            elif q==2: l=s.ex("text"); s.emit(ind,f"for {i} in {l[0]}:",f"for {i} in {l[1]}:"); t="text"
            else: l=s.ex("[text]"); s.emit(ind,f"for {i} in {l[0]}:",f"for {i} in {l[1]}:"); t="text"
            s.block(ind+1,{i:t}); s.loop-=1; return
        t=r.choice(["int","text","bool","[int]"]); k,p=s.ex(t); s.emit(ind,f"show({'text(' if t!='text' else ''}{k}{')' if t!='text' else ''})",f"show({p})")
    def block(s,ind,new=None):
        s.depth+=1; s.vars.append(dict(new or {})); s.emit(ind,"tick()"); 
        for _ in range(s.r.randint(1,4)): s.stmt(ind)
        s.vars.pop(); s.depth-=1
    def many_models(s):
        """Many models, each with one of the models before it inside, which are compared and looked up"""
        r=s.r; made=[]
        for i in range(r.randint(20,110)):
            m=f"M{i}"; inner=[]; size=1
            for x in r.sample(made,min(len(made),r.randint(0,4))):
                if size+x[2]<40: inner.append(x); size+=x[2]
            fields=[(f"n{j}",r.choice(["int","text","bool"])) for j in range(r.randint(1,4))]
            s.k.append(f"model {m}("+", ".join(f"{n}: {t}" for n,t in fields)+''.join(f", inner{j}: {x[0]}" for j,x in enumerate(inner))+")")
            s.p.append(f"class {m}(Case): pass")
            def item(change,m=m,fields=fields,inner=inner):
                k,p=[],[]
                for j,(n,t) in enumerate(fields):
                    x=j+(change if j==0 or t=="int" else 0)
                    v={"int":(str(x),)*2,"text":(f'"t{x}"',)*2,"bool":(("true","True") if x%2 else ("false","False"))}[t]; k.append(v[0]); p.append(v[1])
                for x in inner: a=x[1](change); k.append(a[0]); p.append(a[1])
                return f"{m}({', '.join(k)})",f"{m}({', '.join(p)})"
            made.append((m,item,size))
        for m,item,size in r.sample(made,min(len(made),40)):
            a,b,c=item(0),item(1),item(r.randint(0,1))
            s.emit(0,f'show("{m} {{{a[0]} == {c[0]}}} {{[{b[0]}, {a[0]}].find({c[0]})}}")'.replace('\\"','"'),f'show("{m} "+str({a[1]}=={c[1]}).lower()+" "+str([{b[1]},{a[1]}].index({c[1]})))')
    def program(s):
        K="""model P(a: int, b: text)
model S:
    Empty
    Dot(r: int)
    Pair(x: int, q: P)
model N(p: P, many: [P], s: S)
size(s: S): int =
    match s:
        Empty: 0
        Dot(r): r
        Pair(x, q): (x + q.a) % 1000
near(x: float): float = if x > 1000000.0 or x < -1000000.0: 1.5 else: floor(x * 8) / 8
risky(a: int, b: int): int =
    try:
        if a % 3 == 0: fail("three")
        return a - b
    catch why: return why.length + b
caught(a: text, n: int): text =
    try:
        part := a[..<3]
        if n > 5: fail("{part}!")
        part
    catch why: cut("no {why} {n}")
fixed0(x: float) = "{x:.0f}"
fixed1(x: float) = "{x:.1f}"
fixed2(x: float) = "{x:8.2f}"
fixed3(x: float) = "{x:<9.3f}|"
wide(n: int, w: int) = "[{n:>{w}}{n:<4}]"
cut(t: text) = if t.length > 40: t[..<40] else: t
short(l: [int]) = if l.length > 40: l[..<40] else: l
ticks := 0
tick() =
    ticks++
    if ticks > 3000: exit("stopped")
show(t: text) = print(t)
"""; P='''import sys,math
class P:
    def __init__(s,a,b): s.a=a; s.b=b
    def __eq__(s,o): return s.a==o.a and s.b==o.b
class Case:
    def __init__(s,*v): s.v=v
    def __eq__(s,o): return type(s)==type(o) and s.v==o.v
class Empty(Case): pass
class Dot(Case): pass
class Pair(Case): pass
class N:
    def __init__(s,p,many,z): s.p=p; s.many=many; s.s=z
    def __eq__(s,o): return s.p==o.p and s.many==o.many and s.s==o.s
def size(s): return 0 if type(s)==Empty else s.v[0] if type(s)==Dot else (s.v[0]+s.v[1].a)%1000
def near(x): return 1.5 if x>1000000.0 or x<-1000000.0 else math.floor(x*8)/8
def risky(a,b): return 5+b if a%3==0 else a-b
def caught(a,n): return cut(f"no {a[:3]}! {n}") if n>5 else a[:3]
def fixed0(x): return f"{x:.0f}"
def fixed1(x): return f"{x:.1f}"
def fixed2(x): return f"{x:8.2f}"
def fixed3(x): return f"{x:<9.3f}|"
def wide(n,w): return f"[{n:>{w}}{n:<4}]"
def cut(t): return t[:40]
def short(l): return l[:40]
ticks=0
def tick():
    global ticks
    ticks+=1
    if ticks>3000: print("stopped"); sys.exit()
def find(l,x): return l.index(x) if x in l else -1
def uniq(l): return list(dict.fromkeys(l))
def count(l):
    m={}
    for x in l: m[x]=m.get(x,0)+1
    return m
def show(x): print({True:"true",False:"false"}[x] if isinstance(x,bool) else x)
'''
        for _ in range(s.r.randint(1,3)):
            f=s.name("f"); save=s.vars; s.vars=[{"n":"int","t":"text"}]; s.loop=1
            s.emit(0,f"{f}(n: int, t: text): int =",f"def {f}(n, t):"); s.emit(1,"tick()")
            for _ in range(s.r.randint(1,4)): s.stmt(1)
            k,p=s.ex("int"); s.emit(1,k,f"return {p}"); s.vars=save; s.loop=0; s.fns.append(f)
        for _ in range(s.r.randint(8,18)): s.stmt(0)
        for sc in s.vars:
            for n,t in sc.items():
                if t in("int","text","bool","[int]"): s.emit(0,f"show({n if t=='text' else 'text('+n+')'})",f"show({n})")
                if t=="[text]": s.emit(0,f'show({n}.join("/"))',f'show("/".join({n}))')
                if t=="float": s.emit(0,f"show(fixed3({n}))")
                if t=="S": s.emit(0,f"show(text(size({n})))",f"show(size({n}))")
                if t=="N": s.emit(0,f"show({n}.p.b + text({n}.many.length))",f"show({n}.p.b + str(len({n}.many)))")
                if t=="[[int]]": s.emit(0,f"show(text({n}))",f"show({n})")
                if t=="P": s.emit(0,f'show("{{{n}.a}} {{{n}.b}}")',f'show(f"{{{n}.a}} {{{n}.b}}")')
                if t=="{text: int}": s.emit(0,f'show({n}.map((k, v) => "{{k}}:{{v}}").values().join("/"))',f'show("/".join(f"{{k}}:{{v}}" for k,v in {n}.items()))')
        if s.r.random()<.15: s.many_models()
        return K+"\n".join(s.k)+"\n",P+"\n".join(s.p)+"\n"
def shown(command):
    try: done = subprocess.run(command, capture_output=True, stdin=subprocess.DEVNULL, timeout=120)
    except subprocess.TimeoutExpired: return "too slow"
    lines = (done.stdout + done.stderr).decode("utf-8", "replace").replace("\r", "").split("\n")
    return "\n".join(line for line in lines if not line.startswith("note: "))

def compare(number):
    """What is wrong with a program, or an empty text"""
    path = os.path.join("cache", "random", str(number))
    for end, program in zip((".kurz", ".py"), G(number).program()):
        with open(path + end, "w", encoding="utf-8", newline="\n") as file: file.write(program)
    right, kurz = shown([sys.executable, "-X", "utf8", path + ".py"]), shown([COMPILER, "run", path + ".kurz"])
    if right == kurz:
        os.remove(path + ".kurz"); os.remove(path + ".py")
        return ""
    pairs = list(zip(right.split("\n") + ["(the end)"], kurz.split("\n") + ["(the end)"]))
    line, (a, b) = next((i, pair) for i, pair in enumerate(pairs, 1) if pair[0] != pair[1])
    return f"{path}.kurz, line {line} of the output\n  Python: {a[:200]}\n  Kurz:   {b[:200]}"

if __name__ == "__main__":
    os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
    os.makedirs("cache/random", exist_ok=True)
    count = int(sys.argv[1]) if len(sys.argv) > 1 else 100
    first = int(sys.argv[2]) if len(sys.argv) > 2 else int(time.time()) % 100000000
    COMPILER = os.path.abspath(sys.argv[3] if len(sys.argv) > 3 else "kurz.exe" if os.name == "nt" else "kurz")
    with ThreadPoolExecutor(3) as pool: wrong = [x for x in pool.map(compare, range(first, first + count)) if x]
    for x in wrong: print(x)
    print(f"{count - len(wrong)} of {count} programs from {first} on show the same as Python")
    sys.exit(1 if wrong else 0)

"""Count diagonal flags and lift maps. Row reduce commutators over the binary field."""
import json
import sys
from functools import lru_cache
from itertools import combinations
from fractions import Fraction as Q
from pathlib import Path

@lru_cache(None)
def sub(n,r):
    if r == 0 or r == n:
        return 1
    if r > n-r:
        return sub(n,n-r)
    return sub(n-1,r-1)+(sub(n-1,r) << r)

@lru_cache(None)
def ranks(r,s,t):
    # X=<e_0,...,e_{r-1}>, S=<e_0,...,e_{s-1}>.
    # f sends the final t basis vectors of S to fresh coordinate vectors.
    basis = [((i,), (i,)) for i in range(r)]
    for i in range(s):
        y = () if i < s-t else (r+i-s+t,)
        basis.append(((i,)+y,y))
    full, sym = {}, {}
    def add(pool,v):
        while v:
            p = v.bit_length()
            if p not in pool:
                pool[p] = v
                return
            v ^= pool[p]
    a = r+t
    for ((x,y),(z,w)) in combinations(basis,2):
        direct = reverse = folded = 0
        for left,right in ((x,w),(z,y)):
            for i in left:
                for j in right:
                    direct ^= 1 << (i*a+j)
                    reverse ^= 1 << (j*a+i)
                    folded ^= 1 << (min(i,j)*a+max(i,j))
        add(full,direct)
        add(full,reverse)
        add(sym,folded)
    return len(full),len(sym)

def evaluate(n,m,h,d):
    table = []
    total = Q()
    for s in range(d//2+1):
        r = d-s
        flags = sub(n,r)*sub(r,s)
        for t in range(min(s,n-r)+1):
            multiplicity = flags*sub(s,s-t)
            for i in range(t):
                multiplicity *= (1 << (n-r))-(1 << i)
            c,u = ranks(r,s,t)
            e = m*c+h*u
            total += Q(multiplicity,1 << e)
            table.append([s-t,t,multiplicity,c,u,e])
    return total,sorted(table)

def need(test):
    if not test:
        raise RuntimeError("inconsistent arithmetic")

def derive():
    # Enumerate by group order, using the actual axis-free
    # graph stratum with maximal nilpotent rank as a lower bound.
    hits = []
    for order in range(1,75):
        for n in range(1,(order-1)//2):
            w = order-1-2*n
            for d in range(1,n+1):
                if n+w <= 2*(w+d-1):
                    continue
                t = d//2
                count = sub(n,d)*sub(d,t)*sub(d-t,t)
                for i in range(t):
                    count *= (1 << t)-(1 << i)
                for m in range(1,w//2+1):
                    h = w-2*m
                    c,u = ranks(d-t,t,t)
                    if count >= 1 << (m*c+h*u):
                        continue
                    val,rows = evaluate(n,m,h,d)
                    if val < 1:
                        hits.append([n,m,h,d])
    need(len(hits)==1)
    n,m,h,d = hits[0]
    q,rows = evaluate(n,m,h,d)
    need(Q(71,1024)<q<Q(9,128))
    w = 2*m+h
    output = dict(parameters=hits,order=2*n+w+1,rank=n+w,budget=w+d-1,
                  strata=rows,moment=[q.numerator,q.denominator])
    bad = []
    for m in (1,2):
        for h in range(6-2*m):
            w = 2*m+h
            for d in range(1,7-w):
                val,_ = evaluate(d,m,h,d)
                need(val>=1)
                bad.append([w+d-1,w,m,[val.numerator,val.denominator]])
    output['impossible'] = sorted(bad)
    records, exclusions = [], []
    for K in range(6,82):
        # Optimize the unrounded parabola, preferring the larger even width.
        score,w = max((4*i+(i+2)*(K-i)+2,i) for i in range(2,K+1,2))
        R = score//4
        if K in (7,13,15,21):
            for d in range(1,K):
                z = K+1-d
                for h in range(z%2,z-1,2):
                    m = (z-h)//2
                    v,_ = evaluate(R-z,m,h,d)
                    need(v>=1)
                    exclusions.append([K,z,m,int(v*65536)])
            R -= 1
        h = 2 if K>21 and score%4==0 else 0
        m = (w-h)//2
        if K in (7,9):
            m,h = (K-5)//2,1
            w = 2*m+h
        n,d = R-w,K-w+1
        need(n>=d and R>=K+1)
        val,table = evaluate(n,m,h,d)
        need(0<val<1)
        records.append([K,n,m,h,d,R,len(table),int(val*(1<<32))])
    output['staircase'] = records
    output['exclusions'] = sorted(exclusions)
    need(41*41 < (1<<12) and Q(42,41)**4 < 2)
    tail = []
    for K in range(82,90):
        w = min(range(2,K+1,2),key=lambda i:(abs(2*i-K-2),-i))
        d = K+1-w
        x = Q(w*(K-w),4)+Q(d,2)
        tail.append([K,w//2,d,1 if x.denominator==2 else 0])
        if x.denominator==1:
            for s in range(d//2+1):
                for t in range(s+1):
                    c,u = ranks(d-s,s,t)
                    need(4*u-2*c+(d-2*s)**2==d)
    output['tail'] = tail
    return output

def check(data,expected):
    def same(x,y):
        if type(x) is not type(y):
            return False
        if type(y) is list:
            return len(x)==len(y) and all(same(a,b) for a,b in zip(x,y))
        if type(y) is dict:
            return x.keys()==y.keys() and all(same(x[k],y[k]) for k in y)
        return x==y
    if not same(data,expected):
        raise ValueError("wrong data")

if __name__ == '__main__':
    answer = derive()
    try:
        check(json.loads(Path(sys.argv[1] if len(sys.argv)>1 else 'CERTIFICATE.json').read_text()),answer)
    except ValueError:
        sys.exit("REJECT")
    print("PASS diagonal flags, lift maps and binary commutator elimination")

"""Count projection flags and square-zero maps on the quotient."""
import json, sys
from functools import cache
from math import prod, comb
from pathlib import Path
from fractions import Fraction

@cache
def gauss(n, r):
    a = prod((1 << n) - (1 << i) for i in range(r))
    b = prod((1 << r) - (1 << i) for i in range(r))
    q, rem = divmod(a, b)
    if rem:
        raise ArithmeticError("nonintegral flag count")
    return q

def strata(n, m, h, d):
    for j in range(d//2 + 1):
        a, l = d-j, d-2*j
        flags = gauss(n, a)*gauss(a, j)
        for b in range(l//2 + 1):
            count = flags*gauss(l, b)*gauss(l-b, b)*prod((1 << b)-(1 << i) for i in range(b))
            c = comb(d, 2)-2*comb(j, 2)
            u = j*a-comb(j, 2)+b*(l-b)
            yield [j, b, count, c, u, m*c+h*u]

def moment(rows):
    e = max(v[-1] for v in rows)
    z = sum(v[2] << (e-v[-1]) for v in rows)
    f = Fraction(z, 1 << e)
    return [f.numerator, f.denominator]

def require(test):
    if not test:
        raise ArithmeticError("proof obligation failed")

def derive():
    rows = list(strata(30,6,1,9))
    value = moment(rows)
    p,q = map(int,value)
    require(71*q < 1024*p < 72*q)
    # All candidates at or below the stated order, using diagonal and full-rank graph terms.
    possible = []
    for K in range(1,24):
        for w in range(2,K+1):
            d = K+1-w
            for m in range(1,w//2+1):
                h = w-2*m
                for n in range(2*K+1-w,(73-w)//2+1):
                    if 2*n >= m*(d-1)+2*d:
                        continue
                    if 4*d*n >= w*d*(d-1)+2*d*d+h*(d-d%2):
                        continue
                    x,y = moment(list(strata(n,m,h,d)))
                    if x < y:
                        possible.append([n,m,h,d])
    require(possible == [[30,6,1,9]])
    small = []
    for K in range(1,6):
        for w in range(2,K+1):
            d = K+1-w
            require(w*(d-1)+2*d+4*w+2 <= 4*(K+2))
            for m in range(1,w//2+1):
                h = w-2*m
                v = moment(list(strata(d,m,h,d)))
                require(int(v[0]) >= int(v[1]))
                small.append([K,w,m,v])
    finite, misses = [], []
    for K in range(6,82):
        M = (K+4)//4
        D = K+1-2*M
        cap = 2*M+(M*(D-1)+D)//2
        # Combine both necessary bounds at every allowed width.
        top = max(min((w*d*(d-1)+2*d*d+4*w*d+h*(d-d%2)-1)//(4*d),
                      w+d+(m*(d-1)-1)//2)
                  for w in range(2,K+1) for m in range(1,w//2+1)
                  for h,d in [(w-2*m,K+1-w)])
        require(top <= cap)
        R = cap
        if K in (7,13,15,21):
            for w in range(2,K+1):
                for m in range(1,w//2+1):
                    x,y = moment(list(strata(cap-w,m,w-2*m,K+1-w)))
                    require(x>=y)
                    misses.append([K,w,m,(x<<16)//y])
            R -= 1
        h = 2 if K>=23 and K%8 in (5,7) else 0
        n,m,h,d = {7:(5,1,1,5),9:(7,2,1,5)}.get(K,(R-2*M,M-h//2,h,D))
        require(n >= d and n+2*m+h == R and d+2*m+h == K+1)
        terms = list(strata(n,m,h,d))
        p,q = map(int,moment(terms))
        require(0 < p < q)
        finite.append([K,n,m,h,d,R,len(terms),(p << 32)//q])
    require(256*41**2 < 2**20 and 42**4 < 2*41**4)
    tail = []
    for K in range(82,90):
        m = (K+4)//4
        d = K+1-2*m
        require(d >= 40 and m >= 2)
        loss = (m*(d-1)+d)%2
        require((loss==0) == (K%8 in (5,7)))
        tail.append([K,m,d,loss])
        for j in range(d//2+1):
            for b in range((d-2*j)//2+1):
                c = comb(d,2)-2*comb(j,2)
                u = j*(d-j)-comb(j,2)+b*(d-2*j-b)
                require(2*(2*u-c)==d-(d-2*j-2*b)**2)
    return dict(parameters=possible, order=2*30+13+1, budget=13+9-1, rank=30+13,
                strata=rows, moment=value, impossible=small, staircase=finite, tail=tail, exclusions=misses)

def check(data, expected):
    if json.dumps(data,sort_keys=True) != json.dumps(expected,sort_keys=True):
        raise ValueError("certificate mismatch")

if __name__ == "__main__":
    try:
        check(json.loads(Path(sys.argv[1] if len(sys.argv)>1 else 'CERTIFICATE.json').read_bytes()),derive())
    except ValueError:
        sys.exit("REJECT")
    print("PASS projection flags, quotient involutions and exact dyadic sums")

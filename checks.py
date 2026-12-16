"""Exact finite arithmetic for the counterexample and a rational test of the barrier.
Use Python 3.10+ with no external packages. The analytic arguments are in paper.tex.
"""
from fractions import Fraction as R
from itertools import combinations_with_replacement

def atan_bounds(n):
    # Alternating series for arctan(1/n), through powers 25 and 27.
    upper = sum(R((-1)**i, (2*i+1)*n**(2*i+1)) for i in range(13))
    return upper - R(1, 27*n**27), upper

def angles():
    # The real and imaginary parts of (5+i)^4 (239-i) are equal and positive.
    # Together with 0 < 4 arctan(1/5) - arctan(1/239) < pi/2 this gives Machin's formula.
    a,b=1,0
    for _ in range(4):
        a,b=5*a-b, a+5*b
    assert 239*a+b == 239*b-a > 0
    lo5,hi5=atan_bounds(5)
    lo239,hi239=atan_bounds(239)
    pi_up=R('3.1416')
    assert 3 < 16*lo5-4*hi239 < 16*hi5-4*lo239 < pi_up
    r2,r2up=R('1.4142'),R('1.41422')
    r3,r6=R('1.73205'),R('2.44948')
    assert r2**2 < 2 < r2up**2 and r3**2 < 3 and r6**2 < 6
    sine=[(r6-r2up)/4,R(1,2),r2/2,r3/2,(r6+r2)/4]
    weights=[R(v,10000) for v in (1316,3535,5945,8058,9492)]
    assert all(s**3 > w**2 > 0 for s,w in zip(sine,weights))
    table=[R(0),*weights,R(1),*reversed(weights)]
    total=sum(table)
    ordered=sum(table[(i-j)%12] for i in range(12) for j in range(12))
    assert ordered == 12*total and total > R('6.669')
    lower=r2*total/(3*pi_up)
    assert lower > R('1.0006')
    print('Angular sum lower endpoint',total)
    print('Three-mode asymptotic lower endpoint',lower)
    # Check that the vacuum and all twelve packets have distinct unordered midpoints.
    centers=[0]+[3**j for j in range(12)]
    sums=sorted(i+j for i,j in combinations_with_replacement(centers,2))
    assert len(sums)==len(set(sums))==91
    assert min(y-x for x,y in zip(sums,sums[1:]))==1
    print('Distinct unordered midpoints including vacuum',len(sums))
    # First moments and gradient bounds in Proposition 3.2. Use sqrt(6) < 5/2.
    assert R(3,2)*(100**2 + R(1,100**2) + 2) < 123**2
    assert 6 < R(5,2)**2
    assert 64*(123 + R(5,4)) < 8000
    assert 64*(5 + 4*123) < 32000
    loss=(80000+32000*pi_up)/10**10
    finite=R('1.0006')*R(9999,10001)**2-loss
    assert finite > R('1.00017')
    print('Three-mode finite lower endpoint',finite)
    print('Certified finite ratio > 1.00017')

def barrier_test():
    # Recheck the exact differentiated formulas on rational triangles.
    # This is a test. The all-input inequalities are in Phase/Barrier.lean.
    count=0
    for i in range(1,129):
        a=R(i,32)
        chi=max(R(),1-2*a)
        curvature=-18*chi**2+24*a*chi
        for j in range(max(1,abs(i-32)),i+33):
            if i==j:
                continue
            b=R(j,32)
            t=(b*b-1-a*a)/(2*a)
            assert -1<=t<=1
            shell=1-abs(a-b)
            u=shell-a*(1-t)*chi**3/100 + a/(1+a)*t*t/4000
            assert 0 <= u <= 3*min(a,1)
            angular=(1-a)*t**2/(1+a)**3+(2-4*t*t)/(1+a)
            delta=shell/b+(chi**3+a*(1-t)*curvature)/100-angular/4000
            assert delta >= 1/(4000*(1+a)) >= (a*a+3*a+4)/(16000*(1+a)**3)
            count+=1
    print('Rational barrier triangles tested',count)

if __name__=='__main__':
    angles()
    barrier_test()

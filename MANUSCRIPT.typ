#let title = "Counting invariant subspaces in finite 2-groups"
#set document(title:title, author:"Ronak Patel")
#let ink = rgb("15273b")
#let accent = rgb("006963")
#set page(paper:"us-letter",margin:(x:0.94in,top:0.92in,bottom:0.92in),
  header:context {
    set text(size:8.5pt,fill:accent)
    [*AVON LABS* #h(1fr) FINITE GROUP THEORY]
    v(4pt)
    line(length:100%,stroke:0.5pt+accent)
  },
  footer:context {
    set text(size:9pt,fill:ink)
    [Ronak Patel #h(1fr) #counter(page).display("1") ]
  })
#set text(font:"Libertinus Serif",size:11.5pt,fill:ink,lang:"en")
#set par(justify:true,leading:0.62em,spacing:0.82em)
#set heading(numbering:"1.")
#show heading.where(level:1):set text(size:16pt,fill:accent)
#show math.equation.where(block:true):set block(above:0.75em,below:0.75em)
#let tag(s) = text(weight:"bold",fill:accent,s)
#let boxnote(body) = block(fill:rgb("eff6f5"),inset:11pt,width:100%,body)
#align(center)[
  #text(size:21pt,weight:"bold")[Counting invariant subspaces in finite 2-groups]   #v(3pt)
  #text(size:13pt)[Ronak Patel] #h(5pt) Avon Labs
]
#boxnote[
  #tag("Abstract.") We prove the existence of a group of order $2^74$ in which every abelian normal subgroup has order at most $2^21$, yet some elementary abelian subgroup has rank 43. We count whole invariant subspaces in a variant of Muliarchyk’s construction. The resulting first moment has an exact optimum for every feasible normal-subgroup budget $K$. The guaranteed elementary rank grows as $K^2/16+(3K)/4+O(1)$. The order $2^74$ is minimal for this particular test. The proof gives no global minimality statement and does not select a coefficient array.
]
= Two questions about normality
Pyber asked whether, in a finite $p$-group, a bound of $K$ generators on abelian normal subgroups forces a bound of $2K$ on all abelian subgroups, and whether the same implication holds for logarithms of orders to base $p$ #link(<refs>)[[1, 2]]. Muliarchyk answered both questions negatively #link(<refs>)[[3]]. The point here is how much one loses by passing from an invariant space to its fixed vectors.

#tag("Theorem 1.") There is a finite group $G$ with
$ abs(G)=2^74, quad abs(B) <= 2^21 " for every abelian " B ◁ G,
  quad E <= G, quad E ≅ (ZZ ∕ 2 ZZ)^43. $
Consequently the same group violates both implications at $K=21$. Indeed, adjoining one generator at a time outside the current subgroup at least doubles its order. The rank of $E$ is 43, and $43>2 dot 21$.

#tag("Theorem 2.") Use the test of Sections 2–3, with reported budget $K$, elementary rank $R$ and order exponent $P$. No parameters pass for $K<=5$. For each $K>=6$ let $eta=1$ for $K in {7,13,15,21}$ and $eta=0$ otherwise. Put
$ M=floor((K+4)/4), quad R_"max" = 2M+floor(((M+1)(K-2M)+1)/2)-eta. $
The largest $R$ passing the test is exactly $R_"max"$. Among passing tuples with $R>2K$, the minimum $P$ is 74, attained only by $(n,m,h,d)=(30,6,1,9)$.

#tag("Comparison.") Muliarchyk’s Proposition 6.1 gives $(P,K,R)=(145,42,85)$. Patel’s Theorem 3.1 gives $(141,40,81)$, and the family in the proof of his Theorem 3.3 gives $R=K^2/32+K/2-1$ for $K=32C+16$ #link(<refs>)[[4]]. Here the leading coefficient doubles and the bound applies to all sufficiently large integers. All optimality assertions concern a sufficient inequality for this random construction. Priority is provisional.
#pagebreak()
= The group and its abelian normal subgroups
Work over $FF_2$. Fix integers $m>=1$, $h>=0$, $1<=d<=n$, and write
$ w=2m+h, quad K=w+d-1, quad R=n+w, quad P=2n+w+1. $
Let $U=FF_2^n$ and $W=FF_2^w$. Choose independently and uniformly $m$ arbitrary bilinear forms $A_i$ and $h$ symmetric bilinear forms $H_i$ on $U$. Symmetric forms may have nonzero diagonal. Let $F(x,y)$ collect the pairs $(A_i (x,y), A_i (y,x))$ followed by the single entries $H_i (x,y)$. Exchanging the entries in every pair defines $J$ on $W$, so $J F(x,y)=F(y,x)$.

#tag("Construction.") On $T=U times U times W$ put
$ (x,y,z)(u,v,c)=(x+u,y+v,z+c+F(x,v)), $
$ sigma(x,y,z)=(y,x,J z+F(y,x)). $
Bilinearity gives associativity since $F(x,v)+F(x+u,b)=F(u,b)+F(x,v+b)$ for the second coordinate $b$ of a third factor. The zero tuple is the identity and inversion adds $F(x,y)$ to $z$. In applying $sigma$ to a product the term $J F(x,v)$ cancels $F(v,x)$, leaving the central coordinate
$ J z+J c+F(y,x)+F(v,u)+F(y,u). $
This proves multiplicativity. Applying $sigma$ twice cancels both corrections and the swap on $U^2$ is nontrivial. Set $G=T ⋊ ⟨ sigma ⟩$. Then $abs(G)=2^P$, and $E=U times {0} times W$ is elementary abelian of rank $R$. This uses the swap of [3, §4], allowing arbitrary paired forms and extra symmetric coordinates.

#tag("Reduction.") Identify $W$ with the last factor. It is central in $T$ and normal in $G$. The commutator on the quotient $U^2$ is
$ C((x,y),(u,v))=F(x,v)+F(u,y). $
Call a space admissible if it is stable under the swap $S$ and $C$ vanishes on all its pairs. If no admissible $d$‑space exists, every abelian normal subgroup $B$ lies in $T$. Indeed, an element of $B$ outside $T$ acts by $S$ on $T∕W$. Its commutators with $T$ lie in $B inter T$ and project onto the full diagonal, the image of $S-I$. That diagonal would be admissible and contain a $d$‑space fixed pointwise.

Now $B W∕W$ is admissible. Every invariant space of dimension at least $d$ contains an invariant $d$‑space. To see this, take a basis of the kernel of $S-I$ on the space and extend it arbitrarily. Since $(S-I)^2=0$, every initial segment spans an invariant space. Thus $abs(B)<=2^(w+d-1)$. Conversely, the full preimage in $T$ of an admissible $d$‑space is abelian, normal in $G$, and has order $2^(w+d)$. This makes the obstruction exact for a fixed array.
#pagebreak()
= An exact first moment
Write $g(a,b)$ for the number of binary $b$-spaces in dimension $a$, and $L(b)$ for the order of the general linear group in dimension $b$. Counting ordered bases gives
$ g(a,b)=product_(i=0)^(b-1) (2^a-2^i)/(2^b-2^i), quad L(b)=product_(i=0)^(b-1)(2^b-2^i). $
Empty products are one. Let $Z$ count admissible $d$‑spaces. For $0<=j<=floor(d/2)$ put $a=d-j$, $ell=d-2j$, and take $0<=b<=floor(ell/2)$. Define
$ N_(j b) &= g(n,a) g(a,j) g(ell,b) g(ell-b,b) L(b),   c_j &= binom(d,2)-2 binom(j,2), quad
  u_(j b)=j a-binom(j,2)+b(ell-b). $
#boxnote[
  #tag("Lemma 3.") The test is the strict inequality
  $ mu := bb(E) Z = sum_(j,b) N_(j b) 2^(-m c_j-h u_(j b)) < 1. $
  If it holds, some array has $Z=0$, since $Z$ is a nonnegative integer.
]
#tag("Counting spaces.") Both coordinate projections of a swap-invariant space have the same image $V$. Its intersections with the axes give the same subspace $D subset.eq V$ of dimension $j$. Modulo $D times D$ the space is the graph of an isomorphism $Q$ of $V∕D$, since both projections are now bijective. Swap invariance says $Q^2=I$. Thus $dim V=a$, and $Q=I+B$ where $B^2=0$ on the $ell$-dimensional quotient. Conversely these choices give exactly one space by taking the full preimage in $V^2$. For $op("rank") B=b$, choose its image, its kernel containing that image, and the induced isomorphism from the quotient by its kernel onto the image. These are precisely the last three factors in $N_(j b)$, using $g(s,t)=g(s,s-t)$.

#tag("Counting equations.") Choose a complement of $D$ in $V$. A paired form must vanish on $D times V$ and $V times D$ by the axis commutators. This costs $2j a-j^2$ independent entries. On the complement the remaining matrix $A$ must have $A Q$ symmetric. The transpose condition follows by swapping the two graph vectors’ coordinates, since the graph is invariant. Right multiplication by $Q$ is invertible, giving $binom(ell,2)$ further equations and total $c_j$.

A symmetric form loses $j a-binom(j,2)$ entries at the axes. Its remaining symmetric matrix $H$ must have $H B$ symmetric. Choose a basis in blocks of sizes $b,ell-2b,b$ in which $B$ maps the last block identically to the first and kills the others. Only the last block of columns of $H B$ can be nonzero. Symmetry kills the first diagonal block of $H$, kills its middle-by-first block and requires its last-by-first block symmetric. The cost is $binom(b+1,2)+b(ell-2b)+binom(b,2)=b(ell-b)$. All restrictions are uniform by basis extension. Independence across forms proves the formula.
#pagebreak()
= The obstruction to a better bound
For $d=1$ a fixed diagonal line is always admissible. Suppose $n>d>=2$. Retain just $j=0$ and $b=floor(d/2)$ in the sum. The first factor satisfies
$ g(n,d) >= 2^(d(n-d)) (2-2^(-d)), $
since the normalized product of factors $(1-2^(i-n))∕(1-2^(i-d))$ increases with $n$ and at $n=d+1$ telescopes to the indicated multiplier. The other factors, divided by $2^(2b(d-b))$, have product
$ (product_(i=d-2b+1)^d (1-2^(-i))) / (product_(i=1)^b (1-2^(-i))). $
For even $d$ this is at least $3/4$. At $b=1$ it equals $3/4$, and for larger $b$ the tail product from $b+1$ through $2b$ is at least $1-2^(-b)$ by the product bound $product (1-x_i)>=1-sum x_i$ for $0<=x_i<=1$. For odd $d$, the ratio is twice the product from $b+1$ through $2b+1$. This is at least one, by the same bound. Thus in either parity
$ N_(0 b) > 2^(d(n-d)+d^2/2), $
because $2-2^(-d)>=7/4$ and in the odd case $7/4>sqrt(2)$ offsets the half-unit loss. Comparing with the exponent of the probability in Lemma 3 gives the necessary condition, with $epsilon=d mod 2$,
$ R < f(w) + h (d-epsilon)/(4d), quad
  f(w)=w+(w(d-1))/4+d/2=(K+2)^2/16+(K+1)/2-(2w-K-2)^2/16. $
#tag("Two bounds.") At $j=b=0$ the diagonal term alone requires $n<m(d-1)/2+d$, since $g(n,d)>2^(d(n-d))$. Equivalently $R<f(w)+d/2-h(d-1)/4$. Thus for $h>=2$ the gain over $f(w)$ is strictly less than $1/2$. For $h=0,1$ the first bound gives a gain strictly below $h/4$.

For $K>=6$ the nearest even width to the vertex is $2M$, choosing the larger in a tie. No odd width beats $f(2M)$ by more than $1/4$. If $w$ is odd and $h>=3$, the diagonal bound gives gain below $(3-d)/4<=1/4$. Hence always $R<f(2M)+1/2$. As $f(2M)=2M+((M+1)(K-2M)+1)/2$ is integral or half-integral, $R<=floor(f(2M))$. This includes $n=d$ because $R=K+1$ then and $(K+2)^2/16+(K+1)/2-1/4>K+1$ for $K>=6$.

#tag("Minimum order.") A violation $R>=2K+1$ requires $n>d$. For $K<=19$ the vertex plus $1/2$ falls short since $K^2-20K+4<0$ for $1<=K<=19$. At $K=20$ the cap is 40. If $P=2R-w+1<=74$ then $K>=w>=4K-71$, so $K<=23$. For $K=21,22,23$ the least $w$ is respectively 13, 17, 21, all beyond the vertex. Using $R<f(w)+1/2$ leaves only $K=21,w=13,R=43$. Here $d=9,n=30$ and the diagonal bound forces $m>=6$, giving $m=6,h=1$. The 15 terms give $71<1024 mu<72$, proving Theorem 1 and the minimum.
#pagebreak()
= Attainment at every feasible budget
For $K<=5$, $2<=w<=K$ gives $f(w)+1/2<=K+2$, excluding $n>d$. At $n=d$ all 13 tuples give $mu>=1$. For $K=7,13,15,21$ test $R=floor(f(2M))$ by taking every $2<=w<=K$, $1<=m<=floor(w/2)$, $h=w-2m$, $d=K+1-w$, $n=R-w$. The minima of $floor(2^16 mu)$ over respectively 12, 42, 56 and 110 tuples are 122880, 135018, 124179 and 76596. Thus the one-unit deductions are necessary.

For $K>=6$ set $d=K+1-2M$, $n=R_"max"-2M$. Use $h=2$ if $K>=23$ and $K$ is 5 or 7 modulo 8, and $h=0$ otherwise. Put $m=M-h/2$. At $K=7,9$ use $(n,m,h,d)=(5,1,1,5),(7,2,1,5)$ respectively. For the resulting witnesses the last column gives the maximum of $floor(2^32 mu)$ in each range.
#align(center)[
  #set text(size:10.8pt)
  #table(columns:4,align:(left,right,right,right),stroke:none,inset:(x:13pt,y:4pt),
    fill:(x,y)=>if y==0 {rgb("e4f1ef")},
    [*Budget*],[*Summands*],[*Maximizer*],[*Scaled floor*],
    [6–9],[18],[8],[3 649 044 480],
    [10–20],[133],[10],[3 150 153 720],
    [21–40],[785],[23],[3 549 569 940],
    [41–60],[1 910],[45],[235 658 024],
    [61–81],[3 766],[61],[21 013 245],
    table.hline(stroke:0.5pt+accent))
]
For each test put $e_(j b)=m c_j+h u_(j b)$ and $z=max_(j,b) e_(j b)$. Sum $N_(j b) 2^(z-e_(j b))$ over Section 3’s ranges and divide by $2^z$, scaling before integer division for the reported floors.

#tag("Uniform tail.") For $K>=82$, $M>=21$ and $d>=40$, since $2M<=(K+4)/2$. By parity $n=M(d-1)/2+d/2-delta$ with $delta=1/2$ for $h=0$ and $delta=0$ for $h=2$. Indeed $(M+1)(K-2M)$ is odd exactly for residues 5 and 7 modulo 8. Thus $n>=d$.

We have $g(x,y)<=4 dot 2^(y(x-y))$. The first three denominator factors of the normalized product multiply to $21/64$ and the remaining product is at least $7/8$ by Section 4’s product bound. Shorter products are larger. Using $L(b)<=2^(b^2)$, the base-two logarithm of each summand is at most
$ 8 + p(j) - (ell-2b)^2/2 - h/2 (2u_(j b)-c_j), $
$ p(j)=(d-j)n-d^2/2+d j-j^2-M(d(d-1)/2-j(j-1)). $
Indeed $2b(ell-b)=(ell^2-(ell-2b)^2)/2$. For $h=2$ the two corrections combine to $-d/2$ since $2u_(j b)-c_j=(d-(ell-2b)^2)/2$. For $h=0$ they sum to at most zero. The convex quadratic $p$ has endpoint values $-d delta$ and $-(d/2)(M/2+delta)$ on $[0,d/2]$. Thus each exponent is at most $8-d/2$ in both cases. Hence $mu<=256(d+1)^2 2^(-d/2)<1$. At 40 use $41^2<2^12$, and successive bounds have ratio at most $(42/41)^2∕sqrt(2)<1$. This proves Theorem 2. Rounding and the distance from the vertex cost only a bounded amount.
#pagebreak()
= Independent evaluation and scope
#tag("A second parametrization.") For an invariant space $Y$ let $X$ consist of $x$ with $(x,x) in Y$, and let $S_0$ be the image under $(x,y) mapsto x+y$. Then $S_0 subset.eq X$ since adding a vector to its swap produces a diagonal vector. Write $r=dim X$, $s=dim S_0$, so $r+s=d$. Above each $v in S_0$ the vectors are
$ (v+y,y), quad y+X=phi(v), quad phi: S_0 arrow.r U∕X. $
This defines a linear map and every such map gives precisely one invariant space. If its rank is $t$, choose the flag, the kernel and an injection from the quotient. The multiplicity is
$ g(n,r) g(r,s) g(s,s-t) product_(i=0)^(t-1)(2^(n-r)-2^i). $
The axis space is $ker phi$, so $j=s-t$. The first projection modulo the axis space has swap-minus-identity image $S_0 ∕ ker phi$, so $b=t$. These choices cover the same strata as Lemma 3.

Choose a basis of $X$ beginning with a basis of $S_0$ adapted to the kernel. For the last $t$ vectors of this initial segment take representatives of their images as fresh basis vectors outside $X$. This gives a canonical lift by change of basis. The second verifier forms the commutator rows for every unordered pair of basis vectors of $Y$, once with ordered matrix entries and their transposes and once with unordered entries. Binary elimination gives both codimensions without their formulas. Bilinearity and alternation make the basis tests sufficient.

#tag("Reproducibility.") In the accompanying files run #raw("python3 -I -S -O -B replay.py"). The two programs recompute the finite comparisons and check the reported data. The general proof, including the tail, is mathematical. The scripts check arithmetic and endpoints, with no enumeration of group elements or reliance on floating-point estimates.

#tag("Scope and assistance.") The earlier fixed-space approach bounds invariant dimension by twice its fixed dimension. Here the possible lifts also contribute equations. A first moment of at least one leaves existence undecided. The literature search was bounded and may miss parallel work. AI tools assisted with mathematical exploration, drafting and verification code.

#heading(numbering:none,level:1)[References] <refs>
#set text(size:10.4pt)
#set par(spacing:0.55em)
[1] E. I. Khukhro and V. D. Mazurov, eds. _The Kourovka Notebook_, 21st ed., problems 20.75–20.76, proposed by L. Pyber. #link("https://arxiv.org/abs/1401.0300")[arXiv:1401.0300].

[2] Z. Halasi, K. Podoski, L. Pyber and E. Szabó. On $p$-groups with a maximal elementary abelian normal subgroup of rank $k$. _J. Algebra_ 647 (2024), 744–757, questions 3.9 and 3.11. #link("https://doi.org/10.1016/j.jalgebra.2024.02.026")[doi:10.1016/j.jalgebra.2024.02.026].

[3] K. Muliarchyk. #link("https://kourovkanotebookorg.wordpress.com/wp-content/uploads/2026/09/kourovka_20_75-20_76_solution.pdf")[_Abelian subgroups of finite 2-groups: counterexamples to Problems 20.75 and 20.76_]. Kourovka Notebook repository (2026), §§4–6.

[4] R. Patel. _A Lean 4 verification of a $2^141$ counterexample to Kourovka Notebook Problems 20.75 and 20.76, re-parametrizing Muliarchyk’s construction_. Zenodo (2026). #link("https://doi.org/10.5281/zenodo.24609056")[doi:10.5281/zenodo.24609056].

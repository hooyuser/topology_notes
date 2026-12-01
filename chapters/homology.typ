#import "@local/math-notes:0.4.0": *
#import "../lib/common.typ": *

= Homology <homology>
== Simplicial homology <simplicial-homology>
#definition[Geometrically Independent][

  Let ${a_(0) \, a_(1) \, dots.h.c \, a_(k) }$ be points in $RR^(n)$. This set is said to be #strong[geometrically independent] if the vectors

  $
    a_(1) - a_(0)\,quad a_(2) - a_(0)\,quad dots.h.c\,quad a_(k) - a_(0)
  $

  are linearly independent (as in linear algebra).

]

#definition[Simplex][

  Let ${a_(0) \, a_(1) \, dots.h \, a_(k) }$ be a geometrically independent set in $RR^(n)$. A #strong[$k$-simplex] $sigma$ spanned by these points is defined by

  $
    {x in RR^(n) \|x = sum_(i = 0)^(k)  t_(i)  a_(i) \, sum_(i = 0)^(k)  t_(i) = 1 \, t_(i)  gt.eq 0 upright(" for ") i = 0 \, 1 \, dots.h.c \, k} .
  $

]

A $k$-simplex spanned by $a_(0)\,a_(1)\,dots.h\,a_(k)$ is the convex hull of these points.

#definition[

  Let $sigma$ be a $k$-simplex spanned by ${a_(0) \, a_(1) \, dots.h \, a_(k) }$.

  + The points $a_(0)\,a_(1)\,dots.h\,a_(k)$ are called the #strong[vertices] of $sigma$.

  + The number $k$ is the #strong[dimension] of $sigma$.

  + Any simplex spanned by a subset of ${a_(0) \, a_(1) \, dots.h.c \, a_(k) }$ is called a #strong[face] of $sigma$.

  + The face spanned by ${a_(0) \, a_(1) \, dots.h.c \, a_(k) } - {a_(i) }$ for some $i$ is called the #strong[face opposite] to $a_(i)$.

  + A face of $sigma$ is called a #strong[proper face] if it is not equal to $sigma$.

  + The union of all proper faces of $sigma$ is called the #strong[boundary] of $sigma$, denoted by $partial sigma$.

  + $sigma - partial sigma$ is called the #strong[interior] of $sigma$.

]

#definition[Simplicial Complex][

  A #strong[simplicial complex] $K$ is a collection of simplices in $RR^(n)$ (of possibly varying dimensions) such that

  + Any face of a simplex in $K$ is also in $K$.

  + The intersection of any two simplices in $K$ is a face of each of the two simplices, whenever the the intersection is non-empty.

]

#definition[Subcomplex][

  Let $K$ be a simplicial complex. If $L subset.eq K$ and $L$ is a simplicial complex, then $L$ is called a #strong[subcomplex] of $K$.

]

#definition[$p$-Skeleton][

  Given a simplicial complex $K$, the collection of all simplices of $K$ of dimension at most $p$ is called the #strong[$p$-skeleton] of $K$ and is denoted $K^((p))$.

]

For example, $K^((0))$ is the set of vertices of $K$. $K^((p))$ is a subcomplex of $K$.

#definition[Dimension Of A Simplicial Complex][

  If there exists an integer $N$ such that

  $
    K^((N - 1)) eq.not K quad upright(" and ") quad K^((p)) = K upright(" for ") p gt.eq N\,
  $

  then $K$ is said to have #strong[dimension] $N$. Otherwise it is said to have infinite dimension.

]

#definition[Finite Simplicial Complex][

  A simplicial complex $K$ is said to be #strong[finite] if $K^((0))$ is finite.

]

#definition[Realization Of A Simplicial Complex][

  The realization of a simplicial complex $K$ is a topological space $(\|K\|\,tau)$ such that

  + $\|K\|$ is the union of all simplices in $K$, that is $\|K\|= union.big_(sigma in K) sigma$.

  + $F subset.eq\|K\|$ is a closed set in $(\|K\|\,tau)arrow.l.r.double$ for all simplices $sigma in K$, $F inter sigma$ is a closed set in $(sigma\,nu_(sigma))$, where $nu_(sigma)$ is the subspace topology of Euclidean topology.

]

For finite simplicial complexes $K$ with finite dimension, the topology $tau$ coincides with the subspace topology of Euclidean topology.

#definition[Triangulation][

  A #strong[triangulation] of a topological space $X$ is a simplicial complex $K$ together with a homeomorphism $phi.alt :\|K\|arrow.r X$.

]

All smooth manifolds are triangulable. For example, torus admits the following triangulation:

#figure(image("../images/homology/geometric-diagram-03.pdf"))

#definition[Orientation Of Simplex][

  Suppose $sigma$ is a $k$-simplex spanned by ${a_(0) \, a_(1) \, dots.h \, a_(k) }$. Let $V_(sigma)$ to be the set of all ordered $k + 1$-tuples of vertices of $sigma$:

  $
    V_(sigma) = {(a_(s(0)) \, a_(s(1)) \, dots.h.c \, a_(s(k))) divides s in op("Sym") ({0 \, 1 \, dots.h.c \, k})} .
  $

  Then $tilde.op$ is an equivalence relation on $V_(sigma)$, where $tilde.op$ is defined by

  $
    (a_(s(0)) \, dots.h.c \, a_(s(k))) tilde.op (a_(s'(0)) \, dots.h.c \, a_(s'(k))) arrow.l.r.double op("sgn")(s)= op("sgn")(s').
  $

  An orientation of $sigma$ is a equivalence class of $V_(sigma)\/tilde.op$, denoted by

  $
    [a_(s(0)) \, a_(s(1)) \, dots.h.c \, a_(s(k))] .
  $

]

Every $k$-simplex has exactly $2$ orientations.

#definition[Oriented Simplex][

  Let $sigma$ be a $k$-simplex spanned by ${a_(0) \, a_(1) \, dots.h \, a_(k) }$. An #strong[oriented $k$-simplex] is a pair $(sigma \, [a_(s(0)) \, a_(s(1)) \, dots.h.c \, a_(s(k))])$, where $sigma$ is a $k$-simplex and $[a_(s(0)) \, a_(s(1)) \, dots.h.c \, a_(s(k))]$ is an orientation of $sigma$. The oriented $k$-simplex can be denoted by $⟨a_(s(0)) \, a_(s(1)) \, dots.h.c \, a_(s(k))⟩$.

]

#definition[Simplicial Chain Group][

  Let $K$ be a simplicial complex and $F(K)$ be the free abelian group generated by all the oriented $k$-simplices in $K$. The $k$#strong[\-chain group] of $K$, denoted by $C_(k) (K)$, is defined as $F(K)$ modulo the relations

  $
    ⟨a_(0) \, dots.h.c \, a_(i) \, dots.h.c \, a_(j) \, dots.h.c a_(k) ⟩ = - ⟨a_(0) \, dots.h.c \, a_(j) \, dots.h.c \, a_(i) \, dots.h.c \, a_(k) ⟩ .
  $

]

$C_(k) (K)$ is a free abelian group.

#definition[Boundary Homomorphism][

  Given a simplicial complex $K$, we can define the boundary homomorphism $partial_(k) : C_(k) (K)arrow.r C_(k - 1) (K)$ on the basis of $C_(k) (K)$ by

  $
    partial_(k)  ⟨a_(0) \, a_(1) \, dots.h.c \, a_(k) ⟩ = sum_(i = 0)^(k) (- 1)^(i)  ⟨a_(0) \, a_(1) \, dots.h.c \, a_(i - 1) \, a_(i + 1) \, dots.h.c \, a_(k) ⟩\,
  $

  and then extend it to the whole $C_(k) (K)$ linearly.

]

#definition[Cycle Group][

  Let $K$ be a simplicial complex. The $k$-cycle group of $K$, denoted by $Z_(k) (K)$, is defined as $ker partial_(k)$.

]

#definition[Boundary Group][

  Let $K$ be a simplicial complex. The $k$-boundary group of $K$, denoted by $B_(k) (K)$, is defined as $op("im") partial_(k + 1)$.

]

#proposition[Chain Complex][

  Let $K$ be a simplicial complex. Then we have $partial_(k)  compose partial_(k + 1) = 0$ or equivalently $B_(k) (K)subset.eq Z_(k) (K)$. Therefore we have a chain complex

  $
    dots.h.c arrow.r^(partial_(k + 2)) C_(k + 1) (K)arrow.r^(partial_(k + 1)) C_(k) (K)arrow.r^(partial_(k)) dots.h.c arrow.r^(partial_(2)) C_(1) (K)arrow.r^(partial_(1)) C_(0) (K)arrow.r^(partial_(0)) 0
  $

  in $mathsf("Ch")(mathsf("Ab"))$.

]

#definition[Simplical Homology Group][

  For a simplicial complex $K$, the $k$-th homology group, $H_(k) (K)$ is defined to be the quotient group $Z_(k) (K)\/B_(k) (K)$. An element of $H_(k) (K)$ is called a $k$-dimensional homology class of $K$. We say cycles $z_(1)\,z_(2)  in Z_(k) (K)$ are homologous, written as $z_(1)  tilde.op z_(2)$, if $z_(1) - z_(2)  in B_(k) (K)$.

]

== Singular homology <singular-homology>
#definition[Standard Simplex][

  For $n gt.eq 0$, the #strong[standard $n$-simplex] $Delta^(n)$ is the set $Delta^(n)  subset.eq RR^(n + 1)$ defined by

  $
    Delta^(n) = {(t_(0) \, dots.h.c \, t_(n) ) in RR^(n + 1) mid(bar.v) sum_(i = 0)^(n)  t_(i) = 1 \, t_(i)  gt.eq 0 upright(" for all ") i} .
  $

  Assume that $(e_(0)\,dots.h.c\,e_(n))$ is the standand orthonormal basis of $RR^(n + 1)$. Another way to describe $Delta^(n)$ is to say that it is the $n$-simplex with vertices ${ e_(0)\,dots.h.c\,e_(n) }$.

]

#definition[Singular Simplex][

  Let $X$ be a topological space. A #strong[singular $n$-simplex] in $X$ is a continuous map $sigma : Delta^(n)  arrow.r X$. All the singular simplices in $X$ constitute $op("Hom")_(mathsf("Top")) (Delta^(n) \, X)$.

]

#definition[Singular Chain Group Functor $C_(k)$][

  Given a topological space $X$, the #strong[singular $k$-chain group] $C_(k) (X)$ of $X$ is the free abelian group generated by the singular simplices in $X$. \ The singular chain group functor $C_(k) : mathsf("Top") arrow.r mathsf("Ab")$ can be defined as the composition of hom functor and free functor

  $
    mathsf("Top") arrow.r^(op("Hom")_(mathsf("Top")) (Delta^(k) \, -)) mathsf("Set") arrow.r^(ZZ^(xor)) mathsf("Ab")
  $

  We can also write it explicily as

  #functor_diagram(
    F: $C_(k)$,
    X: $X$,
    Y: $Y$,
    g: $f$,
    FX: $C_(k) (X)$,
    FY: $C_(k) (Y)$,
    Fg: $f_(sharp)$,
    FX_e: $sigma$,
    FY_e: $f compose sigma$,
  )

]

#definition[Face Inclusion][

  For any $k gt.eq 0$, we can define the #strong[$i$-th face inclusion] by

  $
    l_(i) : Delta^(k) & arrow.r Delta^(k + 1)\
    (t_(0)\,dots.h.c\,t_(k)) & mapsto(t_(0)\,dots.h.c\,t_(i - 1)\,0\,t_(i)\,dots.h.c\,t_(k))
  $

  for $0 lt.eq i lt.eq k + 1$.

]

Suppose ${ e_(0)\,dots.h.c\,e_(k + 1) }$ is the vertices of $Delta^(k + 1)$. $l_(i)$ embeds the face opposite to $e_(i)$ into $Delta^(k + 1)$.

#proposition[

  If $k gt.eq 2$, the following diagram commutes:

  #commutative_diagram(
    $
      Delta^(k - 2) edge("r", l_(i), ->) edge("d", l_(j - 1), #right, ->) & Delta^(k - 1) edge("d", l_(j), ->) \
      Delta^(k - 1) edge("r", l_(i), #right, ->) & Delta^(k)
    $,
  )

  for $0 lt.eq i lt.eq j - 1 lt.eq k - 1$. That is, $l_(j)  compose l_(i) = l_(i)  compose l_(j - 1)$.

]

#proof[

  If $i < j - 1$, then

  $
    (l_(i)  compose l_(j - 1))(t_(0)\,dots.h.c\,t_(k - 2)) & = l_(i)  (l_(j - 1) ( t_(0) \, dots.h.c \, t_(k - 2) ))\
    & = l_(i)  (t_(0) \, dots.h.c \, t_(j - 2) \, 0 \, t_(j - 1) \, dots.h.c \, t_(k - 2))\
    & = (t_(0) \, t_(i - 1) \, 0 \, t_(i) \, dots.h.c \, t_(j - 2) \, 0 \, t_(j - 1) \, dots.h.c \, t_(k - 2))\
    & = l_(j)  (t_(0) \, dots.h.c \, t_(i - 1) \, 0 \, t_(i) \, dots.h.c \, t_(k - 2))\
    & = l_(j)  (l_(i) ( t_(0) \, dots.h.c \, t_(k - 2) ))\
    & =(l_(j)  compose l_(i))(t_(0)\,dots.h.c\,t_(k - 2)).
  $

]

#definition[Boundary Homomorphism][

  Given a topological space $X$, we can define the boundary map $partial_(k) : C_(k) (X)arrow.r C_(k - 1) (X)$ on $sigma : Delta^(k)  arrow.r X$ by

  $
    partial_(k)  (sigma) = sum_(i = 0)^(k) (- 1)^(i)  sigma compose l_(i)\,
  $

  and then extend it to the whole $C_(k) (X)$ linearly.

]

#definition[Singular Cycle Group][

  Let $X$ be a topological. The $k$-cycle group of $K$, denoted by $Z_(k) (X)$, is defined as $ker partial_(k)$.

]

#definition[Singular Boundary Group][

  Let $X$ be a topological. The $k$-boundary group of $K$, denoted by $B_(k) (X)$, is defined as $op("im") partial_(k + 1)$.

]

#proposition[

  Let $X$ be a topological space. Then we have $B_(k) (X)subset.eq Z_(k) (X)$ or equivalently $partial_(k)  compose partial_(k + 1) = 0$.

]

#proof[

  $
    (partial_(k)  compose partial_(k + 1))(sigma) & = partial_(k)  compose (sum_(j = 0)^(k + 1) ( - 1 )^(j)  sigma compose l_(j) )\
    & = sum_(j = 0)^(k + 1) (- 1)^(j)  partial_(k)  compose sigma compose l_(j)\
    & = sum_(j = 0)^(k + 1) (- 1)^(j)  (sum_(i = 0)^(k) ( - 1 )^(i)  sigma compose l_(j)  compose l_(i) )\
    & = sum_(i = 0)^(k)  sum_(j = 0)^(k + 1) (- 1)^(i + j)sigma compose l_(j)  compose l_(i)\
    & = sum_(0 lt.eq i lt.eq j - 1 lt.eq k) (- 1)^(i + j)sigma compose l_(j)  compose l_(i) + sum_(0 lt.eq j lt.eq i lt.eq k) (- 1)^(i + j) (- 1)^(i + j)sigma compose l_(j)  compose l_(i)\
    & = sum_(0 lt.eq i lt.eq j - 1 lt.eq k) (- 1)^(i + j)sigma compose l_(i)  compose l_(j - 1) + sum_(0 lt.eq j lt.eq i lt.eq k) (- 1)^(i + j)sigma compose l_(j)  compose l_(i)\
    & = sum_(0 lt.eq i lt.eq m lt.eq k) (- 1)^(i + m + 1)sigma compose l_(i)  compose l_(m) + sum_(0 lt.eq j lt.eq i lt.eq k) (- 1)^(i + j)sigma compose l_(j)  compose l_(i)\
    & = - sum_(0 lt.eq j lt.eq i lt.eq k) (- 1)^(i + j)sigma compose l_(j)  compose l_(i) + sum_(0 lt.eq j lt.eq i lt.eq k) (- 1)^(i + j)sigma compose l_(j)  compose l_(i)\
    & = 0 .
  $

]

#definition[Singular Chain Complex Functor $C_(.)$][

  We have a chain complex $C_(bold(dot.op)) (X)$

  $
    dots.h.c arrow.r^(partial_(k + 2)) C_(k + 1) (X)arrow.r^(partial_(k + 1)) C_(k) (X)arrow.r^(partial_(k)) dots.h.c arrow.r^(partial_(2)) C_(1) (X)arrow.r^(partial_(1)) C_(0) (X)arrow.r^(partial_(0)) 0
  $

  in $mathsf("Ch")(mathsf("Ab"))$. The singular chain complex functor $C_(bold(dot.op)) : mathsf("Top") arrow.r mathsf("Ch")(mathsf("Ab"))$ is defined as follows:

  #functor_diagram(
    F: $C_(bold(dot.op))$,
    X: $X$,
    Y: $Y$,
    g: $f$,
    FX: $C_(bold(dot.op)) (X)$,
    FY: $C_(bold(dot.op)) (Y)$,
    Fg: $f_(sharp)$,
  )

]

#proof[

  To show that $C_(bold(dot.op))$ is a functor, we need to check that the following diagram commutes

  #commutative_diagram(
    $
      C_(k) (X) edge("r", partial_(k), ->) edge("d", f_(sharp), #right, ->) & C_(k - 1) (X) edge("d", f_(sharp), ->) \
      C_(k) (Y) edge("r", partial_(k), #right, ->) & C_(k - 1) (Y)
    $,
  )

  That is,

  $
    (partial_(k)  compose f_(sharp))(sigma) & = partial_(k)  (f_(sharp) ( sigma ))\
    & = partial_(k)  (f compose sigma)\
    & = sum_(i = 0)^(k) (- 1)^(i)  f compose sigma compose l_(i)\
    & = sum_(i = 0)^(k) (- 1)^(i)  f_(sharp)  (sigma compose l_(i) )\
    & = f_(sharp)  (sum_(i = 0)^(k) ( - 1 )^(i)  sigma compose l_(i) )\
    & = f_(sharp) (partial_(k) (sigma))\
    & =(f_(sharp)  compose partial_(k))(sigma).
  $

]

#definition[Singular Homology Group Functor $H_(k)$][

  Given a topological space $X$, the #strong[$k$-th homology group] $H_(k) (X)$ is defined to be the quotient group $Z_(k) (X)\/B_(k) (X)$. \ The $k$-th singular homology group functor $H_(k) : mathsf("Top") arrow.r mathsf("Ab")$ is the composition of the singular complex functor with the homology functor

  $
    mathsf("Top") arrow.r^(C_(bold(dot.op))) mathsf("Ch")(mathsf("Ab"))arrow.r^(H'_(k)) mathsf("Ab")
  $

  which can be written explicitly as follows

  #functor_diagram(
    F: $H_(k)$,
    X: $X$,
    Y: $Y$,
    g: $f$,
    FX: $H_(k) (X)$,
    FY: $H_(k) (Y)$,
    Fg: $f_(*)$,
    FX_e: $sigma + B_(k) (X)$,
    FY_e: $f compose sigma + B_(k) (Y)$,
  )

]

#proposition[

  For any topological space $X$, we have a natural isomorphism

  $
    H_(k) (X)tilde.equiv plus.o.big_(alpha in pi_(0) (X)) H_(k)  (X_(alpha) )\,
  $

  where $X_(alpha)$ are path-components of $X$. Especially, we have $H_(0) (X)tilde.equiv ZZ^(xor pi_(0) (X))$.

]

#proof[

  First we apply the functor $C_(k) : mathsf("Top") arrow.r mathsf("Ab")$ to the inclusions $i_(alpha) : X_(alpha)  arrow.r.hook X$ to get $(i_(alpha) )_(sharp)$

  $
    (i_(alpha) )_(sharp) : C_(k) (X_(alpha)) & arrow.r C_(k) (X)\
    sigma & mapsto i_(alpha)  compose sigma
  $

  Then the unversal property of copruduct gives a unique homomorphism $phi$ such that the following diagram commutes

  #commutative_diagram(
    $
      & C_(k) (X) \
      C_(k) (X_(alpha)) edge("ru", (i_(alpha) )_(sharp), ->) edge("r", j_(alpha), #right, ->) & plus.o.big_(alpha in pi_(0) (X)) C_(k)  (X_(alpha) ) edge("u", phi, #right, ->)
    $,
  )

  The commutative diagram implies that given a map $sigma_(alpha) : Delta^(k)  arrow.r X_(alpha)$ in $C_(k) (X_(alpha))$, we have

  $
    phi(sigma_(alpha))= phi(j_(alpha) (sigma_(alpha)))= (i_(alpha) )_(sharp) (sigma_(alpha))= i_(alpha)  compose sigma_(alpha) .
  $

  $plus.o.big_(alpha in pi_(0) (X)) C_(k)  (X_(alpha) )$ as a direct sum of free abelian groups is free, and its basis is the union of the basis of each $C_(k)  (X_(alpha) )$. For any $sum_(alpha in J) c_(alpha)  sigma_(alpha)  in plus.o.big_(alpha in pi_(0) (X)) C_(k)  (X_(alpha) )$, where $sigma_(alpha)  in C_(k)  (X_(alpha) )$ are distinct maps, we have

  $
    phi (sum_(alpha in J) c_(alpha)  sigma_(alpha) ) = 0 arrow.r.double.long sum_(alpha in J) c_(alpha)  phi (sigma_(alpha) ) = sum_(alpha in J) c_(alpha)  (i_(alpha)  compose sigma_(alpha) ) = 0 arrow.r.double.long forall alpha in J\,c_(alpha) = 0\,
  $

  which implies $phi$ is a monomorphism.

  For any map $sigma : Delta^(k)  arrow.r X$ in $C_(k) (X)$, since $Delta^(k)$ is path-connected, there must be $sigma(Delta^(k))subset.eq X_(alpha)$, where $X_(alpha)$ is a path-component of $X$. Let $sigma_(alpha) : Delta^(k)  arrow.r X_(alpha)$, $x mapsto sigma(x)$. Then we have $phi(sigma_(alpha))= i_(alpha)  compose sigma_(alpha) = sigma$, which implies $phi$ is an epimorphism. Therefore, $phi$ is an isomorphism. Since functor $H'_(k)$ preserves isomorphism, we obtain

  $
    H_(k) (X)= H'_(k) (C_(k) (X))tilde.equiv H'_(k) (plus.o.big_(alpha in pi_(0) (X)) C_(k)  (X_(alpha) )) .
  $

  In general, for any AB5 category $mathsf("A")$, the homology functor $H_(k) : C_(bold(dot.op)) (mathsf("A"))arrow.r mathsf("A")$ preserves coproduct. In particular, $mathsf("Ab")$ is an AB5 category. Therefore, we completes the proof.

]

#proposition[Homotopy Induces Chain Homotopy][

  If two maps $f\,g : X arrow.r Y$ are homotopic, then there exists a chain homotopy between $f_(sharp)$ and $g_(sharp)$.

]

#proof[

  Suppose $I =[0\,1]$ and

  $
    i_(0) : X & arrow.r X times I\
    p & mapsto(p\,0)
  $

  $
    i_(1) : X & arrow.r X times I\
    p & mapsto(p\,1)
  $

  We first show this proposition for $Y = I$ and $f = i_(0)$, $g = i_(1)$.

  Now let's consider the general case. Assume $h$ is a homotopy between $f tilde.op^(h) g$. Then we have $f = h compose i_(0)$ and $g = h compose i_(1)$

  #figure(image("../images/homology/commutative-diagram-46.pdf"))

  $
    g - f & = h compose i_(1) - h compose i_(0)\
    & = h compose(i_(1) - i_(0))\
    & = 1
  $

]

#proposition[Homotopy Invariance Of Singular Homology][

  If two maps $f\,g : X arrow.r Y$ are homotopic, then we have $H_(k) (f)= H_(k) (g)$, or equivalently, $f_(*) tilde.equiv g_(*)$.

]

== Axiomatic homology theory <axiomatic-homology-theory>
#definition[The Category Of Pairs Of Topological Spaces $mathsf("Top")_((2))$][

  The object of $mathsf("Top")_((2))$ are pairs $(X\,A)$ of topological spaces, where $A$ is a subspace of $X$. The morphisms between $(X\,A)$ and $(Y\,B)$ are continuous maps $f : X arrow.r Y$ such that $f(A)subset.eq B$.

]

#definition[The Functor $K$][

  functor $K : mathsf("Top")_((2)) arrow.r mathsf("Top")_((2))$ is defined as follows:

  #functor_diagram(
    F: $K$,
    X: $(X\,A)$,
    Y: $(Y\,B)$,
    g: $f$,
    FX: $(A\,nothing)$,
    FY: $(B\,nothing)$,
    Fg: $f\|_(A)$,
  )

]

#definition[Eilenberg–STeenrod Axioms][

  A homology theory on a topological space refers to the following data that satisfies the given axioms:

  - Functors $H_(n) : mathsf("Top")_((2)) arrow.r mathsf("Ab")$, $n in ZZ$,

  - Natural transformations $partial_(n) : H_(n)  arrow.r H_(n - 1) compose K$, $n in ZZ$,

  The axioms are:

  - Homotopy: If $f :(X\,A)arrow.r(Y\,B)$ is homotopic to $g :(X\,A)arrow.r(Y\,B)$, then $H_(n) (f)= H_(n) (g)$ for all $n in ZZ$.

  - Excision: For any pair $(X\,A)$, if $U$ is a subset of $A$ such that $overline(U) subset.eq X^(compose)$, then

    $
      H_(n) (X\,A)tilde.equiv H_(n) (X - U\,A - U)
    $

    for all $n in ZZ$.

  - Dimension: Let ${*}$ be a one-point space. Then $H_(n) ({*})= 0$ for all $n eq.not 0$. Here $H_(n) ({*})$ is a shorthand for $H_(n) ({*}\,nothing)$.

  - Additivity:

    $
      H_(n)  (product.co_(alpha in I) X) tilde.equiv plus.o.big_(alpha in I) H_(n)  (X_(alpha) ) .
    $

  - Exactness: Each pair $(X\,A)$ induces along exact sequenceinhomology, via the inclusions $i : A arrow.r.hook X$ and $j : X arrow.r.hook(X\,A)$

    $
      dots.h.c arrow.r H_(n) (A)arrow.r^(i_(*)) H_(n) (X)arrow.r^(j_(*)) H_(n) (X\,A)arrow.r^(partial) H_(n - 1) (A)arrow.r dots.h.c
    $

]

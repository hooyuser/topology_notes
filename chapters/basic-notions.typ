#import "@local/math-notes:0.4.0": *
#import "../lib/common.typ": *

= Basic Notions <basic-notions-2>
== CW Complex <cw-complex>
A $n$-cell is a $n$-dimensional closed disc

$
  D^(n) = { x in upright(bold(R))^(n) : med\|x\|lt.eq 1 } .
$

Let $X_(- 1) = nothing$ be the $- 1$-skeleton. The $n$-skeleton $X_(n)$ of a CW complex is constructed recursively by gluing a collection of $n$-cells $D_(i)^(n) (i in I)$ onto the $(n - 1)$-skeleton $X_(n - 1)$. Given the attaching maps $phi_(i) : partial D_(i)^(n)  arrow.r X_(n - 1)$ and the inclusion maps $iota_(i) : partial D_(n)  arrow.r union.sq.big_(i in I) partial D_(n)$, the universal property of coproduct leads to an attaching map $phi : union.sq.big_(i in I) partial D_(i)^(n)  arrow.r X_(n - 1)$

#commutative_diagram(
  $
    partial D_(i)^(n) edge("rd", phi_(i), ->) edge("d", iota_(i), #right, ->) &  \
    union.sq.big_(i in I) partial D_(i)^(n) edge("r", exists ! phi, #right, "-->") & X_(n - 1)
  $,
)

which can glue these $n$-cells all at once. The gluing process is described by the pushout diagram

$
  X_(n) := X_(n - 1) union_(phi)  union.sq.big_(i in I) D_(i)^(n)
$

#commutative_diagram(
  $
    union.sq.big_(i in I) partial D_(i)^(n) edge("r", phi, ->) edge("d", iota, #right, ->) & X_(n - 1) edge("d", ->) \
    union.sq.big_(i in I) D_(i)^(n) edge("r", ->) & X_(n)
  $,
)

By taking colimit over directed set category

$
  nothing = X_(- 1) arrow.r X_(0)  arrow.r X_(1)  arrow.r X_(2)  arrow.r dots.h.c
$

we obtain the CW complex $X$

$
  X = varinjlim X_(n)
$

with a weak topology satisfying a subset $U subset.eq X$ is closed iff $U inter D_(i)^(n)$ is closed for each cell $D_(i)^(n)$.

== Fiber Bundle <fiber-bundle>
#definition[Fiber Bundle][

  A #strong[fiber bundle] over a topological space $X$ consists of

  + a topological space $E$ (total space)

  + a continuous surjection $pi : E arrow.r X$ (bundle projection)

  + a topological space $F$ (fiber)

  where the following compatibility condition is satisfied: for each $x in X$ there exists an open neighborhood $U$ of $x$ in $X$ and a homeomorphism $phi.alt : pi^(- 1) (U)arrow.r U times F$ such that the following diagram commutes

  #commutative_diagram(
    $
      pi^(- 1) (U) edge("rd", pi, #right, ->) edge("rr", phi.alt, ->) &  & U times F edge("ld", pi_(1), ->) \
      & U &
    $,
  )

  The map $phi.alt$ is called a #strong[local trivialization] of the fiber bundle $E$ over $U$.

]

#definition[$G$-Atlas][

  Suppose $(E\,B\,pi\,F)$ is a fiber bundle and $G$ is a topological group acting faithfully on $F$ so that $G$ may be thought of as a group of homeomorphisms of $F$. We say a set of local trivialization charts

  $
    {(U_(k)\,phi.alt_(k))}
  $

  is a #strong[$G$-atlas] for the bundle $(E\,B\,pi\,F)$, if for any $phi.alt_(i)\,phi.alt_(j)$ corresponding to the overlapping charts $(U_(i)\,phi.alt_(i))$ and $(U_(j)\,phi.alt_(j))$, there exists a continuous map

  $
    t_(i j) : U_(i)  inter U_(j) arrow.r G
  $

  such that the function

  $
    phi.alt_(i)  compose phi.alt_(j)^(- 1) :(U_(i)  inter U_(j))times F arrow.r(U_(i)  inter U_(j))times F
  $

  is given by

  $
    phi.alt_(i)  compose phi.alt_(j)^(- 1) (x\,xi)= lr(( x\,t_(i j) (x)dot.op xi ))\,quad forall(x\,xi)in(U_(i)  inter U_(j))times F .
  $

  $t_(i j)$ is called a #strong[transition function].

]

#definition[$G$-bundle][

  Two $G$-atlases are equivalent if their union is also a $G$-atlas. A #strong[$G$-bundle] is a fiber bundle equipped with an equivalence class of $G$-atlases. The group $G$ is called the #strong[structure group] of the bundle.

]

#proposition[Properties of Transition Functions][

  Let $(E\,B\,pi\,F)$ be a fiber bundle with a $G$-atlas ${(U_(k)\,phi.alt_(k))}$ and transition functions ${ t_(i j) }$. Then the following properties hold:

  + $t_(i i) = op("id")_(U_(i))$.

  + $t_(i j) (x)= t_(j i) (x)^(- 1)$ for all $x in U_(i)  inter U_(j)$.

  + $t_(i j) (x)t_(j k) (x)= t_(i k) (x)$ for all $x in U_(i)  inter U_(j)  inter U_(k)$.

]

#proposition[Principal $G$-bundle][

  A $G$-bundle is called a #strong[principal $G$-bundle] if $G$ acts freely and transitively on the fibers. This means fibers are principal homogeneous space.

]

=== Vector Bundle <vector-bundle>
#definition[Vector Bundle][

  Let $bb(K) = RR upright(" or ") CC$. A #strong[$bb(K)$-vector bundle] over a topological space $X$ consists of

  + a topological space $E$ (total space)

  + a continuous surjection $pi : E arrow.r X$ (bundle projection)

  + finite-dimensional $bb(K)$-vector space structures on the fiber $pi^(- 1) (x)$ for all $x in X$,

  where the following compatibility condition is satisfied: for each $x in X$ there exists an open neighborhood $U$ of $x$ in $X$ and a homeomorphism $phi.alt : pi^(- 1) (U)arrow.r U times bb(K)^(k)$ such that

  + the following diagram commutes

    #commutative_diagram(
    $
      pi^(- 1) (U) edge("rd", pi, #right, ->) edge("rr", phi.alt, ->) &  & U times bb(K)^(k) edge("ld", pi_(1), ->) \
      & U &
    $,
  )

    Or equivalently,

    $
      pi(phi.alt^(- 1) (x\,v))= x\,quad forall(x\,v)in U times bb(K)^(k) .
    $

  + for any $x in U$, $phi.alt\|_(pi^(- 1) (x)) : pi^(- 1) (x)arrow.r { x } times bb(K)^(k)$ is a $bb(K)$-linear isomorphism.

  The map $phi.alt$ is called a #strong[local trivialization] of the vector bundle $E$ over $U$.

]

Since the map

$
  op("kv") : X & arrow.r ZZ_(gt.eq 0)\
  x & mapsto dim pi^(- 1) (x)
$

is locally constant, it must be constant on each connected component of $X$. If $op("kv")(x)= k$ for all $x in X$, then $k$ is called the #strong[rank] of the vector bundle, and $E$ is said to be a #strong[vector bundle of rank $k$].

#definition[Transition Functions of Vector Bundle][

  Let $bb(K) = RR upright(" or ") CC$. Let $E$ be a $bb(K)$-vector bundle of rank $k$ over a topological space $X$ with local trivializations $phi.alt_(i) : pi^(- 1) (U_(i))arrow.r U_(i)  times bb(K)^(k)$. Suppose $U_(i)  inter U_(j)  eq.not nothing$, then for each $x in U_(i)  inter U_(j)$, the following map

  $
    g_(i j) : U_(i)  inter U_(j) & arrow.r op("GL")_(k) (bb(K))\
    x & mapsto (phi.alt_(j) \|_(pi^(- 1) (x))) compose (phi.alt_(i) \|_(pi^(- 1) (x)))^(- 1)
  $

  is called a #strong[transition function] of the vector bundle $E$, where

  $
    (phi.alt_(j) \|_(pi^(- 1) (x))) compose (phi.alt_(i) \|_(pi^(- 1) (x)))^(- 1) : bb(K)^(k) & arrow.r bb(K)^(k)\
    v & mapsto upright(p r_(bb(K)^(k))) (phi.alt_(j)  (phi.alt_(i)^(- 1) ( x \, v )))
  $

  Consider the bijection

  $
    phi.alt_(j)  compose phi.alt_(i)^(- 1) :(U_(i)  inter U_(j))times bb(K)^(k) & arrow.r(U_(i)  inter U_(j))times bb(K)^(k) .
  $

  Its permutation action on $(x\,v)in(U_(i)  inter U_(j))times bb(K)^(k)$ is given by

  $
    phi.alt_(j)  compose phi.alt_(i)^(- 1) (x\,v)= (x \, g_(i j) ( x ) v)\,quad forall(x\,v)in(U_(i)  inter U_(j))times bb(K)^(k) .
  $

  So the orbits of $phi.alt_(j)  compose phi.alt_(i)^(- 1)$ are precisely the fibers of the vector bundle $E$.

]

$bb(K)$-vector bundles are $op("GL")_(k) (bb(K))$-bundles.

#definition[Vector Bundle Morphisms][

  A morphism from the vector bundle $pi_(1) : E_(1)  arrow.r X_(1)$ to the vector bundle $pi_(2) : E_(2)  arrow.r X_(2)$ is a pair $(f\,g)$ of continuous maps $f : E_(1)  arrow.r E_(2)$ and $g : X_(1)  arrow.r X_(2)$ such that the following diagram commutes

  #commutative_diagram(
    $
      E_(1) edge("d", pi_(1), #right, ->) edge("r", f, ->) & E_(2) edge("d", pi_(2), ->) \
      X_(1) edge("r", g, #right, ->) & X_(2)
    $,
  )

  and for each $x in X_(1)$, the map $f\|_(pi_(1)^(- 1) (x)) : pi_(1)^(- 1) (x)arrow.r pi_(2)^(- 1) (g(x))$ is a linear map.

]

All vector bundles together with bundle morphisms forms a category, denoted by $mathsf("VecBun")$.

#definition[Frame Bundle][

  Let $bb(K) = RR upright(" or ") CC$. Let $pi : E arrow.r X$ be a $bb(K)$-vector bundle of rank $k$ over a topological space $X$. A #strong[frame] at a point $x in X$ is an ordered basis of the fiber $pi^(- 1) (x)$. Equivalently, a frame can be viewed as a linear isomorphism $f : bb(K)^(k)  arrow.r pi^(- 1) (x)$. The set of all frames at $x$ is denoted by

  $
    op("Fr")(E)_(x)= {phi.alt : bb(K)^(k)  arrow.r pi^(- 1) ( x ) divides phi.alt upright(" is a linear isomorphism")} .
  $

  The #strong[frame bundle] of $E$ is defined as

  $
    op("Fr")(E)= union.sq.big_(x in X) op("Fr")(E)_(x)= {( x \, phi.alt ) divides x in X \, phi.alt in op("Fr") ( E )_(x) } .
  $

]

#proposition[Real Vector Bundles and Finite Locally Free Sheaves][

  Let $pi : E arrow.r X$ be a real vector bundle of rank $k$ over a topological space $X$. Let $cal(O)_(X)$ be the sheaf of continuous real-valued functions on $X$. For any open set $U$, let $Gamma(U)$ be the set of continuous sections of $E$ over $U$

  $
    Gamma(U)= {s : U arrow.r E divides s upright(" is continuous and ") pi compose s = op("id")_(U) } .
  $

  $Gamma(U)$ is a finitely generated free $cal(O)_(X) (U)$-module of rank $k$. Then $Gamma$ is a sheaf of $cal(O)_(X)$-modules. The sheaf $Gamma$ is called the #strong[sheaf of continuous sections] of the vector bundle $E$.

]

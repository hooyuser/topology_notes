#import "@local/math-notes:0.4.0": *
#import "../lib/common.typ": *

= Fundamental Groupoid <fundamental-groupoid>
== Homotopy <homotopy>
#definition[Path][

  A #strong[path] in a topological space $X$ is defined as a continuous function $gamma :[0\,1]arrow.r X$. $gamma$ is said to be from $x$ to $y$ if $gamma(0)= x$ and $gamma(1)= y$.

]

We say a path is a #strong[loop] if $gamma(0)= gamma(1)$.

#definition[Homotopy][

  A #strong[homotopy] between two continuous functions $f : X arrow.r Y$ and $g : X arrow.r Y$ is defined to be a continuous function $H : X times[0\,1]arrow.r Y$ such that $H(x\,0)= f(x)$ and $H(x\,1)= g(x)$ for all $x in X$.

]

Homotopy is an equivalence relation.

#proposition[Continuous Maps Preserve Homotopy][

  if $f_(0) : X arrow.r Y$ and $f_(1) : X arrow.r Y$ are homotopic and $g : Y arrow.r Z$ is a continuous map between topological spaces, then $g compose f_(0) : X arrow.r Z$ and $g compose f_(1) : X arrow.r Z$ are homotopic.

]

#proof[

  Let $H : X times[0\,1]arrow.r Y$ be a homotopy between $f_(0)$ and $f_(1)$. Then $g compose H : X times[0\,1]arrow.r Z$ is a homotopy between $g compose f_(0)$ and $g compose f_(1)$ since $g compose H$ is continuous and

  $
    (g compose H)(x\,0)= g compose f_(0) (x)quad upright("and") quad(g compose H)(x\,1)= g compose f_(1) (x)
  $

  for all $x in X$.

]

#definition[Relative Homotopy][

  Let $H : X times[0\,1]arrow.r Y$ be a homotopy from $f : X arrow.r Y$ to $g : X arrow.r Y$ and $K$ be a subset of $X$. We say $H$ is #strong[homotopy relative to $K$] if $H(k\,t)= f(k)= g(k)$ for all $k in K$ and $t in[0\,1]$.

]

#definition[Homotopy Rel End Points][

  Let $x\,y$ be two points in a topological space $X$. If $gamma_(1) :[0\,1]arrow.r X$ and $gamma_(2) :[0\,1]arrow.r X$ are two paths from $x$ to $y$, then a #strong[homotopy rel end points from $gamma_(1)$ to $gamma_(2)$] is defined as a homotopy relative to ${ x\,y }$ from $gamma_(1)$ to $gamma_(2)$.

]

#definition[Equivalent Paths][

  Let $X$ be a topological space. Suppose $gamma_(0)\,gamma_(1) :[0\,1]arrow.r X$ are paths from $x$ to $y$. $gamma_(0)$ and $gamma_(1)$ are #strong[equivalent] if they are homotopic rel end points. That is, there must exist a homotopy $H :[0\,1]times[0\,1]arrow.r X$ such that

  $
    H(s\,0)= gamma_(0) (s)\,quad H(s\,1)= gamma_(1) (s)\,quad H(0\,t)= x\,quad H(1\,t)= y
  $

  for all $s\,t in[0\,1]$. Write $[gamma]$ for the equivalence class of $gamma$. Write $gamma tilde.op psi$ if $gamma$ is equivalent to $psi$.

]

#definition[Composition Of Paths][

  Let $x\,y\,z$ be $3$ points in a topological space $X$. Suppose $gamma :[0\,1]arrow.r X$ is a path from $x$ to $y$ and $psi :[0\,1]arrow.r X$ is a path from $y$ to $z$. The #strong[composition of path $gamma$ and $psi$] denoted by $gamma dot.op psi$ is defined to be a path from $x$ to $z$ as follows

  $
    gamma dot.op psi :[0\,1] & arrow.r X\
    t & mapsto cases(delim: "{", gamma(2 t) & upright("if ") t in [0 \, 1 / 2]\,, psi(2 t - 1) & upright("if ") t in lr((1 / 2 \, 1]) .)
  $

]

#definition[Composition Of Equivalent Classes Of Paths][

  Suppose $gamma :[0\,1]arrow.r X$ is a path from $x$ to $y$ and $psi :[0\,1]arrow.r X$ is a path from $y$ to $z$. The #strong[composition of $[gamma]$ and $[psi]$] denoted by $[gamma]dot.op[psi]$ is defined as follows

  $
    [gamma]dot.op[psi]:=[gamma dot.op psi].
  $

]

#proof[

  We will show that the composition of equivalent classes of paths is well-defined, namely

  $
    gamma_(0)  tilde.op gamma_(1)\,psi_(0)  tilde.op psi_(1)  arrow.r.double.long[gamma_(0)  dot.op psi_(0)]=[gamma_(1)  dot.op psi_(1)].
  $

  Suppose $gamma_(0)  tilde.op gamma_(1)$, $psi_(0)  tilde.op psi_(1)$, $H_(gamma)$ is a homotopy rel end points from $gamma_(0)$ to $gamma_(1)$, and $H_(psi)$ is a homotopy rel end points from $psi_(0)$ to $psi_(1)$. Then

  $
    H_(gamma)  dot.op H_(psi) :[0\,1]times[0\,1] & arrow.r x\
    (s\,t) & mapsto cases(delim: "{", H_(gamma) (2 s\,t) & upright("if ") s in [0 \, 1 / 2], H_(psi) (2 s - 1\,t) & upright("if ") s in lr((1 / 2 \, 1]))
  $

  is a homotopy rel end points from $gamma_(0)  dot.op psi_(0)$ to $gamma_(1)  dot.op psi_(1)$, because for all $s in[0\,1]$,

  $
    (H_(gamma)  dot.op H_(psi) )(s\,0) & = cases(delim: "{", H_(gamma) (2 s\,0) & upright("if ") s in [0 \, 1 / 2], H_(psi) (2 s - 1\,0) & upright("if ") s in lr((1 / 2 \, 1])) = cases(delim: "{", gamma_(0) (2 s) & upright("if ") s in [0 \, 1 / 2], psi_(0) (2 s - 1) & upright("if ") s in lr((1 / 2 \, 1])) = (gamma_(0)  dot.op psi_(0) )(s)\,\
    (H_(gamma)  dot.op H_(psi) )(s\,1) & = cases(delim: "{", H_(gamma) (2 s\,1) & upright("if ") s in [0 \, 1 / 2], H_(psi) (2 s - 1\,1) & upright("if ") s in lr((1 / 2 \, 1])) = cases(delim: "{", gamma_(1) (2 s) & upright("if ") s in [0 \, 1 / 2], psi_(1) (2 s - 1) & upright("if ") s in lr((1 / 2 \, 1])) = (gamma_(1)  dot.op psi_(1) )(s).
  $

  Thus we have $gamma_(0)  dot.op psi_(0)  tilde.op gamma_(1)  dot.op psi_(1)$, which implies $dot.op$ is well-defined.

]

#definition[Inverse Of Path][

  Let $gamma :[0\,1]arrow.r X$ is a path from $x$ to $y$. The #strong[inverse of path $f$] denoted by $gamma^(-)$ is defined to be a path from $y$ to $x$ as follows

  $
    gamma^(-) :[0\,1] & arrow.r X\
    s & mapsto gamma(1 - s).
  $

]

#definition[Inverse Of Equivalent Class Of Paths][

  Let $X$ be a topological space and $gamma :[0\,1]arrow.r X$ be a path. Then the #strong[inverse of path $gamma$] denoted by $[gamma]^(- 1)$ is defined as follows

  $
    [gamma]^(- 1):=[gamma^(-)].
  $

]

#proof[

  We will show that the inverse of equivalent classes of paths is well-defined, namely

  $
    gamma_(1)  tilde.op gamma_(2)  arrow.r.double.long[gamma_(1)]^(- 1)=[gamma_(2)]^(- 1).
  $

  Suppose $gamma_(1)  tilde.op gamma_(2)$ and $H$ is a homotopy rel end points from $gamma_(2)$ to $gamma_(2)$. Then $r(s\,t):= H(1 - s\,t)$ is a homotopy rel end points from $gamma_(1)^(-)$ to $gamma_(2)^(-)$, because for all $s in[0\,1]$,

  $
    r(s\,0) & = H(1 - s\,0)= gamma_(1) (1 - s)= gamma_(1)^(-) (s)\,\
    r(s\,1) & = H(1 - s\,1)= gamma_(2) (1 - s)= gamma_(2)^(-) (s).
  $

  Thus we have $gamma_(1)^(-) tilde.op gamma_(2)^(-)$, which implies $[gamma]^(- 1)$ is well-defined.

]

#definition[Path-Component][

  Given a topological space $X$, we can define an equivalence relation $tilde.op$ on $X$: $x tilde.op y$ if and only if there exists a path from $x$ to $y$. Then we define

  $
    pi_(0) (X):= X\/tilde.op .
  $

  The elements in $pi_(0) (X)$ are called #strong[path-components] of $X$. \ $pi_(0)$ can be viewed as a functor from $mathsf("Top")$ to $mathsf("Set")$

  #functor_diagram(
    F: $pi_(0)$,
    C: $mathsf("Top")$,
    D: $mathsf("Set")$,
    X: $X$,
    Y: $Y$,
    g: $f$,
    FX: $pi_(0) (X)$,
    FY: $pi_(0) (Y)$,
    Fg: $pi_(0) (f)$,
    FX_e: $[x]$,
    FY_e: $[f(x)]$,
  )

]

#proposition[

  The functor $pi_(0) : mathsf("Top") arrow.r mathsf("Set")$ preserves pruduct, i.e.

  $
    pi_(0)  (product_(i in I) X_(alpha) ) tilde.equiv product_(alpha in I) pi_(0)  (X_(alpha) ) .
  $

]

#proposition[

  The functor $pi_(0) : mathsf("Top") arrow.r mathsf("Set")$ preserves copruduct, i.e.

  $
    pi_(0)  (product.co_(i in I) X_(alpha) ) tilde.equiv product.co_(alpha in I) pi_(0)  (X_(alpha) ) .
  $

]

#proof[

  The universal property of coproducts gives

  #commutative_diagram(
    $
      & pi_(0)  (product.co_(alpha in I) X_(alpha) ) \
      pi_(0)  (X_(alpha) ) edge("ru", pi_(0)  (i_(alpha) ), ->) edge("r", (i_(alpha) )_(*), #right, ->) & product.co_(alpha in I) pi_(0)  (X_(alpha) ) edge("u", phi : ([x]\, alpha) mapsto[(x\,alpha)], #right, ->)
    $,
  )

  It is clear that $phi$ is surjective. Suppose $[(x\,alpha_(1))]=[(y\,alpha_(2))]$. Note that the map

  $
    p : product.co_(alpha in I) X_(alpha) & arrow.r I\
    (x\,alpha) & mapsto alpha
  $

  is continuous, where we equip $I$ with the discrete topology. If $gamma$ is a path in $product.co_(alpha)  X_(alpha)$, then $p compose gamma$ is a path in $I$, hence must be constant. So only points within the same summand of the coproduct can be connected by a path, i.e. $alpha_(1) = alpha_(2)$. Define

  $
    iota : X_(alpha_(1)) times { alpha_(1) } & arrow.r X_(alpha_(1))\
    (x\,alpha_(1)) & mapsto x
  $

  Then we have

  $
    pi_(0) (iota)([ ( x \, alpha_(1) ) ]) = pi_(0) (iota)([ ( y \, alpha_(1) ) ]) arrow.r.double.long[x]=[y]arrow.r.double.long([x]\,alpha_(1))=([y]\,alpha_(1))\,
  $

  which implies $phi$ is injective. Therefore, $phi$ is an isomorphism.

]

Note that generally a topological space is not the disjoint union of its connected components. For example, consider $QQ$ with the subspace topology of the Euclidean topology. The connected components of $QQ$ are singletons and disjoint union of them is $QQ$ with the discrete topology.

== Fundamental groupoid <fundamental-groupoid-1>
#definition[Fundamental Group][

  Given a topological space $X$ and a point $x in X$, define $pi_(1) (X\,x)$ to be the set of equivalence classes of loops that start and end at $x$. $(pi_(1) (X\,x)\,dot.op)$ is a group, called the fundamental group of $X$, where the group operation $dot.op$ is defined as $[g]dot.op[f]:=[g dot.op f]$.

]

#proof[

  First we will show that $dot.op$ is associative, that is, $[h]dot.op ([ g ] dot.op [ f ]) = ([ h ] dot.op [ g ]) dot.op[f]$ or equivalently $[h dot.op(g dot.op f)]=[(h dot.op g)dot.op f]$. It is sufficient to show that $h dot.op(g dot.op f)tilde.op(h dot.op g)dot.op f$. Define $H :[0\,1]times[0\,1]arrow.r X$ as

  $
    H(s\,t)= cases(delim: "{", f (frac(4 s, t + 1)) & upright("if ") s in [0 \, frac(t + 1, 4)]\,, g(4 s - t - 1) & upright("if ") s in lr((frac(t + 1, 4) \, frac(t + 2, 4)])\,, h (frac(4 s - t - 2, 2 - t)) & upright("if ") s in lr((frac(t + 2, 4) \, 1])\,)
  $

  which can be illustrated as follows.

  #figure(image("../images/fundamental-groupoid/geometric-diagram-01.pdf"))

  We can check that $H(s\,t)$ is a homotopy rel end points from $h dot.op(g dot.op f)$ to $(h dot.op g)dot.op f$.

  Define a path

  $
    c_(x) :[0\,1] & arrow.r X\
    s & mapsto x
  $

  We can show that $c_(x)  dot.op f tilde.op f$ and $f dot.op c_(x)  tilde.op f$, which means $[c_(x)]$ is the identity of the group $pi_(1) (X\,x)$.

  Given any $[f]in pi_(1) (X\,x)$, it is easy to check $[f]^(- 1) in pi_(1) (X\,x)$ and $[f]^(- 1)dot.op[f]=[f]dot.op[f]^(- 1)=[c_(x)]$.

]

#definition[Fundamental Groupoid][

  Let $X$ be a topological space. Define $Pi_(1) (X)$ to a category, where $op("Obj")(Pi_(1) (X))= X$ and $op("Hom")_(Pi_(1) (X)) (x\,y)= {[f]divides f :[0\,1]arrow.r X upright(" is a path from ") x upright(" to ") y }$. $Pi_(1) (X)$ is a groupoid and called the fundamental groupoid of $X$.

]

#definition[Fundamental Groupoid Functor][

  Define $Pi_(1) : mathsf("Top") arrow.r mathsf("Grpd")$ as follows

  #functor_diagram(
    F: $Pi_(1)$,
    X: $X$,
    Y: $Y$,
    g: $f$,
    FX: $Pi_(1) (X)$,
    FY: $Pi_(1) (Y)$,
    Fg: $f_(*)$,
    FX_e: $[gamma]$,
    FY_e: $[f compose gamma]$,
  )

]

#proof[

  First, we will show that $Pi_(1) (f)$ is well-defined, namely for any two paths $gamma_(1)$ and $gamma_(2)$ in $X$,

  $
    gamma_(1)  tilde.op gamma_(2)  arrow.r.double.long[f compose gamma_(1)]=[f compose gamma_(2)].
  $

  Suppose $gamma_(1)  tilde.op gamma_(2)$ and $H$ is a homotopy rel end points from $gamma_(2)$ to $gamma_(2)$. Then $r(s\,t):= f(H(s\,t))$ is a homotopy rel end points from $f compose gamma_(1)$ to $f compose gamma_(2)$, because for all $s in[0\,1]$,

  $
    r(s\,0) & = f(H(s\,0))= f(gamma_(1) (s))= f compose gamma_(1) (s)\,\
    r(s\,1) & = f(H(s\,1))= f(gamma_(2) (s))= f compose gamma_(2) (s).
  $

  Thus we have $f compose gamma_(1)  tilde.op f compose gamma_(2)$, which implies $Pi_(1) (f)$ is well-defined. To verify the functinality of $Pi_(1)$, we have to show that

  $
    (g compose f)_(*)= g_(*) compose f_(*)\,
  $

  or equivalently for all $[gamma]in Pi_(1) (X)$,

  $
    [(g compose f)compose gamma]=[g compose(f compose gamma)]\,
  $

  which clearly holds.

]

#definition[Connected Groupoid][

  A groupoid $mathsf("G")$ is called #strong[connected] if for any two objects $x\,y$ of $mathsf("G")$, $op("Hom")_(mathsf("G")) (x\,y)eq.not nothing$.

]

#proposition[Fundamental Groupoid of a Path-Connected Space is Connected][

  Let $X$ be a topological space. Then $Pi_(1) (X)$ is connected if and only if $X$ is path-connected.

]

#proof[

  $op("Hom")_(Pi_(1) (X)) (x\,y)eq.not nothing$ if and only if there exists a path from $x$ to $y$.

]

#definition[Simply Connected Space][

  A topological space $X$ is called #strong[simply connected] if it is path-connected and $pi_(1) (X\,x_(0))$ is trivial for some $x_(0)  in X$.

]

#definition[Locally Simply Connected Space][

  A topological space $X$ is called #strong[locally simply connected] if for every $x in X$ there exists an open neighborhood $U$ of $x$ such that $U$ is simply connected.

]

#definition[Semi-locally Simply Connected Space][

  A topological space $X$ is called #strong[semi-locally simply connected] if for every $x in X$ there exists an open neighborhood $U$ of $x$ with the property that every loop in $U$ can be contracted to a single point within $X$.

  Equivalently, $X$ is semi-locally simply connected if for every $x in X$ there exists an open neighborhood $U$ of $x$ such that the inclusion map $i : U arrow.r X$ induces the trivial homomorphism $i_(*) : pi_(1) (U\,x)arrow.r pi_(1) (X\,x)$.

]

#proposition[

  The following implications hold:

  - simply connectedness $arrow.r.double.long$ semi-locally simply connected $+$ path-connected.

  - locally simply connected $arrow.r.double.long$ semi-locally simply connected $+$ locally path-connected.

]

== Homotopy Equivalence <homotopy-equivalence>
#definition[Homotopy Equivalence][

  Let $X$ and $Y$ be topological spaces. A continuous map $f : X arrow.r Y$ is called a #strong[homotopy equivalence] if there exists a continuous map $g : Y arrow.r X$ such that $g compose f tilde.eq op("id")_(X)$ and $f compose g tilde.eq op("id")_(Y)$. In this case, we say $X$ and $Y$ are #strong[homotopy equivalent] and write $X tilde.eq Y$.

]

#definition[Retraction][

  Let $X$ be a topological space and $A subset.eq X$. A #strong[retraction] of $X$ onto $A$ is a continuous left inverse of the inclusion map $iota : A arrow.r.hook X$. In other words, a continuous map $r : X arrow.r A$ is said to be a retraction of $X$ onto $A$ if $r\|_(A)= op("id")_(A)$. In this case, we say $A$ is a #strong[retract] of $X$.

]

#definition[Deformation Retraction][

  Let $X$ be a topological space and $A subset.eq X$. A #strong[deformation retraction] of $X$ onto $A$ is a homotopy from the identity map $op("id")_(X)$ to a retraction $r : X arrow.r A$. In other words, a continuous map $H : X times[0\,1]arrow.r X$ is said to be a deformation retraction of $X$ onto $A$ if

  - $H(x\,0)= x$ for all $x in X$;

  - $H(x\,1)in A$ for all $x in X$;

  - $H(a\,1)= a$ for all $a in A$.

  In this case, we say $A$ is a #strong[deformation retract] of $X$.

]

#definition[Strong Deformation Retraction][

  Let $X$ be a topological space and $A subset.eq X$. A deformation retraction $H : X times[0\,1]arrow.r X$ of $X$ onto $A$ is called a #strong[strong deformation retraction] if $H(x\,t)= x$ for all $x in A$ and $t in[0\,1]$. In this case, we say $A$ is a #strong[strong deformation retract] of $X$.

]

#example[$S^(n)$ is a Strong Deformation Retract of $RR^(n + 1) - { 0 }$][

  The map

  $
    F(x\,t)=(1 - t)x + t frac(x, parallel x parallel)
  $

  is a strong deformation retraction of $RR^(n + 1) - { 0 }$ onto $S^(n)$.

]

#example[A Deformation Retract which is not a Strong Deformation Retract][

  Consider $X$ to be the comb space

  $
    X = {(0 \, y) in RR^(2)  divides y in [ 0 \, 1 ]} union union.big_(n = 1)^(oo)  {(y / n \, y) in RR^(2)  divides y in [ 0 \, 1 ]}
  $

  and $A$ to be the subset

  $
    A = {( 0 \, y ) in RR^(2)  divides y in [ 0 \, 1 ]} = { 0 } times[0\,1].
  $

  Then the projection $op("pr")_(2) :(x\,y)mapsto(0\,y)$ is retraction of $X$ onto $A$. $op("pr")_(2)$ is homotopic to the constant map $c :(x\,y)mapsto(0\,0)$ via the homotopy

  $
    H_(1) : X times[0\,1] & arrow.r X\
    ((x\,y)\,t) & mapsto(0\,(1 - t)y)
  $

  The identity map $op("id")_(X)$ is homotopic to the constant map $c$ via the homotopy

  $
    H_(2) : X times[0\,1] & arrow.r X\
    ((x\,y)\,t) & mapsto((1 - t)x\,(1 - t)y)
  $

  Therefore, $op("pr")_(2)$ is homotopic to the identity map $op("id")_(X)$, which implies $A$ is a deformation retract of $X$. However, we can show that $A$ is not a strong deformation retract of $X$.

]

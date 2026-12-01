#import "@local/math-notes:0.4.0": *
#import "../lib/common.typ": *

= Covering spaces <covering-spaces>
== Covering Spaces <covering-spaces-1>
#definition[Category of Pointed Topological Spaces][

  The #strong[category of pointed topological spaces] $mathsf("Top")_(*)$ is the coslice category $({ * } \/ mathsf("Top"))$ defined explicitly as follows

  - $op("Obj")(mathsf("Top")_(*))$ is the class of all pairs $(X\,x)$, where $X$ is a topological space and $x in X$;

  - $op("Hom")_(mathsf("Top")_(*)) ((X\,x)\,(Y\,y))$ is the class of all continuous maps $f : X arrow.r Y$ such that $f(x)= y$.

  Morphisms in $mathsf("Top")_(*)$ are called #strong[based maps].

]

#definition[Covering][

  Let $X$ be a topological space. A #strong[covering] of $X$ is a continuous map

  $
    p : E arrow.r X
  $

  such that there exists a discrete space $D$ and for every $x in X$ an open neighborhood $U subset.eq X$, such that $p^(- 1) (U)= union.sq.big_(d in D) V_(d)$ and $p\|_(V_(d)) : V_(d)  arrow.r U$ is a homeomorphism for every $d in D$. Such open neighborhood $U$ is called a #strong[fundamental neighborhood] for $x$. The open sets $V_(d)$ are called #strong[sheets].

]

A based map $p :(E\,e)arrow.r(X\,x)$ is called a #strong[covering map] if $p : E arrow.r X$ is a covering.

A covering space is a fiber bundle with discrete fiber $D$, illustrated as follows

#commutative_diagram(
  $
    p^(- 1) (U) edge("rd", p, #right, ->) edge("rr", phi.alt, ->) &  & U times D edge("ld", p_(1), ->) \
    & U &
  $,
)

#example[Covering Map $RR arrow.r S^(1)$][

  Let $S^(1) = { z in CC divides\|z\|= 1 }$. The map

  $
    p : RR & arrow.r S^(1)\
    t & mapsto e^(2 pi i t)
  $

  is a covering map, which wraps $RR$ around $S^(1)$.

]

#proposition[Covering Map is Local Homeomorphism][

  The covering $p : E arrow.r X$ is a local homeomorphism.

] <covering-map-is-local-homeomorphism>

#corollary[Covering Map is Open Map][

  The covering $p : E arrow.r X$ is an open map.

] <covering-map-is-open-map>

#proof[

  Since #statement-link(<equivalent-definition-of-local-homeomorphism>)[local homeomorphisms are open maps], the result follows from @covering-map-is-local-homeomorphism.

]

Covering maps are local homeomorphisms, but the converse is not true in general.

#example[Sujective Local Homeomorphism which is not a Covering Map][

  Let $S^(1) = { z in CC divides\|z\|= 1 }$. The map

  $
    f : (0 \, 3 / 2) & arrow.r S^(1)\
    t & mapsto e^(2 pi i t)
  $

  is a sujective local homeomorphism, but not a covering map because fibers have different cardinalities:

  $
    f^(- 1) (i)= {1 / 4 \, 5 / 4}\,quad f^(- 1) (1)= { 1 } .
  $

]

The following proposition gives a sufficient condition for a local homeomorphism to be a covering map.

#proposition[

  If $f : Y arrow.r X$ is a surjective proper local homeomorphism between locally compact Hausdorff spaces, then $f$ is a finite covering map.

]

#proof[

  Let $x in X$ be any point and consider its preimage $f^(- 1) (x)$. This set is compact because $f$ is proper. And since $f$ is a local homeomorphism, it follows the set $f^(- 1) (x)$ is also discrete. Indeed, given any $y in f^(- 1) (x)$, there is a neighborhood $y in V$, such that $f\|_(V) : V arrow.r f(V)$ is a homeomorphism and in particular, $y$ is the only preimage of $x$ inside $V$. Combining these facts, we get that the preimage of $x$ is finite, say, $f^(- 1) (x)= {y_(1) \, dots.h \, y_(n) }$.

  Now, since $Y$ is Hausdorff, there are pairwise disjoint open neighborhoods $V_(i)$ of the $y_(i)$, and by shrinking them if necessary we can assume that for each $i\,f\|_(V_(i)) : V_(i)  arrow.r f (V_(i) )$ is a homeomorphism to an open subset of $X$ containing $x$. Now we'd like to do something like take $inter.big_(i)  f (V_(i) )$ to get an evenly covered neighborhood of $x$, but we have to worry about $f^(- 1) (inter.big_(i)  f (V_(i) ))$ not being wholly contained in $union.big_(i)  V_(i)$. So instead, take an open neighborhood $W$ of $x$ in $X$ such that $macron(W)$ is compact and contained in $inter.big_(i)  f (V_(i) )$ (this exists because $X$ is locally compact and Hausdorff), and let $U = W - f (f^(- 1) ( macron(W) ) - union.big_(i)  V_(i) )$. Then $U$ is the required evenly covered open neighborhood of $x$.

  Indeed, $U$ is open because $f (f^(- 1) ( macron(W) ) - union.big_(i)  V_(i) )$ is compact (by properness of $f$) and thus closed (since $X$ is Hausdorrf). And $x in U$ because $union.big_(i)  V_(i)$ contains all preimages of $x$. Finally, by construction, $f^(- 1) (U)$ is the disjoint union of the $f^(- 1) (U)inter V_(i)$, each of which is homeomorphically mapped onto $U$ by $f$.

]

#proposition[Covering Space over a Hausdorff Space is Hausdorff][

  Let $p : X arrow.r Y$ be a covering map. If $Y$ is Hausdorff, then $X$ is Hausdorff.

] <covering-space-over-Hausdorff>

#proof[

  Let $x_(1)\,x_(2)  in X$ with $x_(1)  eq.not x_(2)$. We show that they have disjoint open neighborhoods.

  First suppose $p(x_(1))eq.not p(x_(2))$. Since $Y$ is Hausdorff, there exist disjoint open neighborhoods

  $
    U_(1)  in.rev p(x_(1))\,#h(2em) U_(2)  in.rev p(x_(2)).
  $

  Then

  $
    p^(- 1) (U_(1))\,#h(2em) p^(- 1) (U_(2))
  $

  are disjoint open neighborhoods of $x_(1)$ and $x_(2)$, respectively.

  Now suppose $p(x_(1))= p(x_(2))= y$. Since $p$ is a covering map, there exists an evenly covered open neighborhood $U subset.eq Y$ of $y$. Thus

  $
    p^(- 1) (U)= product.co_(alpha in A) V_(alpha)\,
  $

  where each $V_(alpha)  subset.eq X$ is open and $p\|_(V_(alpha)): V_(alpha)  arrow.r U$ is a homeomorphism.

  Because $p\|_(V_(alpha))$ is injective, two distinct points of the same fiber cannot lie in the same sheet $V_(alpha)$. Hence $x_(1)$ and $x_(2)$ lie in two distinct sheets, say

  $
    x_(1)  in V_(alpha)\,#h(2em) x_(2)  in V_(beta)\,#h(2em) alpha eq.not beta .
  $

  But the sheets are pairwise disjoint, so $V_(alpha)$ and $V_(beta)$ are disjoint open neighborhoods of $x_(1)$ and $x_(2)$. Therefore, $X$ is Hausdorff.

]

#definition[Star Set][

  Let $mathsf("C")$ be a category and $x$ is an object of $mathsf("C")$. The #strong[star set] of $x$ in $mathsf("C")$ is defined as $op("St")(x)= op("Ob") (x \/ mathsf("C"))$.

]

#definition[Covering of Groupoid][

  Let $mathsf("E")$ and $mathsf("B")$ be two groupoids. A functor $p : mathsf("E") arrow.r mathsf("B")$ is a #strong[covering of groupoid] if it is surjective on objects and for each object $e$ of $mathsf("E")$, the map

  $
    p^(e) : op("St")(e) & arrow.r op("St")(p(e))\
    (e arrow.r^(gamma) e') & mapsto (p ( e ) arrow.r^(p(gamma)) p ( e' ))
  $

  is a bijection. In this case, the preimage of $theta in op("St")(p(e))$ under $p^(e)$ is denoted by $tilde(theta)^(e)$.

]

In this chapter, we assume all group actions on topological spaces are continuous.

#definition[Even Action][

  Let $G$ be a topological group acting continuously on a topological space $E$. The continuous action on $E$ is #strong[even] if one of the following equivalent conditions holds:

  + Each point $e in E$ has a neighborhood $U$ such that $g U inter U = nothing$ for all $g in G - { 1_(G) }$.

  + Each point $e in E$ has a neighborhood $U$ such that $U inter g U eq.not nothing$ implies $g = 1_(G)$.

  + Each point $e in E$ has a neighborhood $U$ such that if $g_(1)$ and $g_(2)$ are distinct elements of $G$, then $g_(1)  U inter g_(2)  U = nothing$.

]

#proposition[Even Actions Force the Acting Group to be Discrete][

  Let $G$ be a topological group acting continuously on a nonempty topological space $X$. Suppose that the action is even. Then $G$ is discrete.

] <even-action-forces-discrete-group>

#proof[

  Since $X eq.not nothing$, choose a point $x in X$. By evenness, we can choose an open neighborhood $U in.rev x$ such that

  $
    g U inter U eq.not nothing arrow.r.double.long g = 1_(G) .
  $

  Consider the orbit map

  $
    alpha_(x) : G & arrow.r X\,\
    g & mapsto g dot.op x .
  $

  Since the action is continuous, $alpha_(x)$ is continuous. Because $U$ is an open neighborhood of $x = alpha_(x) (1_(G))$, there exists an open neighborhood $W$ of $1_(G)$ in $G$ such that

  $
    alpha_(x) (W)= W x subset.eq U .
  $

  We claim that $W = { 1_(G) }$. Indeed, given any $g in W$, we have $g x in U$. On the other hand, since $x in U$, we also have $g x in g U$. Therefore

  $
    g U inter U eq.not nothing arrow.r.double.long g = 1_(G) .
  $

  So we have $W = { 1_(G) }$. Thus we see ${ 1_(G) }$ is open in $G$. Since left translation by any $g in G$ is a homeomorphism, every singleton

  $
    { g } = g { 1_(G) }
  $

  is also open. Therefore, $G$ is discrete.

]

If $rho : G arrow.r op("Aut")_(mathsf("Top")) (X)$ is an even action on $X$, then each subgroup $H lt.eq G$ also induces an even action on $X$ through the restriction $H arrow.r.hook G arrow.r op("Aut")_(mathsf("Top")) (X)$.

#proposition[$G arrow.cw.half E$ is Even $arrow.l.r.double$ $p : E arrow.r G without E$ is a Covering + $G arrow.cw.half E$ is Free][

  Let $G$ be a topological group acting continuously on a topological space $E$. Then $G arrow.cw.half E$ is an even action if and only if the quotient map $p : E arrow.r G without E$ is a covering and $G arrow.cw.half E$ is free.

] <relation-between-even-action-and-covering>

#proof[

  Suppose $G arrow.cw.half E$ is an even action. For each $x = G e in G without E$, choose a representative $e in G e$ such that $p(e)= x$. There exists a neighborhood $U$ of $e$ such that $g U inter U = nothing$ for all $g eq.not 1_(G)$. It is easy to check that $p^(- 1) (U)= union.sq.big_(g in G) g U$. Given any $g in G$, $p\|_(g U): g U arrow.r p(U)$ is a continuous surjection. For any $e_(1)\,e_(2)  in g U$, if $p\|_(g U) (e_(1))= p\|_(g U) (e_(2))$, then $e_(1) = g' e_(2)$ for some $g' in G$. Since $e_(1) = g' e_(2)  in g U inter g' g U$, we have $g' = 1_(G)$ and $e_(1) = e_(2)$. Therefore, $p\|_(g U)$ is a bijection. Since quotient maps $p : E arrow.r G without E$ are open, $p\|_(g U)$ is a homeomorphism, which implies $p : E arrow.r G without E$ is a covering. To show $G arrow.cw.half E$ is free, suppose $g in G$ and $x in X$ are such that $g dot.op x = x$. Then $x in g U inter U$ for some neighborhood $U$ of $x$. Since the action is even, $g = 1_(G)$.

  Suppose $p : E arrow.r G without E$ is a covering. For each $e in E$, choose a neighborhood $V$ of $p(e)$ such that $p^(- 1) (V) = union.sq.big_(d in D) U_(d)$ and $p\|_(U_(d)): U_(d)  arrow.r V$ are homeomorphisms. Supoose $U_(1)$ contains $e$. For any $g in G$, if there exists $u in U_(1)  inter g U_(1)$, then $g^(- 1) u in U_(1)$. Since $p(g^(- 1) u)= p(u)$ and $p\|_(U_(1))$ is injective, we have $g^(- 1) u = u$. Since $G arrow.cw.half E$ is free, $g = 1_(G)$. This shows $G arrow.cw.half E$ is an even action.

]

#definition[Hausdorff Even Action][

  Let $G$ be a topological group acting continuously on a topological space $E$. We say that the action is #strong[Hausdorff even] if the following two conditions hold:

  + The action is even.

  + If $x\,x' in E$ are not in the same $G$-orbit, then there exist open neighborhoods $U in.rev x$ and $U' in.rev x'$ such that

    $
      g U inter U' = nothing #h(2em) upright("for all ") g in G .
    $

]

In some literature, Hausdorff even actions are also called #strong[properly discontinuous] actions.

#lemma[

  Let a discrete group $Gamma$ act evenly on a $op("T")_(1)$ space $E$. Suppose that the orbit relation

  $
    cal(O) = {(g e\,e)in E times E divides g in Gamma\,med e in E }
  $

  is closed in $E times E$. Then for every compact subset $K subset.eq E$, the set

  $
    Gamma_(K) = { g in Gamma divides g K inter K eq.not nothing }
  $

  is finite.

] <even-action-with-closed-orbit-relation-is-compactly-finite>

#proof[

  Suppose, for contradiction, that $Gamma_(K)$ is infinite. For each $g in Gamma_(K)$, since $g K inter K eq.not nothing$, we can choose a point $x_(g)  in g K inter K$. And we can choose a point $e_(g)  in K$ such that

  $
    x_(g) = g e_(g) .
  $

  Define a map

  $
    F : Gamma_(K) & arrow.r K times K\
    g & mapsto(g e_(g)\,e_(g))
  $

  We first claim that $F$ is injective. Indeed, suppose $F(g)= F(h)$ for some $g\,h in Gamma_(K)$. Then

  $
    g e_(g) = h e_(h)  #h(2em) upright("and") #h(2em) e_(g) = e_(h) .
  $

  Since an even action is free, it follows that $g = h$. Thus $F$ is injective. Consequently,

  $
    A := F(Gamma_(K))= {(g e_(g)\,e_(g))divides g in Gamma_(K) }
  $

  is an infinite subset of the compact space $K times K$. By @properties-of-compact-space, every infinite subset of a compact space has a limit point. Therefore $A$ has a limit point $(x_(0)\,y_(0))in K times K$. Since $A subset.eq cal(O)$ and $cal(O)$ is closed, we have $(x_(0)\,y_(0))in cal(O)$. Thus there exists $g_(0)  in Gamma$ such that

  $
    x_(0) = g_(0)  y_(0) .
  $

  Choose an even neighborhood $U$ of $y_(0)$. Then $g_(0)  U times U$ is a neighborhood of $(x_(0)\,y_(0))$ in $E times E$. By @limit-points-and-subspaces, in the space $E times E$, $(x_(0)\,y_(0))$ is also a limit point of the subset $A subset.eq E times E$. From @properties-of-t1-space we know that $E times E$ is a $op("T")_(1)$ space. According to @properties-of-t1-space, since $A$ is a subset of the $op("T")_(1)$ space $E times E$ and $A$ has a limit point $(x_(0)\,y_(0))$, every neighborhood of $(x_(0)\,y_(0))$ in $E times E$ contains infinitely many points of $A$. In particular,

  $
    (g_(0)  U times U) inter A = (g_(0)  U times U) inter F(Gamma_(K))
  $

  is an infinite set. So it must be nonempty and we can assume there exists $z in (g_(0)  U times U) inter F(Gamma_(K))$. Then there exists a unique $g in Gamma_(K)$ such that $z = F(g)$. Note that

  $
    F(g)=(g e_(g)\,e_(g))in g_(0)  U times U .
  $

  We have $e_(g)  in U$ and $g e_(g)  in g_(0)  U$, which implies

  $
    g U inter g_(0)  U eq.not nothing .
  $

  Since $U$ is even, this forces $g = g_(0)$ and accordingly $z = F(g_(0))$. Therefore $(g_(0)  U times U) inter F(Gamma_(K))$ contains only one element, contradicting the fact that it is an infinite set. Thus $Gamma_(K)$ must be finite.

]

#proposition[Hausdorff Even Action is Proper][

  Suppose that a discrete topological group $Gamma$ acts on a topological space $E$. If $Gamma arrow.cw.half E$ is a Hausdorff even action, then:

  + the orbit space $Gamma without E$ is Hausdorff;

  + $E$ is Hausdorff;

  + the action $Gamma arrow.cw.half E$ is proper.

]

#proof[

  + This is a direct consequence of @hausdorff-criterion-for-orbit-spaces.

  + Since the action is even, the quotient map

    $
      p : E arrow.r Gamma without E
    $

    is a covering map. By part (i), $Gamma without E$ is Hausdorff. Hence $E$ is Hausdorff by @covering-space-over-Hausdorff.

  + By @equivalent-definition-of-proper-action-on-Hausdorff-space, it suffices to show that for every compact subset $K subset.eq E$, the set

    $
      Gamma_(K) = { g in Gamma divides g K inter K eq.not nothing }
    $

    is compact. Since $Gamma$ is discrete, this is equivalent to showing that $Gamma_(K)$ is finite. Let

    $
      cal(O) := {(g e\,e)in E times E divides g in Gamma\,med e in E }
    $

    be the orbit relation and

    $
      Delta_(Gamma without E) := {(x\,x)in(Gamma without E)times(Gamma without E)divides x in Gamma without E }
    $

    be the diagonal in $(Gamma without E)times(Gamma without E)$. Since $Gamma without E$ is Hausdorff, the diagonal $Delta_(Gamma without E)$ is closed. Note that

    $
      cal(O) =(p times p)^(- 1) (Delta_(Gamma without E))
    $

    is the preimage of a closed set under the continuous map $p times p : E times E arrow.r(Gamma without E)times(Gamma without E)$. So $cal(O)$ is closed in $E times E$. According to @even-action-with-closed-orbit-relation-is-compactly-finite, $Gamma_(K)$ must be finite, which completes the proof that the action is proper.

]

#definition[$G$-principal Covering][

  A #strong[$G$-principal covering] consists of a covering $p : E arrow.r X$ and a even group action of $G$ on $E$ such that $p(g dot.op e)= p(e)$ for any $(g\,e)in G times E$ and such that the induced action on each fiber $p^(- 1) (x)$ is transitive.

]

#proposition[

  Let $G arrow.cw.half E$ be an even continuous topological group action. If $p : E arrow.r G without E$ is a covering, it is a $G$-principal covering. So @relation-between-even-action-and-covering can be restated as follows:

  $
    G arrow.cw.half E upright(" is an even action ") arrow.l.r.double p : E arrow.r G without E upright(" is a ") G upright("-principal covering") .
  $

]

#proof[

  Suppose $p : E arrow.r G without E$ is a covering. For any $e in E$, and $g in G$, we have $p(e)= p(g e)= G e$. Since for any $x in G without E$, $p^(- 1) (x)= G e$ for some $e in E$, it is clear that $G arrow.cw.half p^(- 1) (x)$ is transitive. Thus we show that $p : E arrow.r G without E$ is a $G$-principal covering.

]

#proposition[

  A $G$-principal covering $p : E arrow.r X$ induces a homeomorphism $G without E arrow.r^(tilde.op) X$.

]

#proof[

  According to @universal-property-of-quotient-space, since $G e_(1) = G e_(2)  arrow.r.double.long p(e_(1))= p(e_(2))$, there exists a unique surjective continuous map $macron(p) : G without E arrow.r X$ such that the following diagram commutes

  #commutative_diagram(
    $
      E edge("r", p quad, ->) edge("d", pi, #right, ->) & X \
      G without E edge("ru", exists ! macron(p), #right, "-->")
    $,
  )

  Next we show that $macron(p)$ is injective. Suppose $G e_(1)\,G e_(2)  in G without E$ are such that $macron(p)(G e_(1))= macron(p)(G e_(2))$. Then we have $p(e_(1))= p(e_(2))$. Since $p$ is a $G$-principal covering, there exists $g in G$ such that $e_(2) = g e_(1)$, which implies $G e_(1) = G e_(2)$. Hence $macron(p)$ is injective.

  Finally, we show that $macron(p)$ is an open map. Since $p$ is an open map, for any open set $U$ in $G without E$, we have

  $
    macron(p)(U)= macron(p) compose pi (pi^(- 1) ( U )) = p (pi^(- 1) ( U ))
  $

  is open in $X$. Therefore, $macron(p)$ is a homeomorphism.

]

== Lifting Properties <lifting-properties>
#definition[Lifting][

  Let $p : E arrow.r X$ and $f : Y arrow.r X$ be continuous maps. A lifting of $f$ along $p$ is a continuous map $tilde(f) : Y arrow.r E$ such that the following diagram commutes

  #commutative_diagram(
    $
      & E edge("d", p, ->) \
      Y edge("ur", tilde(f), ->) edge("r", f, #right, ->) & X
    $,
  )

]

#lemma[

  Let $p : E arrow.r X$ be a covering. Then the diagonal $D = {(e\,e)in E times E divides e in E }$ is open and closed in $Z = {(e_(1)\,e_(2))in E times E divides p(e_(1))= p(e_(2))}$.

] <lemma-for-uniqueness-of-liftings>

#proof[

  Given any $(e\,e)in D$, suppose $U$ is a fundamental neighborhood of $p(e)$ and $V_(e)$ is the corresponding sheet such that $p\|_(V_(e)) : V_(e)  arrow.r U$ is a homeomorphism. Then for any $e_(1)\,e_(2)  in V_(e)$, we have

  $
    p(e_(1))= p(e_(2))arrow.r.double.long e_(1) = e_(2)\,
  $

  which implies $Z inter (V_(e)  times V_(e) ) = W_(e)$ is contained in $D$. Note $W_(e)$ is an open neighborhood of $(e\,e)$ in $Z$. We see $D$ is open in $Z$.

  Given any $(e_(1)\,e_(2))in Z - D$, suppose $U$ is a fundamental neighborhood of $p(e_(1))= p(e_(2))$ and $V_(e_(1))$ and $V_(e_(2))$ are the sheets such that $p\|_(V_(e_(1))) : V_(e_(1)) arrow.r U$, $p\|_(V_(e_(2))) : V_(e_(2)) arrow.r U$ are a homeomorphisms. Since $e_(1)  eq.not e_(2)$, we have $V_(e_(1)) inter V_(e_(2)) = nothing$ and $(V_(e_(1)) times V_(e_(2))) inter D = nothing$. Hence $Z inter (V_(e_(1)) times V_(e_(2)))$ is contained in $Z - D$. Note that $Z inter (V_(e_(1)) times V_(e_(2)))$ is an open neighborhood of $(e_(1)\,e_(2))$ in $Z$. This shows that $Z - D$ is also open.

]

#proposition[Uniqueness of Liftings][

  Let $p : E arrow.r X$ be a covering and $f : Y arrow.r X$ be a continuous map. Suppose $Y$ is connected. If $tilde(f)_(1)\,tilde(f)_(2) : Y arrow.r E$ be liftings of $f : Y arrow.r X$ such that $tilde(f)_(1) (y^(*))= tilde(f)_(2) (y^(*))$ for some $y^(*) in Y$, then $tilde(f)_(1) = tilde(f)_(2)$.

  #commutative_diagram(
    $
      { * } edge("r", c_(e^(*)), "hook->") edge("d", c_(y^(*)), #right, "hook->") & E edge("d", p, ->) \
      Y edge("r", f, #right, ->) edge("ru", tilde(f), "-->") & X
    $,
  )

  In other words, given that the outer square of the diagram commutes, if there exists a diagonal arrow $tilde(f) : Y arrow.r E$ such that the whole diagram commutes, then $tilde(f)$ is unique.

] <uniqueness-of-liftings>

#proof[

  Suppose $Z = {(e_(1)\,e_(2))in E times E divides p(e_(1))= p(e_(2))}$ and $D = {(e\,e)in E times E divides e in E }$. We can define a continuous map

  $
    g : Y & arrow.r Z\
    y & mapsto (tilde(f)_(1) ( y ) \, tilde(f)_(2) ( y ))
  $

  By assumption, $g(y^(*))in D$, which guarantees $g^(- 1) (D)$ is nonempty. By @lemma-for-uniqueness-of-liftings, we see $g^(- 1) (D)$ is open and closed in $Y$. If $Y$ is connected, then $g^(- 1) (D)= Y arrow.r.double.long g(Y)subset.eq D$. In other words, we have

  $
    {(tilde(f)_(1) ( y ) \, tilde(f)_(2) ( y )) divides y in Y} subset.eq {(e\,e)in E times E divides e in E } .
  $

  Therefore, we show that $tilde(f)_(1) = tilde(f)_(2)$.

]

#definition[Homotopy Lifting Property][

  Define the inclusion $iota_(0) : Y arrow.r Y times I\,y mapsto(y\,0)$, namely $iota_(0) = op("id") times c_(0)$. A map $p : E arrow.r X$ has the #strong[homotopy lifting property] for the space $Y$ if the following holds:

  - for each homotopy $f_(bullet) : Y times I arrow.r X$, and

  - for each map $tilde(f)_(0) : Y arrow.r E$ that lifts $f_(0) := f_(bullet)  compose iota_(0)$, i.e. satisfies $p compose tilde(f)_(0) = f_(bullet)  compose iota_(0) = f_(0)$,

  there exists a homotopy $tilde(f)_(bullet) : Y times I arrow.r E$ with $p compose tilde(f)_(bullet) = f_(bullet)$ and $tilde(f)_(bullet)  compose iota_(0) = tilde(f)_(0)$. In other words, homotopy lifting property means that whenever the outer square of the following diagram commutes, there exists a diagonal arrow $tilde(f)_(bullet) : Y times I arrow.r E$ such that the whole diagram commutes.

  #commutative_diagram(
    $
      Y edge("r", tilde(f)_(0), ->) edge("d", iota_(0), #right, "hook->") & E edge("d", p, ->) \
      Y times I edge("r", f_(bullet), #right, ->) edge("ru", tilde(f)_(bullet), "-->") & X
    $,
  )

  We call $tilde(f)_(bullet)$ a lifting of $f_(bullet)$ with initial condition $tilde(f)_(0)$. The map $p$ is called a #strong[fibration] if it has the homotopy lifting property for all spaces.

]

#theorem[Covering is Fibration][

  A covering $p : E arrow.r B$ is a fibration. Moreover, the homotopy lifting is unique.

]

#proof[

  First we can show homotopy lifting is unique if it exists. Suppose there exist two homotopies $tilde(f)_(bullet)$ and $tilde(g)_(bullet)$ either of which lifts $f_(bullet)$ with initial condition $tilde(f)_(0)$. Then we have the following commutative diagram.

  #commutative_diagram(
    $
      { y } edge("r", i_(y), "hook->") edge("d", iota_(0), #right, "hook->") & Y edge("r", tilde(f)_(0), ->) edge("d", iota_(0), #right, "hook->") & E edge("d", p, ->) \
      { y } times I edge("r", i_(y), #right, "hook->") & Y times I edge("r", f_(bullet), #right, ->) edge("ru", tilde(f)_(bullet), "-->") & X
    $,
  )

  Since ${ y } times I$ is connected, according to the uniqueness of liftings, we see $tilde(f)_(bullet)  compose i_(y) = tilde(g)_(bullet)  compose i_(y)$. Note that $y$ is arbitrary, we have $tilde(f)_(bullet) = tilde(g)_(bullet)$.

]

Taking $Y = { * }$ in the homotopy lifting property gives the following corollary.

#corollary[Unique Path Lifting][

  Let $p :(E\,e)arrow.r(X\,x)$ be a covering. A path $gamma : I arrow.r X$ with $gamma(0)= x$ lifts uniquely to a path $tilde(gamma) : I arrow.r E$ such that $tilde(gamma)(0)= e$ and $p compose tilde(gamma) = gamma$. We may use $tilde(gamma)^(e)$ to denote this unique lifting if we want to emphasize the starting point $e$.

  #commutative_diagram(
    $
      { * } edge("r", c_(e), "hook->") edge("d", c_(0), #right, "hook->") & E edge("d", p, ->) \
      I edge("r", gamma, #right, ->) edge("ru", tilde(gamma), "-->") & X
    $,
  )

]

#proof[

  We can also prove it independently. Suppose $cal(F) = {U_(alpha) }_(alpha in A)$ is a collection of fundamental neighborhoods such that $union_(alpha in A) U_(alpha) = X$. Let $f : I arrow.r X$ be a path with $f(0)= x$. Then ${f^(- 1) ( U_(alpha) )}_(alpha in A)$ is an open cover of $I$, so has a finite subcover ${f^(- 1) ( U_(i) )}_(i = 1)^(m)$. Let $0 = t_(0) < t_(1) < dots.h.c < t_(n) = 1$ be such that $f([t_(k - 1)\,t_(k)])subset.eq U_(i_(k))$ where $1 lt.eq i_(k)  lt.eq m$. \ We will construct a sequence of maps $tilde(f)_(k) :[t_(k - 1)\,t_(k)]arrow.r E$ by induction on $k$. Suppose $k = 0$. Note that $f(0)= x in U_(i_(0))$ and there exists a homeomorphism $p\|_(V_(0)) : E supset.eq V_(0)  arrow.r U_(i_(0))$ such that $p\|_(V_(0)) (e)= x$. We can define $tilde(f)_(0) = (p\|_(V_(0)))^(- 1) compose f\|_([t_(0)\,t_(1)])$ and check that $tilde(f)_(0)$ is a lifting of $f\|_([t_(0)\,t_(1)])$ such that $tilde(f)_(0) (0)= e$. \ Suppose we have constructed $tilde(f)_(0)\,tilde(f)_(1)\,dots.h.c\,tilde(f)_(k - 1)$. Note that $f(t_(k))= p (tilde(f)_(k - 1) ( t_(k) )) in U_(i_(k))$ and there exists a homeomorphism $p\|_(V_(k)) : E supset.eq V_(k)  arrow.r U_(i_(k))$ such that $p\|_(V_(k)) (tilde(f)_(k - 1) ( t_(k) )) = f(t_(k))$. We can define $tilde(f)_(k) = (p\|_(V_(k)))^(- 1) compose f\|_([t_(k)\,t_(k + 1)])$ and check that $tilde(f)_(k)$ is a lifting of $f\|_([t_(k)\,t_(k + 1)])$ such that $tilde(f)_(k) (t_(k))= tilde(f)_(k - 1) (t_(k))$. \ By defining

  $
    tilde(f)(t)= tilde(f)_(k) (t)upright(" for ") t_(k)  lt.eq t lt.eq t_(k + 1)\,
  $

  we can connect the sequence of maps $tilde(f)_(k)$ to get a path $tilde(f) : I arrow.r E$ such that $tilde(f)(0)= e$ and $p compose tilde(f) = f$. Since $I$ is connected, we know $tilde(f)$ is unique.

]

#proposition[Lifting of Homotopic Paths][

  Let $p :(E\,e)arrow.r(X\,x)$ be a covering. If $gamma_(0)  tilde.op gamma_(1) : I arrow.r X$ are homotopic paths that both start from $x$, then the lifted paths $tilde(gamma)_(0)\,tilde(gamma)_(1) : I arrow.r E$ that both start at $e$ are also homotopic. Moreover, if $gamma_(0)\,gamma_(1)$ have the same end point, then $tilde(gamma)_(0)\,tilde(gamma)_(1)$ also have then same end point. \ Define

  $
    eta(s\,t)= cases(delim: "{", e & upright("if ") s = 0 upright(" and ") 0 lt.eq t lt.eq 1, tilde(gamma)_(0) (s) & upright("if ") 0 lt.eq s lt.eq 1 upright(" and ") t = 0, tilde(gamma)_(1) (s) & upright("if ") 0 lt.eq s lt.eq 1 upright(" and ") t = 1, )
  $

  Given that the outer square of the following diagram commutes, there exists a unique diagonal arrow $tilde(gamma)_(bullet) : I times I arrow.r E$ such that the whole diagram commutes.

  #commutative_diagram(
    $
      ({ 0 } times I)union(I times partial I) edge("r", eta, ->) edge("d", i, #right, "hook->") & E edge("d", p, ->) \
      I times I edge("r", gamma_(bullet), #right, ->) edge("ru", tilde(gamma)_(bullet), "-->") & X
    $,
  )

] <Lifting>

#proof[

  We have the following diagram

  #commutative_diagram(
    $
      I edge("d", iota_(0), #right, "hook->") edge("r", g compose iota_(0), ->) & ({ 0 } times I)union(I times partial I) edge("r", eta, ->) edge("d", i, #right, "hook->") & E edge("d", p, ->) \
      I times I edge("r", g, #right, ->) & I times I edge("r", gamma_(bullet), #right, ->) edge("ru", tilde(gamma)_(bullet), "-->") & X
    $,
  )

  where the two squares are commutative. The $(g compose iota_(0)\,g)$ is an isomorphism from $iota_(0)$ to $i$, which is illustrated as follows

  #figure(image("../images/covering-spaces/geometric-diagram-02.pdf"))

  The homeomorphism $g$ maps the leftmost square to the rightmost square, and its restriction to $I times { 0 }$ is also a homeomorphism which maps the orange line within the leftmost square to the orange line within the rightmost square. \ Suppose the unique homotopy lifting of $gamma_(bullet)  compose g$ is $h : I times I arrow.r E$, then we can take $tilde(gamma)_(bullet) = h compose g^(- 1)$ and check that it is a homotopy lifting of $gamma_(bullet)$ that makes the whole diagram commute. Suppose there exists another homotopy lifting $tilde(gamma)'_(bullet)$ of $gamma_(bullet)$. Then by the uniqueness of $h$ we have $tilde(gamma)'_(bullet)  compose g = tilde(gamma)_(bullet)  compose g = h$, which implies $tilde(gamma)'_(bullet) = tilde(gamma)_(bullet)$.

]

@uniqueness-of-liftings assert that under the assumption that $Y$ is connected, the lifting of $f :(Y\,y)arrow.r(X\,x)$ is unique if it exists. However, the connectedness of $Y$ is not necessary to guarantee the existence of lifting. The following proposition gives a sufficient condition for lifting to exist.

#corollary[Covering of Spaces Induces Covering of Groupoids][

  If $p : E arrow.r X$ is a covering of spaces, then $p_(*) : Pi_(1) (E)arrow.r Pi_(1) (X)$ is a covering of groupoid.

] <space-covering-induces-groupoid-covering>

#proof[

  This a corollary of @Lifting. Suppose $p : E arrow.r X$ is a covering of spaces and $p_(*) : Pi_(1) (E)arrow.r Pi_(1) (X)$ is the induced functor between fundamental groupoids. It is clear that $p_(*)$ is surjective on objects. Given any $e in E$, we have to prove the map $p_(*)^(e) : op("St")(e)arrow.r op("St")(p(e))$ is a bijection. Let's define

  $
    q^(e) : op("St")(p(e)) & arrow.r op("St")(e)\
    [gamma] & mapsto[tilde(gamma)^(e)]
  $

  which is well-defined since homotopic paths with the same starting point lift to homotopic paths with the same starting point. Then we can check that

  $
    p_(*)^(e)  compose q^(e) ([gamma])= p([tilde(gamma)^(e)])=[p compose tilde(gamma)^(e)]=[gamma]
  $

  and

  $
    q^(e)  compose p_(*)^(e) ([gamma])= q^(e) ([p compose gamma])= [(accent(p compose gamma, ̃))^(e) ] =[gamma]\,
  $

  where $(accent(p compose gamma, ̃))^(e) = gamma$ holds since $gamma$ is a lifting of $p compose gamma$ starting at $e$.

]

#proposition[Lifting Criterion][

  Given a covering $p : (E \, e) arrow.r (X \, x)$ and a continuous map $f : (Y \, y) arrow.r (X \, x)$ with $Y$ connected and locally path-connected, a lift $tilde(f) : (Y \, y) arrow.r (E \, e)$ of $f$ exists if and only if $f_(*) (pi_(1)  (Y \, y)) subset.eq p_(*) (pi_(1)  (E \, e))$.

  #commutative_diagram(
    $
      { * } edge("r", c_(e), "hook->") edge("d", c_(y), #right, "hook->") & E edge("d", p, ->) \
      Y edge("r", f, #right, ->) edge("ru", tilde(f), "-->") & X
    $,
  )

] <lifting-criterion>

#proof[

  First note that $Y$ is path-connected because $Y$ is both connected and locally path-connected. If such lift $tilde(f)$ exists, then for any $f_(*) ([gamma])in f_(*) (pi_(1)  (Y \, y))$, we have

  $
    f_(*) ([gamma])=[f compose gamma]=[p compose tilde(f) compose gamma]= p_(*) (tilde(f)_(*) ( [ gamma ] )) = p_(*) ([tilde(f) compose gamma]) in p_(*) (pi_(1) ( E \, e ))\,
  $

  which implies $f_(*) (pi_(1)  (Y \, y)) subset.eq p_(*) (pi_(1)  (E \, e))$.

  For the converse, define a map

  $
    tilde(f) : Y & arrow.r E\
    y' & mapsto accent(f compose gamma, ̃)(1)
  $

  where $gamma$ is a path from $y$ to $y'$, and $accent(f compose gamma, ̃)$ is the unique lifting of $f compose gamma$ with initial condition $e$. To show that $f$ is well-defined, we need to show that $f(y')$ does not depend on the choice of $gamma$. Suppose $gamma_(1)$ and $gamma_(2)$ are two paths from $y$ to $y'$. Since $f_(*) (pi_(1)  (Y \, y)) subset.eq p_(*) (pi_(1)  (E \, e))$ and $gamma_(1)  dot.op gamma_(2)^(-) in pi_(1)  (Y \, y)$, there exists a loop $psi$ based at $e$ such that

  $
    [p compose psi]= [f compose (gamma_(1)  dot.op gamma_(2)^(-))] = [(f compose gamma_(1) ) dot.op (f compose gamma_(2) )^(-)] .
  $

  Suppose $psi = psi_(1)  dot.op psi_(2)^(-)$. Then we see that $[psi_(1) ] = [accent(f compose gamma_(1), ̃)]$ and $[psi_(2) ] = [accent(f compose gamma_(2), ̃)]$. Therefore, we have $accent(f compose gamma_(1), ̃)(1)= accent(f compose gamma_(2), ̃)(1)= psi (1 / 2)$. This shows that $tilde(f)$ is well-defined.

  To see that $tilde(f)$ is continuous, let $U subset.eq X$ be an open neighborhood of $f(y)$ having a lift $tilde(U) subset.eq tilde(X)$ containing $tilde(f)(y)$ such that $p : tilde(U) arrow.r U$ is a homeomorphism. Choose a path-connected open neighborhood $V$ of $y$ with $f(V)subset.eq U$. For paths from $y_(0)$ to points $y'  in V$ we can take a fixed path $gamma$ from $y_(0)$ to $y$ followed by paths $eta$ in $V$ from $y$ to the points $y'$. Then the paths $(f compose gamma)dot.op(f compose eta)$ in $X$ have lifts $(accent(f compose gamma, ̃))dot.op(accent(f compose eta, ̃))$ where $accent(f compose eta, ̃) = p^(- 1) compose f compose eta$ and $p^(- 1) : U arrow.r tilde(U)$ is the inverse of $p : tilde(U) arrow.r U$. Thus $tilde(f)(V)subset.eq tilde(U)$ and $tilde(f)\|_(V)= p^(- 1) compose f$, hence $tilde(f)$ is continuous at $y$.

]

== Embedding of Fundamental Group <embedding-of-fundamental-group>
Given a covering $p :(E\,e)arrow.r(X\,x)$, the fundamental group $pi_(1) (E\,e)$ can be embedded into the fundamental group $pi_(1) (X\,x)$ because each loop in $E$ based at $e$ can be projected to a loop in $X$ based at $x$. However, not all loops in $X$ based at $x$ can be lifted to loops in $E$ based at $e$. In general, a loop in $X$ based at $x$ will be lifted to a path connected two points in the fiber $p^(- 1) (x)$, which actually gives a group action of $pi_(1) (X\,x)$ on the fiber $p^(- 1) (x)$ and we will see that in the next section.

#corollary[Fundamental Group Embedding for Covering Spaces][

  Suppose $p :(E\,e)arrow.r(X\,x)$ is a covering. Then $p_(*) : pi_(1) (E\,e)arrow.r pi_(1) (X\,x)$ is a monomorphism. The image $p_(*) (pi_(1) (E\,e))$ consists of all equivalent classes of loops in $X$ that lift to loops in $E$ based at $e$.

] <GroupEmbedding>

#proof[

  According to @space-covering-induces-groupoid-covering, $p^(e) : op("St")(e)arrow.r op("St")(p(e))$ is a bijection. Note that $p_(*) : pi_(1) (E\,e)arrow.r pi_(1) (X\,x)$ as a map between sets is the restriction of $p^(e)$ to $pi_(1) (E\,e)$. Therefore it is injective, which implies $p_(*)$ is a monomorphism between groups.

]

#lemma[

  Let $p : E arrow.r X$ be a covering. Let $psi_(1)$ and $psi_(2)$ be paths in $E$ starting from $e$ and $gamma_(1) = p compose psi_(1)$ and $gamma_(2) = p compose psi_(2)$ be their projections to $X$. Then $psi_(1) (1)= psi_(2) (1)$ if and only if $gamma_(1) (1)= gamma_(2) (1)$ and $[gamma_(1)  dot.op gamma_(2)^(-)] in p_(*) (pi_(1) ( E \, e ))$.

] <lemma-monodromy-action-same-image>

#proof[

  If $psi_(1) (1)= psi_(2) (1)$, then $p_(*) ([psi_(1)  dot.op psi_(2)^(-)]) = [p_(*) ( psi_(1) ) dot.op p_(*) ( psi_(2)^(-) )] = [gamma_(1)  dot.op gamma_(2)^(-)]$. Conversely, by @GroupEmbedding, we can lift the loop $gamma_(1)  dot.op gamma_(2)^(-)$ to a loop $xi$ in $E$ based at $e$. Since for any $t in[0\,1]$,

  $
    p compose xi (1 / 2 t) = gamma_(1)  dot.op gamma_(2)^(-) (1 / 2 t) = gamma_(1) (t)\,
  $

  we see both $xi (1 / 2 t)$ and $psi_(1) (t)$ are liftings of $gamma_(1)$ starting from $e$, which implies $xi(1 / 2)= psi_(1) (1)$. Note $xi^(-)$ is a lift of $(gamma_(1)  dot.op gamma_(2)^(-))^(-) = gamma_(2)  dot.op gamma_(1)^(-)$. For any $t in[0\,1]$, we have

  $
    p compose xi^(-) (1 / 2 t) = gamma_(2)  dot.op gamma_(1)^(-) (1 / 2 t) = gamma_(2) (t).
  $

  Therefore, both $xi^(-) (1 / 2 t)$ and $psi_(2) (t)$ are liftings of $gamma_(2)$ originating from $e$, which implies $xi^(-) (1 / 2) = psi_(2) (1)$. Since $xi (1 / 2) = xi^(-) (1 / 2)$, this demonstrates that $psi_(1) (1)= psi_(2) (1)$.

]

#proposition[Change Basepoint in Fiber (Groupoid Version)][

  Let $p : mathsf("E") arrow.r mathsf("B")$ be a covering of groupoid with $mathsf("E")$ being connected. Suppose $e_(1)\,e_(2)$ are two objects of $mathsf("E")$ such that $p(e_(1))= p(e_(2))= x$, then $p(op("Aut")_(mathsf("E")) (e_(1)))$ and $p(op("Aut")_(mathsf("E")) (e_(2)))$ are conjugate subgroups in $op("Aut")_(mathsf("B")) (x)$. This gives a bijection between $p^(- 1) (x)$ and the conjugacy class of the subgroup $p(op("Aut")_(mathsf("E")) (e_(1)))$ in $op("Aut")_(mathsf("B")) (x)$.

  $
    p^(- 1) (x) & arrow.r op("Cl")(p(op("Aut")_(mathsf("E")) (e_(1))))\
    e & mapsto p(op("Aut")_(mathsf("E")) (e))
  $

] <change-basepoint-in-fiber-groupoid-version>

#proof[

  Since $mathsf("E")$ is connected, there exists a arrow $gamma$ in $mathsf("E")$ from $e_(1)$ to $e_(2)$. Then we have a commutative diagram

  #commutative_diagram(
    $
      op("Aut")_(mathsf("E")) (e_(1)) edge("r", p, ->) edge("d", gamma compose(-)compose gamma^(- 1), #right, ->) & op("Aut")_(mathsf("B")) (x) edge("d", p(gamma)compose(-)compose p(gamma)^(- 1), ->) \
      op("Aut")_(mathsf("E")) (e_(2)) edge("r", p, #right, ->) & op("Aut")_(mathsf("B")) (x)
    $,
  )

  This implies $p(gamma)p(op("Aut")_(mathsf("E")) (e_(1)))p(gamma)^(- 1)subset.eq p(op("Aut")_(mathsf("E")) (e_(2)))$. Similarly, we have a commutative diagram

  #commutative_diagram(
    $
      op("Aut")_(mathsf("E")) (e_(2)) edge("r", p, ->) edge("d", gamma^(- 1) compose(-)compose gamma, #right, ->) & op("Aut")_(mathsf("B")) (x) edge("d", p(gamma)^(- 1)compose(-)compose p(gamma), ->) \
      op("Aut")_(mathsf("E")) (e_(1)) edge("r", p, #right, ->) & op("Aut")_(mathsf("B")) (x)
    $,
  )

  This implies $p(gamma)^(- 1)p(op("Aut")_(mathsf("E")) (e_(2)))p(gamma)subset.eq p(op("Aut")_(mathsf("E")) (e_(1)))$. Therefore, we have $p(gamma)p(op("Aut")_(mathsf("E")) (e_(1)))p(gamma)^(- 1)= p(op("Aut")_(mathsf("E")) (e_(2)))$. The bijective property is clear from $p$ is bijective on star sets.

]

#corollary[Change Basepoint in Fiber][

  Let $E$ be a path-connected topological space and $p : E arrow.r X$ be a covering. Suppose $x in X$ and $e_(1)\,e_(2)  in p^(- 1) (x)$. Then we have a bijection between the fiber over $x$ and the conjugacy class of the subgroup $p_(*) (pi_(1) (E\,e_(1)))$ in $pi_(1) (X\,x)$.

  $
    Psi : p^(- 1) (x) & arrow.r^(tilde.op) op("Cl")(p_(*) (pi_(1) (E\,e_(1))))\
    e & mapsto p_(*) (pi_(1) (E\,e))
  $

  If $gamma$ is a path in $E$ from $e_(1)$ to $e_(2)$, then

  $
    p_(*) ([gamma])p_(*) (pi_(1) (E\,e_(1)))p_(*) ([gamma])^(- 1)= p_(*) (pi_(1) (E\,e_(2))).
  $

  And we have

  $
    p_(*) ([gamma])in op("N")_(pi_(1) (X\,x)) (p_(*) (pi_(1) (E\,e_(1))))arrow.l.r.double p_(*) (pi_(1) (E\,e_(1)))= p_(*) (pi_(1) (E\,e_(2))).
  $

] <corollary-change-basepoint-in-fiber>

#proof[

  This is a direct consequence of @change-basepoint-in-fiber-groupoid-version. We can also resort to @stabilizer-of-monodromy-action which states that

  $
    p_(*) (pi_(1) (E\,e_(2)))= op("Stab")_(pi_(1) (X\,x)) (e_(2))= op("Stab")_(pi_(1) (X\,x)) (p_(*) ( [ gamma ] ) e_(1) ) = p_(*) ([gamma])op("Stab")_(pi_(1) (X\,x)) (e_(1))p_(*) ([gamma])^(- 1).
  $

  For the last statement on normalizer, we have

  $
    p_(*) ([gamma])in op("N")_(pi_(1) (X\,x)) (Psi(e_(1)))arrow.l.r.double Psi(e_(1))= p_(*) ([gamma])Psi(e_(1))p_(*) ([gamma])^(- 1)arrow.l.r.double Psi(e_(1))= Psi(e_(2)).
  $

]

== Monodromy Action <monodromy-action>
=== Monodromy Action on Fibers <monodromy-action-on-fibers>
#definition[Monodromy Action (Groupoid Version)][

  Let $p : mathsf("E") arrow.r mathsf("B")$ be a covering of groupoids. The #strong[monodromy of the covering $p$] is a functor $op("Fib")_(mathsf("E")) : mathsf("B") arrow.r mathsf("Set")$ defined as follows

  #functor_diagram(
    F: $op("Fib")_(E)$,
    C: $mathsf("B")$,
    D: $mathsf("Set")$,
    X: $x$,
    Y: $y$,
    g: $gamma$,
    FX: $p^(- 1) (x)$,
    FY: $p^(- 1) (y)$,
    Fg: $op("Fib")_(mathsf("E")) (gamma)$,
    FX_e: $e$,
    FY_e: $e'$,
  )

  where $e'$ is the target of the morphism $tilde(gamma)^(e) =(p^(e))^(- 1) (gamma)in op("St")(e)$.

]

If we restricts $op("Fib")_(mathsf("E"))$ to one object $x in mathsf("B")$, then we get a group action $op("Aut")_(mathsf("B")) (x)arrow.r op("Aut")_(mathsf("Set")) (p^(- 1) (x))$, which can also be written as

$
  op("Aut")_(mathsf("B")) (x)times p^(- 1) (x) & arrow.r p^(- 1) (x)\
  (gamma\,e) & mapsto gamma dot.op e := op("Fib")_(mathsf("E")) (gamma)(e)
$

#proposition[Stabilizer of Monodromy Action (Groupoid Version)][

  Let $p : mathsf("E") arrow.r mathsf("B")$ be a covering of groupoids. Given any $x in op("Ob") (mathsf("B"))$ and $e in p^(- 1) (x)$, we have $op("Stab")_(op("Aut")_(mathsf("B")) (x)) (e)= p(op("Aut")_(mathsf("E")) (e))$ and the following $op("Aut")_(mathsf("B")) (x)$-set isomorphism

  $
    op("Aut")_(mathsf("B")) (x)\/p(op("Aut")_(mathsf("E")) (e)) & arrow.r^(tilde.op) op("Aut")_(mathsf("B")) (x)e\
    gamma p(op("Aut")_(mathsf("E")) (e)) & mapsto gamma dot.op e
  $

] <monodromy-action-isomorphism-groupoid-version>

#proposition[Lifting Criterion (Groupoid Version)][

  Given a covering of connected groupoids $p : mathsf("E") arrow.r mathsf("B")$ and a functor $f : mathsf("Y") arrow.r mathsf("B")$ with $mathsf("Y")$ being a connected groupoid. Choose a base point $y in op("Ob")(mathsf("Y"))$ and $e in op("Ob")(mathsf("E"))$ such that $f(y)= p(e)$. Then the followings are equivalent:

  - $f (op("Aut")_(mathsf("Y")) ( y )) subset.eq p (op("Aut")_(mathsf("E")) ( e ))$

  - If the outer square of the following diagram commutes, then there exists a functor $tilde(f) : mathsf("Y") arrow.r mathsf("E")$ such that the whole diagram commutes.

    #commutative_diagram(
    $
      sans(upright(upright(1))) edge("r", c_(e), "hook->") edge("d", c_(y), #right, "hook->") & mathsf("E") edge("d", p, ->) \
      mathsf("Y") edge("r", f, #right, ->) edge("ru", tilde(f), "-->") & mathsf("X")
    $,
  )

  If the above conditions are satisfied, then the functor $tilde(f)$ is unique.

] <lifting-criterion-groupoid-version>

#proof[

  If $tilde(f)$ exists, $f = p compose tilde(f)$ directly imply that for any $alpha in op("Aut")_(mathsf("Y")) (y)$, we have

  $
    f(alpha)= p (tilde(f) ( alpha )) = p(tilde(alpha))
  $

  where $tilde(alpha) = tilde(f)(alpha)in op("Aut")_(mathsf("E")) (e)$. This shows that $f (op("Aut")_(mathsf("Y")) ( y )) subset.eq p (op("Aut")_(mathsf("E")) ( e ))$.

  For the converse, given any object $y'$ of $mathsf("Y")$ and a morphism $alpha : y arrow.r y'$ in $mathsf("Y")$, let $tilde(alpha)$ be the unique element of $op("St") (e)$ such that $p(tilde(alpha))= f(alpha)$ and we can define a map

  $
    tilde(f) : op("St")(y) & arrow.r op("St")(e)\
    (y arrow.r^(alpha) y') & mapsto (e arrow.r^(tilde(alpha)) op("Fib")_(mathsf("E")) ( f ( alpha ) ) (e))
  $

  The inclusion $f (op("Aut")_(mathsf("Y")) ( y )) subset.eq p (op("Aut")_(mathsf("E")) ( e ))$ ensures that given $y$ and $y'$, $op("Fib")_(mathsf("E")) (f(alpha))(e)$ is independent of the choice of $alpha$ which connects $y$ and $y'$. In fact, given another map $beta : y arrow.r y'$, $alpha^(- 1) compose beta$ is an element of $op("Aut")_(mathsf("Y")) (x)$. Therefore

  $
    f(alpha)^(- 1)compose f (beta) = f (alpha^(- 1) compose beta) = p(psi)
  $

  for some $psi in op("Aut")_(mathsf("E")) (e)$. Thus

  $
    p(tilde(alpha) compose psi)= p(tilde(alpha))compose p(psi)= f(alpha)compose f(alpha)^(- 1)compose f (beta) = f (beta) .
  $

  This means that $tilde(alpha) compose beta$ is the unique element in $op("St") (e)$ such that $p (tilde(alpha) compose psi) = f (beta)$, and its target is the target of $tilde(alpha)$, as required. Therefore, $tilde(f)$ so specified is a well-defined functor. The uniqueness of $tilde(f)$ can be easily checked from the commutativity of the diagram.

]

By the unique lifting property, any arrow $x arrow.r y$ in $Pi_(1) (X)$ induces a bijection that transports the fiber $p^(- 1) (x)$ to the fiber $p^(- 1) (y)$. This action is called the monodromy action of the covering $p$. This action is called the monodromy action which is formally defined as follows.

#definition[Monodromy Action][

  Let $X$ be a topological space and $p : E arrow.r X$ be a covering. The #strong[monodromy of the covering $p$] is a functor $op("Fib")_(E) : Pi_(1) (X)arrow.r mathsf("Set")$ defined as follows

  #functor_diagram(
    F: $op("Fib")_(E)$,
    C: $Pi_(1) (X)$,
    D: $mathsf("Set")$,
    X: $x$,
    Y: $y$,
    g: $[gamma]$,
    FX: $p^(- 1) (x)$,
    FY: $p^(- 1) (y)$,
    Fg: $op("Fib")_(E) ([gamma])$,
    FX_e: $e = tilde(gamma)^(e) (0)$,
    FY_e: $e' = tilde(gamma)^(e) (1)$,
  )

]

#proof[

  Since equivalent paths lift to equivalent paths, $op("Fib")_(E) ([gamma])$ is a well-defined map independent of the choice of $gamma$ in equivalence class $[gamma]$.

  To show $op("Fib")_(E)$ is a functor, we need to check that $op("Fib")_(E) ([psi dot.op gamma])= op("Fib")_(E) ([psi])compose op("Fib")_(E) ([gamma])$. Since both $tilde(psi)^(tilde(gamma)^(e) (1)) dot.op tilde(gamma)^(e)$ and $accent((psi dot.op gamma), ̃)^(e)$ are liftings of $psi dot.op gamma$ starting at $e$, we have $tilde(gamma)^(e)  dot.op tilde(psi)^(tilde(gamma)^(e) (1)) = accent((psi dot.op gamma), ̃)^(e)$. Then

  $
    op("Fib")_(E) ([psi dot.op gamma])(e) & = accent((psi dot.op gamma), ̃)^(e) (1)\
    & = tilde(psi)^(tilde(gamma)^(e) (1)) (1)\
    & = op("Fib")_(E) ([psi])(tilde(gamma)^(e) (1))\
    & = op("Fib")_(E) ([psi])compose op("Fib")_(E) ([gamma])(e).
  $

  Let $[c_(x)]$ be the identity element in $pi_(1) (X\,x)$, then $op("Fib")_(E) ([c_(x)])$ is the identity map on $p^(- 1) (x)$. Hence $op("Fib")_(E)$ is a functor.

]

Monodromy functor can be viewed as a $Pi_(1) (X)$-action or a permutation representations of $Pi_(1) (X)$. Specially, $pi_(1) (X\,x)$ acts on the fiber $p^(- 1) (x)$ and makes it a $pi_(1) (X\,x)$-set.

=== Category of Coverings <category-of-coverings>
#definition[Category of Coverings of $X$][

  Let $X$ be a topological space. The #strong[category of coverings over $X$] is a category $mathsf("Cov")_(X)$ defined as follows:

  - The objects of $mathsf("Cov")_(X)$ are all coverings of $X$.

  - The morphisms of between $p_(1) : E_(1)  arrow.r X$ and $p_(2) : E_(2)  arrow.r X$ are all continuous maps $f : E_(1)  arrow.r E_(2)$ such that the following diagram commutes

    #commutative_diagram(
    $
      E_(1) edge("rr", f, ->) edge("rd", p_(1), #right, ->) &  & E_(2) edge("ld", p_(2), ->) \
      & X &
    $,
  )

    These morphisms are called #strong[covering homomorphisms].

]

#definition[Monodromy Functor $op("Fib")$][

  #strong[Monodromy functor] $op("Fib")$ is defined as follows

  #functor_diagram(
    F: $op("Fib")$,
    C: $mathsf("Cov")_(X)$,
    D: $[Pi_(1) (X)\,mathsf("Set")]$,
    X: $E_(1)$,
    Y: $E_(2)$,
    g: $f$,
    FX: $op("Fib")_(E_(1))$,
    FY: $op("Fib")_(E_(2))$,
    Fg: $op("Fib")(f)$,
    Fg_arrow: "=>",
  )

  where the natural transformation $op("Fib")(f)$ is defined as follows:

  #figure(image("../images/covering-spaces/commutative-diagram-30.pdf"))

  In other words, $(op("Fib")(f))_(p_(1)^(- 1) (x))$ is the restriction of $f$ to the fiber $p_(1)^(- 1) (x)$. If we consider $[gamma]in pi_(1) (X\,x)$, then the naturality of $op("Fib")(f)$ gives the following commutative diagram

  #figure(image("../images/covering-spaces/commutative-diagram-31.pdf"))

  That means $f\|_(p_(1)^(- 1) (x)): p_(1)^(- 1) (x)arrow.r p_(2)^(- 1) (x)$ is a $pi_(1) (X\,x)$-equivariant map.

] <monodromy-functor>

#proof[

  We need to first check the $op("Fib")(f)$ is natural. Suppose $e_(1)  in E_(1)$ and $e_(2) = f(e_(1))in E_(2)$. We need to show that $op("Fib")_(E_(2)) ([gamma])(e_(2))= f(op("Fib")_(E_(1)) ([gamma])(e_(1)))$, i.e. $tilde(gamma)^(e_(2)) (1)= f compose tilde(gamma)^(e_(1)) (1)$. Note that

  $
    p_(2)  compose (f compose tilde(gamma)^(e_(1))) = p_(1)  compose tilde(gamma)^(e_(1)) = gamma upright(" and ") f compose tilde(gamma)^(e_(1)) (0)= f(e_(1))= e_(2) .
  $

  We see both $f compose tilde(gamma)^(e_(1))$ and $tilde(gamma)^(e_(2))$ are liftings of $gamma$ starting at $e_(2)$. Hence they are equal and we get $tilde(gamma)^(e_(2)) (1)= f compose tilde(gamma)^(e_(1)) (1)$.

  What left is to show that $op("Fib")$ is a functor. Suppose $f : E_(1)  arrow.r E_(2)$ and $g : E_(2)  arrow.r E_(3)$ are two morphisms in $mathsf("Cov")_(X)$. Note $op("Fib")(f)$ is just a family of restrictions of $f$, it clear to see $op("Fib")(g compose f)= op("Fib")(g)compose op("Fib")(f)$. Also, $op("Fib")([c_(x)])= op("id")_(p^(- 1) (x))$ for any $x in X$. Hence $op("Fib")$ is a functor.

]

#proposition[Properties of Covering Homomorphisms][

  Let $p_(1) : E_(1)  arrow.r X$ and $p_(2) : E_(2)  arrow.r X$ be coverings of the same space $X$.

  + Suppose $E_(1)$ is connected. If two covering homomorphisms from $p_(1)$ to $p_(2)$ agree at one point of $E_(1)$, then they are equal.

  + Suppose $E_(2)$ are path-connected. Every covering homomorphism $f : E_(1)  arrow.r E_(2)$ is itself a covering map.

]

#proof[

  + By the #statement-link(<uniqueness-of-liftings>)[uniqueness of liftings], if two covering homomorphisms agree at one point of $E_(1)$, then they are equal.

    #commutative_diagram(
    $
      { * } edge("r", "hook->") edge("d", "hook->") & E_(2) edge("d", p_(2), ->) \
      E_(1) edge("r", p_(1), #right, ->) edge("ru", tilde(p_(1)), "-->") & X
    $,
  )

  + Let $f : E_(1)  arrow.r E_(2)$ be a covering homomorphism. First show that $f$ is surjective. Let $e_(2)  in E_(2)$ and $x = p_(2) (e_(2))$. Since $p_(1)$ is a covering, the set $p_(1)^(- 1) (x)$ is nonempty. According to the definition of #statement-link(<monodromy-functor>)[Monodromy Functor], the restriction of $f$ to $p_(1)^(- 1) (x)$ is a $pi_(1) (X\,x)$-equivariant map. Since #statement-link(<connectedness-and-monodromy>)[path-connectedness implies $p_(2)^(- 1) (x)$ is a transitive $pi_(1) (X\,x)$ set], euiqvariance of $f\|_(p_(1)^(- 1) (x)): p_(1)^(- 1) (x)arrow.r p_(2)^(- 1) (x)$ implies that $f\|_(p_(1)^(- 1) (x))$ is surjective.

    Next show that $f$ is a covering map. Let $e in E_(2)$ be arbitrary; let $x = p_(2) (e)in X$; let $U_(1)\,U_(2)  subset.eq X$ be neighborhoods of $x$ that are evenly covered by $p_(1)$ and $p_(2)$, respectively; and let $V$ be the path component of $U_(1)  inter U_(2)$ containing $x$. Thus $V$ is a neighborhood of $x$ that is evenly covered by both $p_(1)$ and $p_(2)$.

    Let $W$ be the path component of $p_(2)^(- 1) (V)$ containing $e$. We need to show that each path component of $f^(- 1) (W)$ is mapped homeomorphically onto $W$ by $f$. Consider the restrictions of $p_(1)$ and $f$ to $p_(1)^(- 1) (V)$. Since $W$ is both open and closed in $p_(2)^(- 1) (V)$, it follows that $f^(- 1) (W)$ is both open and closed in $p_(1)^(- 1) (V)$, and is thus a union of components by Problem 4-12. On any such component $U_(alpha)$, the following diagram commutes:

]

Given a covering $p : E arrow.r X$, the fundamental groupoid $Pi_(1) (E)$ can be obtained by gluing all the fibers $p^(- 1) (x)$ over each $x in X$ through Grotendieck construction.

#proposition[Fundamental Groupoid of Covering Space][

  Let $p : E arrow.r X$ be a covering. Then $Pi_(1) (E)$ is isomorphic to the category of elements

  $
    Pi_(1) (E)tilde.equiv integral_(Pi_(1) (X)) "Fib"_(E)  tilde.equiv ({ * } arrow.b "Fib"_(E) )
  $

  whose

  - objects are pairs $(x\,tilde(x))$ consisting of a point $x in X$ and en element $tilde(x) in "Fib"_(E) (x)= p^(- 1) (x)$;

  - morphisms between $(x\,tilde(x))$ and $(y \, tilde(y))$ are morphisms $[gamma]: x arrow.r y$ in $Pi_(1) (X)$ such that $"Fib"_(E) ([gamma])(tilde(x))= tilde(y)$.

]

#proof[

  Define a functor $G : Pi_(1) (E)arrow.r integral_(Pi_(1) (X)) "Fib"_(E)$ as follows:

  #functor_diagram(
    F: $G$,
    C: $Pi_(1) (E)$,
    D: $integral_(Pi_(1) (X)) "Fib"_(E)$,
    X: $tilde(x)$,
    Y: $tilde(y)$,
    g: $[tilde(gamma)]$,
    FX: $(p(tilde(x))\,tilde(x))$,
    FY: $(p(tilde(y))\,tilde(y))$,
    Fg: $[p compose tilde(gamma)]$,
  )

  We can check $G([gamma])$ is indeed a morphism because

  $
    "Fib"_(E) ([p compose tilde(gamma)])(tilde(x))= (accent(p compose tilde(gamma), ̃))^(tilde(x)) (1)= tilde(gamma)^(tilde(x)) (1)= tilde(y) .
  $

  And we can define another functor $F : integral_(Pi_(1) (X)) "Fib"_(E)  arrow.r Pi_(1) (E)$ as follows:

  #functor_diagram(
    F: $F$,
    C: $integral_(Pi_(1) (X)) "Fib"_(E)$,
    D: $Pi_(1) (E)$,
    X: $(x\,tilde(x))$,
    Y: $(y\,tilde(y))$,
    g: $[gamma]$,
    FX: $tilde(x)$,
    FY: $tilde(y)$,
    Fg: $[tilde(gamma)^(tilde(x))]$,
  )

  We can check $F([gamma])$ is indeed a morphism because

  $
    tilde(gamma)^(tilde(x)) (1)= "Fib"_(E) ([gamma])(tilde(x))= tilde(y) .
  $

  Now we can check $F compose G = op("id")_(Pi_(1) (E))$ and $G compose F = op("id")_(integral_(Pi_(1) (X)) "Fib"_(E))$. Hence $G$ is an isomorphism.

]

We say a connected groupoid action $F : Pi_(1) (X)arrow.r mathsf("Set")$ is transitive (or free) if for any object $x in op("Ob")(Pi_(1) (X))$, the corresponding group action $pi_(1) (X\,x)arrow.r op("Aut")_(mathsf("Set")) (F ( x ))$ is transitive (or free).

#proposition[

  Let $X$ be a path-connected topological space and let $p : E arrow.r X$ be a covering. Then

  - $op("Fib")_(E)$ is a transitive action if and only if $E$ is path-connected.

  - $op("Fib")_(E)$ is a transitive and free action if and only if $E$ is simply connected.

] <connectedness-and-monodromy>

#proof[

  $E$ is path-connected if and only if for any $e_(1)\,e_(2)  in E$ there exists a path $psi$ in $E$ such that $psi(0)= e_(1)$ and $psi(1)= e_(2)$. According to the isomorphism $Pi_(1) (E)tilde.equiv integral_(Pi_(1) (X)) "Fib"_(E)$, we see this is equivalent to that for any $e_(1)\,e_(2)  in E$ there exists a path $gamma$ in $X$ from $p(e_(1))$ to $p(e_(2))$ which lfits to $psi$. Again this is equivalent to that for any $e_(1)\,e_(2)  in E$ there exists a path $gamma$ in $X$ such that $op("Fib")_(E) ([gamma])(e_(1))= e_(2)$, i.e $op("Fib")_(E)$ is a transitive action.

  If $E$ is simply connected, then for any $e in E$ we have $pi(E\,e)=[c_(e)]$ is trivial. Let $x = p(e)$. According to the isomorphism $Pi_(1) (E)tilde.equiv integral_(Pi_(1) (X)) "Fib"_(E)$, we see this is equivalent to that $[c_(x)]$ is the unique loop in $pi(X\,x)$ which can lift to a loop in $E$ based at $e$. Therefore, $[c_(x)]$ is the only element in $pi_(1) (X\,x)$ such that $op("Fib")_(E) ([c_(x)])(e)= e$. Hence $op("Fib")_(E)$ is a free action. The converse is similar.

]

#proposition[Stabilizer of Monodromy Action][

  Let $X$ be a topological space and $p :(E\,e)arrow.r(X\,x)$ be a covering. The monodromy action $op("Fib")_(E) : Pi_(1) (X)arrow.r mathsf("Set")$ on the hom set $op("Aut")_(Pi_(1) (X)) (x)= pi_(1) (X\,x)$ is a group action $op("Fib")_(E) : pi_(1) (X\,x)arrow.r op("Aut")_(mathsf("Set")) (p^(- 1) (x))$. The stabilizer subgroup of $pi_(1) (X\,x)$ at $e$ is $p_(*) (pi_(1) (E\,e))$

  $
    op("Stab")_(pi_(1) (X\,x)) (e)= p_(*) (pi_(1) (E\,e)).
  $

  and we have the following $pi_(1) (X\,x)$-set isomorphism

  $
    pi_(1) (X\,x)\/p_(*) (pi_(1) ( E \, e )) & arrow.r^(tilde.op) pi_(1) (X\,x)e\
    [gamma]p_(*) (op("Aut")_(mathsf("E")) (e)) & mapsto gamma dot.op e
  $

  The index of $p_(*) (pi_(1) (E\,e))$ in $pi_(1) (X\,x)$ is the cardinality of the orbit of $e$ under the monodromy action, i.e.

  $
    [pi_(1) ( X \, x ) : p_(*) ( pi_(1) ( E \, e ) )] = lr(|pi_(1) ( X \, x ) e|) .
  $

  If $X$ is path-connected, the orbit decomposition of this $pi_(1) (X\,x)$-set is the path-connected components of the fiber $p^(- 1) (x)$. If $X$ and $E$ are path-connected, then monodromy action is transitive and we have

  $
    [pi_(1) ( X \, x ) : p_(*) ( pi_(1) ( E \, e ) )] = lr(|p^(- 1) ( x )|) .
  $

] <stabilizer-of-monodromy-action>

#proof[

  If $[gamma]in p_(*) (pi_(1) (E\,e))$, we can suppose $gamma = p compose psi$ for some loop $psi : I arrow.r E$ starting at $e$. Then $op("Fib")_(E) ([gamma])(e)= tilde(gamma)^(e) (1)= psi(1)= e$. Conversely, if $[gamma]in pi_(1) (X\,x)$ and $op("Fib")_(E) ([gamma])(e)= e$, then $tilde(gamma)^(e) (1)= e$. Thus we have $[tilde(gamma)^(e) ] in pi_(1) (E\,e)$ and $gamma = p compose tilde(gamma)^(e)$, which implies $[gamma]in p_(*) (pi_(1) (E\,e))$. Therefore, we have $op("Stab")_(pi_(1) (X\,x)) (e)= p_(*) (pi_(1) (E\,e))$. The $pi_(1) (X\,x)$-set isomorphism comes from orbit-stabilizer theorem. According to @connectedness-and-monodromy, if $X$ and $E$ are path-connected, then monodromy action is transitive. Since the orbit of transitive action is the whole set, we have $pi_(1) (X\,x)e = p^(- 1) (x)$.

]

If $X$ is a topological space with certain connectedness conditions, then any $Pi_(1) (X)$-action can be topologized as a covering space of $X$.

#definition[Reconstructing Functor $op("Rec") : [Pi_(1) ( X ) \, mathsf("Set")] arrow.r mathsf("Cov")_(X)$][

  Let $X$ be a locally path-connected and semi-locally simply connected topological space and let $rho : Pi_(1) (X)arrow.r mathsf("Set")$ be a functor. We define a covering space $E(rho)$ of $X$ as follows:

  - The underlying set of $E(rho)$ is $product.co_(x in X) rho(x)= {( x \, e ) divides x in X \, e in rho ( x )}$.

  - The topology on $E(rho)$ is generated by the topological basis

    $
      V_(U\,x) = {(x \, rho ( [ gamma ] ) ( e )) in E ( rho ) \| gamma upright("is a path from") x upright("to") x' in U \, e in rho ( x )}\,
    $

    where $U subset.eq X$ is an path-connected open neighborhood of $x in X$ such that $pi_(1) (U\,x)arrow.r pi_(1) (X\,x)$ is trivial.

  Then we can define

  $
    p : E(rho) & arrow.r X\
    (x\,rho(e)) & mapsto x .
  $

  and check $p$ is actually a covering. The #strong[reconstructing functor] $op("Rec")$ is defined as

  #functor_diagram(
    F: $op("Rec")$,
    C: $[Pi_(1) (X)\,mathsf("Set")]$,
    D: $mathsf("Cov")_(X)$,
    X: $rho_(1)$,
    Y: $rho_(2)$,
    g: $f$,
    FX: $E(rho_(1))$,
    FY: $E(rho_(2))$,
    Fg: $op("Rec")(f)$,
    FX_e: $(x\,e)$,
    FY_e: $(x\,f_(x) (e))$,
    g_arrow: "=>",
  )

]

#theorem[Fundamental Theorem of Covering Spaces][

  Let $X$ be a locally path-connected and semi-locally simply connected topological space. Then the operations on

  - extracting the monodromy $"Fib"_(E)$ of a covering space $E$ over $X$

  - reconstructing a covering space from monodromy $"Rec"(rho)$

  constitute an equivalence of categories

  #figure(image("../images/covering-spaces/commutative-diagram-36.pdf"))

  between the category of covering spaces, and the category of permutation groupoid representations of the fundamental groupoid of $X$.

] <fundamental-thm-covering-spaces>

== Universal Covering <universal-covering>
#proposition[Uniqueness of Simply Connected Covering][

  If $X$ is a connected and locally path-connected topological space and $p_(1) : E_(1)  arrow.r X$ and $p_(2) : E_(2)  arrow.r X$ be two simply connected coverings, then $p_(1)$ and $p_(2)$ are isomorphic coverings.

] <uniqueness-simply-connected-covering>

#proof[

  Let $p_(1) : E_(1)  arrow.r X$ and $p_(2) : E_(2)  arrow.r X$ be two simply connected coverings. According to @local-homeomorphism-transfers-local-properties, since $X$ is locally path-connected and $p_(1)\,p_(2)$ are locally homeomorphisms, $E_(1)$ and $E_(2)$ are also locally path-connected. Suppose $p(e_(1))= p(e_(2))= x$ for some $e_(1)  in E_(1)$ and $e_(2)  in E_(2)$. Note $p_(1 *) (pi(E_(1)\,e_(1)))= { 1_(pi(X\,x)) }$. By @lifting-criterion, there exists $f :(E_(1)\,e_(1))arrow.r(E_(2)\,e_(2))$ such that $p_(2)  compose f = p_(1)$. Similarly, there exists $g :(E_(2)\,e_(2))arrow.r(E_(1)\,e_(1))$ such that $p_(1)  compose g = p_(2)$. Since $p_(1)  compose(g compose f)= p_(2)  compose f = p_(1)$ and $g compose f(e_(1))= e_(1)$, the uniqueness of lift guarantees $g compose f = 1_(E_(1))$. Similarly we can show $f compose g = 1_(E_(2))$. Therefore, $f$ is an isomorphism between $p_(1)$ and $p_(2)$.

]

#definition[Universal Covering of Groupoids][

  Let $p : mathsf("E") arrow.r mathsf("B")$ be a covering of groupoids with $mathsf("E")$, $mathsf("B")$ being connected. $p$ is called a #strong[universal covering of $mathsf("B")$] if one of the following equivalent conditions holds:

  - $p(op("Aut")_(mathsf("E")) (e))$ is trivial for some $e in op("Ob")(mathsf("E"))$

  - $op("Aut")_(mathsf("B")) (x)$ acts freely on $p^(- 1) (x)$ via the monodromy action.

]

#proposition[

  If $p : mathsf("E") arrow.r mathsf("B")$ is a universal covering of connected groupoids, then for any $x in mathsf("B")$, $op("Aut")_(mathsf("B")) (x)$ is isomorphic to $p^(- 1) (x)$ as $op("Aut")_(mathsf("B")) (x)$-sets. For any $e in E$, we can define a $op("Aut")_(mathsf("B")) (x)$-equivariant isomorphism:

  $
    op("Aut")_(mathsf("B")) (x) & arrow.r^(tilde.op) p^(- 1) (x)\
    gamma & mapsto gamma dot.op e
  $

  For any $gamma\,psi in op("Aut")_(mathsf("B")) (x)$, we have $gamma dot.op(psi dot.op e)=(gamma compose psi)dot.op e$, which is illustrated by the following equivaraint diagram

  #commutative_diagram(
    $
      op("Aut")_(mathsf("B")) (x) edge("d", tilde.op, #right, ->) & psi edge("d", tilde.op, #right, |->) edge("r", gamma compose, |->) & gamma compose psi edge("d", tilde.op, |->) \
      p^(- 1) (x) & psi dot.op e edge("r", gamma dot.op, #right, |->) & gamma dot.op(psi dot.op e)
    $,
  )

]

#proof[

  Since $p$ is a universal covering of connected groupoids, $op("Aut")_(mathsf("B")) (x)$ acts freely and transitively on $p^(- 1) (x)$. Thus it is a corollary of @monodromy-action-isomorphism-groupoid-version.

]

#definition[Universal Covering][

  Let $X$ be a topological space which is connected and locally path-connected. If $p : E arrow.r X$ is a simply connected covering, then it is called a #strong[universal covering] of $X$. If the universal covering of $X$ exists, it must be unique up to isomorphism.

]

#proposition[Existence of Universal Covering][

  If $X$ is a topological space which is

  - connected,

  - locally path-connected,

  - semi-locally simply connected,

  then the universal covering of $X$ exists.

]

#proof[

  By @connectedness-and-monodromy and @fundamental-thm-covering-spaces, it is sufficient to show there exists a transitive and free $Pi_(1) (X)$-action. In fact, for any $x in X$, the Hom functor $op("Hom")_(Pi_(1) (X)) (x\,-)$ gives such a $Pi_(1) (X)$-action, which can be described as follows

  #functor_diagram(
    F: $op("Hom")(x\,-)$,
    C: $Pi_(1) (X)$,
    D: $mathsf("Set")$,
    X: $y_(1)$,
    Y: $y_(2)$,
    g: $[gamma]$,
    FX: $op("Hom")(x\,y_(1))$,
    FY: $op("Hom")(x\,y_(2))$,
    Fg: $[gamma]_(*)$,
    FX_e: $[psi_(1)]$,
    FY_e: $[psi_(1)  dot.op gamma]$,
  )

  The fundamental group $pi_(1) (X\,y)$ acts on $op("Hom")(x\,y)$ by

  $
    [gamma]*[psi]=[psi dot.op gamma].
  $

  For any $[psi_(1)]\,[psi_(2)]in op("Hom")(x\,y)$, there exists a loop $[xi]=[psi_(1)^(-) dot.op psi_(2)]in pi_(1) (y\,X)$ such that $[xi]*[psi_(1)]=[psi_(2)]$. Therefore, the action is transitive.

  Given $[gamma]in pi_(1) (y\,X)$, if $[gamma]*[psi]=[psi]$, then $[psi dot.op gamma]=[psi]$, which implies $[gamma]=[psi^(-)]dot.op[psi dot.op gamma]=[psi^(-)]dot.op[psi]=[c_(y)]$. Therefore, the action is free.

]

#definition[Deck Transformation][

  Given a covering $p : E arrow.r X$, the automorphism group $op("Aut")_(mathsf("Cov")_(X)) (p)$ is called the #strong[group of deck transformations] of the covering $p$.

] <deck-transformation>

The group of deck transformations of a covering $p : E arrow.r X$ acts on $E$ faithfully by the inclusion of $op("Aut")_(mathsf("Cov")_(X)) (p)arrow.r.hook op("Aut")_(mathsf("Top")) (E)$. The action is continuous if $op("Aut")_(mathsf("Cov")_(X)) (p)$ is equipped with the discrete topology. Each fiber $p^(- 1) (x)$ is a $op("Aut")_(mathsf("Cov")_(X)) (p)$-invariant subset of $E$.

#lemma[Deck Transformation of Connected Covering is Determined by its Action on One Point][

  Let $p : E arrow.r X$ be a covering with $E$ being connected. Then an automorphism of $p$ is determined by its value at a single point $e in E$.

]

#proof[

  #figure(image("../images/covering-spaces/commutative-diagram-39.pdf"))

  Note that deck transformation are liftings of $p$. According to the #statement-link(<uniqueness-of-liftings>)[uniqueness of liftings], if $E$ is connected, and $alpha\,beta : E arrow.r E$ are two deck transformations of $p$ such that $alpha(e)= beta(e)$, then $alpha = beta$.

]

#proposition[

  If $p : E arrow.r X$ is a $G$-principal covering and $G$ acts on $E$ through $sigma : G arrow.r op("Aut")_(mathsf("Top")) (E)$, then $sigma(G)subset.eq op("Aut")_(mathsf("Cov")_(X)) (p)$. Thus $G$ acts on $p$ through $l : G arrow.r op("Aut")_(mathsf("Top")) (E)arrow.r.hook op("Aut")_(mathsf("Cov")_(X)) (p)$

  $
    l : G & arrow.r op("Aut")_(mathsf("Cov")_(X)) (p)\
    g & mapsto (e mapsto g dot.op e)
  $

  If $E$ is connected, then $l$ is an isomorphism.

]

#proof[

  Since $p$ is $G$-principal covering, for any $g in G$ and $e in E$ we have $p(e)= p(g dot.op e)= p compose sigma_(g) (e)$, which implies $sigma_(g)  in op("Aut")_(mathsf("Cov")_(X)) (p)$. Hence $sigma(G)subset.eq op("Aut")_(mathsf("Cov")_(X)) (p)$. If $E$ is connected, then the action of $G$ on $E$ is determined by its action on one point. Therefore, $l$ is an isomorphism.

]

#proposition[Deck Transformation Acts Evenly if $E$ is Connected][

  Let $p : E arrow.r X$ be a covering. If $E$ is connected, then the action of $op("Aut")_(mathsf("Cov")_(X)) (p)$ on $E$ is even.

]

#proof[

  Let $e in E$ and $g in op("Aut")_(mathsf("Cov")_(X)) (p)$. Suppose $p\|_(U_(e)): U_(e)  arrow.r U$ is a homeomorphism from a neighborhood $U_(e)$ of $e$ to a neighborhood $U$ of $p(e)$. For $y in U_(e)  inter g U_(e)$ we have $p(y)= p (g^(- 1) y)$. Since both $y$ and $g^(- 1) y$ are contained in $U_(e)$ and $p\|_(U_(e))$ is a homeomorphism, we have $y = g^(- 1) y$. Since deck transformations that agree on one point agree everywhere, $y = g^(- 1) y = op("id")_(E)  y$ implies $g = op("id")_(E)$. Thus we show that the action of $op("Aut")_(mathsf("Cov")_(X)) (p)$ on $E$ is even.

]

#proposition[$pi : E\/op("Aut")_(mathsf("Cov")_(X)) arrow.r X$ is a Covering if $X$ is Locally Path Connected][

  Let $p : E arrow.r X$ be a covering with $X$ being locally path connected. If $G$ is a subgroup of $op("Aut")_(mathsf("Cov")_(X)) (p)$, then the map $pi : E\/G arrow.r X$ induced by $p$ is a covering.

]

#proof[

  Let $U subset.eq X$ be a path connected open set such that $p^(- 1) (U)$ can be decomposed into the sheets over $U$ as follows

  $
    p^(- 1) (U)= union.sq.big_(j in J) U_(j)
  $

  An element $h in G$ permutes the sheets, since they are the path components of $p^(- 1) (U)$. The equivalence classes with respect to $G$ are therefore open in the quotient topology of $E\/G$ and are mapped bijectively and continuously under $pi$. Since $p$ is open, so is $pi$. Hence $pi$ is trivial over $U$. Since $X$ is locally path connected, it has an open covering by such sets $U$.

]

#proposition[

  Let $p : mathsf("E") arrow.r mathsf("B")$ be a covering of groupoids with $mathsf("E")$, $mathsf("B")$ being connected. Let $e in op("Ob")(mathsf("E"))$ and $H = p(op("Aut")_(mathsf("E")) (e))$. Then we have $op("Aut")_(mathsf("Cov")_(mathsf("B"))) (p)tilde.equiv op("N")_(op("Aut")_(mathsf("B")) (b)) (H)\/H$.

]

#definition[Normal Covering of Groupoids][

  Let $p : mathsf("E") arrow.r mathsf("B")$ be a covering of groupoids with $mathsf("E")$, $mathsf("B")$ being connected. If $p(op("Aut")_(mathsf("E")) (e))lt.closed op("Aut")_(mathsf("B")) (p(e))$, then $p$ is called a #strong[normal covering].

]

#definition[Normal Covering][

  A covering $p : E arrow.r X$ is called #strong[normal] if for each $x in X$ and any $e_(1)\,e_(2)  in p^(- 1) (x)$, there exists an isomorphism $phi.alt in op("Aut")_(mathsf("Cov")_(X)) (p)$ such that $phi.alt(e_(1))= e_(2)$.

]

#proposition[Equivalent Conditions for Normal Covering][

  Let $p : (E \, e) arrow.r (X \, x)$ where $E$ is path-connected and $X$ is path-connected and locally path-connected. Let $G = pi_(1)  (X \, x)$ and $H = p_(*) (pi_(1)  (E \, e)) subset.eq G$. Then $p$ is normal if and only if $H lt.closed pi_(1)  (X \, x)$.

]

#proof[

  If $p$ is a normal covering, then for any $[gamma]in pi_(1)  (X \, x)$, there exists $phi.alt in op("Aut")_(mathsf("Cov")_(X)) (p)$ such that $phi.alt(e)= tilde(gamma)^(e) (1)$. Since $p$ is a covering, we have $tilde(gamma)^(e) (1)= e$. Therefore, $H lt.closed pi_(1)  (X \, x)$. Conversely, if $H lt.closed pi_(1)  (X \, x)$, then for any $[gamma]in H$ and $e in E$, we have $tilde(gamma)^(e) (1)= e$. Therefore, $p$ is a normal covering.

  According to @corollary-change-basepoint-in-fiber, we have $op("Stab")_(pi_(1) (X\,x)) (e)= p_(*) (pi_(1) (E\,e))$. Therefore, we have

]

#proposition[Deck Transformation][

  Let $p : (E \, e) arrow.r (X \, x)$ where $E$ is path-connected and $X$ is path-connected and locally path-connected. Let $G = pi_(1)  (X \, x)$ and $H = p_(*) (pi_(1)  (E \, e)) subset.eq G$. Then $op("Aut")_(mathsf("Cov")_(X)) (p)tilde.equiv op("Aut")_(G upright("-") mathsf("Set")) (p^(- 1) (x))tilde.equiv op("N")_(G) (H)\/H$. In particular, if $p$ is a normal covering, $op("Aut")_(mathsf("Cov")_(X)) (p)tilde.equiv G\/H$. If $p$ is a universal covering, we have $op("Aut")_(mathsf("Cov")_(X)) (p)tilde.equiv G$.

]

#proposition[

  If an action of a group $G$ on a space $E$ is even, then:

  + The quotient map $p : E arrow.r E\/G$ is a normal covering.

  + If $E$ is path-connected, then $G = op("Aut")_(mathsf("Cov")_(X)) (p)$ .

  + If $E$ is path-connected and locally path-connected, then $G tilde.equiv pi_(1) (E\/G)\/p_(*) (pi_(1) ( E ))$

]

#proposition[

  Let $p : E arrow.r X$ be a covering, let $x in X$, and let $e\,e'$ be any two points in $p^(- 1) (x)$.

  + $p_(*) (pi_(1)  (E \, e' ))$ is conjugate to $p_(*) (pi_(1) ( E \, e ))$.

  + As $e'$ runs through $F_(b)$, the groups $p_(*) (pi_(1)  (E \, e' ))$ run through all conjugates of $p_(*) (pi_(1) ( E \, e ))$ in $pi_(1) (B\,b)$.

]

#proof[

]

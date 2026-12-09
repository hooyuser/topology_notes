#import "@local/math-notes:0.4.0": *
#import "../lib/common.typ": *

= Topological Group <topological-group>
== Topological Group

=== Basic Definitions

#definition[Topological Group][

  A #strong[topological group] is a group $G$ equipped with a topology $tau$ such that the group multiplication map

  $
    mu : G times G & --> G \
            (g\,h) & mapsto.long g h
  $

  and the inversion map

  $
    sigma : G & --> G \
            g & mapsto.long g^(- 1)
  $

  are continuous maps.

]

Topological groups are the group objects in the category $mathsf("Top")$.

#definition[Topological Group Category][

  Topological groups form a category $mathsf("TopGrp")$, where the morphisms are continuous group homomorphisms.

]

An isomorphism of topological groups is a group isomorphism that is also a homeomorphism of the underlying topological spaces.

#proposition[

  The category $mathsf("TopGrp")$ is bicomplete. And we have

  - forgetful functor $U_(mathsf("Grp")) : mathsf("TopGrp") arrow.r mathsf("Grp")$ has both left and right adjoints: $D tack.l U_(mathsf("Grp")) tack.l I$

    #figure(image("../images/topological-group/commutative-diagram-11.pdf"))

    $D$ endows a group with the discrete topology, and $I$ endows a group with the trivial topology.

  - forgetful functor $U_(mathsf("Top")) : mathsf("TopGrp") arrow.r mathsf("Top")$ creates limits.

  - forgetful functor $U_(mathsf("Grp")) : mathsf("TopGrp") arrow.r mathsf("Grp")$ creates limits.

]

#proof[
  To show $mathsf("TopGrp")$ is complete, it is sufficient to prove the existence and commutativity for products and equalizers. Let $R_(i)\,i in I$ be a collection of topological rings. Take the usual product $R = product R_(i)$ with the product topology. Since $R times R = product (R_(i) times R_(i) )$ as a topological space (because products commutes with products in any category), we see that addition and multiplication on $R$ are continuous. Let $a\,b : R arrow.r R'$ be two homomorphisms of topological rings. Then as the equalizer we can simply take the equalizer of $a$ and $b$ as maps of topological spaces, which is the same thing as the equalizer as maps of rings endowed with the induced topology.
]

=== Translation Invariance and Neighborhoods

#proposition[Translation Invariance][

  For any $a in G$, left or right multiplication by $a$ yields a homeomorphism $G arrow.r G$.

] <translation-invariance>

#proof[
  Given any $a in G$, let

  $
    L_(a) = mu(a\,dot.op): G & --> G \
                           g & mapsto.long a g
  $

  be the left multiplication map and

  $
    R_(a) = mu(dot.op\,a): G & --> G \
                           g & mapsto.long g a
  $

  be the right multiplication map. Since the group multiplication map $mu : G times G arrow.r G$ is continuous, $L_(a)$ and $R_(a)$ must be continuous. Note that $L_(a)^(- 1) = L_(a^(- 1))$ and $R_(a)^(- 1) = R_(a^(- 1))$. Then we see $L_(a)^(- 1)$ and $R_(a)^(- 1)$ are also continuous maps. Hence $L_(a)$ and $R_(a)$ are homeomorphisms.
]

#corollary[Translation Invariance of Open and Closed Sets][

  Given any $a in G$ and $S subset.eq G$, let's denote $a S := { a s : s in S }$ and $S a := { s a : s in S }$. Then

  - $S$ is open $<==>$ $a S$ is open $<==>$ $S a$ is open.

  - $S$ is closed $<==>$ $a S$ is closed $<==>$ $S a$ is closed.

] <translation-invariance-corollary>



#proposition[Neighborhood Basis at $1_(G)$ Determines the Topology of $G$][

  Given a topological group $G$, if $cal(N)$ is a neighborhood basis of the identity element $1_(G)$, then for all $g in G$,

  $
    g cal(N) := { g N : N in cal(N) }
  $

  is a neighborhood basis of $g$ in $G$. In particular, the topology on $G$ is completely determined by any neighborhood basis at the identity element.

]

#proof[
  Let $g in G$ and $V$ be any neighborhood of $g$. There exists an open set $U$ such that $g in U subset.eq V$. By @translation-invariance-corollary, $g^(- 1) U$ is an open neighborhood of $1_(G)$. Since $cal(N)$ is a neighborhood basis of $1_(G)$, there exists $N in cal(N)$ such that $N subset.eq g^(- 1) U$. Then there exists $g N in g cal(N)$ such that $g N subset.eq U$. Hence $g cal(N)$ is a neighborhood basis of $g$.
]





#lemma[

  Let $G$ be a topological group. The map

  $
     m : G times G & --> G \
    (g_(1)\,g_(2)) & mapsto.long g_(1) g_(2)^(- 1)
  $

  is continuous. And we have the following property:

  + For any $a\,b in G$, for any neighborhood $W$ of $a b^(- 1)$, there exists an open neighborhood $U$ of $a$ and an open neighborhood $V$ of $b$ such that

    $
      m(U times V)= U V^(- 1) subset.eq W .
    $

  + For any $a in G$, for any neighborhood $W$ of $1_(G)$, there exists an open neighborhood $U$ of $a$ such that

    $
      m(U times U)= U U^(- 1) subset.eq W .
    $

  + For any neighborhood $W$ of $1_(G)$, there exists an open neighborhood $U$ of $1_(G)$ such that

    $
      m(U times U^(- 1))= U U subset.eq W .
    $

  + For any neighborhood $W$ of $1_(G)$, there exists an open neighborhood $U$ of $1_(G)$ such that

    $
      U^((n)) = {g_(1) g_(2) dots.h.c g_(n) divides g_(i) in U upright(" for ") i = 1 \, 2 \, dots.h \, n} subset.eq W .
    $

] <shrink-the-neighborhood-of-ab>

#proof[
  + Let $W$ be a neighborhood of $a b^(- 1)$. Since the group multiplication map $mu : G times G arrow.r G$ is continuous, there exists an open neighborhood $N$ of $(a\,b)$ in $G times G$ such that $mu(N)subset.eq W$. Using the #statement-link(<basis-of-product-topology>)[natural base of the product topology], $N$ can be written as

    $
      N = union.big_(i in I) U_(i) times V_(i)
    $

    for some index set $I$ and open sets $U_(i)\,V_(i) subset.eq G$. Therefore, there exists $k in I$ such that $(a\,b)in U_(i) times V_(k)$, which implies $a in U_(k)$ and $b in V_(k)$, which completes the proof.

  + Take $a = b$ in (i). For any neighborhood $W$ of $1_(G)$, there exists an open neighborhood $U_(1)$ of $a$ and an open neighborhood $U_(2)$ of $1_(G)$ such that $m(U_(1) times U_(2))subset.eq W$. Let $U = U_(1) inter U_(2)$. Then $U U^(- 1) = m(U times U)subset.eq m(U_(1) times U_(2))subset.eq W$.

  + Take $a = b = 1_(G)$ in (i). For any neighborhood $W$ of $1_(G)$, there exists an open neighborhood $U_(1)$ of $1_(G)$ and an open neighborhood $U_(2)$ of $1_(G)$ such that $m(U_(1) times U_(2))subset.eq W$. Let $U = U_(1) inter U_(2)^(- 1)$ and $op("inv") : g mapsto g^(- 1)$. Then we have

    $
      U^(- 1) = op("inv")(U_(1) inter op("inv")^(- 1) (U_(2)))= op("inv")(U_(1))inter U_(2) subset.eq U_(2)
    $

    and $U U = U(U^(- 1))^(- 1)= m(U times U^(- 1))subset.eq m(U_(1) times U_(2))subset.eq W$.

  + We can prove this by induction on $n$. For $n = 2$, it is just (iii). Suppose it holds for $n = k$. From (iii), there exists an open neighborhood $V$ of $1_(G)$ such that $V V subset.eq W$. By the induction hypothesis, there exists an open neighborhood $U_(0)$ of $1_(G)$ such that $U_(0)^((k)) subset.eq V$. Let $U := U_(0) inter V$. Then $U$ is an open neighborhood of $1_(G)$ such that

    $
      U^((k + 1)) = U^((k)) U subset.eq U_(0)^((k)) V subset.eq V V subset.eq W .
    $

    This completes the proof.
]

#proposition[Continuity of Group Homomorphism is Determined by One Point][

  A group homomorphism between topological groups is continuous if and only if it is continuous at one point.

]

#proof[
  Let $L_(a) : g mapsto a g$ be the left multiplication map. Suppose $f : G arrow.r H$ is a group homomorphism between topological groups. Note that for any $x\,g in G$, we have

  $
    L_(f(x)) compose f compose L_(x^(- 1)) (g)= f(x)f(x^(- 1) g)= f(g)arrow.r.double.long L_(f(x)) compose f compose L_(x^(- 1)) = f .
  $

  If $f$ is continuous at $x_(0) in G$, then for any $g in G$, we can take $x = g x_(0)^(- 1)$ and check that $f$ is continuous at $x^(- 1) g$. From $L_(f(x)) compose f compose L_(x^(- 1)) = f$ and @translation-invariance, we show $f$ is continuous at $g$.
]


=== Separation Properties


#proposition[Topological Group is Hausdorff iff Identity is Closed][

  Let $G$ be a topological group. Then the following are equivalent:

  + $G$ is Hausdorff.

  + $G$ is $op("T")_(1)$.

  + ${ 1_(G) }$ is closed in $G$.

  + Let $cal(N)^(op("open"))$ be the collection of all open neighborhoods of $1_(G)$.

    $
      inter.big_(N in cal(N)^(op("open"))) N = { 1_(G) } .
    $

]

#proof[
  - (i)$arrow.r.double.long$(ii). Hausdorff space is $op("T")_(1)$ space.

  - (ii)$arrow.r.double.long$(iii). According to @equivalent-definitions-of-t1-space, the singleton ${ 1_(G) }$ is closed.

  - (iii)$arrow.r.double.long$(i). Suppose ${ 1_(G) }$ is closed. Since the map

    $
       m : G times G & --> G \
      (g_(1)\,g_(2)) & mapsto.long g_(1) g_(2)^(- 1)
    $

    is continuous, the diagonal $Delta_(G) = {(g_(1)\,g_(2))in G times G : g_(1) = g_(2) } = m^(- 1) (1_(G))$ is closed in $G times G$. By @equivalent-definitions-of-hausdorff-space, $G$ is Hausdorff.
]


=== Subgroups

#proposition[Subgroups of Topological Group are Topological Groups][

  Let $G$ be a topological group and $H$ be a subgroup of $G$. Then $H$ is a topological group with the subspace topology induced by $G$.

]
#proof[
  Since $H$ is a subgroup of $G$, the group multiplication map $mu : G times G arrow.r G$ restricts to a map $mu\|_(H times H): H times H arrow.r H$. Since the inclusion $i : H arrow.r.hook G$ is continuous,

  $
    mu\|_(H times H): H times H -->^(i times i) G times G -->^(mu) mu(G)-->^(i') H
  $

  is also continuous. Similarly, the inversion map $sigma : G arrow.r G$ restricts to a map $sigma\|_(H): H arrow.r H$ and $sigma\|_(H)$ is continuous. Hence $H$ is a topological group.
]

#proposition[Closure of a Subgroup of a Topological Group is a Subgroup][

  Let $G$ be a topological group and $H$ be a subgroup of $G$. Then the closure $overline(H)$ of $H$ is a subgroup of $G$.

] <closure-of-subgroup-of-topological-group>

#proof[
  Define a continuous map

  $
    m : G times G & --> G \
           (g\,h) & mapsto.long g h^(- 1)
  $

  Let $a\,b in overline(H)$ and $W$ be a neighborhood of $a b^(- 1)$. According to @shrink-the-neighborhood-of-ab, there exists an open neighborhood $U$ of $a$ and an open neighborhood $V$ of $b$ such that $m(U times V)subset.eq W$. Since $a in overline(H)$ and $V$ is a neighborhood of $b$, we have $U inter H eq.not nothing$. Similarly, $V inter H eq.not nothing$. Therefore, there exists $x in U inter H$ and $y in V inter H$. Since $H$ is a subgroup, $x y^(- 1) in H$. Since $m(U times V)subset.eq W$, we have $x y^(- 1) in W$. Hence $x y^(- 1) in W inter H$. Thus for any neighborhood $W$ of $a b^(- 1)$, $W inter H eq.not nothing$. Therefore, $a b^(- 1) in overline(H)$, which implies $overline(H)$ is a subgroup of $G$.
]

#proposition[Closure of a Normal Subgroup is a Normal Subgroup][

  Let $G$ be a topological group and $H$ be a normal subgroup of $G$. Then the closure $overline(H)$ of $H$ is a normal subgroup of $G$.

]

#proof[
  For any $g in G$, the map

  $
    lambda_(g) : G & --> G \
                 h & mapsto.long g h g^(- 1)
  $

  is continuous. According to @continuous-map-equivalent-definition,

  $
    g overline(H) g^(- 1) = lambda_(g) (overline(H))subset.eq overline(lambda_(g) (H)) .
  $

  Since $H$ is a normal subgroup, we have $lambda_(g) (H)= g H g^(- 1) = H$ for all $g in G$. Thus we have

  $
    g overline(H) g^(- 1) subset.eq overline(lambda_(g) (H)) = overline(H)\,
  $

  which implies $overline(H)$ is a normal subgroup of $G$.
]



#proposition[Open Subgroup is Closed][

  Let $G$ be a topological group and $H$ be an open subgroup of $G$. Then $H$ is closed in $G$.

] <open-subgroup-is-closed>

#proof[
  If $H$ is an open subgroup of $G$, then by @translation-invariance-corollary, $g H$ is open for any $g in G$. Since

  $
    G - H = union.big_(g in G - H) g H\,
  $

  is a union of open sets, $G - H$ is open. Therefore, $H$ is closed.
]

#proposition[Closed Subgroups of Finite Index are Open][
  Let $G$ be a topological group and $H$ be a closed subgroup of finite index in $G$. Then $H$ is open in $G$.
] <closed-subgroups-of-finite-index-are-open>

#proof[
  Since $[G : H] < oo$, we have a coset decomposition
  $
    G = H union.sq g_(2) H union.sq dots.h.c
    union.sq g_(n) H.
  $
  By @translation-invariance-corollary, each $g_(i) H$ is closed.
  Hence
  $
    G - H = union.big_(i = 2)^(n) g_(i) H
  $
  is closed as a finite union of closed sets.
  Therefore, $H$ is open.
]

#proposition[Locally Closed Subgroup is Closed][
  Let $G$ be a topological group and $H$ be a #link(<locally-closed-subset>)[locally closed] subgroup of $G$. Then $H$ is closed in $G$.
] <locally-closed-subgroup-is-closed>
#proof[
  Suppose that $H$ is locally closed in $G$. Then $H$ is open in $overline(H)$.
  By @closure-of-subgroup-of-topological-group, $overline(H)$ is a subgroup of $G$. According to @open-subgroup-is-closed, since $H$ is an open subgroup of $overline(H)$, $H$ is closed in $overline(H)$.
  Since $H$ is a closed dense subset of $overline(H)$, by @closed-dense-subset we have $H = overline(H)$. Therefore, $H$ is closed in $G$.
]


#definition[Discrete Subgroup of Topological Groups][

  A subgroup $H$ of a topological group $G$ is discrete if one of the following equivalent conditions holds:

  + $H$ as a topological space is discrete.

  + ${ 1_(G) }$ is an open set of $H$.

  + there exists an open subset $U$ of $G$ such that $U inter H = { 1_(G) }$.

]

#proposition[Locally Compact Subgroups of Hausdorff Topological Groups are Closed][

  Let $G$ be a Hausdorff topological group and $H$ be a locally compact subgroup of $G$. Then $H$ is closed in $G$.

] <locally-compact-subgroups-of-hausdorff-topological-groups-are-closed>

#proof[
  By @properties-of-hausdorff-space, $H$ is locally closed in $G$. It follows from @locally-closed-subgroup-is-closed that $H$ is closed in $G$.
]

#corollary[Discrete Subgroups of Hausdorff Topological Groups are Closed][
  Discrete subgroups of Hausdorff topological groups are closed.
]

#proof[
  Since every discrete space is locally compact, the result
  follows immediately from @locally-compact-subgroups-of-hausdorff-topological-groups-are-closed.

  We can give an alternative proof as follows. Suppose $H$ is a discrete subgroup of the Hausdorff topological group $G$. We need to show $G - H$ is open. It is sufficient to show that for any $g in G - H$ there is an open neighborhood of $g$ that does not intersect $H$. Select an open neighborhood $U in.rev 1_(G)$ such that $U inter H = { 1_(G) }$. According to @shrink-the-neighborhood-of-ab, there are open neighborhoods $V$ of $g$ such that $V V^(- 1) subset.eq U$. Therefore, for any $x\,y in V$, we have $x y^(- 1) in H$ if and only if $x = y$. Hence, $\|V inter H\|lt.eq 1$. If $V inter H = nothing$, the open neighborhood $V in.rev g$ is the desired one and we are done. Otherwise, suppose $V inter H = { x }$. Since $G$ is a Hausdorff space, there exists an open set $W$ such that $g in W$ and $x in.not W$. Then the open neighborhood $W inter V in.rev g$ is the desired one.
]


#proposition[

  If $G$ is a topological group and $H$ is a subgroup of $G$. If $H$ is a neighborhood of $1_(G)$, then


  + $H$ is open and closed in $G$.

  + $G$ is compact implies $[G : H]< oo$.

]

#proof[
  + Since $H$ is a neighborhood of $1_(G)$, there exists an open set $U$ such that ${ 1_(G) } subset.eq U subset.eq H$. According to @translation-invariance-corollary, $H = union_(g in H) g U$ is open. Since #statement-link(<open-subgroup-is-closed>)[every open subgroup of a topological group is closed], $H$ is closed.

  + Since $H$ is open, by @translation-invariance-corollary ${ g H }_(g in G)$ is an open cover of the compact space $G$. Since $G$ is compact, there exists a finite subset $g_(1)\,dots.h.c\,g_(n)$ of $G$ such that

    $
      G = union.big_(k = 1)^(n) g_(k) H\,
    $

    which is the coset decomposition of $G$ with respect to $H$ because $g_(k) H$ are pairwise disjoint. Hence $[G : H]< oo$.
]

== Continuous Topological Group Action <continuous-topological-group-action>
=== Basic Definitions <basic-definitions>
#definition[Group Action on Topological Space by Homeomorphisms][

  A #strong[group action] on a topological space $X$ is a group homomorphism $rho : G arrow.r op("Aut")_(mathsf("Top")) (X)$, where $op("Aut")_(mathsf("Top")) (X)$ is the group of all homeomorphisms from $X$ to itself.

]

#definition[Continuous Topological Group Action on Topological Space][

  A #strong[continuous topological group action] on a topological space $X$ is a group homomorphism $rho : G arrow.r op("Aut")_(mathsf("Set")) (X)$, where $G$ is a topological group, such that the following map induced by $rho$

  $
    𝜚 : G times X & --> X \
           (g\,x) & mapsto.long rho(g)(x)
  $

  is continuous. In this case, we have $op("im") rho subset.eq op("Aut")_(mathsf("Top")) (X)$.

]

#proof[
  For any $g in G$,

  $
    rho(g): X & --> X \
            x & mapsto.long 𝜚(g\,x)
  $

  is continuous and has a continuous inverse $rho(g^(- 1))$. Hence $rho(g)in op("Aut")_(mathsf("Top")) (X)$.
]

From the definition, we see if $𝜚 : G times X arrow.r X$ is continuous topological group action on topological space $X$, it is also a group action on $X$ by homeomorphisms. If $G$ is discrete, then the converse holds.

#proposition[Discrete Group Acts Continuously on Topological Space $<==>$ Acts by Homeomorphisms][

  Let $G$ be a group acting on the underlying set of a topological space $X$ through a group homomorphism $rho : G arrow.r op("Aut")_(mathsf("Set")) (X)$. Then the following are equivalent:

  + $G$ equipped with discrete topology acts continuously on $X$

  + $G$ acts by homeomorphisms on $X$, i.e., $op("im") rho subset.eq op("Aut")_(mathsf("Top")) (X)$

]

#proof[
  We only need to prove (ii)$arrow.r.double.long$ (i). For any open set $U subset.eq X$, we have

  $
    𝜚^(- 1) (U) & = {(g\,x)in G times X divides 𝜚(g\,x)in U } \
                & = {(g\,x)in G times X divides rho(g)(x)in U } \
                & = {(g\,x)in G times X divides x in rho(g)^(- 1) (U)} \
                & = union.big_(g in G) ({g} times rho ( g )^(- 1) ( U ))
  $

  Since $rho(g)$ is a homeomorphism, $rho(g)^(- 1) (U)$ is open for any open set $U$. Since $G$ is discrete, each ${g} times rho(g)^(- 1) (U)$ is open in $G times X$. Hence $𝜚^(- 1) (U)$ as a union of open sets is open in $G times X$, which implies $𝜚$ is continuous.
]

=== Orbit Space <orbit-space>
#definition[Orbit Space][
  Let $G$ be a group acting on a topological space $X$. The #strong[orbit space] of $X$ under the action of $G$ is the quotient space $G backslash X$ obtained by identifying all points in $X$ that are in the same orbit. The natural projection
  $
    pi : X & --> G backslash X \
         x & mapsto.long G dot x
  $
  is called the *quotient map*.

  The topology on $G backslash X$ is the quotient topology: a subset $U subset.eq G backslash X$ is open if and only if $pi^(-1) (U)$ is open in $X$.
]

#proposition[Quotient Map Induced by Continuous Group Action is Open][
  Let a group $G$ act on a topological space $X$ by homeomorphisms. Then the quotient map
  $
    pi : X arrow.r G backslash X
  $
  is an open map.
]<quotient-map-induced-by-continuous-group-action-is-open>

#proof[
  For any $g in G$ and any subset $U subset.eq X$, we define a set $g dot.op U subset.eq X$ by

  $
    g dot.op U := { g dot.op x : x in U } .
  $

  If $U subset.eq X$ is open, then
  $
    pi^(- 1) (pi(U))= union.big_(g in G) (g dot.op U).
  $
  By @translation-invariance-corollary, $g dot.op U$ is open for each $g in G$. Hence $pi^(-1) (pi(U))$ is open in $X$. By the definition of the quotient topology, this implies that $pi(U)$ is open in $G backslash X$, and therefore $pi$ is an open map.
]

#lemma[Topological Bases and Neighborhood Bases of Orbit Spaces][
  Let a group $G$ act on a topological space $X$ by homeomorphisms.

  - If $cal(B)$ is a topological basis for $X$, then
    $
      cal(V) = { pi(B) : B in cal(B) }
    $
    forms a topological basis for $G backslash X$.

  - If $cal(N)_x$ is a neighborhood basis of $x in X$, then
    $
      { pi(N) : N in cal(N)_x }
    $
    forms a neighborhood basis of $pi(x)$ in $G backslash X$.
]
#proof[
  - By @quotient-map-induced-by-continuous-group-action-is-open, $pi : X arrow.r G backslash X$ is an open continuous surjection. The assertion then follows from @characterization-of-openness-for-continuous-surjections.

  - Since $pi : X arrow.r G backslash X$ is a  continuous open map, it follows from @neighborhood-bases-under-continuous-open-maps.
]

#lemma[Orbit Spaces Inherit Second Countability][
  Let a group $G$ act on a topological space $X$ by homeomorphisms. If $X$ is second countable, then $G backslash X$ is also second countable.
]
#proof[
  By @quotient-map-induced-by-continuous-group-action-is-open, the quotient map $pi : X arrow.r G backslash X$ is
  surjective, continuous, and open. The assertion follows
  immediately from
  @surjective-continuous-open-maps-preserve-second-countability.
]

#proposition[$op("T")_(1)$ Criterion for Orbit Spaces][
  Let $G$ be a group acting on a topological space $X$. Then $G backslash X$ is #link(<T1-space>)[$op("T")_(1)$] if and only if each orbit $G dot.op x$ is closed in $X$.
] <T1-crierion-for-orbit-spaces>
#proof[
  Note that
  $
    pi^(- 1) (pi({x})) = G dot.op x .
  $
  By @t1-criterion-for-quotient-spaces, we have
  $
    G backslash X "is" op("T")_(1) & <==> forall x in X, pi({x}) "is closed in" G backslash X \
                                   & <==> forall x in X, pi^(-1)(pi({x})) "is closed in" X \
                                   & <==> forall x in X, G dot.op x "is closed in" X.
  $
]

In general, if $E$ is a Hausdorff space and $G$ is a topological group acting on $E$ by homeomorphisms, then $G backslash E$ is not necessarily Hausdorff. In fact, we have the following criterion for the Hausdorffness of $G backslash E$.

#proposition[Hausdorff Criterion for Orbit Spaces][

  Suppose $E$ is a topological space and $Gamma$ is a group acting $E$ by homeomorphisms. Define the orbit equivalence relation

  $
    cal(R)_G := { (e, e') in E times E mid(|) pi(e) = pi(e') } ,
  $
  where $pi: E arrow.r Gamma backslash E$ is the quotient map. Then the following are equivalent:

  + $Gamma backslash E$ is Hausdorff.

  + $cal(R)_G$ is closed in $E times E$.

  + If $e\,e' in E$ lie in different orbits, there exist neighborhoods $V$ of $e$ and $V'$ of $e'$ such that $V inter g V' = nothing$ for all $g in Gamma$.

] <hausdorff-criterion-for-orbit-spaces>

#proof[
  This proposition is a corollary of @criterion-for-Hausdorffness-of-quotient-space. Here we give a direct proof of (i)$<==>$(iii).

  \(i)$arrow.r.double.long$(iii). Let $p : E arrow.r Gamma backslash E$ denote the quotient map. If $Gamma backslash E$ is Hausdorff, then given $e\,e' in E$ in different $Gamma$-orbits, there are disjoint neighborhoods $U$ of $p(e)$ and $U'$ of $p (e' )$. Let $V = p^(- 1) (U)$ and $V' = p^(- 1) (U' )$. Note $g p^(- 1) (U')= p^(- 1) (U')$ for all $g in Gamma$. We have.

  $
    V inter g V' = p^(- 1) (U)inter p^(- 1) (U' ) = p^(- 1) (U inter U') = nothing .
  $

  So $V$ and $V'$ satisfy the condition in (ii).

  \(iii)$arrow.r.double.long$(i). Suppose the action satisfies (ii). Given distinct $x\,x' in Gamma without E$, choose $e\,e' in E$ such that $p(e)= x$ and $p (e' ) = x'$, and let $V\,V'$ be neighborhoods satisfying the condition described in (ii). Because $p$ is an open map, $p(V)$ and $p (V' )$ are neighborhoods of $x$ and $x'$, respectively. If there exists $x in p(V)inter p (V' )$, then there exist $e in V$ and $e' in V'$ such that $p(e)= p (e' )$, which implies there exists $g in Gamma$ such that $e = g e' in V inter g V'$. But this contradicts the fact that $V$ and $g V'$ are disjoint. Hence $p(V)$ and $p (V' )$ are disjoint, and so $Gamma without E$ is Hausdorff.
]

#proposition[Compactness Properties of Orbit Spaces][

  Let $Gamma$ act on a topological space $X$ by
  homeomorphisms. Then

  + If $X$ is compact, then $Gamma backslash X$
    is compact.

  + If $X$ is $sigma$-compact, then
    $Gamma backslash X$ is $sigma$-compact.

  + If $X$ is locally compact, then
    $Gamma backslash X$ is locally compact.
] <compactness-properties-of-orbit-spaces>
#proof[
  By @quotient-map-induced-by-continuous-group-action-is-open, the quotient map $pi : X arrow.r G backslash X$ is surjective, continuous, and open. Since continuous surjections preserve compactness
  and $sigma$-compactness, the first two assertions follow immediately. Since #link(<open-continuous-surjections-preserve-local-compactness>)[open continuous surjections preserve local compactness], the third assertion follows.
]

#proposition[Orbit Projection of a Compact Group is Proper][

  Let a compact topological group $G$ act
  continuously on a topological space $X$.
  Then the canonical projection

  $
    pi : X & --> G backslash X \
         x & mapsto.long G dot.op x
  $

  is a closed proper map.

] <orbit-projection-of-compact-group-is-proper>
#proof[
  Let
  $
    mu : G times X arrow.r X
  $
  be the action map. Since $G$ is compact, by
  @equivalent-characterization-of-compactness,
  the projection
  $
    op("pr")_2 : G times X arrow.r X
  $
  is closed. For any closed subset $A subset.eq X$, we have
  $
    pi^(-1)(pi(A)) & = { x in X mid(|) pi(x) in pi(A) } \
                   & = { x in X mid(|) exists a in A, G dot.op x = G dot.op a } \
                   & = { x in X mid(|) exists g in G, exists a in A, g dot.c x = a } \
                   & = {x in X mid(|) exists g in G, g dot.c x in A} \
                   & = op("pr")_2({(g, x) in G times X mid(|) g dot.c x in A}) \
                   & =op("pr")_2(mu^(-1)(A)).
  $
  Since $mu$ is continuous and $op("pr")_2$ is closed,
  $pi^(-1)(pi(A))$ is closed in $X$.
  By the definition of the quotient topology,
  $pi(A)$ is closed in $G backslash X$.
  Hence $pi$ is closed.

  Moreover, define the orbit map
  $
    mu_x: G & --> X, \
          g & mapsto.long g dot.op x.
  $
  For any $x in X$, the fiber
  $
    pi^(-1)(pi(x)) = G dot.op x= mu_x (G)
  $
  is the continuous image of the compact space $G$ under the orbit map $mu_x$, and hence compact. Therefore, by
  @equivalent-characterizations-of-universally-closed-maps, $pi$ is proper.
]

=== Continuous Action on Topological Group <continuous-action-on-topological-group>
An important special case of orbit spaces is the left coset space of a topological group. Given a topological group $G$, then
$
  G times H & --> G \
     (g, h) & mapsto.long g h
$
is a continuous topological group right action.
$
  G\/H={g H mid(|) g in G}
$
is the orbit space of the right action of $H$ on $G$.

#proposition[Separation Properties of Left Coset Spaces][
  Let $H$ be a subgroup of a topological group $G$. Then the following are equivalent:

  + $H$ is closed in $G$.

  + $G\/H$ is Hausdorff.

  + $G\/H$ is $op("T")_(1)$.

  + ${H}$ is closed in $G\/H$.
]<separation-properties-of-left-coset-spaces>
#proof[
  Let $pi : G arrow.r G\/H$ be the natural projection.

  - (i) $==>$ (ii). Consider the continuous map
    $
      d : G times G & --> G \
            (g, g') & mapsto.long g^(-1) g'.
    $
    Since
    $
      g H = g' H <==> g^(-1) g' in H,
    $
    the orbit equivalence relation satisfies
    $
      cal(R)_H
      = { (g, g') in G times G mid(|) g H = g' H }
      = d^(-1)(H).
    $
    Since $H$ is closed in $G$ and $d$ is continuous, $cal(R)_H$ is closed in $G times G$.
    Hence, by the #link(<hausdorff-criterion-for-orbit-spaces>)[Hausdorff Criterion for Orbit Spaces], $G\/H$ is Hausdorff.

  - (ii) $==>$ (iii). Immediate.

  - (iii) $==>$ (iv). By @equivalent-definitions-of-t1-space, since $G\/H$ is $op("T")_(1)$, the singleton set ${H}$ is closed in $G\/H$.

  - (vi) $==>$ (i). Since $pi$ is continuous and
    $
      H = pi^(-1)({H}),
    $
    $H$ is closed in $G$.
]

#proposition[Discreteness of Left Coset Spaces][

  Let $H$ be a subgroup of a topological group $G$.
  Then the following are equivalent:

  + $H$ is open in $G$.

  + $G\/H$ is discrete.

  + ${H}$ is open in $G\/H$.

] <discreteness-of-left-coset-spaces>

#proof[
  Let $pi : G arrow.r G\/H$ be the natural projection.

  - (i) $==>$ (ii). Suppose $H$ is open in $G$. By @translation-invariance-corollary, $g H$ is open in $G$ for every $g in G$. Since
    $
      pi^(-1) ({g H}) = g H,
    $
    by the definition of the quotient topology, ${g H}$ is open in $G\/H$.Thus we see every singleton of $G\/H$ is open. Hence $G\/H$ is discrete.

  - (ii) $==>$ (iii) is immediate.

  - (iii) $==>$ (i). Since $pi$ is continuous and $H = pi^(-1) ({H})$, $H$ is open in $G$.
]

#proposition[Finiteness of Left Coset Spaces][

  Let $H$ be a closed subgroup of a compact topological group $G$.
  Then the following are equivalent:

  + $H$ is open in $G$.

  + $G\/H$ is discrete.

  + $G\/H$ is finite.

] <finiteness-of-left-coset-spaces>

#proof[
  By @compactness-properties-of-orbit-spaces, $G\/H$ is compact. Moreover, since $H$ is closed in $G$,
  by @separation-properties-of-left-coset-spaces,
  $G\/H$ is a $op("T")_(1)$ space.

  - (i) $==>$ (ii). Immediate by @discreteness-of-left-coset-spaces.

  - (ii) $==>$ (iii). Since every compact discrete space is finite, $G\/H$ is finite.

  - (iii) $==>$ (i). Since #link(<finite-t1-spaces-are-discrete>)[every finite $op("T")_(1)$ space is discrete], $G\/H$ is discrete. Hence, by
    @discreteness-of-left-coset-spaces, $H$ is open in $G$.
]

#corollary[Local Compactness of Left Coset Spaces][
  Let $G$ be a locally compact Hausdorff topological group and $H$ be a closed subgroup of $G$. Then $G\/H$ is a locally compact Hausdorff space.
]
#proof[
  By @compactness-properties-of-orbit-spaces, $G\/H$ is locally compact. Moreover, since $H$ is closed in $G$, by @separation-properties-of-left-coset-spaces, $G\/H$ is Hausdorff.
]
#corollary[Properness Criterion for Left Coset Projections][

  Let $H$ be a subgroup of a topological group $G$.
  Then the following are equivalent:

  + $H$ is compact.

  + The canonical projection
    $pi : G arrow.r G\/H$ is proper.

  Moreover, if these conditions hold, $pi$ is
  also a closed map.

] <properness-criterion-for-left-coset-projections>

#proof[
  - (i) $==>$ (ii). Since $G\/H$ is the orbit space of the continuous right action of $H$ on $G$. By @orbit-projection-of-compact-group-is-proper, $pi$ is a closed proper map.

  - (ii) $==>$ (i). Since ${H}$ is compact and $pi$ is proper, $H = pi^(-1)({H})$ is compact.
]
#proposition[
  Let $H$ be a subgroup of a topological group $G$. Then we have

  - $H$ is closed $<==>$ $G\/H$ is $op("T")_(1)$.

  - $H$ is open $<==>$ $G\/H$ is discrete.

  - Suppose $G$ is compact. $H$ is open $<==>$ $G\/H$ is finite.

  - If $H$ is a normal subgroup of $G$, then $G\/H$ is a topological group.

  - If $H = overline({ 1_(G) })$, then $G\/H$ is a Hausdorff topological group.

]

#proposition[

  Let $H$ be a subgroup of a Hausdorff topological group $G$. Then we have

  - $G$ is locally compact $arrow.r.double.long$ $G\/H$ is locally compact.

  - $H$ is closed $<==>$ $G\/H$ is Hausdorff.

  - $H$ is locally compact $arrow.r.double.long$ $H$ is a closed subgroup of $G$.

  - $H$ is compact $arrow.r.double.long$ $G arrow.r G\/H$ is a closed map.

]

=== Homogeneous Space
#proposition[

  Let $G$ be a second countable locally compact Hausdorff group and $X$ be a locally compact space. Given a continuous transitive topological group action $G arrow.cw.half X$, we have the following $G$-set isomorphism

  $
    G\/"Stab"_(G) (x) & -->^(tilde.op) X \
     g "Stab"_(G) (x) & mapsto.long g x
  $

  which in the meantime is a homeomorphism.

]

#proof[
  We know the map is a bijection, and it is obvious from the definitions that it is continuous, and so we only have to show that it is open. Let $U$ be an open subset of $G$, and let $g in U$; we have to show that $g x$ is an interior point of $U x$.

  Consider the map

  $
     G times G & --> G\, \
    (h \, h' ) & mapsto.long g h h'
  $

  It is continuous and maps $(e\,e)$ into $U$, and so there is a neighbourhood $V$ of $e$, which we can take to be compact, such that $V times V$ is mapped into $U$; thus $g V^(2) subset U$. After replacing $V$ with $V inter V^(- 1)$, we can assume $V^(- 1) = V$. (Here $V^(- 1) = {h^(- 1) divides h in V}\;V^(2) = {h h' divides h \, h' in V}$.)

  As $e in V\,G$ is a union of the interiors of the sets $g V\,g in G$. Fix a countable base for the topology on $G$. The sets from the countable base contained in the interior of some $g V$ form a countable cover of $G$. There exists a countable set of elements $g_(1)\,g_(2)\,dots.h in G$ such that each set in the countable cover is contained in at least one set $g_(i) V$. Now $G = union.big g_(n) V$.

  As $g_(n) V$ is compact, its image $g_(n) V x$ in $X$ is compact, and as $X$ is Hausdorff, this implies that $g_(n) V x$ is closed. The following lemma shows that at least one of the sets $g_(n) V x$ has an interior point. But $y mapsto g_(n) y : X arrow.r X$ is a homeomorphism mapping $V x$ onto $g_(n) V x$, and so $V x$ has interior point, i.e., there is a point $h x in V x$ and an open subset $W$ of $X$ such that $h x in W subset V x$. Now

  $
    g x = g h^(- 1) dot.op h x in g h^(- 1) W subset g V^(2) x subset U x
  $

  which shows that $g x$ is an interior point of $U x$. This completes the proof.
]

#proposition[

  Let $G$ be a locally compact group acting on a topological space $X$ such that for one (hence every) point $x_(0) in X$, the stabilizer $op("Stab")_(G) (x_(0))$ is compact and the map

  $
    G\/"Stab"_(G) (x_(0)) & --> X \
     g "Stab"_(G) (x_(0)) & mapsto.long g x_(0)
  $

  is a homeomorphism. Then the following conditions on a subgroup $Gamma$ of $G$ are equivalent:

  + For any compact subsets $K_(1)$ and $K_(2)$ of $X$, ${ gamma in Gamma divides gamma K_(1) inter K_(2) eq.not nothing }$ is finite.

  + $Gamma$ is a discrete subgroup of $G$.

]

#proposition[

  Let $G$ be a locally compact group acting on a topological space $X$ such that for one (hence every) point $x_(0) in X$, the stabilizer $op("Stab")_(G) (x_(0))$ is compact and the map

  $
    G\/"Stab"_(G) (x_(0)) & --> X \
     g "Stab"_(G) (x_(0)) & mapsto.long g x_(0)
  $

  is a homeomorphism. Suppose $Gamma$ is a discrete subgroup of $G$. Then we have

  + For every $x in X$, $op("Stab")_(Gamma) (x)$ is finite.

  + For any $x in X$, there is a neighbourhood $U$ of $x$ with the following property: if $gamma in Gamma$ and $U inter gamma U eq.not nothing$, then $gamma x = x$.

  + For any points $x$ and $y in X$ that are not in the same $Gamma$-orbit, there exist neighbourhoods $U$ of $x$ and $V$ of $y$ such that $gamma U inter V = nothing$ for all $gamma in Gamma$.

]

#proof[
  \(a) We saw in the proof of Proposition 2.4 that $p^(- 1)$ (compact) is compact, where $p(g)= g x$. Therefore $p^(- 1) (x)$ is compact, and the set we are interested in is $p^(- 1) (x)inter Gamma$. (b) Let $V$ be a compact neighbourhood of $x$. Because 2.4(a) holds, there is a finite set ${gamma_(1) \, dots.h \, gamma_(n) }$ of elements of $Gamma$ such that $V inter gamma_(i) V eq.not nothing$. Let $gamma_(1)\,dots.h\,gamma_(s)$ be the $gamma_(i)$ fixing $x$. For each $i > s$, choose disjoint neighbourhoods $V_(i)$ of $x$ and $W_(i)$ of $gamma_(i) x$, and put

  $
    U = V inter (inter.big_(i > s) V_(i) inter gamma_(i)^(- 1) W_(i) )
  $

  For $i > s\,gamma_(i) U subset W_(i)$ which is disjoint from $V_(i)$, which contains $U$.
]

#definition[Locally Finite Subset Family on Topological Space][

  Suppose $X$ is a topological space and $(A_(i))_(i in I)$ is a family of subsets of $X$. We say $(A_(i))_(i in I)$ is #strong[locally finite on $X$] if each point of $X$ has a neighborhood $U$ such that ${ i in I divides U inter A_(i) eq.not nothing }$ is a finite set.

] <locally-finite-subset-family>

=== Proper Topological Group Action <proper-topological-group-action>
#definition[Proper Topological Group Action][

  A continuous topological group action $G$ on a topological space $X$ is said to be a #strong[proper] if the map

  $
    G times X & --> X times X \
       (g\,x) & mapsto.long(g x\,x)
  $

  is a #statement-link(<proper-map>)[proper map].

]

#proposition[Equivalent Definition of Proper Action on Hausdorff Space][

  Suppose topological group $G$ acts on a Hausdorff topological space $X$ continuously. Then the following conditions are equivalent:

  + The action is proper.

  + For every compact subset $K subset.eq X$, the set $G_(K) = {g in G divides g K inter K eq.not nothing}$ is compact.

] <equivalent-definition-of-proper-action-on-Hausdorff-space>

#proof[
  \(i)$arrow.r.double.long$(ii). Define the map

  $
    Theta : G times X & --> X times X \
               (g\,x) & mapsto.long(g x\,x)
  $

  Suppose first that $Theta$ is proper. Then for any compact set $K subset.eq X$, we have

  $
    G_(K) & = { g in G : upright(" there exists ") x in K upright(" such that ") g dot.op x in K } \
          & = { g in G : upright(" there exists ") x in X upright(" such that ") Theta(g\,x)in K times K } \
          & = pi_(G) (Theta^(- 1) ( K times K ))
  $

  where $pi_(G) : G times X arrow.r G$ is the projection. Thus $G_(K)$ is compact.

  \(ii)$arrow.r.double.long$(i). Suppose $G_(K)$ is compact for every compact set $K subset.eq X$. Given a compact subset $L subset.eq X times X$, let $K = op("pr")_(1) (L)union op("pr")_(2) (L)subset.eq X$, where $op("pr")_(1),op("pr")_(2) : X times X arrow.r X$ are the projections onto the first and second factors, respectively. Then

  $
    Theta^(- 1) (L)subset.eq Theta^(- 1) (K times K)= {(g,x): g x in K "and" x in K } subset.eq G_(K) times K
  $

  Since $X times X$ is Hausdorff, $L$ is closed in $X times X$, and so $Theta^(- 1) (L)$ is closed in $G times X$ by continuity. Thus $Theta^(- 1) (L)$ is a closed subset of the compact set $G_(K) times K$ and is therefore compact.
]

#proposition[

  Suppose topological group $G$ acts on a Hausdorff topological space $X$ continuously. If $G$ is compact, then the action is proper.

]

#proof[
  Suppose $G$ is a compact group acting continuously on a Hausdorff space $X$. Define the map

  $
    Theta : G times X & --> X times X \
               (g\,x) & mapsto.long(g x\,x)
  $

  Given a compact set $L subset.eq X times X$, let $K = op("pr")_(2) (L)$, where $op("pr")_(2) : X times X arrow.r X$ is the projection on the second factor. Since the continuous image of compact set is compact, $K$ is also compact. Because $X times X$ is Hausdorff, $L$ is closed in $X times X$. Thus $Theta^(- 1) (L)$ is a closed subset of $G times K$. By @sufficient-condition-for-compactness, $G times K$ as a product of compact spaces is compact. Hence $Theta^(- 1) (L)$ as a closed subset of a compact space is compact. Therefore $Theta$ is a proper map.
]

#proposition[

  If a topological group $G$ acts continuously and properly on a locally compact Hausdorff space $E$, then the orbit space $G without E$ is Hausdorff.

]

#proof[
  Let $cal(O) subset.eq X times X$ be the orbit relation defined in Problem 3-22. By the result of that problem, the orbit space is Hausdorff if and only if $cal(O)$ is closed in $X times X$. But $cal(O)$ is just the image of the map $Theta : G times X arrow.r X times X$ defined by (12.5). Since $X$ is a locally compact Hausdorff space, the same is true of $X times X$, so it follows from Theorem 4.95 that $Theta$ is a closed map. Thus the orbit relation is closed and $G backslash X$ is Hausdorff.
]

#example[Nonproper Actions can Yield Hausdorff Orbit Spaces][

  If $X$ is any locally compact Hausdorff space and $G$ is any noncompact group acting trivially on $X$ (meaning that $g dot.op e = e$ for all $g$ and all $x in X$), then $G backslash X = X$ is Hausdorff but it is easy to see that the action is not proper.

]

#proposition[Proper Group Action Has Compact Stabilizer Groups][

  A proper topological group action $G arrow.cw.half X$ has compact stabilizer groups $op("Stab")_(G) (x)$ at all points $x in X$.

]

#definition[Open Fundamental Domain][

  Suppose $X$ is a second-countable, connected, locally connected, locally compact, Hausdorff topological space. Let $G$ be a discrete group acting properly on $X$. A #strong[fundamental domain] for the action is a subset $D subset.eq X$ such that

  + $(overline(D))^(compose) = D$.

  + The collection ${ g overline(D) divides g in G }$ covers $X$, i.e., $X = union.big_(g in G) g overline(D)$.

  + $g D inter D = nothing$ for all $g in G - { 1_(G) }$.

  + The collection ${ g overline(D) divides g in G }$ is #statement-link(<locally-finite-subset-family>)[locally finite] on $X$, i.e., each point of $X$ has a neighborhood $U$ such that ${ g in G divides U inter g overline(D) eq.not nothing }$ is a finite set.

]


== Construction <construction>
=== Quotient Object <quotient-object>
#definition[Quotient Topological Group][

  Let $G$ be a topological group and $N$ be a normal subgroup of $G$. The #strong[quotient topological group] $G\/N$ is quotient group $G\/N$ endowed with the quotient topology, that is, the #statement-link(<final-topology>)[final topology] with respect to the canonical projection map

  $
    pi : G & --> G\/N \
         g & mapsto.long g N
  $

  The group operation is defined by

  $
    m' : G\/N times G\/N & --> G\/N \
              (g N\,h N) & mapsto.long g h N
  $

  and the inversion map is defined by

  $
    v' : G\/N & --> G\/N \
          g N & mapsto.long g^(- 1) N
  $

  Under the quotient topology, the group multiplication map $mu$ and the inversion map $sigma$ are continuous, which makes $G\/N$ a topological group.

]

#remark[

  #commutative_diagram(
    $
      G times G edge("r", pi^(*), ->) edge("d", m, #right, ->) & G\/N times G\/N edge("d", m', ->) \
                                   G edge("r", pi, #right, ->) & G\/N
    $,
  )

  We can check the diagram is commutative as follow: for any $g\,h in G$, we have

  $
    pi compose m(g\,h)= pi(g h)= g h N = pi(g)pi(h)= m' compose pi^(*) (g\,h)\,
  $

  Thus $m' compose pi^(*) = pi compose m$ is continuous. According to @product-of-open-quotient-maps-is-open-quotient-map, $pi$ is an open quotient map implies that $pi^(*)$ is an open quotient map. By @equivalent-characterization-of-quotient-map, since $pi^(*)$ is a quotient map, $m'$ is continuous.

  Similarly, we can check that the diagram

  #commutative_diagram(
    $
      G edge("r", pi, ->) edge("d", v, #right, ->) & G\/N edge("d", v', ->) \
                       G edge("r", pi, #right, ->) & G\/N
    $,
  )

  is commutative as follow: for any $g in G$, we have

  $
    pi compose v(g)= pi(g^(- 1))= g^(- 1) N = pi(g)^(- 1)= v' compose pi(g)\,
  $

  which implies $v' compose pi = v compose pi$ is continuous. By @equivalent-characterization-of-quotient-map, since $pi$ is a quotient map, $v'$ is continuous.

]

#proposition[Universal Property of Quotient of Topological Group][

  Let $G$ and $H$ be topological groups and $N$ be a normal subgroup of $G$. Let $pi : G arrow.r G\/N$ be the canonical projection. Let $f : G arrow.r H$ be a continuous group homomorphism such that

  $
    N subset.eq ker f .
  $

  Then there exists a unique continuous group homomorphism $macron(f) : G\/N arrow.r H$ such that the following diagram commutes:

  #commutative_diagram(
    $
      G edge("r", f, ->) edge("d", pi, #right, ->) & H \
          G\/N edge("ru", overline(f), #right, ->) &
    $,
  )

]

=== Limit <limit-2>
#definition[Limit in $mathsf("TopGrp")$][

  Let $F : mathsf("J") arrow.r mathsf("TopGrp")$ be a functor and $U_(mathsf("Grp")) : mathsf("TopGrp") arrow.r mathsf("Grp")$. The underlying group of $varprojlim F$ is $varprojlim U_(mathsf("Grp")) compose F$. The topology on $varprojlim F$ is the initial topology with respect to the collection of canonical projection maps ${ op("pr")_(j) }_(j in op("Ob") (mathsf("J")))$, where $op("pr")_(i)$ is the projection map

  $
              op("pr")_(j) : varprojlim F & --> F(j) \
    (x_(j))_(j in op("Ob") (mathsf("J"))) & mapsto.long x_(j)
  $

]

=== Inverse Limit <inverse-limit>
#definition[Inverse Limit in $mathsf("TopGrp")$][

  Let $mathsf("I")$ be a filtered thin category and $F : mathsf("I")^(op("op")) arrow.r mathsf("TopGrp")$ be a functor. Similar to the inverse limit in Grp, we can unpack the information of $F$ into an inverse system $((G_(i) )_(i in I) \, (f_(i j))_(i lt.eq j in I))$. The inverse limit of this inverse system is $varprojlim F$, also denoted by $varprojlim_(i in I) G_(i)$. \ To give a concrete construction of $varprojlim_(i in I) G_(i)$, we can take the inverse limit of the underlying group and endow it with the subspace topology induced by the #statement-link(<product-topology>)[product topology] on $product_(i in I) G_(i)$.

]

#proposition[Neighborhood Basis of Inverse Limit][

  Let $mathsf("I")$ be a filtered thin category and $F : mathsf("I")^(op("op")) arrow.r mathsf("TopGrp")$ be a functor and $varprojlim F$ be the limit of $F$. If $cal(N)_(j)$ is a neighborhood basis of $1_(F(j))$ for each $j in op("Ob") (mathsf("J"))$, then the collection of sets

  $
    {op("pr")_(j)^(- 1) ( N_(j) ) divides j in op("Ob") (mathsf("J")) \, N_(j) in cal(N)_(j) }
  $

  is a neighborhood basis of $1_(varprojlim F)$.

]

=== Colimit <colimit>
#definition[Colimit in $mathsf("TopGrp")$][

  Let $F : mathsf("J") arrow.r mathsf("TopGrp")$ be a functor and $U_(mathsf("Grp")) : mathsf("TopGrp") arrow.r mathsf("Grp")$. The underlying group of $varinjlim F$ is $varinjlim U_(mathsf("Grp")) compose F$. The topology on $varinjlim F$ is the final topology with respect to the collection of canonical projection maps ${ ell_(j) }_(j in op("Ob") (mathsf("J")))$, where $ell_(j)$ is the projection map

  $
                      ell_(j) : F(j) & --> varinjlim F \
    (x_(j))_(op("Ob") (mathsf("J"))) & mapsto.long x_(j)
  $

]

=== Restricted Product <restricted-product>
#definition[Restricted Product of Locally Compact Groups][

  Let $I$ be an index set and $F subset.eq I$ be a finite subset of $I$. Suppose $G_(i)$ is a locally compact group for each $i in I$, and $K_(i) subset.eq G_(i)$ is an open compact subgroup for each $i in I - F$. The underlying set of the #strong[restricted product] of the groups $G_(i)$

  $
    product_(i in I)^(') G_(i)
  $

  is the subset of $product_(i in I) G_(i)$ consisting of all elements $(g_(i))_(i in I)$ such that $g_(i) in K_(i)$ for all but finitely many $i in I - S$. The restricted product is a subgroup of the product group $product_(i) G_(i)$. The topology of the restricted product is given by one of the following equivalent definitions:

  + #strong[basis]: $product_(i in I)^(') G_(i)$ has basis of open sets of the form

    $
      product_(i in I) U_(i)\,
    $

    where $U_(i)$ is an open set in $G_(i)$ and $U_(i) = K_(i)$ for all but finitely many $i in I - F$.

  + #strong[neighborhood basis]: the identity of $product_(i in I)^(') G_(i)$ has neighborhood basis at $(g_(i))_(i in I)$ consisting of sets of the form

    $
      product_(i in I) N_(i)\,
    $

    where $N_(i)$ is a neighborhood of $1_(G_(i)) in G_(i)$ and $N_(i) = K_(i)$ for all but finitely many $i in I - F$.

]

#lemma[Subgroup $G_(S)$ of the Restricted Product][

  Let $I$ be an index set and $F subset.eq I$ be a finite subset of $I$. Suppose $G_(i)$ is a locally compact group for each $i in I$, and $K_(i) subset.eq G_(i)$ is an open compact subgroup for each $i in I - F$. Let

  $
    G := product_(i in I)^(') G_(i)
  $

  be the restricted product of the groups $G_(i)$ with respect to the open compact subgroups $K_(i)$.

  Define

  $
    cal(S) = {S subset.eq I mid(bar.v) S upright(" is finite and ") F subset.eq S} .
  $

  Consider the subgroup $G_(S)$ of $G$ defined by

  $
    G_(S) := product_(i in S) G_(i) times product_(i in I - S) K_(i) .
  $

  Endow $G_(S)$ with the subspace topology from $G$. Then the following hold:

  + The subspace topology $tau_(op("sub"))$ on $G_(S)$ coincides with the product topology $tau_(op("prod"))$ on $G_(S)$.

  + $G_(S)$ is a locally compact group.

] <subgroup-G-S-of-the-restricted-product>

#proof[
  + First, we prove $tau_(op("sub")) subset.eq tau_(op("prod"))$. Note that $tau_(op("sub"))$ has basis of open sets of the form

    $
      G_(S) inter (product_(i in T) U_(i) times product_(i in I - T) K_(i) )\,
    $

    where $T in cal(S)$, $U_(i)$ is open set of $G_(i)$ and $U_(i) eq.not K_(i)$ for any $i in T - F$. We can rewrite this as

    $
      G_(S) inter (product_(i in T) U_(i) times product_(i in I - T) K_(i) ) = product_(i in S inter T) U_(i) times product_(i in T - S) (U_(i) inter K_(i))times product_(i in I - T) K_(i) = product_(i in I) H_(i)
    $

    where

    $
      H_(i) = cases(delim: "{", U_(i) & upright("if ") i in S inter T, U_(i) inter K_(i) & upright("if ") i in T - S, K_(i) & upright("if ") i in I - T) .
    $

    So we see that $S union T$ is finite, and for any $i in I - S union T$, we have $H_(i) = K_(i)$. Then $product_(i in I) H_(i)$ is a basic open set of $tau_(op("prod"))$.

    Then we prove $tau_(op("prod")) subset.eq tau_(op("sub"))$. Note that $tau_(op("prod"))$ has basis of open sets of the form

    $
      product_(i in I) V_(i)\,
    $

    where $V_(i)$ is an open set in $G_(i)$ and $V_(i) = K_(i)$ for all but finitely many $i in I - S$. Since $V_(i) = K_(i)$ for all but finitely many $i in I - F$, $product_(i in I) V_(i)$ is also a basic open set of $G$. Note that

    $
      product_(i in I) V_(i) = G_(S) inter (product_(i in I) V_(i) ) .
    $

    We see $product_(i in I) V_(i)$ is a basic open set of $tau_(op("sub"))$. Thus we have $tau_(op("sub")) subset.eq tau_(op("prod"))$. Therefore, we conclude that $tau_(op("sub")) = tau_(op("prod"))$.

  + By #statement-link(<sufficient-condition-for-compactness>)[Tychonoff's theorem], the product of compact spaces is compact. So

    $
      product_(i in I - S) K_(i)
    $

    is compact. According to @properties-of-locally-compact-space, since $G_(S)$ is a product of a finite number of locally compact groups, $G_(S)$ is locally compact.
]

#proposition[Restricted Product as a Direct Limit][

  Let $I$ be an index set and $F subset.eq I$ be a finite subset of $I$. Suppose $G_(i)$ is a locally compact group for each $i in I$, and $K_(i) subset.eq G_(i)$ is an open compact subgroup for each $i in I - F$. Let

  $
    G := product_(i in I)^(') G_(i)
  $

  be the restricted product of the groups $G_(i)$ with respect to the open compact subgroups $K_(i)$.

  Define

  $
    cal(S) = {S subset.eq I mid(bar.v) S upright(" is finite and ") F subset.eq S} .
  $

  Then $(cal(S)\,subset.eq)$ is a directed set. Consider the subgroup $G_(S)$ of $G$ defined by

  $
    G_(S) := product_(i in S) G_(i) times product_(i in I - S) K_(i) .
  $

  Endow $G_(S)$ with the subspace topology from $G$. Then the family $(G_(S) )_(S in cal(S))$ together with the inclusion maps

  $
    (i_(S\,T) : G_(S) arrow.r.hook G_(T) )_(S subset.eq T)
  $

  is a directed system of topological groups. And the restricted product $G$ together with the inclusion maps

  $
    (i_(S) : G_(S) arrow.r.hook G)_(S in cal(S))
  $

  is the direct limit of this directed system in $mathsf("TopGrp")$:

  $
    G tilde.equiv varinjlim_(S in cal(S)) G_(S)
  $

] <restricted-product-as-direct-limit>

#proof[
  #strong[\1. $G$ is the set-theoretic union of the $G_(S)$.] \ Given any $g =(g_(i))_(i in I)in G$, define

  $
    S_(g) := F union {i in I - F divides g_(i) in.not K_(i) } .
  $

  Then we have $S_(g) in cal(S)$ and $g in G_(S_(g))$. Thus we obtain $G subset.eq union.big_(S in cal(S)) G_(S)$. Conversely, for any $S in cal(S)$, we have $G_(S) subset.eq G$. Therefore, As a set, the restricted product is the union of the subgroups $G_(S)$ for all $S in cal(S)$:

  $
    G = union.big_(S in cal(S)) G_(S) .
  $

  #strong[\2. The topology $tau$ on $G$ is the final topology $tau_(op("fin"))$ for the family $(i_(S))_(S in cal(S))$.] \ First, we prove $tau subset.eq tau_(op("fin"))$. $G$ has basis of open sets of the form

  $
    product_(i in I) U_(i)\,
  $

  where $U_(i)$ is an open set in $G_(i)$ and $U_(i) = K_(i)$ for all but finitely many $i in I - F$. Suppose $U$ is such a basic open set of $G$. Then for each $S in cal(S)$, $i_(S)^(- 1) (U)= U inter G_(S)$ is an open set of $G_(S)$. Thus $tau subset.eq tau_(op("fin"))$.

  Then we prove $tau_(op("fin")) subset.eq tau$. If $U in tau_(op("fin"))$, then for each $S in cal(S)$, $i_(S)^(- 1) (U)= U inter G_(S)$ is open in $G_(S)$. Given any $g in U$, we have $g in G_(S_(g))$. So $U inter G_(S_(g))$ is a neighborhood of $g$ in $G_(S)$. According to @subgroup-G-S-of-the-restricted-product, the topology on $G_(S)$ is the product topology, which implies that $G_(S)$ has a neighbor basis at the point $g$ of all sets of the form

  $
    product_(i in I) N_(i)\,
  $

  where $N_(i)$ is an open neighborhood of $x$ in $G_(i)$ and $N_(i) = K_(i)$ for all but finitely many $i in I - S$. Thus we have

  $
    g in product_(i in I) N_(i) subset.eq U inter G_(S_(g))
  $

  where $N_(i)$ is an open neighborhood of $x$ in $G_(i)$ for each $i in I$ and $N_(i) = K_(i)$ for all but finitely many $i in I - F$. Let $N := product_(i in I) N_(i)$. Thus $N$ is an open neighborhood of $g$ in $G$ such that $N subset.eq U$. Therefore, $U$ is an open set in $G$ and we have $tau_(op("fin")) subset.eq tau$. Combining it with $tau subset.eq tau_(op("fin"))$ we get $tau = tau_(op("fin"))$.

  #strong[\3. Universal property.] \ Let $H$ be a topological group and suppose we are given a compatible family of continuous homomorphisms

  $
    (phi_(S) : G_(S) --> H)_(S in cal(S))\,#h(2em) phi_(T) compose i_(S\,T) = phi_(S) upright(" whenever ") S subset.eq T .
  $

  - #emph[Definition of the candidate map.] Define a map

    $
      Phi : G & --> H \
            g & mapsto.long phi_(S_(g)) (g)
    $

    For any $g\,h in G$, let $T := S_(g) union S_(h)$. Then we have

    $
      S_(g) subset.eq T\,quad S_(h) subset.eq T\,quad S_(g h) subset.eq T
    $

    and

    $
      Phi(g h) & = phi_(S_(g h)) (g h) \
               & = phi_(T) (i_(S_(g h)\,T) (g h)) \
               & = phi_(T) (g h) \
               & = phi_(T) (g)phi_(T) (h) \
               & = phi_(T) (i_(S_(g)\,T) ( g )) phi_(T) (i_(S_(h)\,T) ( h )) \
               & = phi_(S_(g)) (g)phi_(S_(h)) (h) \
               & = Phi(g)Phi(h).
    $

    Hence, $Phi$ is a group homomorphism.

  - #emph[Continuity.] Let $S$ be any element of $cal(S)$. Since for any $g in G_(S)$, we have $S_(g) subset.eq S$, we can check that

    $
      Phi compose i_(S) (g)= Phi(g)= phi_(S_(g)) (g)= phi_(S) (g).
    $

    So we have $Phi compose i_(S) = phi_(S)$, which is continuous by assumption. Because the topology on $G$ is final for $(i_(S))_(S in cal(S))$, this implies $Phi$ is continuous.

  - #emph[Uniqueness.] If $Psi : G arrow.r H$ is another continuous homomorphism with $Psi compose i_(S) = phi_(S)$ for all $S in cal(S)$, then for every $g in G$ we have

    $
      Psi(g)= Psi(i_(S_(g)) (g))= phi_(S_(g)) (g)= Phi(g)
    $

    which shows that $Psi$ and $Phi$ agree on all elements of $G$. Hence, we conclude that the map $Phi$ is unique.
]

#proposition[Properties of Restricted Product][

  Let $I$ be an index set and $F subset.eq I$ be a finite subset of $I$. Suppose $G_(i)$ is a locally compact group for each $i in I$, and $K_(i) subset.eq G_(i)$ is an open compact subgroup for each $i in I - F$. Then the restricted product $product_(i in I)^(') G_(i)$ has the following properties:

  + The restricted product is a locally compact group.

]

#proof[
  + Given any $g in G$, define

    $
      S_(g) := F union {i in I - F divides g_(i) in.not K_(i) } .
    $

    From @restricted-product-as-direct-limit we see $G_(S_(g))$ is a locally compact group and $g in G_(S_(g))$. Thus $G_(S_(g))$ is a compact neighborhood of $g$ in $G$. This shows that $G$ is locally compact.
]

#example[Topological Embedding into Restricted Product][

  Let $I$ be an index set and $F subset.eq I$ a finite subset of $I$. Suppose $G_(i)$ is a locally compact group for each $i in I$, and $K_(i) subset.eq G_(i)$ is an open compact subgroup for each $i in I - F$. Then for any $v in I$, the group homomorphism

  $
    iota_(v) : G_(v) & --> product_(i in I)^(') G_(i) \
                   x & mapsto.long(
                         dots.h.c\,1\,1\,x_(arrow.t\
                         v upright("th component"))\,1\,1\,dots.h.c
                       )
  $

  is a topological embedding, identifying $G_(v)$ as a closed subgroup of $product_(i in I)^(') G_(i)$.

]

#proof[
  It is easy to check that $iota_(v)$ is an injective group homomorphism. Next we check the continuity of $iota_(v)$ at $1 in G_(v)$. For any neighborhood basis of $iota_(v) (1)$

  $
    product_(i in I) A_(i) in.rev(1\,1\,dots.h.c)\,
  $

  where $A_(i)$ is open set in $G_(i)$ and $A_(i) = K_(i)$ for all but finitely many $i$, we have

  $
    iota_(k)^(- 1) (product_(i in I) A_(v) ) = A_(v)\,
  $

  which is open in $G_(v)$. Hence $iota_(v)$ is continuous.
]


== Harr Measure <harr-measure>
Recall that the Borel $sigma$-algebra on a topological space $X$ is the smallest $sigma$-algebra containing all open sets of $X$

$
  cal(B)(X):= sigma("Ob" (mathsf("Open")_(X) )).
$

A Borel measure on a topological space $X$ is a measure defined on the measurable space $(X\,cal(B)(X))$.

#definition[Left-translation-invariant Borel Measure on Topological Group][

  Let $G$ be a topological group. A Borel measure $mu$ on $G$ is said to be #strong[left-translation-invariant] if for every Borel set $S subset.eq G$ and every $g in G$, we have

  $
    mu(g S)= mu(S).
  $

  A Borel measure $mu$ on $G$ is said to be #strong[right-translation-invariant] if for every Borel set $S subset.eq G$ and every $g in G$, we have

  $
    mu(S g)= mu(S).
  $

]

#theorem[Existence and Uniqueness of Haar Measure][

  Let $(G\,tau)$ be a locally compact Hausdorff topological group. Then there exists, up to a positive multiplicative constant, a unique countably additive, nontrivial Borel measure $mu$ on $G$ satisfying the following properties:

  + $mu$ is left-translation-invariant.

  + $mu$ is finite on compact sets.

  + $mu$ is outer regular on Borel sets: for any Borel set $S in cal(B)(G)$, we have

    $
      mu(S)= inf { mu(U)divides S subset.eq U\,U upright(" open") } .
    $

  + $mu$ is inner regular on open sets: for any open set $U in tau$, we have

    $
      mu(U)= sup { mu(K)divides K subset.eq U\,K upright(" compact") } .
    $

  Such a measure on $(G\,cal(B)(G))$ is called a #strong[left Haar measure] on $G$.

]

#definition[Haar Measure][

  Let $G$ be a locally compact Hausdorff topological group. A #strong[Haar measure] on $G$ is a left-invariant regular Borel measure on $G$ that is finite on compact sets and nonzero on open sets.

]

== Topological Ring <topological-ring>
#definition[Topological Ring][

  A #strong[topological ring] is a ring $R$ equipped with a topology $tau$ such that the ring addition map

  $
    + : R times R & --> R \
           (a\,b) & mapsto.long a + b
  $

  the ring multiplication map

  $
    dot.op : R times R & --> R \
                (a\,b) & mapsto.long a dot.op b
  $

  and the addition inverse map

  $
    - : R & --> R \
        a & mapsto.long - a
  $

  are continuous maps.

]

#definition[Restricted Product of Locally Compact Rings][

  Let $I$ be an index set and $S subset.eq I$ a #strong[finite] subset of $I$. Suppose $R_(i)$ is a locally compact ring for each $i in I$, and $J_(i) subset.eq R_(i)$ is an open compact subring for each $i in I - S$. The underlying set of the #strong[restricted product] of the rings $R_(i)$

  $
    product_(i in I)^(') R_(i)
  $

  is the subset of $product_(i) R_(i)$ consisting of all elements $(r_(i))_(i in I)$ such that $r_(i) in J_(i)$ for all but finitely many $i in I - S$. The restricted product is a subring of the product ring $product_(i) R_(i)$, and is given the topology whose basis of open sets are those of the form

  $
    product_(i in I) A_(i)\,
  $

  where $A_(i)$ is open in $R_(i)$ and $A_(i) = J_(i)$ for all but finitely many $i$.

]

#proposition[

  Let $R$ be topological ring and $frak(a)$ be an ideal of $R$. Then the topological closure $overline(frak(a))$ of $frak(a)$ is an ideal of $R$.

]

#proof[
  Acoording to @closure-of-subgroup-of-topological-group, $overline(frak(a))$ is an additive subgroup of $(R\,+)$. It remains to show that $overline(frak(a))$ is closed under multiplication by elements of $R$. Let $r in R$ and $a in overline(frak(a))$. For any net $(a_(alpha))_(alpha in A)$ in $frak(a)$ converging to $a$, since the multiplication is continuous, we have $r a_(alpha) arrow.r r a$. Since $r a_(alpha) in frak(a)$, the limit of the net $(r a_(alpha))_(alpha in A)$ must lie in the closure of $frak(a)$. So we have $r a in overline(frak(a))$.
]

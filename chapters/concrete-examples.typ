#import "@local/math-notes:0.4.0": *
#import "../lib/common.typ": *

= Concrete Examples <concrete-examples>
A topological space $X$ is called locally Euclidean if there is a non-negative integer $n$ such that every point in $X$ has a neighborhood which is homeomorphic to real n-dimensional space $RR^(n)$.

A topological manifold is a locally Euclidean Hausdorff space. In this chapter we focus on some concrete topological manifolds to develop a topological intuition. Topological manifold will be called manifold in brief whenever we mention it.

== One-dimensional manifolds <one-dimensional-manifolds>
=== Real affine line $RR^(1)$ <real-affine-line>
The real line $RR^(1)$ carries a standard topology, which can be introduced from the metric defined above. The real line is homeomorphic to any open interval $(a\,b)in RR$.

#figure(image("../images/concrete-examples/geometric-diagram-04.pdf"))

One homeomorphic mapping is

$
  f : RR^(1)  arrow.r(a\,b)\,#h(2em) x mapsto frac(b - a, pi) arctan (x) + frac(a + b, 2) .
$

=== Circle $S^(1)$ <circle>
The circle $S^(1)$ is defined by $S^(1) = {(x\,y)in RR^(2)\|x^(2) + y^(2) = 1 }$. $S^(1)$ can be described as $S^(1)  tilde.equiv RR^(1)  union { oo }$, which is real line plus a single point representing infinity in both directions. Therefore, if a single point $P$ is removed from a circle, it becomes homeomorphic to $RR^(1)$.

#figure(image("../images/concrete-examples/geometric-diagram-05.pdf"))

This homeomorphism is exactly the stereographic projection of $P$. Take $P =(0\,1)$ and the stereographic projection is given by

$
  p r : S^(1) - P arrow.r RR^(1)\,#h(2em) & (x\,y)mapsto X = frac(x, 1 - y)\,\
  p r^(- 1) : RR^(1)  arrow.r S^(1) - P\,#h(2em) & X mapsto(x\,y)= (frac(2 X, X^(2) + 1) \, frac(X^(2) - 1, X^(2) + 1)) .
$

=== Real projective line $P^(1) (RR)$ <real-projective-line>
Real projective line $P^(1) (RR)$ is the set of equivalence classes of $RR^(2) -(0\,0)$ under the equivalence relation $tilde.op$ defined by $x tilde.op y$ if there is a nonzero real number $lambda$ such that $x = lambda y$. Given any representative element $(x\,y)in RR^(2) -(0\,0)$, the equivalence class of $(x\,y)$ is denoted in the form of homogeneous coordinates $[x : y]$. Clearly we have $[x : y]=[lambda x : lambda y]$ for any nonzero $lambda in RR$.

Real projective line consists of all 1-dimensional subspace of $RR^(2)$.

#figure(image("../images/concrete-examples/geometric-diagram-06.pdf"))

By introduce the continuous mapping

$
  r : P^(1) (RR) & arrow.r RR^(1)  union { oo }\,\
  [x : y] & mapsto x / y\,
$

we can clearly see $P^(1) (RR)tilde.equiv S^(1)$. $P^(1) (RR)$ can be constructed by identifying the antipodal points of $S^(1)$.

#figure(image("../images/concrete-examples/geometric-diagram-07.pdf"))

== Two-dimensional manifolds: examples <two-dimensional-manifolds-examples>
=== Real affine plane $RR^(2)$ <real-affine-plane>
The real affine plane $RR^(2)$ carries a standard topology. $RR^(2)$ is homeomorphic to any open region $G in RR$. Since the mapping $(x\,y)mapsto x + op("i") y$ is a homeomorphism, we have $RR^(2)  tilde.equiv CC$.

=== Sphere $S^(2)$ <sphere>
The circle $S^(2)$ is defined by $S^(2) = {(x\,y\,z)in RR^(3)\|x^(2) + y^(2) + z^(2) = 1 }$. Similarly we have $S^(2)  tilde.equiv RR^(2)  union { oo }$ and the stereographic projection of $P =(0\,0\,1)$

$
  p r : S^(2) - P arrow.r RR^(2)\,#h(2em) & (x\,y\,z)mapsto(X\,Y)= (frac(x, 1 - z) \, frac(y, 1 - z))\,\
  p r^(- 1) : RR^(1)  arrow.r S^(1) - P\,#h(2em) & (X\,Y)mapsto(x\,y\,z)= (frac(2 X, X^(2) + Y^(2) + 1) \, frac(2 Y, X^(2) + Y^(2) + 1) \, frac(X^(2) + Y^(2) - 1, X^(2) + Y^(2) + 1)) .
$

Sphere $S^(2)$ can be described by a square with some edges identified as follows

#figure(image("../images/concrete-examples/geometric-diagram-08.pdf"))

=== Real projective plane $P^(2) (RR)$ <real-projective-plane>
Real projective plane $P^(2) (RR)=(RR^(3) - {(0\,0\,0)})\/tilde.op$ where $x tilde.op y$ whenever there is a nonzero real number $lambda$ such that $x = lambda y$. $P^(2) (RR)tilde.equiv RR^(2)  union.sq P^(1) (RR)tilde.equiv RR^(2)  union.sq RR^(1)  union.sq { oo }$.

#figure(image("../images/concrete-examples/geometric-diagram-09.pdf"))

$P^(2) (RR)$ can be constructed by identifying the antipodal points of $S^(2)$, which can be represented by $S^(2)\/{ 1\,- 1 }$. $P^(2) (RR)$ can also be constructed from a closed unit disk $overline(D^(2))$ by identifying the antipodal points of the boundary $partial overline(D^(2)) = S^(1)$. Another way to describe $P^(2) (RR)$ is a square with some edges identified as follows

#figure(image("../images/concrete-examples/geometric-diagram-10.pdf"))

=== Complex projective line $P^(1) (CC)$ <complex-projective-line>
Complex projective line $P^(1) (CC)$ is the set of equivalence classes of $CC^(2) -(0\,0)$ under the equivalence relation $tilde.op$ defined by $x tilde.op y$ if there is a nonzero complex number $lambda$ such that $x = lambda y$. We have the following homeomorphisms $P^(1) (CC)tilde.equiv CC union { oo } tilde.equiv RR^(2)  union { oo } tilde.equiv S^(2)$.

=== Torus $T^(2)$ <torus>
A torus $T^(2)$ is a closed surface defined as the product of two circles $S^(1)  times S^(1)$. Torus can be described by a square with some edges identified as follows

#figure(image("../images/concrete-examples/geometric-diagram-11.pdf"))

=== Möbius strip <möbius-strip>
Möbius strip can be described by a square with some edges identified as follows

#figure(image("../images/concrete-examples/geometric-diagram-12.pdf"))

=== Klein bottle <klein-bottle>
Klein bottle can be described by a square with some edges identified as follows

#figure(image("../images/concrete-examples/geometric-diagram-13.pdf"))

== Compact two-dimensional manifolds: classification <compact-two-dimensional-manifolds-classification>
=== Orientable surfaces <orientable-surfaces>
Orientable surface of genus $g$ is a surface that has $g$ holes. It is denoted by $M_(g)$. For $g gt.eq 1$, $M_(g)$ can be described by a $4 g$-gon with some edges identified as follows

#figure(image("../images/concrete-examples/geometric-diagram-14.pdf"))

The fundamental group of $M_(g)$ is given by

$
  pi_(1) (M_(g))= chevron.l a_(1)\,b_(1)\,dots.h\,a_(g)\,b_(g)  divides[a_(1)\,b_(1)]dots.h[a_(g)\,b_(g)]= 1 chevron.r\,
$

where $[a\,b]= a b a^(- 1) b^(- 1)$ is the commutator of $a$ and $b$.

The cellular chain complex of $M_(g)$ is given by

$
  0 arrow.r ZZ arrow.r^(d_(1)) ZZ^(xor 2 g) arrow.r^(d_(0)) ZZ arrow.r 0\,
$

=== Non-orientable surfaces <non-orientable-surfaces>
Non-orientable surface of genus $g$ is a surface that has $g$ cross-caps attached to a sphere. It is denoted by $N_(g)$. For $g gt.eq 1$, $N_(g)$ can be described by a $2 g$-gon with some edges identified as follows

#figure(image("../images/concrete-examples/geometric-diagram-15.pdf"))

== Other manifolds <other-manifolds>
=== Real projective space $P^(n) (RR)$ <real-projective-space>
Real projective plane $P^(n) (RR)=(RR^(n + 1) - { upright(bold(0)) })\/tilde.op$ where $x tilde.op y$ whenever there is a nonzero real number $lambda$ such that $x = lambda y$. In general, we have

$
  P^(n) (RR)tilde.equiv S^(n)\/{ plus.minus 1 } tilde.equiv D^(n)  union.sq(partial D^(n)\/plus.minus 1)= D^(n)  union.sq(S^(n - 1)\/{ plus.minus 1 })tilde.equiv D^(n)  union.sq P^(n - 1) (RR)tilde.equiv overline(D^(n)) union.sq_(partial D^(n)) P^(n - 1) (RR)\,
$

where $D^(n) := { x in RR^(n + 1) : bar.v.double x bar.v.double lt.eq 1 }$.

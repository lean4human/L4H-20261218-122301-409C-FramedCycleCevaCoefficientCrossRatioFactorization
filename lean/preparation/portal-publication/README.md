# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A natural cross-ratio factorization of the framed-cycle Ceva coefficient

## Original statement

    Can the Ceva coefficient of a framed cycle be written as a product of cross-ratios in a natural way? Prove the following factorization.
    
    Take any common auxiliary projective hyperplane $\ker h$ avoiding all the cycle vertices, so $h(P_i)\ne 0$ for every $i$. At vertex $i$, put $F_i(x)=\det(x,P_i,Q_i)$, with the entries of $Q_i$ used as separate columns. Its kernel is the hyperplane of the framed vertex. The local pencil consists of the hyperplanes through $\ker h\cap\ker F_i$ and is given by the surjective map $L_i(x)=(h(x),F_i(x))$. On the resulting projective line use the ordered points
    $$
    \begin{gathered}
    O=[1:0],\qquad I=[0:1],\\
    R_i=[h(P_{i-1}):-F_i(P_{i-1})],\\
    S_i=[h(P_{i+1}):F_i(P_{i+1})].
    \end{gathered}
    $$
    Thus $R_i$ is the projection of the predecessor followed by reflection in the second coordinate, and $S_i$ is the projection of the successor. For homogeneous representatives $o,\iota,r,s$ of these points, use the cross-ratio
    $$
    \operatorname{cr}(O,I;R_i,S_i)
    =\frac{\det(o,r)\det(\iota,s)}{\det(\iota,r)\det(o,s)}.
    $$
    Keep exactly the indices $J_h$ at which the four projective points are pairwise distinct. The quotient equals $1$ exactly at the omitted indices. The filtered product satisfies
    $$
    \prod_{i\in J_h}\operatorname{cr}(O,I;R_i,S_i)
    =\prod_{i=1}^N\frac{[p_i\,p_{i+1}\,q_{i+1}]}{[p_i\,p_{i+1}\,q_i]}.
    $$
    The identity holds for the last-coordinate covector and every other admissible $h$, so the final product is independent of the auxiliary hyperplane. Under any projective transformation represented by $A\in\mathrm{GL}_{n+1}(\mathbb R)$, transport the cycle and frame lifts by $A$ and use $h\circ A^{-1}$ for the transported hyperplane. Each local value and the set of retained indices are then preserved.

## Source or original work

    Oleg Karpenkov and Bernd Schulze, Phantoms of frameworks and their stressability, arXiv:2612.13977v1 (2026), Problem 2.11, p. 8.

## Definitions and assumptions

    Let $n\ge 2$ and $N\ge 3$. Take an oriented cycle with vertices $p_i\in\mathbb R^n$, indexed modulo $N$, with $n-1$ ordered frame points $q_i=(q_{i,1},\ldots,q_{i,n-1})$ at each vertex. Write $P_i=(p_i,1)$ and $Q_i=((q_{i,1},1),\ldots,(q_{i,n-1},1))$. The bracket $[a\,b\,q_i]$ is the determinant with columns given by the homogeneous lifts of $a$ and $b$, followed by $Q_i$. For every $i$, both $[p_i\,p_{i+1}\,q_i]$ and $[p_i\,p_{i+1}\,q_{i+1}]$ are nonzero. Frame points at different vertices may coincide, and a frame point may be a cycle vertex.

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

## Source attribution

Authors: Oleg Karpenkov, Bernd Schulze

Location: Problem 2.11 (p. 8), with Definitions 2.1–2.4 (p. 6), Corollary 2.8 and Remark 2.10 (p. 8), arXiv:2612.13977v1.

Karpenkov and Schulze posed the question and proved projective invariance of the coefficient. Trureturing supplies the full filtered cross-ratio factorization in the cited fixed Lean theorem.

Previous manuscript commit: `a99a48c2b2905de078a561261d68b3ef4614d431`

## 中文题名

框架循环塞瓦系数的自然交比乘积分解

## 中文题面

能否自然地将框架循环的塞瓦系数写成交比的乘积？证明如下分解。

任选一个避开所有循环顶点的公共辅助射影超平面 $\ker h$，即每个 $i$ 都满足 $h(P_i)\ne 0$。在顶点 $i$ 处，令 $F_i(x)=\det(x,P_i,Q_i)$，其中 $Q_i$ 的各项分别作为列。其核是由该顶点及其框架点确定的超平面。经过 $\ker h\cap\ker F_i$ 的超平面构成该顶点的超平面束，由满射 $L_i(x)=(h(x),F_i(x))$ 给出。在对应的射影线上按顺序取四点
$$
\begin{gathered}
O=[1:0],\qquad I=[0:1],\\
R_i=[h(P_{i-1}):-F_i(P_{i-1})],\\
S_i=[h(P_{i+1}):F_i(P_{i+1})].
\end{gathered}
$$
也就是说，先投影前驱顶点，再将第二个坐标变号，得到 $R_i$；投影后继顶点得到 $S_i$。用 $o,\iota,r,s$ 表示这四点的齐次代表元，取交比
$$
\operatorname{cr}(O,I;R_i,S_i)
=\frac{\det(o,r)\det(\iota,s)}{\det(\iota,r)\det(o,s)}.
$$
恰好保留四个射影点两两不同的下标，记其集合为 $J_h$。交比公式的值等于 $1$ 当且仅当该下标被略去。保留因子的乘积满足
$$
\prod_{i\in J_h}\operatorname{cr}(O,I;R_i,S_i)
=\prod_{i=1}^N\frac{[p_i\,p_{i+1}\,q_{i+1}]}{[p_i\,p_{i+1}\,q_i]}.
$$
这个等式对取末坐标的线性泛函和任意其他满足条件的 $h$ 都成立，因此最终乘积与辅助超平面的选择无关。对于由 $A\in\mathrm{GL}_{n+1}(\mathbb R)$ 表示的任一射影变换，用 $A$ 变换循环顶点和框架点的齐次提升，并用 $h\circ A^{-1}$ 表示变换后的辅助超平面。每个局部因子的值与保留的下标集合都保持不变。

## 中文假设

设 $n\ge 2$、$N\ge 3$。取一条有向循环，顶点为 $p_i\in\mathbb R^n$，下标按模 $N$ 计算。每个顶点配有 $n-1$ 个按序排列的框架点 $q_i=(q_{i,1},\ldots,q_{i,n-1})$。记 $P_i=(p_i,1)$，$Q_i=((q_{i,1},1),\ldots,(q_{i,n-1},1))$。括号 $[a\,b\,q_i]$ 表示以 $a$ 和 $b$ 的齐次提升以及 $Q_i$ 中的向量依次为列的行列式。对每个 $i$，要求 $[p_i\,p_{i+1}\,q_i]$ 和 $[p_i\,p_{i+1}\,q_{i+1}]$ 都非零。 不同顶点的框架点可以重合，框架点也可以是循环顶点。

## 中文来源说明

奥列格·卡尔彭科夫和贝恩德·舒尔策，《Phantoms of frameworks and their stressability》，arXiv:2612.13977v1（2026 年），第 8 页，问题 2.11。

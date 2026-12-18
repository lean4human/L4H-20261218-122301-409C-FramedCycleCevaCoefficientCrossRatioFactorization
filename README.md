# A natural cross-ratio factorization of the framed-cycle Ceva coefficient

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Lean4Human discovers open propositions and builds the **kernel-verified Human Knowledge Graph**. Logical space provides the philosophical foundation for this shared graph. Every intelligible structure has a logic. A claim that can be stated clearly as a closed Lean 4 proposition `P` can be formalized in the graph and settled by a Lean kernel-checked proof of `P` or `¬P` under its registered assumptions.

Use this template to host one closed formalizable Lean 4 proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

**Mathematics** and **Quantum & Theoretical Physics** lead the catalogue. Mathematical topics span number theory, combinatorics, graph theory, algebra, geometry, analysis, and probability. Physics topics include quantum information, Bell nonlocality, quantum channels, mathematical physics, bosonic Hamiltonian spectra, and statistical mechanics. Computation and any axiomatic science can contribute claims under the same closed-proposition criterion.

Each topic repository contributes one frozen proposition `P` to the Human Knowledge Graph. Its permanent problem ID leads back to the exact source and location. Inventories map relationships across a work’s statements, including reuse of existing results and derivation from other statements in the same work. Offline Lean 4 and NanoDa verify the submitted proof and produce a receipt.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Read how Lean4Human verifies proofs and assigns credit. Explore inventories of complete works and their links to propositions. The Honors Hall recognizes first verified solutions on Lean4Human and contributions to paper mapping. [Story](https://lean4human.org/en/story) · [Charted Papers & Works](https://lean4human.org/en/papers) · [Honors Hall](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account Honors & Verified Solutions](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

Lean4Human 致力于发现未知命题，共同构建**机器可核验的人类知识图谱**。逻辑空间是这张统一图谱的哲学基础。每一种可理解的结构都有其逻辑。能够清楚表述为闭合 Lean 4 命题 `P` 的主张都可以形式化并纳入图谱，由 Lean 内核核验 `P` 或 `¬P` 的证明，在已登记的假设下确定结论。

这个模板供每个下游项目承载一个可形式化为闭合 Lean 4 命题的 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

**数学**与**量子及理论物理**是题库的主要领域。数学涵盖数论、组合数学、图论、代数、几何、分析和概率。物理涵盖量子信息、Bell 非定域性、量子信道、数理物理、玻色哈密顿量的谱和统计力学。计算科学和其他公理化科学的主张也适用同一闭合命题准入条件。

每个题仓在 Lean4Human 的人类知识图谱中保存一个已冻结的命题 `P`。通过永久题号可回查命题的确切来源及原文定位。作品清单记录陈述之间的关系，包括复用已有结果和从同一作品的其他条目推导。离线 Lean 4 与 NanoDa 核验提交的证明并生成回执。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，并查阅完整作品的清单及其关联命题。荣耀殿堂表彰本站首解和文献测绘贡献。[故事](https://lean4human.org/zh/story) · [文献测绘成果](https://lean4human.org/zh/papers) · [荣耀殿堂](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[个人荣誉与已验证解答](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

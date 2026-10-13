# Degeneracy graph determinant and monomial basis

Lean 4 proofs by **Haobo Ma and Wenlin Zhang** of the arbitrary-depth determinant and monomial-basis conjectures of **Garreth Kemp and Sanjaye Ramgoolam**, *Gauge-string duality, monomial bases and graph determinants*, [arXiv:2603.05259](https://arxiv.org/abs/2603.05259) ([v2](https://arxiv.org/abs/2603.05259v2)). The KR conjectures assert that the degeneracy-graph evaluation determinant factors into sibling-label differences with the prescribed combinatorial multiplicities, and that the graph's surviving monomials form a basis, with forward and inverse projector expansions. This standalone project contains just the two proofs and their three local dependencies, extracted from [trureturing at commit `cb1345fc2bdc70970fa47004ca8ca17fa75331dc`](https://github.com/the-omega-institute/trureturing/tree/cb1345fc2bdc70970fa47004ca8ca17fa75331dc). Only local module import paths have changed; all declarations, theorem statements, proofs, and original comments are preserved. The conjectures are due to Kemp and Ramgoolam; the proof authors of this extraction are Ma and Zhang.

**Formal statements.** Both theorems retain the declaration namespace `D5.S3.Quantum.Algebra.DegeneracyGraphDeterminant`; the standalone module names begin with `DegeneracyGraph.`. Let $T$ be a finite ordered layered tree of depth $L=n+1\geq 1$, with a unique root, coherent surjective ancestor maps, and complex labels $x_i$ on level $i+1$ that are distinct among siblings. Labels under different parents may coincide, and fiber sizes may depend on the parent. Let $C_T$ be the set `Columns T` of surviving exponent vectors: for thresholds $m_i+1$, leaves survive and a vertex at level $i$ survives when it has at least $m_i+1$ surviving children; $m$ belongs to $C_T$ exactly when $m_0$ is smaller than the number of surviving level-one vertices. For a leaf $b$, define the evaluation matrix

$$M_{b,m}=\prod_{i=0}^{L-1}x_i(\operatorname{anc}_{i+1}(b))^{m_i},\qquad m\in C_T.$$

The formalization constructs a bijection $\phi:\operatorname{Bottom}(T)\to C_T$ (`bottomColumnEquiv T`) and the square matrix $S_{b,c}=M_{b,\phi(c)}$ (`SourceSquare T`).

- [`sourceSquare_det_factorization`](DegeneracyGraph/DegeneracyGraphDeterminantFactorization.lean) proves the existence of $\varepsilon\in\{1,-1\}$ such that

  $$\det S=\varepsilon\prod_{i=0}^{L-1}\ \prod_{\substack{p<q\text{ at level }i+1\\\operatorname{parent}(p)=\operatorname{parent}(q)}}(x_i(p)-x_i(q))^{e_i(p,q)}.$$

  Here $e_i(p,q)=|\texttt{SourcePairTailWitness}\ T\ i\ p\ q|$ is the literal source-bounded two-root tail-witness count in KR equation (6.27), giving the product in (6.22). Every actual sibling exponent is positive, and $e_{L-1}(p,q)=1$ at the bottom level. In particular, $\det S\ne 0$.

- [`source_monomial_basis_and_expansions`](DegeneracyGraph/DegeneracyGraphMonomialBasis.lean) applies to any commutative complex algebra $A$ with a complete orthogonal idempotent basis $(P_b)$ indexed by the leaves. Set $P_{i,a}=\sum_{\operatorname{anc}_{i+1}(b)=a}P_b$, $G_i=\sum_a x_i(a)P_{i,a}$, and $G^m=\prod_iG_i^{m_i}$. It constructs a basis $(B_m)_{m\in C_T}$ satisfying

  $$B_m=G^m,\qquad G^m=\sum_bM_{b,m}P_b,\qquad P_b=\sum_{m\in C_T}(S^{-1})_{\phi^{-1}(m),b}B_m.$$

**Files.** The five extracted proof files, in dependency order, are:

| File | Content |
| --- | --- |
| [DegeneracyGraph/DegeneracyGraphDeterminant.lean](DegeneracyGraph/DegeneracyGraphDeterminant.lean) | Source trees, survival columns, and fiber-Newton pruning |
| [DegeneracyGraph/DegeneracyGraphDeterminantRecurrence.lean](DegeneracyGraph/DegeneracyGraphDeterminantRecurrence.lean) | Leaf/column bijection and determinant pruning recurrence |
| [DegeneracyGraph/DegeneracyGraphDeterminantMultiplicity.lean](DegeneracyGraph/DegeneracyGraphDeterminantMultiplicity.lean) | Source-bounded tail witnesses and their pruning equivalence |
| [DegeneracyGraph/DegeneracyGraphDeterminantFactorization.lean](DegeneracyGraph/DegeneracyGraphDeterminantFactorization.lean) | Arbitrary-depth determinant factorization |
| [DegeneracyGraph/DegeneracyGraphMonomialBasis.lean](DegeneracyGraph/DegeneracyGraphMonomialBasis.lean) | Monomial basis and both projector expansions |

[DegeneracyGraph.lean](DegeneracyGraph.lean) imports the two top-level proof modules. [CheckAxioms.lean](CheckAxioms.lean) checks both theorem dependencies. [lakefile.toml](lakefile.toml), [lake-manifest.json](lake-manifest.json), and [lean-toolchain](lean-toolchain) pin the build; [.gitignore](.gitignore) excludes `.lake/`. [LICENSE](LICENSE) is the unmodified Apache 2.0 license from the pinned source commit.

**Build.** Install [elan](https://github.com/leanprover/elan), then run the following from this directory. Lean is pinned to `leanprover/lean4:v4.33.0`; Mathlib is pinned to `db584cd6d46c92f209a44c0f1c829460d327499d`, exactly the revision in the source commit's manifest. The cache command downloads only the Mathlib imports used here and their transitive dependencies.

Validated: lake build completes with 0 errors and 0 warnings; both top-level theorems depend only on propext, Classical.choice and Quot.sound.

```sh
export LEAN_NUM_THREADS=2
lake exe cache get \
  Mathlib.LinearAlgebra.Matrix.Block \
  Mathlib.LinearAlgebra.Matrix.NonsingularInverse \
  Mathlib.LinearAlgebra.Vandermonde \
  Mathlib.Data.Complex.Basic \
  Mathlib.Data.Fintype.Sort \
  Mathlib.Algebra.Polynomial.BigOperators \
  Mathlib.Data.Fintype.Pi \
  Mathlib.LinearAlgebra.Matrix.ToLinearEquiv \
  Mathlib.RingTheory.Idempotents
lake build
lake env lean CheckAxioms.lean
```

**Axioms check.** `CheckAxioms.lean` runs `#print axioms` on both fully qualified theorem names. Both checks passed with exactly the standard axioms `propext`, `Classical.choice`, and `Quot.sound`; neither result depends on `sorryAx` or an additional axiom.

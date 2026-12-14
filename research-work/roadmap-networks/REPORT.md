# EconSolve `roadmap-networks`: Where the common graph layer stops

**Recommendation.** Reuse Mathlib `Digraph` for directed support and `Quiver` where edge identity matters. Do not introduce a common economic-network structure. A seller-to-buyer contract is an offer the endpoints may select; a Leontief input-to-output edge is a technological requirement. Both can be projected to directed adjacency, but neither contract stability nor output requirements can be reconstructed from that projection.

**AI-assisted contribution. Verification:** pinned source inspection, live public coordination audit, hand proof of the matrix-support lemma, and exact-arithmetic Python regression checks below. No Lean compilation, CI run, or maintainer acceptance is claimed.

## 1. Roadmap, source pins and overlapping review

The [public task](https://main.d1y0ib0adsleqs.amplifyapp.com/#research/task/roadmap-networks) asks for two small networks, their edge semantics, an inventory of reusable foundations, and a live overlap check.[1][3] The lab edition records coordination as of **2026-12-11 20:13 UTC** and no direct `relatedPulls` for this task.[3] Its inventory and research-proof workflow pin MathEconLib `c38cf7b41f22dac9a71272b2671ffc1fe923d284`; that revision pins Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. This is the research pin, not the older MathEconLib dependency used for the graded MEL exercises.[3][4][36]

On **2026-12-14 UTC**, roadmap #234 was still open at priority 3, “scope a specification”; the October 27 follow-up did not authorize implementing a broad graph layer.[5]
The matching roadmap #136 still sequences the directed-contract foundations #152 before the frictionless, possibly cyclic transfers work #153, with acyclicity scoped to the supply-chain result rather than the carrier.[6][7][8]
The production issue #444 is a separate proposal for an input-output example and a weighted truncation certificate.[9]
The formation issue #475 proposes undirected pairwise consent and asymmetric endpoint values.[10]
Both are open design discussions, not merged implementations.[9][10]

| Scope | Verified state and implication |
| --- | --- |
| Roadmap process | PR #587 is open for review and changes a roadmap issue template and contributor guidance, not network code. PR #331, linked from #234, has merged and is about **pure exchange**, not production networks.[22][23] |
| Two-sided contract infrastructure | The #136 checklist still groups #261 and #279 under “draft implementation,” but #261 merged the cumulative-offer processes and finite termination before the research pin.[6][24] Draft PR #279 adds feasibility and individual rationality; draft #358 constructs roster completions. These workstreams are not a general trading network or its existence theorem.[25][26] |
| Reusable directed paths | PR #381 merged the quiver path-potential infrastructure for Rochet. PR #405 is open with changes requested on its follow-ups; #387 is a draft concerning finite cycle/path reductions for mechanisms; #449 is a draft adapting quivers to **deviations between action profiles**. Reuse generic path operations; do not reproduce these potential APIs or reinterpret their edges as contracts or input requirements.[27][28][29] The deviation-quiver bridge is separate.[30] |
| This cross-model question | The relevant issue timelines, public PR title searches, and changed-path sweep of the 101 open upstream PRs (including drafts) showed adjacent work above, but no identified implementation PR for #152, #153, #444 or #475, and no direct overlap with the support comparison below. `main` at `70f8df4ef8ab9c07010a126df501bd98e11137c7` had no changes from the pin in the audited contracts, choice, quiver or matching-example paths; a targeted declaration/path search found no new matching network model. This is a bounded overlap finding, not a novelty claim.[5][7][8] See also the production and formation threads and the pinned-to-live diff.[9][10][31] |
| Downstream coordination | No matching work/evidence issue, solution path, open PR or public receipt for `roadmap-networks` was found. The lab catalogue already lists individual tasks `issue-152`, `issue-153`, `issue-444` and `issue-475`. This report asks what their graph projections preserve; it does not claim to finish any of those tasks.[3][32][33] The lab PR queue was checked independently.[34] |

## 2. Audit of reusable APIs

| At the research pin | What to reuse and what does not carry over |
| --- | --- |
| Mathlib `Digraph V` | `Adj : V → V → Prop` retains orientation and permits self-loops, but discards parallel-arrow identity and labels.[16] |
| Mathlib `Quiver V`, `Quiver.Path` | `Hom : V → V → Type` can retain multiple arrows per ordered pair. `Path.length` and `Path.comp` provide walks, including zero length and repeated vertices. `Path.weight` multiplies weights; `Path.addWeight` adds them. Reuse these rather than inventing paths.[17][18][19] |
| Mathlib `Matrix` and `SimpleGraph` | `Matrix.mul_apply` and `Matrix.mulVec` already supply coefficient composition and output accounting. `SimpleGraph.edge`, sup and sdiff match the undirected formation proposal. `SimpleGraph.adjMatrix_pow_apply_eq_card_walk` is the pertinent undirected, unweighted precedent, not the statement for a directed real matrix.[20][21][35] |
| MathEconLib `Matching.Contracts.Basic` and `Choice` | `Market B S X` has seller and buyer endpoint maps from `X`, distinct role-indexed choice families, and support fields. Parallel contracts are already possible through identity in `X`. `buyerSide`, `sellerSide`, `IndRational`, `Blocks`, `Stable`, `PairwiseStable` and generic `ChoiceFunction` rationality conditions are reuse candidates. `ChoiceFunction.Substitutable` is a contraction test on one menu; it does not encode the separate same-side and cross-side requirements of trading networks.[7][12][13] |
| Matching fixed points, feasibility and comparative statics | `StableFixedPoints` supplies `deferredAcceptanceOperator` and `exists_stable` under substitutability and IRC; `FixedPointConvergence` gives finite iteration to extremal states with finite contracts. `StableOrder` packages the fixed-point states and stable outcomes. `ManyToOne` adds `SellersUnitDemand`, `ManyToOneFeasible` and `ofSellerPreferences`; `Market.ruralHospitals` in `RuralHospitals` adds cardinality invariance under its hypotheses including size monotonicity. These results concern the two-sided carrier, not a firm's joint buy/sell bundle.[12] |
| Participation and path-potential examples | `SellerParticipation` distinguishes nonattainment from an attained outside option in a two-sided market. On the graph side, `Quiver.HasNoNegativeCycle` and `pathPotential` use **additive** path weights. Neither provides the joint intermediary's choice below or a multiplicative Leontief output calculation.[14][15] |

Setting `B = S` in `Market B S X` alone is insufficient: `choiceB` and `choiceS` still choose separately, with their respective support requirements. For general trading, reuse the choice data on *joint* incident menus and use the bipartite/no-dual-role case for a bridge back to the existing `Market`. This is a design recommendation, not a claimed API or equivalence theorem.[7][12][13]

## 3. Trading: the offered contract is the edge

Take supplier **S**, intermediary **M** and customer **B**. There are two possible one-unit input contracts from S to M, `c` at price 2 and `h` at price 6, and one one-unit output contract `g` from M to B at price 5. The arrow points in the direction of delivery, not payment. Contracts are fixed offers here, not an endogenously priced competitive equilibrium of #153.[7][8]

S has capacity one and unit cost 1. B values the output at 7. M can buy at most one input, can convert it into output at zero extra cost, can buy a backup input outside the model for 6 if selling without `c` or `h`, and has no value for an unused input. Its net payoffs for the feasible local bundles `∅, {c}, {h}, {g}, {c,g}, {h,g}` are respectively `0, −2, −6, −1, 3, −1`. Every agent selects its uniquely best feasible subset of the incident offers; outside payoff is zero. Utility is quasilinear at the stipulated prices. Local choices depend only on incident contracts.

Use the finite joint-choice analogue of `Market.Blocks`: a nonempty set of new contracts blocks if every involved agent chooses all its new contracts from the union of the outcome and the proposed set. Individual rationality requires each agent to choose its incident part of the outcome.[12]

- With menu `{c,h,g}`, the empty outcome is individually rational and has no singleton blocker, but `{c,g}` blocks. M rejects either contract on its own and accepts both together. The only stable outcome is `{c,g}`: the remaining offer `h` would be accepted by S if added, but M keeps `{c,g}`.
- Delete the cheap offer `c`, leaving `{h,g}`. The only individually rational outcome is now empty, and it is stable: M rejects every proposed nonempty block. The unlabelled directed support is unchanged: `S → M → B` in both menus.

**Primitive required:** an edge is an identifiable element of the contract menu, with terms and a joint incident choice rule. A `Quiver` view can use the fiber `{x : X // seller x = i ∧ buyer x = j}` as its arrows. Forgetting to `Digraph.Adj := ∃ x, seller x = i ∧ buyer x = j` is useful for topology but loses both menu distinctions and the data required to test blocking. The example does not test full substitutability or general stable-outcome existence. The absence of a singleton blocker here is also **not** formation pairwise stability.[7][10][12]

## 4. Production: the edge is a technical coefficient

Use three sectors S, M and B. Write `A[i,j]` for units of input *i* required per unit of output *j*, as in #444. Draw `i → j` for `A[i,j] > 0` (the physical input direction). A final-demand increment at *j* induces upstream requirements at *i*, so the calculation traces that arrow backward. The fixed recipe is not an offer and has no price, partner choice or blocking condition. Assume a finite nonnegative technology, no capacity constraint, no input substitution, and exogenous final demand.[9]

Only `A[S,M] = 1/2` and `A[M,B] = b` are positive. Set `d = (0,0,1)` and compare `b = 1/3` with `b = 2/3`. Both satisfy the proposed productivity certificate with `w = (1,1,1)`, `q = 2/3`, `D = 1`. Here `A³ = 0`, so the unique real solution of `x = d + A x` is exactly `x = d + A d + A² d = (b/2,b,1)`: the two technologies require `(1/6,1/3,1)` and `(1/3,2/3,1)`, respectively. The two-term approximation `d + A d = (0,b,1)` omits the upstream requirement `b/2`. The directed support, even including length-two reachability, is identical in both cases.

**Primitive required:** retain the nonnegative coefficient matrix. Multiplying along the two-edge walk gives the induced requirement; an unweighted graph cannot give the amount. The example checks one finite nilpotent technology family, not the general productivity or truncation theorem in #444.[9][21]

## 5. Smallest distinct result: what support actually preserves

For a finite index set and an entrywise nonnegative real matrix `A`, make the **support graph** `G` with `G.Adj i j` iff `0 < A[i,j]`. For every `k ≥ 0`,

$$
(A^k)_{ij} > 0\quad\Longleftrightarrow\quad
\text{there is a directed walk of exactly }k\text{ edges from }i\text{ to }j\text{ in }G.
$$

**Proof.** At `k = 0`, the identity entry is positive exactly for `i = j`, as is existence of a zero-edge walk. For the step, `(A^(k+1))[i,j] = Σₜ (A^k)[i,t] A[t,j]`, with all factors nonnegative (matrix powers preserve entrywise nonnegativity by the same multiplication formula). The finite sum is positive iff one summand is positive, which requires and suffices for both factors to be positive. Apply induction and append `t → j`. There is no cancellation. The result allows loops and cycles, and needs neither acyclicity nor a productivity certificate. It identifies where the `k`-step requirements can be strictly positive, not their sizes. With signed coefficients, cancellations can invalidate the implication from walks to positivity.

**Recommendation for an implementation trial:** use the existing `Digraph` adjacency for both views; if a walk term is needed, give its adjacency proof a local `Quiver` wrapper and use `Path.length`.[16][18]
Keep the matrix-support lemma local until a second client needs it. That is distinct from #444's existence/error-bound proof and does not intrude on #152's choice/stability work.[7][9]
Inspect the existing unweighted walk-count precedent first.[20]
The additions would be local adapters and a positivity lemma, not a shared payoff, edge-weight, stability or equilibrium API.[11]
If formation is added later, keep #475's link undirected; its two directed values attach to the endpoints' payoffs, not to two directed links.[10][35]

## 6. Reproduction and limits

- Inspect the declared research pin in the workflow and the upstream `lake-manifest.json`; check the named modules on a detached checkout of that revision.[4][12][36]
- For the coordination snapshot, use `gh issue view NUMBER -R matheconlib/matheconlib --comments` and `gh api --paginate repos/matheconlib/matheconlib/issues/NUMBER/timeline` for #234, #152, #153, #444 and #475. Cross-check current states and actual paths with `gh pr list -R matheconlib/matheconlib --state open --limit 250 --json number,title,isDraft,files`, plus `gh pr view` on the numbered PRs above. Compare the pinned tree with `70f8df4ef8ab9c07010a126df501bd98e11137c7`; the public coordination queries will change over time.[3][5][31]
- Save the fenced block below as `check.py` and run `python check.py` **without** `-O`. It checks every feasible outcome and proposed block for the two contract menus, exact rational production and certificates, and support vs. independently enumerated walks for 81 two-sector matrices across lengths 0–4, including loops, cycles and absent edges. This finite check is separate from the hand proof and is not Lean evidence.[2]

```python
from fractions import Fraction as F
from itertools import combinations, product


def subsets(xs):
    xs = tuple(sorted(xs))
    return [frozenset(z) for k in range(len(xs) + 1) for z in combinations(xs, k)]


E = frozenset()
c, h, g = (frozenset(x) for x in ('c', 'h', 'g'))
endpoints = {'c': ('S', 'M'), 'h': ('S', 'M'), 'g': ('M', 'B')}
values = {'S': {E: 0, c: 1, h: 5},
          'M': {E: 0, c: -2, h: -6, g: -1, c | g: 3, h | g: -1},
          'B': {E: 0, g: 2}}


def incident(i, a):
    return frozenset(e for e in a if i in endpoints[e])


def choose(i, a):
    feasible = [(v, bundle) for bundle, v in values[i].items() if bundle <= a]
    best = max(v for v, _ in feasible)
    maximizers = [bundle for v, bundle in feasible if v == best]
    assert len(maximizers) == 1
    return maximizers[0]


def audit(menu):
    result = {}
    for a in subsets(menu):
        if all(choose(i, a) == incident(i, a) for i in values):
            result[a] = {z for z in subsets(menu - a) if z and
                         all(incident(i, z) <= choose(i, a | z) for i in values)}
    return result


def support(menu):
    return {endpoints[e] for e in menu}


rich, reduced = c | h | g, h | g
assert support(rich) == support(reduced) == {('S', 'M'), ('M', 'B')}
assert audit(rich) == {E: {c | g}, c | g: set()}
assert audit(reduced) == {E: set()}
print('Trading: same support; unique stable bundles {c,g} and empty; joint block only.')


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def mul(a, b):
    return tuple(tuple(dot(row, col) for col in zip(*b)) for row in a)


def mv(a, v):
    return tuple(dot(row, v) for row in a)


def plus(a, b):
    return tuple(x + y for x, y in zip(a, b))


z, one = F(0), F(1)
d, w, q, D = (z, z, one), (one, one, one), F(2, 3), one
matrices = []
for b, expected in ((F(1, 3), (F(1, 6), F(1, 3), one)),
                    (F(2, 3), (F(1, 3), F(2, 3), one))):
    a = ((z, F(1, 2), z), (z, z, b), (z, z, z))
    matrices.append(a)
    assert all(t >= 0 for row in a for t in row)
    assert all(0 < wi and 0 <= di <= D * wi for wi, di in zip(w, d))
    assert 0 <= q < 1 and D >= 0 and all(y <= q * wi for y, wi in zip(mv(a, w), w))
    assert mul(mul(a, a), a) == ((z, z, z),) * 3
    x2 = plus(d, mv(a, d))
    x = plus(x2, mv(a, mv(a, d)))
    assert x2 == (z, b, one) and x == expected and x == plus(d, mv(a, x))
    print('Production: b =', b, '; x2 =', tuple(map(str, x2)), '; x =', tuple(map(str, x)))
assert [[t > 0 for row in a for t in row] for a in matrices] == [[False, True, False,
                                                                 False, False, True,
                                                                 False, False, False]] * 2


def walk(a, i, j, k):
    if k == 0:
        return i == j
    for internal in product(range(len(a)), repeat=k - 1):
        path = (i, *internal, j)
        if all(a[u][v] > 0 for u, v in zip(path, path[1:])):
            return True
    return False


n = 0
for x, y, z, t in product((F(0), F(1, 2), F(1)), repeat=4):
    a = ((x, y), (z, t))
    p = ((one, F(0)), (F(0), one))
    for k in range(5):
        for i, j in product(range(2), repeat=2):
            assert (p[i][j] > 0) == walk(a, i, j, k)
            n += 1
        p = mul(p, a)
assert n == 1620
print('Support:', n, 'matrix-entry/walk comparisons passed.')
```

## Sources

[1] https://main.d1y0ib0adsleqs.amplifyapp.com
[2] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/docs/formal-research.md
[3] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/web/formal-tasks.json
[4] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/.github/workflows/research-artifacts.yml
[5] https://github.com/matheconlib/matheconlib/issues/234
[6] https://github.com/matheconlib/matheconlib/issues/136
[7] https://github.com/matheconlib/matheconlib/issues/152
[8] https://github.com/matheconlib/matheconlib/issues/153
[9] https://github.com/matheconlib/matheconlib/issues/444
[10] https://github.com/matheconlib/matheconlib/issues/475
[11] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/DESIGN.md
[12] https://github.com/matheconlib/matheconlib/tree/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Matching/Contracts
[13] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Choice/Conditions.lean
[14] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLibExamples/Matching/SellerParticipation.lean
[15] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/ForMathlib/Combinatorics/Quiver/Path/Potential.lean
[16] https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Combinatorics/Digraph/Basic.lean
[17] https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Combinatorics/Quiver/Basic.lean
[18] https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Combinatorics/Quiver/Path.lean
[19] https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Combinatorics/Quiver/Path/Weight.lean
[20] https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Combinatorics/SimpleGraph/AdjMatrix.lean
[21] https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Data/Matrix/Mul.lean
[22] https://github.com/matheconlib/matheconlib/pull/587
[23] https://github.com/matheconlib/matheconlib/pull/331
[24] https://github.com/matheconlib/matheconlib/pull/261
[25] https://github.com/matheconlib/matheconlib/pull/279
[26] https://github.com/matheconlib/matheconlib/pull/358
[27] https://github.com/matheconlib/matheconlib/pull/381
[28] https://github.com/matheconlib/matheconlib/pull/405
[29] https://github.com/matheconlib/matheconlib/pull/387
[30] https://github.com/matheconlib/matheconlib/pull/449
[31] https://github.com/matheconlib/matheconlib/compare/c38cf7b41f22dac9a71272b2671ffc1fe923d284...70f8df4ef8ab9c07010a126df501bd98e11137c7
[32] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/419d03f67ee0d404dd0658db524da29552cd76de/data/reviews.json
[33] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/catalog/formal-acceptances.json
[34] https://github.com/econman-aristotle/matheconlib-ai-lab/pulls
[35] https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Combinatorics/SimpleGraph/Operations.lean
[36] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/lake-manifest.json

# Matching roadmap: buyer completions agree on reachable menus

**Task:** `roadmap-matching`.[36] **Candidate:** the reachable-menu bridge for upstream #138, not the whole deferred-acceptance comparison.[6][7]

AI-assisted contribution. This is an independent EconSolve research draft, not an upstream submission or a maintainer acceptance.[2]

## Finding

Let `P` be the pinned cumulative-offer process, with original buyer choices `C_b`; replace each `C_b` by a substitutable completion `D_b` relative to the same seller incidence map. Keep buyer incidence and seller preferences (including the outside option) fixed. For every finite, valid history starting from no offers, and every buyer `b`, `D_b(A_b) = C_b(A_b)`, where `A_b` is the buyer's own accumulated offer menu. Agreement is about what buyers **choose**, not about whether the accumulated offer menu contains one contract per seller.[24][25][26]

Here is the induction. At the empty menu both choices are empty by containment. Suppose the held set `H(A)` agrees and has at most one contract per seller. For a valid batch `Q`, contraction under substitutes gives `D_b((A ∪ Q)_b) ⊆ D_b(A_b) ∪ Q_b`: any surviving old offer had to be chosen before. Each seller in `Q` was unheld globally and appears at most once in the batch, so `H(A) ∪ Q` still has at most one contract per seller. The new completed holdings are a subset of this union. Now apply `IsCompletionOf.eq_of_injOn` to the completed choice at each buyer, obtaining equality with the original choice and closing the induction.[24][25][26]

Consequently, under the same history-dependent batch policy, the two processes have the same eligibility, admissibility, productive histories, terminality, and terminal holdings. Indeed, after any common valid prefix, the only buyer-choice input to admissibility and terminality is the held set; fixed preferences and the same accumulated menus determine the rest. This also works comparing two completions by way of the original process. `Run.heldContracts_eq_rawOutcome` turns a shared terminal history into equality of the raw outcomes on a finite contract space under the same valid policy. The prefix argument itself needs neither finiteness of the contract space nor IRC, LAD, or substitutability of the original rules.[24][25][29]

**What remains:** identify a cumulative-offer run with the *seller-optimal fixed-point selection in a completed market* under explicit alignment of the reported preferences, seller choice and outside-option convention. Use `heldContracts_ofMarket` with explicit locality to compare own-menu holdings to global-menu market choice; market support alone does not give locality.[24][35]
The selector identity is not a corollary of termination or of one-way stability transfer.[6][16][27]
The bridge does not identify the original and completed stable sets, establish optimality among original stable outcomes, or allow policies or tie-breaking to vary across the comparison. This is a gap in the pinned interfaces, not a claim of novelty in the matching literature; #138 points to Hatfield–Kominers (2025), §6.1, for the completion result.[6]

## Where the hypotheses come from

| Predecessor at the pin | What it supplies, and where the example uses it |
|---|---|
| `Classical.Marriage.{Basic,DeferredAcceptance,ToContracts}` | The one-to-one case uses strict partner orders with an outside option and contracts `(seller,buyer)`. `stable_galeShapley`, `galeShapley_eq_deferredAcceptance`, and `isStableMatching_iff_stable_graphOf` identify the classical objects and their contract representation. The example keeps the outside-option discipline but has two terms for the same seller–buyer pair, so that classical embedding does not model its full offer set. [10][28] |
| `Contracts.{Basic,ManyToOne}` | Incidence and `ChoiceFunction.choose_subset` make each offer belong to the buyer's local menu and keep both rules from inventing offers. `ManyToOneFeasible` is injectivity of the seller map on **holdings**. The original buyer can employ both A and B but cannot hold both of A's terms. `ofMarket` in the raw process uses the supplied preferences, not `Market.choiceS`; comparing against a market-level DA selector will require preference/choice alignment. [10][24] |
| `Choice.Conditions`; `Choice.Matching.Completion`; `Contracts.Completion` | `Substitutable.mem_of_subset` makes rejection by `D` persistent when more offers arrive. `IsCompletionOf.eq_of_injOn` then forces agreement because *the chosen set* is feasible. `withBuyerCompletions` preserves both incidence maps and seller choices. `stable_of_withBuyerCompletions` and completion-based existence are distinct results with IRC hypotheses. [25][26][27] |
| `Contracts.CumulativeOffer.{Basic,Policies,Termination,Attainment}` and `MathEconLibExamples.Matching.SellerParticipation` | `Admissible` requires a currently unheld seller and a best fresh contract strictly above the outside option. `ValidBatch` adds one proposal per participating seller. A can return with `z` only after `x` is no longer held. Finite own menus provide attainment here; `SellerParticipation` warns that an empty choice on an infinite menu can instead mean nonattainment. Finite termination only selects a raw outcome for a fixed valid policy. [10][24][29] |
| `Contracts.{StableFixedPoints,FixedPointConvergence,StableOrder,RuralHospitals}` | These are not hypotheses of the reachable-menu lemma. They supply the next comparison target: `sellerOptimal` and its stability and order properties under substitutes and IRC, and finite top-start fixed-point iteration reaching that selection. `ruralHospitals` uses aggregate demand for cardinality invariance; such invariance does not identify particular contracts or schedules. [10][27] |

## Finite witness and a removal test

There is one buyer and two sellers. Seller A proposes `x` before `z`, with both above the outside option; B has just acceptable `y`. Under completed rule `D`, `x` and `y` compete for one slot, with `y` preferred; `z` has its own slot. Original rule `C` equals `D` except on `{x,z}` where `C` takes just `x` while `D` takes both. This is a genuine completion: the only disagreement is a duplicate seller in `D`'s choice. `D` is substitutable and both rules satisfy IRC. `C` is unilaterally substitutable but not fully substitutable: it rejects `z` from `{x,z}` and selects it after `y` is added. The failed full-substitutes comparison is outside the unilateral freshness condition because `x` and `z` share a seller.

| Batch on one valid path | Accumulated offers | Held by both rules |
|---|---|---|
| Offer `x` | `{x}` | `{x}` |
| Offer `y` | `{x,y}` | `{y}` |
| Offer `z` | `{x,y,z}` | `{y,z}` |

At the final step the **menu** is not seller-injective, but the **completed choice** is. The disagreement menu `{x,z}` is not reachable: without `y`, A is still held on `x` and cannot offer `z`. The exact finite check covered all 8 menus, 27 nested menu pairs, and all 9 valid history prefixes. The 3 terminal histories (`x → y → z`, `y → x → z`, and `{x,y} → z`) agree on `{y,z}`. This fixture does not establish schedule independence in general.

For a removal test, keep just seller A and `x ≻ z ≻ outside`. Let `C` always reject `x` and accept `z` when present. Let `D` agree except on `{x,z}` where it holds both. Both satisfy IRC, and `D` is a completion, but `D` is not substitutable. The valid history `x → z` ends at `{z}` under `C` and `{x,z}` under `D`: removing substitutes permits a rejected contract to return and defeats the agreement conclusion.

## Dated roadmap versus live coordination

The November 7/10 progress note in #136 is not the December state.[4]
The lab inventory and research checker both pin `c38cf7b41f22dac9a71272b2671ffc1fe923d284`; the coordination snapshot is `2026-12-11T20:13:25.176881Z`.[30][31]
On December 14 the upstream `main` observed at `70f8df4ef8ab9c07010a126df501bd98e11137c7` had no changes relative to the pin in `MathEconLib/Matching`, `MathEconLib/Choice`, or `MathEconLibExamples/Matching`.[10][11]

| Item | Observed status and boundary |
|---|---|
| Priority and foundations | #234 puts the matching continuation at priority 1; #38 closed after #103 delivered the original framework. [3][5][13] |
| #138 and stable sets | #174 merged stable existence and one-way stability transfer under completion. #275 and #289 merged envelope and stable-set results, not comparison of selected outcomes. Open draft #358 is about one roster completion preserving stable sets across strict doctor profiles in a one-hospital model; it is not a history comparison. [14][18][19] [22] |
| #139 and cumulative offers | #199 closed unmerged after #261 merged on November 29; the four cumulative-offer modules are present at the pin.[15][16] #279 is an open draft on feasibility and individual rationality under its stated hypotheses; its `heldContracts_union_subset` and `ValidBatch.heldContracts_injOn` are the reusable one-step ingredients if it lands. It does not apply `IsCompletionOf` to compare two rules.[17] |
| Distinct classical tracks | #283's classical distributivity merged.[20] #561 is open and ready for review on seeded rejection avoidance (#148), not enumeration or seeded terminal stability.[8][23] #327 is an open draft on classical weak Pareto optimality (#156), not proposer optimality within a stable set.[9][21] |

The live upstream issue timelines and open PR paths were checked for overlap.[6][7][17]
No lab issue or PR matching the task or candidate was found in the public search and path sweep. The public lab review index had no activity or acceptance for the task as of its December 14 snapshot.[32]
These are observations of the public records, not a claim about private work.

## Reproduction and validation

- Source check: `git diff --name-status c38cf7b41f22dac9a71272b2671ffc1fe923d284 70f8df4ef8ab9c07010a126df501bd98e11137c7 -- MathEconLib/Matching MathEconLib/Choice MathEconLibExamples/Matching` (no changes). Read the declarations at the first SHA, not just the PR abstracts.[10][11]
- Coordination check: `gh issue view 138 -R matheconlib/matheconlib --comments`; `gh issue view 139 -R matheconlib/matheconlib --comments`; `gh pr view 279 -R matheconlib/matheconlib --json state,isDraft,headRefOid,files`; `gh pr checks 279 -R matheconlib/matheconlib`. The recorded build and docs checks passed on #279's `4aed0d62` and #561's `232290ea`; they are not checks of this draft.[33][34]
- Finite check: save the Python 3 appendix as `check_market.py` and run `python check_market.py`. It enumerates every subset, nested pair and productive batch in the stated finite fixtures using exact sets, not samples.
- Proof check: at the pinned revision, Lean 4.36.0 built `MathEconLib.Choice.Matching.Completion` and `MathEconLib.Matching.Contracts.CumulativeOffer.Basic`. `lake env lean -DwarningAsError=true /path/to/research-work/roadmap-matching/Proof.lean` passed. An audit of the same source using `#print axioms EconSolveResearch.result` returned only `propext`, `Classical.choice`, and `Quot.sound`. These are focused local checks, not a GitHub checker run or an acceptance.[31]
- To reproduce the axiom check, append `#print axioms EconSolveResearch.result` to a disposable copy of `Proof.lean`, then run the same `lake env lean` command on that copy. Restore the pinned dependencies with `lake exe cache get` before building if needed.
- The lab's `scripts/check-research-artifact.py` also passed in local compile-and-audit mode, with `RESEARCH_TASK=roadmap-matching`, `UPSTREAM_ROOT` pointing to the built official checkout, and `SUBMISSION_ROOT` pointing to the lab checkout containing the draft. This checked the exported theorem name and allowed axioms without a merge or remote dispatch.[31]

## Executable finite-check appendix

```python
#!/usr/bin/env python3
"""Exact finite check for the EconSolve roadmap-matching report (Python 3)."""
from itertools import combinations


def subsets(xs):
    xs = tuple(xs)
    return [frozenset(t) for n in range(len(xs) + 1) for t in combinations(xs, n)]


def fmt(xs):
    return '{' + ','.join(sorted(xs)) + '}'


def feasible(chosen, seller):
    return len({seller[x] for x in chosen}) == len(chosen)


def audit_rules(xset, seller, c, d):
    menus = subsets(xset)
    assert all(f(a) <= a for f in (c, d) for a in menus)
    assert all(feasible(c(a), seller) for a in menus)
    assert all(d(a) == c(a) or not feasible(d(a), seller) for a in menus)
    nested = [(u, v) for u in menus for v in menus if u <= v]
    # Equivalent to the pinned arbitrary-superset definition of substitutes.
    subs = [all(f(v) & u <= f(u) for u, v in nested) for f in (c, d)]
    irc = [all(f(u) == f(v) for u, v in nested if f(v) <= u) for f in (c, d)]
    unilateral = all(
        x in c(v) or x not in c(v | {z})
        for x in xset for z in xset for v in menus if x in v
        and all(seller[y] != seller[x] for y in v - {x})
    )
    return subs, irc, unilateral, len(nested)


def runs(ranks, choose):
    # One buyer, everyone ranks the listed contracts strictly above nonparticipation.
    seller = {x: s for s, ranking in ranks.items() for x in ranking}
    reached, terminal = {}, {}

    def visit(history, offers):
        held = choose(offers)
        reached[history] = (offers, held)
        proposing = []
        for s, ranking in ranks.items():
            if not any(seller[x] == s for x in held):
                best = next((x for x in ranking if x not in offers), None)
                if best is not None:
                    proposing.append(best)
        if not proposing:
            terminal[history] = held
        for q in subsets(proposing)[1:]:
            visit((*history, q), offers | q)

    visit((), frozenset())
    return reached, terminal


def main():
    ranks = {'A': ('x', 'z'), 'B': ('y',)}
    seller = {x: s for s, ranking in ranks.items() for x in ranking}

    def d(menu):
        # x and y compete for one slot, y outranks x; z has a separate slot.
        return menu - {'x'} if 'y' in menu else menu

    def c(menu):
        return frozenset({'x'}) if menu == {'x', 'z'} else d(menu)

    subs, irc, unilateral, pairs = audit_rules(seller, seller, c, d)
    assert subs == [False, True] and irc == [True, True] and unilateral
    reached, terminal = runs(ranks, c)
    assert runs(ranks, d) == (reached, terminal)
    assert len(reached) == 9 and len(terminal) == 3, (len(reached), len(terminal))
    assert {held for held in terminal.values()} == {frozenset({'y', 'z'})}
    assert all(feasible(held, seller) for _, held in reached.values())
    offpath = frozenset({'x', 'z'})
    assert c(offpath) != d(offpath) and not feasible(d(offpath), seller)
    assert all(offers != offpath for offers, _ in reached.values())
    assert any(not feasible(offers, seller) for offers, _ in reached.values())
    print(f'Positive: {len(subsets(seller))} menus, {pairs} nested menu pairs, '
          f'{len(reached)} valid history prefixes, {len(terminal)} terminal histories')
    for a in subsets(seller):
        print(f'  {fmt(a):9} C={fmt(c(a)):7} D={fmt(d(a))}')
    for h, held in terminal.items():
        print('  ' + ' -> '.join(map(fmt, h)) + ' holds ' + fmt(held))

    # Removal test: same incidence/ranking, completion property, choice containment,
    # original feasibility and IRC (on both sides); only completion substitutes is removed.
    ranks_n = {'A': ('x', 'z')}
    seller_n = {'x': 'A', 'z': 'A'}

    def c_n(menu):
        return menu & {'z'}

    def d_n(menu):
        return menu if menu == {'x', 'z'} else c_n(menu)

    subs, irc, unilateral, pairs = audit_rules(seller_n, seller_n, c_n, d_n)
    assert subs == [True, False] and irc == [True, True] and unilateral
    _, tc = runs(ranks_n, c_n)
    _, td = runs(ranks_n, d_n)
    assert tc.keys() == td.keys() and len(tc) == 1
    assert next(iter(tc.values())) == {'z'} and next(iter(td.values())) == {'x', 'z'}
    print(f'Negative: {pairs} nested menu pairs; both IRC, D not substitutes; '
          'same history {x} -> {z}, different terminal holds {z} vs {x,z}')


if __name__ == '__main__':
    main()
```

## Sources

[2] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/docs/formal-research.md
[3] https://github.com/matheconlib/matheconlib/issues/234
[4] https://github.com/matheconlib/matheconlib/issues/136
[5] https://github.com/matheconlib/matheconlib/issues/38
[6] https://github.com/matheconlib/matheconlib/issues/138
[7] https://github.com/matheconlib/matheconlib/issues/139
[8] https://github.com/matheconlib/matheconlib/issues/148
[9] https://github.com/matheconlib/matheconlib/issues/156
[10] https://github.com/matheconlib/matheconlib/tree/c38cf7b41f22dac9a71272b2671ffc1fe923d284
[11] https://github.com/matheconlib/matheconlib/tree/70f8df4ef8ab9c07010a126df501bd98e11137c7
[13] https://github.com/matheconlib/matheconlib/pull/103
[14] https://github.com/matheconlib/matheconlib/pull/174
[15] https://github.com/matheconlib/matheconlib/pull/199
[16] https://github.com/matheconlib/matheconlib/pull/261
[17] https://github.com/matheconlib/matheconlib/pull/279
[18] https://github.com/matheconlib/matheconlib/pull/275
[19] https://github.com/matheconlib/matheconlib/pull/289
[20] https://github.com/matheconlib/matheconlib/pull/283
[21] https://github.com/matheconlib/matheconlib/pull/327
[22] https://github.com/matheconlib/matheconlib/pull/358
[23] https://github.com/matheconlib/matheconlib/pull/561
[24] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Matching/Contracts/CumulativeOffer/Basic.lean
[25] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Choice/Matching/Completion.lean
[26] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Choice/Conditions.lean
[27] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Matching/Contracts/Completion.lean
[28] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Matching/Classical/Marriage/ToContracts.lean
[29] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Matching/Contracts/CumulativeOffer/Termination.lean
[30] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/web/formal-tasks.json
[31] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/.github/workflows/research-artifacts.yml
[32] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/419d03f67ee0d404dd0658db524da29552cd76de/data/reviews.json
[33] https://github.com/matheconlib/matheconlib/actions/runs/47731813203
[34] https://github.com/matheconlib/matheconlib/actions/runs/47981007331
[35] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/docs/MatchingArchitecture.md
[36] https://raw.githubusercontent.com/econman-aristotle/matheconlib-ai-lab/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/research-agents/roadmap-matching.md

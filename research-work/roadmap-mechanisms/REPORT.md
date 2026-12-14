# Mechanism roadmap audit: incentives, receipts, and a null-type check

**EconSolve task:** `roadmap-mechanisms` · **Status checked:** 2026-12-14 UTC · **Deliverable:** downstream research report.[1][3]

**AI-assisted contribution.** Verification: read-only GitHub issue, PR, Actions and ledger queries; Git ancestry, pinned source inspection and scoped diffs; exact-rational reproduction below. No new Lean compilation or axiom audit was run.

## Roadmap reconciliation

The two “unmerged” entries in #223 are stale.[5][13][17]
Both the deterministic core (#337) and the all-purchase accounting correction (#298) merged on 24 November 2026 and are ancestors of the lab's source pin `c38cf7b41f22dac9a71272b2671ffc1fe923d284`.[13][17][34]
The audited auction, mechanism, single-parameter and Bayesian source paths and worked examples are unchanged between that pin and the observed default branch `70f8df4ef8ab9c07010a126df501bd98e11137c7`.[33][34]

### Deterministic incentives and participation

**Shipped.** `Mechanism.IsDSICWith` and `IsExPostICWith` compare complete consequences at a fixed true profile with no prior or reservation utility.[24]
In `isDSICWith_iff`, opponents' actions are arbitrary; in `isExPostICWith_iff`, opponents use their intended strategies.[24]
The representation and quasilinear recovery were part of #337.[13][24]
#341 and #208 produced the pinned ordinal priority/opt-out client.[14][15]
`optOut_le_truthful_update` shows that truthful choice weakly beats actual exit under arbitrary opponents' reports: own reports do not affect the available menu, exit is in it, and the truthful report chooses the best item at the true ranking.[25]
If both rank `a > none > b`, the second agent exits with rank 1, not a normalized zero.[25]

**In review.** Non-draft #367 already covers forward report-map transport, reflection when all maps are surjective, and the private-values converse for full-product direct truthful play, with the indirect coordination counterexample. Its Actions run succeeded on `d1623fecef9e35da0843a6256961586689443f5c`; the PR is open, review-only.[8][16][35]
The separately approved deterministic #237 proposal is not a shipped generic `OutcomeGame.IsExPostIRWith` API; legacy `DirectMechanism.IsExPostIR` compares truthful quasilinear utility to zero. The existing posted-price utility client is not #235's proposed cubic-transfer client.[8][9][38]
Bayesian #300, its open #339 finite-expectation foundation slice, and the #221 finite multidimensional work in draft #387 are separate, not additional requirements for deterministic #235.[7][11][19]
The finite cycle-bounds PR is corroborating work in draft, not a second BIC interface.[20]

**Trace one payoff and outside option.** At the pin, `PostedPriceUtility.truthful_participation` (`PostedPriceUtility.lean:98–102`) compares truthful payoff with `wealthUtility 2`.[26]
The Boolean action buys or abstains, with signed transfer −1 or 0; the good is worth 2 to the high type and 0 to the low type.[26]
The evaluator computes `w/(1+w)` with final wealth `w = 2 + value + signedTransfer`.[26]
`Mechanism.toStrategicGame_payoff` (`Utility.lean:53–64`) fixes the supplied true type and evaluates the outcome and transfer determined by the action.[27]
Buying gives high type 3/4, low type 1/2; abstaining preserves wealth 2 and gives either type 2/3.[26]
Truthful high types buy, low types abstain.[26]
This is a prior-free, one-buyer, type-by-type comparison with the attainable outside option of abstention.[26][27]
`truthful_payoff_ge` separately compares all alternative actions.[26]

### All-purchase accounting and conditional incentives

**Shipped.** The original #271 was reverted by #297; #298 is the effective repair.[17][23][42]
In `AllPurchaseSpec`, purchases are part of the outcome and resale goes in the bidder's valuation.[28]
With unit price `p`, total purchases `B`, and resale schedule `φ`, the signed bidder transfer is `−p bᵢ`; `Mechanism.payment` negates it.[28][48]
The theorem `utility_eq` yields `θᵢ qᵢ − (p−φ(B)) bᵢ`, while `revenue_eq` yields gross receipts `pB`.[28]
These identities are pointwise, require no priors or outside options, and nondeficit needs nonnegative purchases, not merely a positive price.[28]
`expectedSellerRevenue` integrates receipts from the actual monetary rule under the supplied strategy; `expectedNetCost` integrates a different quantity.[29]
Separate integrability matters for splitting expectations.[10][29]
The migrated two-bidder example at the pin verifies purchases 4/3 and actual expected seller profit 8/3 at zero production cost, using the same strategy.[17][30][41]

**In review.** Ordinary conditional quasilinear auction BIC/IR was implemented via #210, with the ex-ante IR integrability guard added in #266. At the pin `InterimIR B` uses selected true-type beliefs and guarded truthful utility against zero, and `MarginalIR` is separate.[21][22][31]
Non-draft #487 is the remaining #212 all-purchase conditional-incentive adapter, not the monetary repair. Its already-existing control uses **correlated, positive-mass** types: buying half an edition beats buying zero marginally, but loses conditionally at true value 1. Its Actions run succeeded on `ac5056144a27703f4284f40568ec08e485ddd39b`; the adapter is not on pinned main.[6][18][36]

**Open design.** #272 scopes one affine quantity/net-cost menu and envelope argument for ordinary auctions and all-purchase, preserving public interfaces and accounting for monetary receipts separately. A 5 December comment reports a local prototype and asks which selected belief to use in the payoff bridge. No open implementation PR linked from #272 or `SingleParameter.Menu` declaration in the audited tree was found. This does not rule out unpublished work.[5][10][34]

## Smallest distinct downstream question: the belief version at a null type

Can a shared ordinary-auction wrapper preserve the **pointwise** full-interval payoff bridge for *any* compatible selected kernel, just from independence and integrability? **No.** `Auction.conditionalUtility_eq_marginal` in `Auction/Basic.lean:299–333` uses the particular `A.independentBeliefs` kernel, bounded allocation, and integrability of the compared conditional utility. If a generalized bridge takes another kernel, pointwise `OpponentBeliefsInvariantOn` is an existing sufficient condition on the declared domain (equality of the relevant integrals is enough for a payoff-only bridge). `ConditionalBeliefs.ae_eq` does not give pointwise agreement at null types.[31][32]

Take the ordinary-auction benchmark in #272: two independent private values uniform on `{1,2}`, truthful opponent play, a second-price rule with no winner or payments on ties, and declared type/report interval `[1,2]`. A bidder with true value `s` reporting `r` against value `t` has quantity `1{r>t}`, payment `t·1{r>t}`, and utility `(s−t)·1{r>t}`. Compare the everywhere-constant marginal kernel to the version which differs only for one bidder at `s=3/2`, where it puts mass one on `t=2`. The modification is measurable on a Borel singleton and contributes zero to the own-type marginal integral; both versions disintegrate the same product prior. All compared expectations are finite and no outside option is tested.[10][32]

| At `s=r=3/2` | Quantity | Expected payment | Expected payoff |
|---|---:|---:|---:|
| Constant opponent marginal | 1/2 | 1/2 | 1/4 |
| Modified selected kernel | 0 | 0 | 0 |

Under the constant kernel, truthful quantity and payment are both 0 at 1 and both 1/2 on `(1,2]`, so truthful utility is `(s−1)/2`. Actual seller receipts are 1 on the two unequal on-support profiles and zero on ties, giving 1/2 in expectation under either version. The modification refutes **pointwise payoff/payment identification**, not dominant truthfulness or the prior-average receipts result.

The downstream acceptance test needs one positive comparison (use the prescribed constant belief at 3/2) and one negative comparison (change only that row and reject pointwise recovery from prior independence alone). Unlike #487, this is an independent-values, null-type test; unlike #339, it uses only integrable payoffs. The pinned `IndependentValues.lean` example is a posted price independent of the opponent's action, not this opponent-sensitive second-price test.[18][19][49]

## Reproduce

1. Use a disposable clone of `matheconlib/matheconlib`. Set `PIN=c38cf7b41f22dac9a71272b2671ffc1fe923d284` and `OBSERVED=70f8df4ef8ab9c07010a126df501bd98e11137c7`. `git merge-base --is-ancestor f62a7ab35482a60258939fdaa3b2069374151aa4 "$PIN"` and the same command for `918fb6063990042d5c1ac98237e8bf9e3e601e82` both exit 0. Inspect source with `git show "$PIN:<path>"`. `git diff --exit-code "$PIN" "$OBSERVED" -- MathEconLib/Auction MathEconLib/Mechanism MathEconLib/GameTheory/Strategic/Bayesian MathEconLib/SingleParameter MathEconLibExamples/Mechanism MathEconLibExamples/AllPurchase MathEconLibTest/Auction` returns no changes.[33][34]
2. Use `gh issue view 223 -R matheconlib/matheconlib --comments` and likewise for #235, #237, #272, #212 and #300. Inspect cross-references with `gh api --paginate repos/matheconlib/matheconlib/issues/272/timeline`, and read `gh pr view` and `gh pr checks` for the PRs above. External CI applies to its own head, not this report.[5][35][36]
3. Run the Python block for the exact finite checks. The formula above, not finite sampling, covers the full real interval.

```python
from fractions import Fraction as F
from itertools import product

S = (F(1), F(2))
x = F(3, 2)
D = (S[0], x, S[1])


def weights(s, modified=False):
    return (F(0), F(1)) if modified and s == x else (F(1, 2), F(1, 2))


def outcome(s, r, modified=False):
    rows = list(zip(weights(s, modified), S))
    q = sum(w * (r > t) for w, t in rows)
    p = sum(w * t * (r > t) for w, t in rows)
    u = sum(w * (s - t) * (r > t) for w, t in rows)
    assert u == s * q - p
    return q, p, u


for s, t in product(D, S):
    mass = F(1, 2) if s in S else F(0)
    j = S.index(t)
    prior = F(1, 4) if s in S else F(0)
    assert mass * weights(s)[j] == prior == mass * weights(s, True)[j]
for s, r in product(S, D):
    assert outcome(s, r) == outcome(s, r, True)
assert outcome(x, x) == (F(1, 2), F(1, 2), F(1, 4))
assert outcome(x, x, True) == (F(0), F(0), F(0))
receipts = sum(F(1, 4) * (min(s, t) if s != t else 0)
               for s, t in product(S, repeat=2))
assert receipts == F(1, 2)
for modified in (False, True):
    assert receipts == sum(F(1, 2) * (outcome(s, s, modified)[1] +
                                       outcome(s, s)[1]) for s in S)
assert F(3, 1 + 3) == F(3, 4) > F(2, 1 + 2) == F(2, 3)
assert F(1, 1 + 1) == F(1, 2) < F(2, 1 + 2)
print('Exact checks passed: same prior and receipts, unequal null-type payoffs, posted-price IR.')
```

**Downstream status.** No matching public work/evidence issue, open PR path, or acceptance receipt was found in the independent lab sweep. The task UI showed “Status unavailable”; repository and public-ledger reads are separate evidence. This research report is not a proof award or a maintainer acceptance.[1][12][39]

## Sources

[1] https://raw.githubusercontent.com/econman-aristotle/matheconlib-ai-lab/main/research-agents/roadmap-mechanisms.md
[3] https://raw.githubusercontent.com/econman-aristotle/matheconlib-ai-lab/main/docs/formal-research.md
[5] https://github.com/matheconlib/matheconlib/issues/223
[6] https://github.com/matheconlib/matheconlib/issues/212
[7] https://github.com/matheconlib/matheconlib/issues/221
[8] https://github.com/matheconlib/matheconlib/issues/235
[9] https://github.com/matheconlib/matheconlib/issues/237
[10] https://github.com/matheconlib/matheconlib/issues/272
[11] https://github.com/matheconlib/matheconlib/issues/300
[12] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/lab-ledger/data/reviews.json
[13] https://github.com/matheconlib/matheconlib/pull/337
[14] https://github.com/matheconlib/matheconlib/pull/341
[15] https://github.com/matheconlib/matheconlib/pull/208
[16] https://github.com/matheconlib/matheconlib/pull/367
[17] https://github.com/matheconlib/matheconlib/pull/298
[18] https://github.com/matheconlib/matheconlib/pull/487
[19] https://github.com/matheconlib/matheconlib/pull/339
[20] https://github.com/matheconlib/matheconlib/pull/387
[21] https://github.com/matheconlib/matheconlib/pull/210
[22] https://github.com/matheconlib/matheconlib/pull/266
[23] https://github.com/matheconlib/matheconlib/pull/297
[24] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Mechanism/Core/DeterministicIC.lean
[25] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLibExamples/Mechanism/PriorityOptOut.lean
[26] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLibExamples/Mechanism/PostedPriceUtility.lean
[27] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Mechanism/Core/Utility.lean
[28] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Mechanism/Auctions/AllPurchase/Spec.lean
[29] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Auction/AllPurchase/BidderModel.lean
[30] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLibExamples/AllPurchase/UniformTwoBidder.lean
[31] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Auction/Basic.lean
[32] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/GameTheory/Strategic/Bayesian/Measurable/Beliefs.lean
[33] https://github.com/matheconlib/matheconlib/tree/70f8df4ef8ab9c07010a126df501bd98e11137c7
[34] https://github.com/matheconlib/matheconlib/tree/c38cf7b41f22dac9a71272b2671ffc1fe923d284
[35] https://github.com/matheconlib/matheconlib/actions/runs/47373476807
[36] https://github.com/matheconlib/matheconlib/actions/runs/48401998752
[38] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Mechanism/Core/SolutionConcepts.lean
[39] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/catalog/formal-acceptances.json
[41] https://github.com/matheconlib/matheconlib/pull/122
[42] https://github.com/matheconlib/matheconlib/pull/271
[48] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLib/Mechanism/Core/Mechanism.lean
[49] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLibTest/Auction/IndependentValues.lean

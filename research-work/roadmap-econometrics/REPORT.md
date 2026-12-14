# Bounded-exclusion IV and difference-in-differences on the same market panel

**Task:** `roadmap-econometrics` · **Status:** downstream research report, not an acceptance receipt. **AI-assisted contribution.** Verification: four exact-rational fixture and sampling tests and nine pinned upstream Python bootstrap tests passed. The new identification argument is algebraic, not a Lean theorem. A local rebuild of the pinned Lean example was not completed: the Mathlib cache restore stalled.

## Question and result

The EconSolve brief asks for observationally equivalent economic specifications and a comparison that separates observables, restrictions, identified sets, and sampling.[1]
Use a two-period market panel in which adoption raises price by one unit. Bounded-exclusion IV targets the structural price slope $\beta$; difference-in-differences (DiD) targets the total adoption effect on the treated $\tau$. The same observable population contrast is $-2$ for both, but the counterfactual restrictions are different. Parallel untreated trends point-identify $\tau=-2$ while leaving the IV slope in $[-3,-1]$ in the example. The smallest distinct question is what a bound on the **direct, non-price effect of adoption** buys when both designs use that same panel. It restricts the *joint* set, even when neither marginal interval shrinks.

## 1. Checked starting point and live roadmap

The research snapshot records coordination as of `2026-12-11T20:13:25.176881Z` and inventories MathEconLib at `c38cf7b41f22dac9a71272b2671ffc1fe923d284`. The issue and PR states below were read back on 2026-12-14.[14]
The pinned `BinaryInstrumentData` imports `MathEconLib.Probability.FinDist.ConditionalExpect` and requires positive mass for both instrument arms. Its `contrast_residual` proves $\Delta U=\Delta Q-\beta\Delta P$; `mem_identifiedSlopes_iff` gives sharp membership before division. The example proves $\Delta P=1$, $\Delta Q=-2$, and sets $\{-2\}$, $[-3,-1]$, and $[-4,0]$ at bounds $0,1,2$, respectively. The empirical-law result concerns sample group means; the numerical bootstrap is not a coverage result.[2][3]

| Upstream item | What is present versus pending |
|---|---|
| [4] #234, priority 3 | Still open; econometrics remains a scoping entry, not a mandate to build a core interface. |
| [5][6] #311 and PR #380 | Issue open, but the bounded-exclusion implementation merged on 2026-12-03 (merge `d1703fbf7eac2995057e2b3a6f5de156849e5376`, an ancestor of the pin). The open issue should not be read as a missing example. |
| [7][8] #400 and PR #419 | Open; non-draft PR implements the arbitrary-violation-set preimage and one-sided, disconnected, and zero-first-stage examples. A general population-law extension was discussed but is outside that PR. |
| [9] PR #418 | Open, non-draft finite LATE proof. Its complier estimand requires full-profile independence, exclusion and no defiers, not just a bound on a residual contrast. The maintainer says it is held for review by the incoming econometrics lead. |
| [10][11] #445 and #446 | Open designs for finite shift-share moment decomposition and Oaxaca–Blinder reference sensitivity. Their stated scopes are algebraic, not joint IV/DiD identification or sampling. The title/body PR searches and issue timelines returned no implementation links for those two designs. |
| [12][13] #597 and PR #598 | Postdate the snapshot. Open issue and open, non-draft PR covering cohort eligibility, staggered DiD identification and adjustment, aggregation, and finite-sample inference for stated panel sampling laws. Its one-comparison and shared-control results are not a bridge from a demand slope to an adoption effect. |

The checked inventory and live `main` readback (`70f8df4ef8ab9c07010a126df501bd98e11137c7`) contain the bounded-exclusion example; neither contains the open IV extensions or the staggered DiD example in its Econometrics example directory.[2][15]
A public lab issue/PR search, open-PR file review, repository tree, and public research index showed no prior task-specific report or acceptance. The separate lab tasks on the benchmark and arbitrary violation sets are not reproduced here.[16]

## 2. Two structural specifications, the same full observable law

Let $G\in\{0,1\}$ label the adopting cohort and serve as the candidate instrument; actual post-period adoption is $A=G$. Draw $G$ fairly and draw $W,V,E$ independently and uniformly from $\{-1,1\}$, independently of $G$. Baseline price and quantity are $P_0=4+W$ and $Q_0=10+V$. For a given market, under adoption status $a$ and a price set to $p$, specify

$$P_1(a)=P_0+a,\qquad Q_1(p,a)=Q_0+E+\beta(p-P_0)+\gamma a+\eta G.$$

The baseline is invariant to future adoption (no anticipation), markets do not interfere, and observed outcomes equal the corresponding potential quantities at $a=G$, $p=P_1(G)$. The constant $\beta$ is the price effect holding adoption fixed, $\gamma$ is the direct policy effect at a fixed price, and $\eta$ is the difference in mean untreated quantity growth by cohort. For example, $\gamma$ could represent a policy-induced change in shopping convenience and $\eta$ a pre-existing sectoral shift that would have occurred without adoption. The cohort is not assumed independent of potential quantity paths.

Take $r=-2$. Every triple with $\beta+\gamma+\eta=r$ produces $P_1=P_0+G$ and $Q_1=Q_0+E+rG$ **at every state**. Thus these two specifications produce the same full law of $(G,P_0,P_1,Q_0,Q_1)$, not just the same means:

| Specification | $\beta$ | $\gamma$ | $\eta$ | Total ATT $\tau=\beta+\gamma$ |
|---|---:|---:|---:|---:|
| A: only the price channel | $-2$ | $0$ | $0$ | $-2$ |
| B: weaker price response, direct policy effect and differential untreated drift | $-1$ | $-1/2$ | $-1/2$ | $-3/2$ |

Both keep quantities and prices positive on the displayed panel. Both satisfy the sensitivity bounds of one used below, including the direct-effect bridge. B violates exact parallel trends, while A satisfies it. No test of the common observable law can tell these specifications apart.

## 3. Population restrictions and sharp identified sets

Write $\Delta_G X=\mathbb E[X\mid G=1]-\mathbb E[X\mid G=0]$. In this law the first stage is $\Delta_G P_1=1$, the reduced form is $\Delta_G Q_1=r$, and the DiD statistic is $\Delta_G(Q_1-Q_0)=r$. The reduced form equals DiD here because the baseline quantity means agree; that equality is not a general identity or a sampling assumption.

| Design | Unobserved restriction | Compatible parameters at $r=-2$ |
|---|---|---|
| Bounded mean exclusion | In the post-period equation $Q_1=\alpha+\beta P_1+U$, assume $|\Delta_G U|\le\delta$. Here $\Delta_G U=\gamma+\eta=r-\beta$. This allows one channel to offset the other. | $\beta\in[-2-\delta,-2+\delta]$. Exact mean exclusion ($\delta=0$) pins down $\beta$, not the ATT. |
| Two-period DiD | Assume the cohort gap in **untreated** growth is bounded by $b$, that is $|\eta|\le b$. With no anticipation and an untreated control, $r=\tau+\eta$. | $\tau\in[-2-b,-2+b]$. Exact parallel trends ($b=0$) pins down $\tau$, not $\beta$. |

For $\delta=b=1$, both marginal sets are $[-3,-1]$. Tighten only parallel trends to $\eta=0$: the DiD set becomes $\{-2\}$, while any IV slope in $[-3,-1]$ remains feasible by setting $\gamma=-2-\beta$. This is the restriction that distinguishes the identified sets. Conversely, zero mean exclusion can result from $\gamma=-\eta$, so it need not imply parallel trends or eliminate adoption's direct effect.

**Smallest remaining question — a joint restriction, not another IV or DiD carrier.** Under the maintained one-unit price response and an external bound $|\gamma|\le\kappa$, with $\delta,b,\kappa\ge0$, the sharp joint set on this panel is

$$\mathcal I_{\delta,b,\kappa}=\{(\beta,\tau): |r-\beta|\le\delta,\quad |r-\tau|\le b,\quad |\tau-\beta|\le\kappa\}.$$

Necessity follows from the identities in the table and $\tau-\beta=\gamma$. For sufficiency take any pair in the set, set $\gamma=\tau-\beta$ and $\eta=r-\tau$, and retain the same joint law of $(G,W,V,E)$. This reproduces every observed row and satisfies all three bounds. The algebra works for real parameters; the checks below exercise exact rational instances. At $(\delta,b,\kappa)=(1,1,1)$ each marginal remains $[-3,-1]$, since every diagonal pair in that square is feasible. But $(-3,-1)$ and $(-1,-3)$ are excluded. At $\kappa=0$ the feasible pairs lie on the diagonal; imposing parallel trends as well then identifies both at $-2$. The unit price response is what makes $\tau-\beta$ a direct effect in this example; it must not be copied to a heterogeneous price response or LATE model without a new argument.

This leaf result needs only finite conditional means and the two economic identities. It neither generalizes #419's arbitrary exclusion sets nor reimplements #598's timing or inference. A reusable interface should wait for a second client beyond this example, consistent with the pinned design guidance.[8][13][17]

## 4. Sampling is a separate layer

Neither the existence of a compatible structure nor the bounds $\delta,b,\kappa$ supplies a sampling law. With fixed positive arm counts, suppose whole market panels are independently sampled with replacement within each cohort, with independence across cohorts. The sample DiD is the gap of mean unit changes. Its change variance is $1$ in each arm because $Q_1-Q_0=E+rG$. Thus the sampling variance of the contrast is $1/n_1+1/n_0$. If each cohort-period cell is instead sampled independently from its corresponding marginal with the same $n_g$ at each date, the same population contrast has sampling variance $3(1/n_1+1/n_0)$: baseline variance $1$ plus follow-up variance $2$. In the panel, the covariance of the pre/post outcomes is $1$ and must not be dropped. The repeated-cross-section variance here assumes unchanged cohort marginals and independent samples across dates; it does not follow from the four population cell means.

For post-period levels IV, plug in the two sample group contrasts. In this fixture the population first stage is one, while finite group samples can have unequal mean baseline prices, so the **post-level** sample first stage need not be one and can even be zero. Differencing price within a panel restores a sample first stage of one here because $P_1-P_0=G$ observation by observation. In the general IV example a zero population first stage gives all slopes if the exclusion bound covers the reduced form and no slopes otherwise. Use the undivided membership restriction when discussing such cases; a finite plug-in interval is not a confidence set.[2]

The exercise supplies no confidence procedure for the joint set. It assumes known fixed sensitivity bounds, stable sample composition, no interference, and complete panels for the paired calculation. Clustered assignment, repeated observations of shared shocks, attrition, estimable sensitivity bounds, or weak first stages in real data would each require additional work. In particular the pinned bootstrap's endpoint standard deviations and PR #598's coverage statements under its own sampling and identification assumptions do not confer coverage on this joint region.[3][13]

## 5. Reproduction

- Upstream baseline: check out `c38cf7b41f22dac9a71272b2671ffc1fe923d284`. `lake build MathEconLibTest.Econometrics.BoundedExclusion` targets the example and its API pins under Lean `v4.36.0`. `python -B -m unittest discover -s docs -p 'test_bounded_exclusion_bootstrap.py'` tests the separate numerical illustration.[2][3]
- Downstream: save the single Python block below as `verify_fixture.py` and run `python -B verify_fixture.py`. It uses only the standard library and exact fractions. The code checks the complete observable PMF, the algebraic moment mapping, the feasible grid plus sharp witnesses, and the sampling variance distinction. The landing path for a report-only submission is `research-work/roadmap-econometrics/REPORT.md`; substantive review and acceptance are separate from these checks.[18]

```python
from collections import Counter
from fractions import Fraction as F
from itertools import product
import unittest

R = F(-2)
STATES = tuple(product((0, 1), (-1, 1), (-1, 1), (-1, 1)))


def potential_row(beta, gamma, eta, state, a):
    g, w, v, e = state
    p0, q0 = 4 + w, 10 + v
    p1 = p0 + a
    q1 = q0 + e + beta * (p1 - p0) + gamma * a + eta * g
    return g, p0, p1, q0, q1


def observed(spec):
    return [potential_row(*spec, s, s[0]) for s in STATES]


def mean(values):
    values = tuple(values)
    return sum(values, F(0)) / len(values)


def variance(values):
    values = tuple(values)
    mu = mean(values)
    return mean((v - mu) ** 2 for v in values)


def gap(pairs):
    pairs = tuple(pairs)
    return mean(v for g, v in pairs if g == 1) - mean(v for g, v in pairs if g == 0)


def eligible(beta, tau, delta, b, kappa):
    return abs(R - beta) <= delta and abs(R - tau) <= b and abs(tau - beta) <= kappa


class Fixture(unittest.TestCase):
    a = (F(-2), F(0), F(0))
    b = (F(-1), F(-1, 2), F(-1, 2))
    grid = tuple(F(k, 2) for k in range(-8, 1))

    def test_same_full_observable_law(self):
        a, b = observed(self.a), observed(self.b)
        self.assertEqual(a, b)  # Stronger than equality of equiprobable pushforwards.
        self.assertEqual(Counter(a), Counter(b))
        self.assertEqual(len(a), 16)
        self.assertTrue(all(min(p0, p1, y0, y1) > 0 for _, p0, p1, y0, y1 in a))

    def test_population_moments_and_counterfactuals(self):
        for spec in (self.a, self.b):
            beta, gamma, eta = spec
            rows = observed(spec)
            self.assertEqual(gap((g, p1) for g, p0, p1, y0, y1 in rows), 1)
            self.assertEqual(gap((g, y1) for g, p0, p1, y0, y1 in rows), R)
            self.assertEqual(gap((g, y1 - y0) for g, p0, p1, y0, y1 in rows), R)
            self.assertEqual(gap((g, y1 - beta * p1) for g, p0, p1, y0, y1 in rows), R - beta)
            untreated = [potential_row(*spec, s, 0) for s in STATES]
            self.assertEqual(gap((g, y1 - y0) for g, p0, p1, y0, y1 in untreated), eta)
            tau = mean(y[4] - u[4] for y, u in zip(rows, untreated) if y[0] == 1)
            self.assertEqual(tau, beta + gamma)
        self.assertNotEqual(self.a[2], self.b[2])

    def test_joint_shape_and_sharp_witnesses(self):
        for beta, tau in product(self.grid, repeat=2):
            spec = (beta, tau - beta, R - tau)
            self.assertEqual(observed(spec), observed(self.a))
            if eligible(beta, tau, 1, 1, 1):
                self.assertLessEqual(abs(spec[1] + spec[2]), 1)
                self.assertLessEqual(abs(spec[2]), 1)
                self.assertLessEqual(abs(spec[1]), 1)
        interior_grid = {F(k, 2) for k in range(-6, -1)}
        common = {(x, y) for x, y in product(self.grid, repeat=2) if eligible(x, y, 1, 1, 1)}
        self.assertEqual({x for x, y in common}, interior_grid)
        self.assertEqual({y for x, y in common}, interior_grid)
        self.assertNotIn((-3, -1), common)
        self.assertNotIn((-1, -3), common)
        self.assertEqual({pair for pair in common if eligible(*pair, 1, 0, 1)},
                         {(x, R) for x in interior_grid})
        self.assertEqual({pair for pair in common if eligible(*pair, 1, 0, 0)}, {(R, R)})

    def test_sampling_variances(self):
        rows = observed(self.a)
        paired, independent = {}, {}
        for arm in (0, 1):
            pairs = [(y0, y1) for g, p0, p1, y0, y1 in rows if g == arm]
            pre, post = zip(*pairs)
            self.assertEqual(variance(pre), 1)
            self.assertEqual(variance(post), 2)
            self.assertEqual(mean(x * y for x, y in pairs) - mean(pre) * mean(post), 1)
            paired[arm] = [y1 - y0 for y0, y1 in pairs]
            independent[arm] = [y1 - y0 for y0, y1 in product(pre, post)]
        # All equally weighted possibilities at one independent draw per arm.
        for changes, expected in ((paired, 2), (independent, 6)):
            draws = [a - b for a, b in product(changes[1], changes[0])]
            self.assertEqual(mean(draws), R)
            self.assertEqual(variance(draws), expected)
        prices = {a: [p1 for g, p0, p1, y0, y1 in rows if g == a] for a in (0, 1)}
        arm_means = {a: {mean(pair) for pair in product(prices[a], repeat=2)} for a in (0, 1)}
        self.assertIn(0, {m1 - m0 for m1, m0 in product(arm_means[1], arm_means[0])})
        self.assertTrue(all(p1 - p0 == g for g, p0, p1, y0, y1 in rows))


if __name__ == "__main__":
    unittest.main(verbosity=2)
```

## Sources

[1] https://raw.githubusercontent.com/econman-aristotle/matheconlib-ai-lab/main/research-agents/roadmap-econometrics.md — EconSolve roadmap-econometrics brief
[2] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/MathEconLibExamples/Econometrics/BoundedExclusion.lean — Pinned BoundedExclusion.lean
[3] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/docs/BoundedExclusion.md — Pinned bounded-exclusion example and numerical bootstrap
[4] https://github.com/matheconlib/matheconlib/issues/234
[5] https://github.com/matheconlib/matheconlib/issues/311
[6] https://github.com/matheconlib/matheconlib/pull/380
[7] https://github.com/matheconlib/matheconlib/issues/400
[8] https://github.com/matheconlib/matheconlib/pull/419
[9] https://github.com/matheconlib/matheconlib/pull/418
[10] https://github.com/matheconlib/matheconlib/issues/445
[11] https://github.com/matheconlib/matheconlib/issues/446
[12] https://github.com/matheconlib/matheconlib/issues/597
[13] https://github.com/matheconlib/matheconlib/pull/598
[14] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/web/formal-coordination.json — EconSolve dated public coordination snapshot
[15] https://github.com/matheconlib/matheconlib/tree/70f8df4ef8ab9c07010a126df501bd98e11137c7/MathEconLibExamples/Econometrics — Econometrics examples on upstream main at readback
[16] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/lab-ledger/data/reviews.json — Public EconSolve research evidence index
[17] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/DESIGN.md — Pinned MathEconLib design principles
[18] https://raw.githubusercontent.com/econman-aristotle/matheconlib-ai-lab/main/docs/formal-research.md — EconSolve research evidence and acceptance protocol

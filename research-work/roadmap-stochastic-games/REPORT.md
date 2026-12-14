# A continuation value is not an equilibrium certificate

EconSolve research task: `roadmap-stochastic-games` · report-only evidence · 14 December 2026 (UTC)

**AI-assisted contribution. Verification:** local Git source inspection at two revisions; read-only GitHub status and CI lookup; exact-rational Python reproduction of the numerical example. The arguments below are mathematical prose, not locally compiled Lean. No maintainer review or acceptance is claimed.

## Finding

Use a finite, public-state, discounted, two-player zero-sum game as the first Markov slice.
**Do not reimplement the fixed-profile continuation identity:** upstream draft #578 already covers it.[7]
The smallest distinct follow-up identified in the upstream discussion is a **cross-payoff bound for the finite minimax value**—not a second proof that saddle points of the same game have the same payoff.[3][9][11]
This report derives the bound and supplies a separate, exactly reproducible example: a fixed profile earns the equilibrium value of 2 but is exploitable by a one-period deviation.

## 1. What is current, and what the pin contains

The [public task](https://main.d1y0ib0adsleqs.amplifyapp.com/#research/task/roadmap-stochastic-games) asks for a fixed-profile continuation calculation and a separation from equilibrium.[1][28]
The December 11 coordination snapshot (`2026-12-11T20:13:25.176881Z`) is distinct from the checked-in source inventory: the task record’s `relatedPulls` is empty, but the coordination snapshot already includes #578 as an open draft.[15][29]
Status below was checked again on December 14.

| Item | What is actually in scope or available |
|---|---|
| Priority index #234 and design issue #254 | Both open. The former lists design scoping at priority 3; the latter separates the finite-history mining sketch and the discounted zero-sum track. The mining sketch’s pathwise block-count bound is not a discounted Markov value theorem. The maintainer’s December 7 reply puts contraction, fixed point and verification outside the initial result, and the December 13 follow-up identifies the cross-payoff estimate below.[2][3] |
| Issue #491; PR #578 | #491 remains open. #578 is an open draft at `c626272c72f73671f0ee3f07d199e91ecc1985b7`, with remote build and docs checks passing on its pull-request run. Its `StochasticContinuation.lean` provides the induced-row expectation and discounted one-step identities; its tests cover the issue’s absorption example and a local pure-profile reduction. It does not claim contraction, a value fixed point or equilibrium. CI is not merge or approval.[4][7][20] |
| PRs #472, #473, and #557 | #472 and #473 are merged and already present at the source pin: `FinDist.expect_finMixture`, `FinDist.abs_expect_sub_le_of_forall`, `FinDist.finMixture_assoc` and the two point-mass mixture laws. The named `FinDist.productD_pure` remains in open draft #557; it is not needed for the cross-payoff bound.[5][6][8] |
| Finite minimax and saddle work | #390 merged: finite minimax, attained saddle and agreement with the two security expressions. #435 is open and addresses static zero-sum Nash/saddle equivalence; its stacked draft #581 compares saddles of **one** payoff function. Draft #592 reuses that same-payoff comparison in static examples.[9][10][11] Neither #592 nor the compact-minimax work in #429/#591 supplies the distinct finite cross-payoff estimate in the reviewed scope.[12][30][31] |
| Related roadmaps | #193 separates dynamic competition/Stackelberg with its timing and refinement; #223 separates dynamic mechanism design and the arrival of private information. Neither is a prerequisite for this public-state slice.[18][19] The merged single-agent Bellman development #463 is a precedent for the contraction API, not a two-player equilibrium theorem.[21] The finite Markov design #464 and merged PMF bridge #492 do not require changing the finite law representation used here.[25][26] |

**Source boundary.** The report inspects MathEconLib `c38cf7b41f22dac9a71272b2671ffc1fe923d284`, the inventory and research Lean checker pin, and separately compares then-current `main` at `70f8df4ef8ab9c07010a126df501bd98e11137c7`.[13][14][23]
Both have the merged finite mixture laws and finite minimax declarations; neither has the proposed `StochasticContinuation` module or the named `productD_pure` declaration from the drafts.[13][14]
This is source inspection, not a build.
EconSolve’s graded-proof manifest is a different pin (`b158bdd6ad71480e4aafe2709ccdf801fd4bcfc5` for MathEconLib); it does not substitute for the research checker pin.[23][24]

**Downstream overlap.** At lab revision `915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe` no prior work was found for the exact target by issue/PR search, open PR path sweep, and commit history for `research-work/roadmap-stochastic-games`. The public ledger and checked-in register showed no acceptance for it. The report is scoped to the independent lab; no upstream action is needed.[16][17][27]

## 2. Finite model: contest over a renewable license

Two firms use a toy zero-sum net-transfer specification, not a claim about competition in actual license markets. Firm 0 maximizes the transfer, firm 1 minimizes it and receives its negative. The state is `Live` or `Closed`; initial state is `Live`, with values defined from either state. At each date both observe the current state and previous states and actions. When the license is live, firm 0 chooses **Challenge** or **Defer**, and firm 1 chooses **Defend** or **Concede**, simultaneously. They do not observe the other’s current choice or random draw before acting. At a live date they receive the transfers below, then the public next state is sampled from the indicated row. The conditional law depends only on the current state and joint action. At `Closed` each has a single null action; the transfer is zero forever and the state stays closed. There is no private payoff type, signal, correlation device or advance information about transition shocks. Utility is the expected unnormalized discounted sum, with common $\beta=1/2$ and weight 1 on the current transfer.

| Live: (transfer to firm 0, probability of staying live) | Defend | Concede |
|---|---:|---:|
| Challenge | $(7/2,\;1/2)$ | $(-1,\;1)$ |
| Defer | $(1,\;0)$ | $(5/2,\;1/2)$ |

A stationary independent mixed profile draws fresh independent actions conditional on each state, using the same state-to-distribution rule on every visit. Write $p$ for firm 0’s probability of Challenge and $q$ for firm 1’s probability of Defend. General unilateral behavioral strategies may instead use the whole observed history, but must remain nonanticipating and cannot condition on the other player’s current private randomization.

## 3. Fixed-profile evaluation

For any finite state space and fixed stationary independent profile $\sigma$, write $\mu_\sigma(a\mid s)=\prod_i\sigma_i(a_i\mid s)$ and

$$
K_\sigma(s,s')=\sum_a\mu_\sigma(a\mid s)P(s'\mid s,a),\qquad
\bar r_\sigma(s)=\sum_a\mu_\sigma(a\mid s)r(s,a).
$$

For a candidate continuation $v$, averaging $Q_v(s,a)=r(s,a)+\beta\sum_{s'}P(s'\mid s,a)v(s')$ gives $\bar r_\sigma+\beta K_\sigma v$ by exchanging two finite sums. This identity needs no discount bound. To interpret the unique fixed point as a lifetime payoff, use bounded rewards and $0\le\beta<1$: conditioning after the first date yields $V_\sigma=\bar r_\sigma+\beta K_\sigma V_\sigma$, with $V_\sigma=\sum_{t\ge0}\beta^tK_\sigma^t\bar r_\sigma$. Absolute uniform convergence follows from $\|K_\sigma\|_\infty\le1$; uniqueness follows by applying the same norm bound to the difference of two fixed points. No stationary initial law or irreducibility is required.

In the license model take $p=q=1/2$. The expected live transfer is $3/2$ and the probability of remaining live is $1/2$. Thus $V_\sigma(\mathrm{Closed})=0$ and $V_\sigma(\mathrm{Live})=3/2+V_\sigma(\mathrm{Live})/4=2$. The expected next-state value is 1, whose discounted contribution is $1/2$.

## 4. What static and Bayesian representations preserve

- **Static game.** At a fixed state and a supplied $v$, construct a `StrategicGame (Fin 2) (A s) ℝ` with payoffs $Q_v,-Q_v$. `FiniteMixedStrategy` supplies the independent action distributions and `finiteExpectedPayoff` averages the one-step payoff. `FinDist.productD`, `FinDist.finMixture` and `FinDist.expect` express the induced rows without a new probability carrier. The pinned declarations live in `GameTheory/Strategic/{Basic,Mixed/Finite,Mixed/Minimax}.lean` and `Probability/FinDist/{Basic,Expect,Simplex}.lean`. A static game contains neither the recursion selecting $v$ nor a law for subsequent states.[13][22]
- **Policy normal form.** One can instead make complete contingent policies the actions in a `StrategicGame` and give it already-evaluated lifetime payoffs from a stated initial condition. Restricting those actions to stationary policies restricts deviations; even a finite state and action space does not make the set of arbitrary infinite-history policies finite. A Nash comparison from a single start also does not, by itself, verify optimality after every history.
- **Bayesian game.** `BayesianGame.PureStrategy` has the shape `(i : I) → T i → A i`; `strategicGameAt` fixes a whole type profile. `Bayesian/Finite.lean` conditions on a type under a supplied finite common prior; `FiniteMeasurable.lean` relates finite ex-ante payoff to the measurable version. `Measurable/Beliefs.lean` describes opponents’ types given one’s own, not the action-conditioned next-state law. A publicly observed current state can be used as a common type to represent a one-period snapshot (with state-dependent admissible menus handled explicitly); that does not turn static types into endogenous transitions or authorize conditioning on a future state path.[13][19]

## 5. What makes an equilibrium theorem additional work

A fixed-profile evaluation checks only one incumbent pair, not either optimization. At $v=(2,0)$, the live continuation matrix is $Q_v=\bigl(\begin{smallmatrix}4&0\\1&3\end{smallmatrix}\bigr)$. Under the equal-mix incumbent, firm 1 can Concede once and then resume its strategy. This reduces firm 0’s value from 2 to $3/2$, increasing firm 1’s value by $1/2$. Always conceding against the same incumbent firm 0 lowers firm 0’s value further to $6/5$. In contrast, $p^*=1/3,\ q^*=1/2$ makes both pure row deviations and both pure column deviations yield 2 in this continuation matrix; mixtures follow by linearity. At `Closed` there is only one action. Ignoring continuation and solving the stage-reward matrix instead gives $13/8$.

For a **general existence theorem** in this finite discounted public-state class, separate three obligations (classical setting: Shapley 1953).[32]

1. Define $T(v)(s)=\operatorname{val}(Q_v(s,\cdot))$, using finite minimax with nonempty menus. For any $v,w$, the probabilities give $\|Q_v(s,\cdot)-Q_w(s,\cdot)\|_\infty\le\beta\|v-w\|_\infty$. The minimax sensitivity lemma below lifts this to a $\beta$-contraction of $T$ on the complete finite-dimensional sup-norm space, hence a unique fixed point $v^*$.
2. Select a pair of attaining mixed saddle actions at each state for $Q_{v^*}$. This produces stationary strategies with the one-step inequalities at **every** state. The example has exhibited these actions directly, without using an existence algorithm. A unique value does not imply a unique strategy pair.
3. Show security against nonanticipating history-dependent deviations, not just stationary ones. With the minimizing strategy fixed, $\mathbb E[r_t+\beta v^*(s_{t+1})\mid h_t]\le v^*(s_t)$ for every legal public history $h_t$, since the deviator faces the incumbent’s fresh statewise mix. The reverse inequality holds with the maximizing strategy fixed. Multiply by $\beta^t$, take expectations and telescope: $\mathbb E[\sum_{t<n}\beta^t r_t+\beta^n v^*(s_n)]\le v^*(s_0)$ for the first direction and $\ge$ for the second. Boundedness sends the terminal term to zero; equality holds when both use the saddle policies. The same argument can start after any legal history, including one with zero probability under the incumbent. This is a public-state security argument, not a sequential-equilibrium theorem for private histories or belief systems.

## 6. Smallest distinct next question: perturb two payoff tables on the same menus

**Proposed statement.** For two finite strategic games $G,H$ on the same finite nonempty actions, and any real $\varepsilon\ge0$, assume $|G.\mathrm{payoff}(0,a)-H.\mathrm{payoff}(0,a)|\le\varepsilon$ for every pure joint action $a$. Then $|\operatorname{val}_0(G)-\operatorname{val}_0(H)|\le\varepsilon$. Here $\operatorname{val}_0$ is the max–min mixed security level of player 0’s payoff (not a new solution-concept carrier); nothing is required of player 1’s payoff for the inequality. Zero-sum gives the separate game-value interpretation.

**Argument.** The expected payoff difference at any pair of mixed actions is bounded by $\varepsilon$ because the joint law has nonnegative mass summing to one. Therefore $g(x,y)-\varepsilon\le h(x,y)\le g(x,y)+\varepsilon$ everywhere. Taking first $\inf_y$ and then $\sup_x$ preserves both inequalities, and translating by a constant commutes with both operations on nonempty bounded ranges. This sandwiches the security levels. A constant shift attains the bound, in either direction.
An alternative uses the two attaining saddles from #390.[9]
If $(x_g,y_g)$ and $(x_h,y_h)$ are saddles of $g$ and $h$, respectively, then $\operatorname{val}(g)\le g(x_g,y_h)\le h(x_g,y_h)+\varepsilon\le\operatorname{val}(h)+\varepsilon$; swap the games for the other direction. This can be stated directly in terms of the two attained saddle payoffs if maintainers prefer not to expose a value definition.
It is distinct from #581’s same-function uniqueness and needs neither #557 nor #578.[7][8][11]

**Suggested implementation boundary.** Prototype the lemma with the existing `StrategicGame (Fin 2) A ℝ`, `[∀ i, Fintype (A i)]`, `[∀ i, Nonempty (A i)]`, `finiteExpectedPayoff`, and `FinDist.abs_expect_sub_le_of_forall`. Use the existing `iSup_iInf_finiteExpectedPayoff_eq_iInf_iSup` or `exists_saddlePoint_finiteExpectedPayoff` as appropriate; keep the formulation near finite minimax pending placement review and a second consumer. Check a constant shift and the distinct payoff-table example below. Only then attach the estimate to the statewise operator; leave fixed-point and history-dependent verification as separate milestones. No general history carrier, private-information extension, stationary-distribution theorem or library implementation is proposed in this report.[5][9][22]

## Reproduce the checks

1. For source inspection use a read-only upstream clone. At both revisions in §1, run `git grep -n -e expect_finMixture -e finMixture_pure_left -e abs_expect_sub_le_of_forall -e exists_saddlePoint_finiteExpectedPayoff <revision> -- MathEconLib`, and `git ls-tree -r <revision> -- MathEconLib/GameTheory/Strategic/StochasticContinuation.lean`. For current coordination run `gh issue view 254 -R matheconlib/matheconlib --comments`, `gh pr view 578 -R matheconlib/matheconlib --json state,isDraft,headRefOid,files`, and `gh pr checks 578 -R matheconlib/matheconlib`. Refresh before relying on draft status.
2. Save the following code as `verify_game.py` and run `python -B verify_game.py` (Python 3.8+; stdlib only; leave assertions enabled). It checks the recurrence and eight partial sums with exact tails, a one-shot and a persistent deviation, both directions of the live-state saddle against pure deviations, and the finite minimax value for changed payoff tables.

```python
from fractions import Fraction as F
from itertools import product

beta = F(1, 2)
R = ((F(7, 2), F(-1)), (F(1), F(5, 2)))
K = ((F(1, 2), F(1)), (F(0), F(1, 2)))
indices = tuple(product(range(2), repeat=2))
assert all(0 <= K[i][j] <= 1 for i, j in indices)


def avg(m, p, q):
    x, y = (p, 1 - p), (q, 1 - q)
    return sum(x[i] * y[j] * m[i][j] for i, j in indices)


def continuation(live, closed=F(0)):
    return tuple(tuple(R[i][j] + beta * (
        K[i][j] * live + (1 - K[i][j]) * closed
    ) for j in range(2)) for i in range(2))


def evaluate(p, q):
    reward, stays = avg(R, p, q), avg(K, p, q)
    value = reward / (1 - beta * stays)
    assert avg(continuation(value), p, q) == value
    partial = F(0)
    for n in range(1, 9):
        partial += (beta * stays) ** (n - 1) * reward
        assert partial + (beta * stays) ** n * value == value
    return reward, stays, value


def matrix_value(m):
    # Maximize the lower envelope of the two pure-column payoff lines.
    (a, b), (c, d) = m
    D = a - b - c + d
    ps = {F(0), F(1)}
    if D and 0 <= (p := (d - c) / D) <= 1:
        ps.add(p)
    return max(min(avg(m, p, F(1)), avg(m, p, F(0))) for p in ps)


p, q = F(1, 2), F(1, 2)
reward, stays, value = evaluate(p, q)
assert (reward, stays, value) == (F(3, 2), F(1, 2), F(2))
assert beta * stays * value == F(1, 2)
M = continuation(value)
assert M == ((4, 0), (1, 3))
assert avg(M, p, F(0)) == F(3, 2) < value
assert evaluate(p, F(0))[2] == F(6, 5)

p_star, q_star = F(1, 3), F(1, 2)
assert evaluate(p_star, q_star)[2] == value == matrix_value(M)
assert all(avg(M, i, q_star) == value for i in (F(0), F(1)))
assert all(avg(M, p_star, j) == value for j in (F(0), F(1)))
assert matrix_value(R) == F(13, 8) != value

W = continuation(F(3))
row_error = max(abs(M[i][j] - W[i][j]) for i, j in indices)
assert row_error == beta
assert abs(matrix_value(M) - matrix_value(W)) <= row_error
shifted = continuation(F(3), F(1))
assert matrix_value(shifted) - matrix_value(M) == beta
# Both signs of a uniform bound are attained by constant shifts.
assert matrix_value(continuation(F(1), F(-1))) - value == -beta
print(f"uniform profile: reward={reward}, retention={stays}, V={value}; "
      f"one-shot concession={avg(M, p, F(0))}; persistent concession=6/5")
print(f"saddle: p={p_star}, q={q_star}; value={value}; stage-only value={matrix_value(R)}")
print(f"nonconstant perturbation: val={matrix_value(W)}, bound={row_error}; "
      "constant shifts attain the bound in both directions")
```

Observed output:

```text
uniform profile: reward=3/2, retention=1/2, V=2; one-shot concession=3/2; persistent concession=6/5
saddle: p=1/3, q=1/2; value=2; stage-only value=13/8
nonconstant perturbation: val=71/32, bound=1/2; constant shifts attain the bound in both directions
```

The numeric run checks the instance, not a general theorem or Lean API. The target is ready as report evidence only; substantive acceptance requires the independent lab’s review process.[17]

## Sources

[1] https://main.d1y0ib0adsleqs.amplifyapp.com — EconSolve public task
[2] https://github.com/matheconlib/matheconlib/issues/234 — MathEconLib priority index #234
[3] https://github.com/matheconlib/matheconlib/issues/254 — Stochastic/sequential design issue #254 and thread
[4] https://github.com/matheconlib/matheconlib/issues/491 — Continuation-payoff first slice #491
[5] https://github.com/matheconlib/matheconlib/pull/472 — Merged finite-mixture expectation and expectation error bound #472
[6] https://github.com/matheconlib/matheconlib/pull/473 — Merged finite-mixture composition and pure laws #473
[7] https://github.com/matheconlib/matheconlib/pull/578 — Draft stationary mixed-profile continuation #578
[8] https://github.com/matheconlib/matheconlib/pull/557 — Draft dependent point-mass product law #557
[9] https://github.com/matheconlib/matheconlib/pull/390 — Merged finite minimax #390
[10] https://github.com/matheconlib/matheconlib/pull/435 — Static zero-sum equilibrium/saddle equivalence #435
[11] https://github.com/matheconlib/matheconlib/pull/581 — Draft common saddle value #581
[12] https://github.com/matheconlib/matheconlib/pull/592 — Draft static minimax examples refactor #592
[13] https://github.com/matheconlib/matheconlib/tree/c38cf7b41f22dac9a71272b2671ffc1fe923d284 — Immutable MathEconLib source and checker pin
[14] https://github.com/matheconlib/matheconlib/tree/70f8df4ef8ab9c07010a126df501bd98e11137c7 — MathEconLib main snapshot checked on 2026-12-14
[15] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/web/formal-tasks.json — Dated EconSolve task catalog at immutable lab revision
[16] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/lab-ledger/data/reviews.json — EconSolve public research/review ledger
[17] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/docs/formal-research.md — EconSolve research evidence protocol
[18] https://github.com/matheconlib/matheconlib/issues/193 — Competition roadmap #193
[19] https://github.com/matheconlib/matheconlib/issues/223 — Mechanism-design roadmap #223
[20] https://github.com/matheconlib/matheconlib/actions/runs/48705383090 — Remote #578 pull-request CI on head c626272c
[21] https://github.com/matheconlib/matheconlib/pull/463 — Merged single-agent finite Bellman example #463
[22] https://github.com/matheconlib/matheconlib/blob/c38cf7b41f22dac9a71272b2671ffc1fe923d284/DESIGN.md — Pinned shared-library design principles
[23] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/.github/workflows/research-artifacts.yml — Pinned research checker workflow
[24] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/lean/lake-manifest.json — Separate graded-proof environment manifest
[25] https://github.com/matheconlib/matheconlib/issues/464 — Finite Markov design issue #464
[26] https://github.com/matheconlib/matheconlib/pull/492 — Merged PMF interoperability #492
[27] https://github.com/econman-aristotle/matheconlib-ai-lab/pulls — EconSolve public pull-request list
[28] https://raw.githubusercontent.com/econman-aristotle/matheconlib-ai-lab/main/research-agents/roadmap-stochastic-games.md — Exact EconSolve agent brief
[29] https://github.com/econman-aristotle/matheconlib-ai-lab/blob/915d5e4aa146a7f4f2df6dffa237b2609a5bd2fe/web/formal-coordination.json — Dated EconSolve coordination snapshot
[30] https://github.com/matheconlib/matheconlib/pull/429 — Open compact minimax #429
[31] https://github.com/matheconlib/matheconlib/pull/591 — Draft compact minimax saddle bridge refactor #591
[32] https://doi.org/10.1073/pnas.39.10.1095 — Shapley (1953), Stochastic Games

import MathEconLib.Choice.Matching.Completion
import MathEconLib.Matching.Contracts.CumulativeOffer.Basic

/-! AI-assisted downstream evidence: reachability, not a stable-selection theorem. -/
namespace EconSolveResearch

open MathEconLib.Choice MathEconLib.Matching.CumulativeOffer

variable {B S X : Type*}

private def completed (P : CumulativeOfferProcess B S X) (D : B → ChoiceFunction X) :
    CumulativeOfferProcess B S X := {P with choiceB := D}

private theorem agreement_and_feasibility (P : CumulativeOfferProcess B S X)
    (D : B → ChoiceFunction X)
    (hcomp : ∀ b, (P.choiceB b).IsCompletionOf P.seller (D b))
    (hsub : ∀ b, (D b).Substitutable)
    {h : List (Set X)} (hr : P.Run h) :
    (∀ b, D b {x ∈ CumulativeOfferProcess.offers h | P.buyer x = b} =
      P.choiceB b {x ∈ CumulativeOfferProcess.offers h | P.buyer x = b}) ∧
      Set.InjOn P.seller (P.heldContracts (CumulativeOfferProcess.offers h)) := by
  induction hr with
  | nil =>
    have he (C : ChoiceFunction X) (b : B) : C {x ∈ (∅ : Set X) | P.buyer x = b} = ∅ :=
      Set.Subset.antisymm (fun _ hx => (C.choose_subset _ hx).1) (Set.empty_subset _)
    exact ⟨fun b => (he (D b) b).trans (he (P.choiceB b) b).symm,
      fun _ hx _ _ _ => ((P.heldContracts_subset _ hx) : False).elim⟩
  | @cons h Q _ hb ih =>
    obtain ⟨ha, hi⟩ := ih
    let A := CumulativeOfferProcess.offers h
    have hsubset : (completed P D).heldContracts (A ∪ Q) ⊆ P.heldContracts A ∪ Q := by
      rintro x ⟨b, hx⟩
      change x ∈ D b {y ∈ A ∪ Q | P.buyer y = b} at hx
      have hm := (D b).choose_subset _ hx
      rcases hm.1 with hA | hQ
      · have hmenu : {y ∈ A | P.buyer y = b} ⊆ {y ∈ A ∪ Q | P.buyer y = b} :=
          fun _ hy => ⟨Or.inl hy.1, hy.2⟩
        have hxOld : x ∈ {y ∈ A | P.buyer y = b} := ⟨hA, hm.2⟩
        have hc := (hsub b).mem_of_subset hmenu hx hxOld
        rw [ha b] at hc
        exact Or.inl ⟨b, hc⟩
      · exact Or.inr hQ
    have hfree (x : X) (hx : x ∈ Q) (y : X) (hy : y ∈ P.heldContracts A) :
        P.seller y ≠ P.seller x := ((hb.2.1 x hx).eligible P).1 y hy
    have hu : Set.InjOn P.seller (P.heldContracts A ∪ Q) := by
      rintro x (hx | hx) y (hy | hy) hxy
      · exact hi hx hy hxy
      · exact (hfree y hy x hx hxy).elim
      · exact (hfree x hx y hy hxy.symm).elim
      · exact hb.2.2 hx hy hxy
    have hi' := hu.mono hsubset
    have heq (b : B) : D b {x ∈ A ∪ Q | P.buyer x = b} =
        P.choiceB b {x ∈ A ∪ Q | P.buyer x = b} := by
      apply (hcomp b).eq_of_injOn
      intro x hx y hy hxy
      exact hi' (show x ∈ (completed P D).heldContracts (A ∪ Q) from ⟨b, hx⟩)
        (show y ∈ (completed P D).heldContracts (A ∪ Q) from ⟨b, hy⟩) hxy
    refine ⟨heq, hi'.mono ?_⟩
    rintro x ⟨b, hx⟩
    refine ⟨b, ?_⟩
    change x ∈ D b {y ∈ A ∪ Q | P.buyer y = b}
    rwa [heq b]

/-- On the own-buyer menus visited by a valid, empty-start cumulative offer run,
substitutable completions choose the same contracts as the original rules. The
buyer rules need not agree on other menus. No claim about deferred acceptance,
IRC, or independence of scheduling or tie-breaking is made. -/
theorem result (P : CumulativeOfferProcess B S X) (D : B → ChoiceFunction X)
    (hcomp : ∀ b, (P.choiceB b).IsCompletionOf P.seller (D b))
    (hsub : ∀ b, (D b).Substitutable)
    {h : List (Set X)} (hr : P.Run h) (b : B) :
    D b {x ∈ CumulativeOfferProcess.offers h | P.buyer x = b} =
      P.choiceB b {x ∈ CumulativeOfferProcess.offers h | P.buyer x = b} :=
  (agreement_and_feasibility P D hcomp hsub hr).1 b

end EconSolveResearch

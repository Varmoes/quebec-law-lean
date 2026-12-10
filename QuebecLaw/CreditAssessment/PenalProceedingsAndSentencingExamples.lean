import QuebecLaw.CreditAssessment.PenalProceedingsAndSentencing

namespace QuebecLaw.CreditAssessment.PenalProceedingsAndSentencing

example : establishesOffence .obstructionOrAttempt False True False := trivial
example : baseFine false .failureToComply = ⟨7500, 75000⟩ := rfl
example : ¬ orderPenaltyAllowed false none (some 1) := by
  intro h
  have impossible := (h.2.2 1 rfl).1
  contradiction
example : ¬ regulationDesignationAllowed True true ⟨5000, 100001⟩ :=
  fun h => (by decide : ¬ 100001 ≤ 100000) h.2.2
example : crossOffenceRecidivism True (priorFindingWithinWindow True False True) 5000 2500 :=
  ⟨trivial, Or.inr ⟨trivial, trivial⟩, by decide⟩
example : repeatFine (baseFine true .orderContravention) (repeatClass true) =
    ⟨15000, 300000⟩ := rfl
example : directorOrOfficerFine (baseFine true .failureToComply) = ⟨5000, 50000⟩ := rfl
example : separateContinuingOffences 2 = some 2 := rfl
example : repeatPrisonMaximum (some .eighteenMonths) .firstRepeat =
    some .fiveYearsLessOneDay := rfl
example : participationOffence True False True := ⟨trivial, Or.inr trivial⟩
example : ¬ attributedInPenalProceeding True True := fun h => h.2 trivial
example : ¬ partnershipDirectorPresumed True True False := fun h => h.2.1 trivial
example : reasonsRequired ⟨False, False, True, False, False, False⟩ True :=
  ⟨Or.inr (Or.inr (Or.inl trivial)), trivial⟩
example : benefitFineAllowed True 100 100 := ⟨trivial, Nat.le_refl _⟩
example : inabilityMayBeConsidered True False True := ⟨trivial, Or.inr trivial⟩
example : ¬ prosecutionWithinTime True True := fun h => h.2 trivial
example : authorityMayProsecute True := trivial
example : ¬ remitFineToAuthority True False := And.right

end QuebecLaw.CreditAssessment.PenalProceedingsAndSentencing

import QuebecLaw.HighwaySafety.EnforcementProcedure

namespace QuebecLaw.HighwaySafety.EnforcementProcedure

example : ¬ recordProvesContents True True := fun proof => proof.2 trivial

example : physicalTransmissionCompliant True False False := Or.inl trivial

example : ¬ electronicDeemedReceipt True True True False :=
  fun receipt => receipt.2.2.2

example : ¬ appealDoesNotStay True True True := fun noStay => noStay.2.2 trivial

example : complementaryReportRequestAvailable True True True 90 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ complementaryReportRequestAvailable True True True 91 :=
  fun requested => (by decide : ¬ 91 ≤ 90) requested.2.2.2

example : observationPeriodAllowed True 8 := Or.inr ⟨trivial, by decide⟩

example : ¬ observationPeriodAllowed False 8 := by
  intro allowed
  rcases allowed with ordinary | shortened
  · contradiction
  · exact shortened.1

example : ordinaryDecisionDay 12 = 15 := rfl

example : ¬ mayReviewOrCancel True True True := fun available => available.2.1 trivial

example : mayCorrectDecision True True True := ⟨trivial, trivial, trivial⟩

end QuebecLaw.HighwaySafety.EnforcementProcedure

import QuebecLaw.AccessAndPrivacy.ReviewProcedureAndExecution

namespace QuebecLaw.AccessAndPrivacy.ReviewProcedureAndExecution

example : requestManagementAvailable False True False True := ⟨trivial, Or.inr (Or.inl trivial)⟩

example : ¬ requestManagementAvailable True True True False := fun available => available.1

example : singleMemberPowerAvailable True .s142Point1 :=
  ⟨trivial, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))⟩

example : ¬ decisionCorrectionAvailable True True True True True True := by
  intro available
  rcases available.2.2 with own | motion
  · exact own.2 trivial
  · exact motion.2 trivial

example : decisionCorrectionAvailable True True False True True False :=
  ⟨trivial, trivial, Or.inr ⟨trivial, id⟩⟩

example : deadlineStartAfterCorrection 4 19 true = 19 := rfl

example : ¬ positiveOrderExecutory True True 29 :=
  fun executory => (by decide : ¬ 30 ≤ 29) executory.2.2

example : prohibitoryOrderExecutory True True := ⟨trivial, trivial⟩

example : ¬ postponementProcedureCompliant True False False True True :=
  fun compliant => (compliant trivial).2.2.1 trivial

example : tablingTimely false 45 15 := by
  unfold tablingTimely
  decide

end QuebecLaw.AccessAndPrivacy.ReviewProcedureAndExecution

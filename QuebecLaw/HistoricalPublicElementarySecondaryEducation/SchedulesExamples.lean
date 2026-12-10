import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Schedules

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Schedules

example : originalConsolidationRepeals True True True 621 := by
  simp [originalConsolidationRepeals]

example : ¬ originalConsolidationRepeals True True True 627 := by
  simp [originalConsolidationRepeals]

example : ¬ originalConsolidationRepeals True True True 655 := by
  simp [originalConsolidationRepeals]

example : updatingRepealsSection627 True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ updatingRepealsSection627 True True False :=
  fun proof => proof.2.2

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Schedules

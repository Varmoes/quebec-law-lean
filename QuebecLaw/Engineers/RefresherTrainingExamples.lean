import QuebecLaw.Engineers.RefresherTraining

namespace QuebecLaw.Engineers.RefresherTraining

example : prescribedPeriodForSection45_3 ⟨True⟩ 5 := by
  simp [prescribedPeriodForSection45_3]

example : ¬ section55TriggeredOnReturnToPractice ⟨True⟩ True False := by
  simp [section55TriggeredOnReturnToPractice]

example : section55TriggeredOnReturnToPractice ⟨True⟩ True True := by
  simp [section55TriggeredOnReturnToPractice]

example : predecessorRegulationReplaced ⟨True⟩ "I-9" 12 := by
  simp [predecessorRegulationReplaced]

example : ¬ section55TriggeredOnReturnToPractice ⟨False⟩ True True := by
  simp [section55TriggeredOnReturnToPractice]

end QuebecLaw.Engineers.RefresherTraining

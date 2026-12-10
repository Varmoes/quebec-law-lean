import QuebecLaw.QuebecPensionPlan.AustriaSchedules

namespace QuebecLaw.QuebecPensionPlan.AustriaSchedules

example : detachmentLaw True True True 60 .quebec .quebec :=
  ⟨trivial, trivial, trivial, by decide, by decide, rfl⟩

example : ¬ detachmentLaw True True True 61 .quebec .quebec :=
  fun h => (by decide : ¬ 61 ≤ 60) h.2.2.2.2.1

example : ¬ austrianCreditsResidenceMonth True True True 15 :=
  fun h => h.2.2.1 trivial

example : quebecRecognizesAustrianYear True True True True 3 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : commencementMonth 10 11 = 14 := rfl

example : ¬ reimbursementMustBePaid True True True :=
  fun h => h.2.2 trivial

example : nationalUnderUnderstanding True .quebec False True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : ¬ materialScopeExtensionApplies True True True True := fun h => h.2.2.2 trivial

example : crossBorderGovernmentAssignmentLaw True True True True .austria .austria :=
  ⟨trivial, trivial, trivial, trivial, rfl⟩

example : ¬ thirdStatePeriodsTotalisable True True False True := fun h => h.2.2.1

example : aggravationSupplementEqualsDifference True True 150 100 50 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ personalInformationUsePermitted True True False True True False False False :=
  fun h => h.2.2.1

example : emergencyDeviceRetroactivelyAuthorized True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

example : ¬ additionalExaminationMayBeRefused True True True False := fun h => h.2.2.2

example : personalInformationDeletionRequired True True False False False True :=
  ⟨trivial, Or.inl trivial⟩

example : ¬ personalInformationDeletionRequired True False False False True True := by
  simp [personalInformationDeletionRequired]

end QuebecLaw.QuebecPensionPlan.AustriaSchedules

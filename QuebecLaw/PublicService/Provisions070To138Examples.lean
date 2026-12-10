import QuebecLaw.PublicService.Provisions070To138

namespace QuebecLaw.PublicService.Provisions070To138

example : ¬ probationDismissalAvailable True True True True 15 := by
  simp [probationDismissalAvailable]
example : ¬ probationDismissalAvailable True False True True 14 := by
  simp [probationDismissalAvailable]
example : probationDismissalAvailable True False True True 15 := by
  simp [probationDismissalAvailable]
example : ¬ generalUnionRepresents True True True False False False := by
  simp [generalUnionRepresents]
example : ¬ strikeNotProhibitedBySection69 True True True := by
  simp [strikeNotProhibitedBySection69]
example : strikeNotProhibitedBySection69 False False True := by
  simp [strikeNotProhibitedBySection69]
example : jointCommitteeComposition 4 4 True := by simp [jointCommitteeComposition]
example : ¬ publicServicePositionExemptionAvailable True True True True True := by
  simp [publicServicePositionExemptionAvailable]
example : ¬ reclassificationSalaryProtected 100 99 := by
  simp [reclassificationSalaryProtected]
example : auditSectionsExcludedForAssembly True 103 := by simp [auditSectionsExcludedForAssembly]

end QuebecLaw.PublicService.Provisions070To138

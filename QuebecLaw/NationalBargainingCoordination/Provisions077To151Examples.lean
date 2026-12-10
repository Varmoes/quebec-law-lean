import QuebecLaw.NationalBargainingCoordination.Provisions077To151

namespace QuebecLaw.NationalBargainingCoordination.Provisions077To151

example : existingAssociationsGroupListDeadline True True True 150 := by
  simp [existingAssociationsGroupListDeadline]

example : ¬ existingAssociationsGroupListDeadline True True True 149 := by
  simp [existingAssociationsGroupListDeadline]

example : transitionalBargainingRegime True True 181 .formerActAsOfJune5_2025 := by
  simp [transitionalBargainingRegime]

example : transitionalBargainingRegime True True 180 .nationalBargainingCoordinationAct := by
  simp [transitionalBargainingRegime]

example : ¬ collegeCommitteeExercisesMinisterialPowers True True True 20300401 := by
  simp [collegeCommitteeExercisesMinisterialPowers]

example : transitionalManagementCommitteeDissolved True True 20300401 := by
  simp [transitionalManagementCommitteeDissolved]

example : committeeSuccessorNumber True .formerSection35Kativik 3 := by
  simp [committeeSuccessorNumber]

example : validatedNationalClausePrevails True True True := by
  simp [validatedNationalClausePrevails]

example : ¬ validatedNationalClausePrevails False True True := by
  simp [validatedNationalClausePrevails]

end QuebecLaw.NationalBargainingCoordination.Provisions077To151

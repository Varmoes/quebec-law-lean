import QuebecLaw.UniversityLevelInstitutions.Provisions001To018

namespace QuebecLaw.UniversityLevelInstitutions.Provisions001To018

private def verified : Context := ⟨fun _ => True⟩

example : universityLevelInstitutionRecognized verified .royalMilitaryCollegeSaintJean False := by
  simp [universityLevelInstitutionRecognized, verified]
example : ¬ universityLevelInstitutionRecognized verified .otherCanadianProvinceInstitutionWithGovernmentRecognizedProgram False := by
  simp [universityLevelInstitutionRecognized]
example : recognizedInstructionProvider verified False True False False := by
  simp [recognizedInstructionProvider, verified]
example : ¬ parliamentaryCommitteeReviewRequirementsMet verified True True True False 3 := by
  simp [parliamentaryCommitteeReviewRequirementsMet]
example : ministerialTablingRequirementMet verified True 30 := by
  simp [ministerialTablingRequirementMet, verified]
example : ¬ ministerialTablingRequirementMet verified True 31 := by
  simp [ministerialTablingRequirementMet]
example : violationFineWithinBounds verified True .legalPerson True 2000 := by
  simp [violationFineWithinBounds, violationFineBounds, verified]
example : ¬ violationFineWithinBounds verified True .legalPerson True 2001 := by
  simp [violationFineWithinBounds, violationFineBounds]
example : ¬ higherEducationMinisterResponsible ⟨fun _ => False⟩ := by
  simp [higherEducationMinisterResponsible]

end QuebecLaw.UniversityLevelInstitutions.Provisions001To018

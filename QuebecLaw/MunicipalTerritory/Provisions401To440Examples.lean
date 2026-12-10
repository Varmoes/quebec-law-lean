import QuebecLaw.MunicipalTerritory.Provisions401To440

namespace QuebecLaw.MunicipalTerritory.Provisions401To440

example : ¬ documentInformationIsPublicUnderAccessAct True False := by
  simp [documentInformationIsPublicUnderAccessAct]

example : ¬ regionalTerritoryDescriptionPublicationCompliant True True True False := by
  simp [regionalTerritoryDescriptionPublicationCompliant]

example : ¬ regionalMunicipalityEnumerationPublicationCompliant True True False True := by
  simp [regionalMunicipalityEnumerationPublicationCompliant]

example : governmentOrderAmendmentAllowed True False True False := by
  simp [governmentOrderAmendmentAllowed]

example : ¬ governmentOrderAmendmentAllowed True False False False := by
  simp [governmentOrderAmendmentAllowed]

example : ¬ assessmentRollDurationTermsAllowed True False True := by
  simp [assessmentRollDurationTermsAllowed]

example : section108TermsNotLimitedToTransition True True := by
  simp [section108TermsNotLimitedToTransition]

example : section110TwoAppliesToSpecialAmalgamation True False True := by
  simp [section110TwoAppliesToSpecialAmalgamation]

end QuebecLaw.MunicipalTerritory.Provisions401To440

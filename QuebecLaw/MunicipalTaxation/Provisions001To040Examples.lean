import QuebecLaw.MunicipalTaxation.Provisions001To040

namespace QuebecLaw.MunicipalTaxation.Provisions001To040

example : ¬ immovableForAssessment False True True True True := by
  simp [immovableForAssessment]
example : actAppliesInMunicipality True True True := by simp [actAppliesInMunicipality]
example : ¬ ordinaryRegionalAssessmentJurisdiction True True False False False := by
  simp [ordinaryRegionalAssessmentJurisdiction]
example : ¬ ruralAssessmentDelegationEligible True True False := by
  simp [ruralAssessmentDelegationEligible]
example : ¬ ordinaryAssessmentRollCycleCompliant True 3 4 := by
  simp [ordinaryAssessmentRollCycleCompliant]
example : ¬ assessorVisitCompliant True True True True True True True True 480 := by
  simp [assessorVisitCompliant]
example : ¬ prescribedAssessmentMethodMandatory True True True False := by
  simp [prescribedAssessmentMethodMandatory]
example : ¬ undisputedAssessorDataExclusive True False True := by
  simp [undisputedAssessorDataExclusive]
example : ¬ assessorDisputedValuationWithinBounds 100 101 20 20 := by
  simp [assessorDisputedValuationWithinBounds]
example : ownerDisputedValuationWithinBounds 100 101 20 19 := by
  simp [ownerDisputedValuationWithinBounds]
example : ¬ contractAssessorTerminationAvailable True False True False := by
  simp [contractAssessorTerminationAvailable]

end QuebecLaw.MunicipalTaxation.Provisions001To040

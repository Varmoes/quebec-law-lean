import QuebecLaw.PrivateEducation.RegulationR3

namespace QuebecLaw.PrivateEducation.RegulationR3

private def applicable : Context := ⟨fun _ => True, True⟩

example : distanceEvaluationNotice applicable True True 15 := by
  simp [distanceEvaluationNotice, applicable]

example : ¬ distanceEvaluationNotice applicable True True 16 := by
  simp [distanceEvaluationNotice, applicable]

example : admissionEnrollmentCap applicable 12000 120000 := by
  simp [admissionEnrollmentCap, applicable]

example : ¬ admissionEnrollmentCap applicable 12001 120000 := by
  simp [admissionEnrollmentCap, applicable]

example : ¬ admissionEnrollmentCap applicable 20001 300000 := by
  simp [admissionEnrollmentCap, applicable]

private def multiYearCorporateFiling : AccreditationMaterials where
  applicantContact := True
  legalPerson := True
  boardResolutionCertifiesAndAuthorizes := True
  highestAuthorityDeclarationCertifiesAndAuthorizes := False
  coveredServicesAndProgramTitlesAndNumbers := True
  statutoryReasonsAndOrganizationalImpacts := True
  enrollmentByServiceAndRequiredStatusSplit := True
  multiYearImplementation := True
  forecastImplementationYearsWithData := True
  forecastFirstThreeYearsWithData := False
  budgetByFundAndRevenueAndExpenseCategory := True
  supportingResourcesDocumentsWhenApplicable := True
  allStudentFeesAndCharges := True

example : accreditationSchedule applicable multiYearCorporateFiling := by
  simp [accreditationSchedule, multiYearCorporateFiling, applicable]

example : ¬ accreditationSchedule applicable
    { multiYearCorporateFiling with boardResolutionCertifiesAndAuthorizes := False } := by
  simp [accreditationSchedule, multiYearCorporateFiling, applicable]

example : ¬ accreditationSchedule ⟨fun _ => True, False⟩ multiYearCorporateFiling := by
  simp [accreditationSchedule]

end QuebecLaw.PrivateEducation.RegulationR3

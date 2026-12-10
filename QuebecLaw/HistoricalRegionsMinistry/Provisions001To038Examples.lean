import QuebecLaw.HistoricalRegionsMinistry.Provisions001To038

namespace QuebecLaw.HistoricalRegionsMinistry.Provisions001To038

private def verified : HistoricalContext := ⟨fun _ => True⟩

example : ministerAnnualActivityReportTimely verified True True (.assemblyResumption 30) := by
  simp [ministerAnnualActivityReportTimely, reportTriggerTimely, verified]
example : ¬ ministerAnnualActivityReportTimely verified True True (.assemblyResumption 31) := by
  simp [ministerAnnualActivityReportTimely, reportTriggerTimely]
example : localDevelopmentCentreNamePermitted verified True True False := by
  simp [localDevelopmentCentreNamePermitted, verified]
example : ¬ localCentreBoardSectorRepresentationComplies verified True True 6 10 := by
  simp [localCentreBoardSectorRepresentationComplies]
example : ¬ localCentreTerritorialRuleMet verified True 2 := by simp [localCentreTerritorialRuleMet]
example : montrealMultiCentreExceptionApplies verified True := by
  simp [montrealMultiCentreExceptionApplies, verified]
example : ¬ fundCommitmentsWithinLimits verified True True 50 101 100 := by
  simp [fundCommitmentsWithinLimits]
example : financialAdministrationReferenceApplies verified (.chapter 6) := by
  simp [financialAdministrationReferenceApplies, referenceListed, verified]
example : ¬ financialAdministrationReferenceApplies verified (.chapter 5) := by
  simp [financialAdministrationReferenceApplies, referenceListed]
example : fundAssessmentReportSubmittedTimely verified True True 20030401 := by
  simp [fundAssessmentReportSubmittedTimely, verified]
example : ¬ municipalPolicyAgreementAuthorized ⟨fun _ => False⟩ True True True := by
  simp [municipalPolicyAgreementAuthorized]

end QuebecLaw.HistoricalRegionsMinistry.Provisions001To038

import QuebecLaw.AutomobileInsurance.RegulationAndTransition

namespace QuebecLaw.AutomobileInsurance.RegulationAndTransition

example : ¬ drivingExperienceWithinReportingWindow 11 := by
  unfold drivingExperienceWithinReportingWindow
  decide

example : ¬ agencyMayBeAuthorized True False := by
  unfold agencyMayBeAuthorized
  decide

example : agencyOperatingCostShare 1000 125 1000 = some 125 := by decide
example : agencyOperatingCostShare 1000 0 0 = none := rfl

example : ¬ amfAdministrativePenaltyAuthorized True True 1001 := by
  unfold amfAdministrativePenaltyAuthorized
  decide

example : ¬ annualAnalysisReportConforms 701 2025 2026 True True := by
  unfold annualAnalysisReportConforms
  decide

example : compulsoryOwnerInsuranceFine .ownerOrOperatorUnderHighwaySafetyTitleVIII_1 =
    (750, 7300) := rfl

example : ¬ uninsuredDriverOffence True False True True := by
  unfold uninsuredDriverOffence
  decide

example : judgeMaySuspendPermit True False True True := ⟨trivial, Or.inr trivial, trivial⟩

example : ¬ invalidCertificateUseOffence True True True := by
  unfold invalidCertificateUseOffence
  decide

example : ¬ residualFineApplies True True := by
  unfold residualFineApplies
  decide

end QuebecLaw.AutomobileInsurance.RegulationAndTransition

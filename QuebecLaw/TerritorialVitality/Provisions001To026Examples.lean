import QuebecLaw.TerritorialVitality.Provisions001To026

namespace QuebecLaw.TerritorialVitality.Provisions001To026

example : ¬ actorWithinTerritorialVitalityAdministration True False False True True False False False := by
  simp [actorWithinTerritorialVitalityAdministration]

example : actorWithinTerritorialVitalityAdministration True False False False False False True True := by
  simp [actorWithinTerritorialVitalityAdministration]

example : ordinaryTerritorialStrategyRevisionScheduleCompliant True True 7 2 True := by
  simp [ordinaryTerritorialStrategyRevisionScheduleCompliant]

example : ¬ ordinaryTerritorialStrategyRevisionScheduleCompliant True True 8 3 True := by
  simp [ordinaryTerritorialStrategyRevisionScheduleCompliant]

example : ¬ ordinaryTerritorialStrategyRevisionScheduleCompliant True True 6 1 False := by
  simp [ordinaryTerritorialStrategyRevisionScheduleCompliant]

example : ¬ strategyImplementationReportPublicAndTabledTimely True True True 31 := by
  simp [strategyImplementationReportPublicAndTabledTimely]

example : ¬ priorRegionalConferenceResponsibilitiesContinue True True True := by
  simp [priorRegionalConferenceResponsibilitiesContinue]

example : initialTerritorialStrategyContributionComplianceTimely True True True 20130331 := by
  simp [initialTerritorialStrategyContributionComplianceTimely]

example : ¬ initialTerritorialIndicatorsSubmissionTimely False True 20130103 := by
  simp [initialTerritorialIndicatorsSubmissionTimely]

end QuebecLaw.TerritorialVitality.Provisions001To026

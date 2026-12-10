import QuebecLaw.HistoricalForestAct.Provisions351To420

namespace QuebecLaw.HistoricalForestAct.Provisions351To420

example : ¬ timberAgencyContributionDue False True True := by simp [timberAgencyContributionDue]
example : agencyFinancialAuthorizationRequired True False False True False := by
  simp [agencyFinancialAuthorizationRequired]
example : ¬ agencyFiscalYearExpenditureWithinFunds True 101 100 := by
  simp [agencyFiscalYearExpenditureWithinFunds]
example : privateWoodlotFireMembershipRequired True True True 800 := by
  simp [privateWoodlotFireMembershipRequired]
example : ¬ privateWoodlotFireMembershipRequired True True True 799 := by
  simp [privateWoodlotFireMembershipRequired]
example : ¬ seasonalFirePermitRequired True True True True := by simp [seasonalFirePermitRequired]
example : ¬ stateForestHealthPlanRequestRequired False True True := by simp [stateForestHealthPlanRequestRequired]
example : useSiteEntryWithoutCertificateProhibited True True True False := by
  simp [useSiteEntryWithoutCertificateProhibited]
example : ¬ inspectorProsecutionExcluded True False True := by simp [inspectorProsecutionExcluded]
example : ¬ quebecProcessingRequired True True True := by simp [quebecProcessingRequired]

end QuebecLaw.HistoricalForestAct.Provisions351To420

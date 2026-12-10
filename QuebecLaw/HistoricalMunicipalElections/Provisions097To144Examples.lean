import QuebecLaw.HistoricalMunicipalElections.Provisions097To144

namespace QuebecLaw.HistoricalMunicipalElections.Provisions097To144

private def historical : Applicability := ⟨True⟩

example : partyAuthorizationAutomaticallyNull historical True 2 9 := by
  simp [partyAuthorizationAutomaticallyNull, historical]

example : ¬ partyAuthorizationAutomaticallyNull historical True 3 9 := by
  simp [partyAuthorizationAutomaticallyNull, historical]

example : annualContributionCeiling historical 75000 := by
  simp [annualContributionCeiling, historical]

example : ¬ annualContributionCeiling historical 75001 := by
  simp [annualContributionCeiling, historical]

example : monetaryContributionInstrumentRule historical 10000 False := by
  simp [monetaryContributionInstrumentRule, historical]

example : ¬ monetaryContributionInstrumentRule historical 10001 False := by
  simp [monetaryContributionInstrumentRule, historical]

example : ¬ illegalContributionDisposition historical True false True False := by
  simp [illegalContributionDisposition, historical]

example : auditExpenseReimbursementAmount historical True 125000 100000 := by
  simp [auditExpenseReimbursementAmount, historical]
  decide

example : ¬ lateReturnCouncilDisqualification historical True True 9 := by
  simp [lateReturnCouncilDisqualification, historical]

example : unlawfulCouncilSittingFine historical True 2 100000 := by
  simp [unlawfulCouncilSittingFine, historical]

example : ¬ specifiedFinanceOffenceFine historical 59 10000 false := by
  simp [specifiedFinanceOffenceFine, historical]

example : ¬ annualContributionCeiling ⟨False⟩ 0 := by
  simp [annualContributionCeiling]

end QuebecLaw.HistoricalMunicipalElections.Provisions097To144

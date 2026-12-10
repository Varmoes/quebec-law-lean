import QuebecLaw.HistoricalFarmForestryLoanInsurance.Provisions001To064

namespace QuebecLaw.HistoricalFarmForestryLoanInsurance.Provisions001To064Examples

open QuebecLaw.HistoricalFarmForestryLoanInsurance.Provisions001To064

example : historicalScope True 20110930 :=
  ⟨True.intro, by decide⟩

example : ¬ historicalScope True 20111001 :=
  fun scope => (by decide : ¬ 20111001 < 20111001) scope.2

example : ¬ historicalScope False 20010417 :=
  fun scope => scope.1

example : qualifyingLoanLossWithinGuarantee True 20010417 True True True 19780801 :=
  ⟨⟨True.intro, by decide⟩, True.intro, True.intro, True.intro, by decide⟩

example : ¬ qualifyingLoanLossWithinGuarantee True 20010417 True True True 19780731 :=
  fun guarantee => (by decide : ¬ 19780801 ≤ 19780731) guarantee.2.2.2.2

example : lateFilingMayLoseInterestCoverage True 20010417 True True True :=
  ⟨⟨True.intro, by decide⟩, True.intro, True.intro, True.intro⟩

example : ¬ lateFilingMayLoseInterestCoverage True 20010417 True False True :=
  fun late => late.2.2.1

example : fundAllocationPriorityOrder True 19920401
    [.insuranceObligations, .fundBorrowingInterest, .dueFundBorrowingPrincipal,
      .financeMinisterAdvanceInterest, .financeMinisterAdvancePrincipal] :=
  ⟨⟨True.intro, by decide⟩, by decide, rfl⟩

end QuebecLaw.HistoricalFarmForestryLoanInsurance.Provisions001To064Examples

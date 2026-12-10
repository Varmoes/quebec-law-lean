import QuebecLaw.DepositProtection.PenalAndFundAdministration

namespace QuebecLaw.DepositProtection.PenalAndFundAdministration

example : section46_2Fine .naturalPerson = ⟨5000, 150000⟩ := rfl
example : section46_3ImprisonmentLimitMonths .other = none := rfl
example : scaledFine (section46_2Fine .naturalPerson) (fineMultiplier .subsequent) =
    ⟨15000, 450000⟩ := rfl
example : recidivismLookbackYears true = 5 := rfl

example : ¬ agentOffenceAttribution True True := by simp [agentOffenceAttribution]

example : ¬ penalProceedingTimely True False := by simp [penalProceedingTimely]

example : ¬ obligationPaidFromDepositInsuranceFund .section56_1 := by
  simp [obligationPaidFromDepositInsuranceFund]

example : netIncomeAccountBalance 4 7 = -3 := rfl

example : ¬ historicalRepealScheduleApplies 57 True True := by
  simp [historicalRepealScheduleApplies]

end QuebecLaw.DepositProtection.PenalAndFundAdministration

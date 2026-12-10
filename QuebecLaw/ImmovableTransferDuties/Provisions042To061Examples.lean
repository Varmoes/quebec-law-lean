import QuebecLaw.ImmovableTransferDuties.Provisions042To061

namespace QuebecLaw.ImmovableTransferDuties.Provisions042To061

example : ¬ lowValueTransferDutyExempt 5000 := by
  simp [lowValueTransferDutyExempt]

example : specialDutyAmountDollars 39999 175 = 175 := by decide

example : specialDutyAmountDollars 40000 175 = 200 := by decide

example : ¬ municipalSpecialDutyReimbursementTimely 31 True True True := by
  simp [municipalSpecialDutyReimbursementTimely]

example : municipalSpecialDutyShareMatchesBasis 50 200 100 400 := by
  simp [municipalSpecialDutyShareMatchesBasis]

example : transferDutyOffenceFinancialConsequences 2000 250 1000 := by
  simp [transferDutyOffenceFinancialConsequences]

end QuebecLaw.ImmovableTransferDuties.Provisions042To061

import QuebecLaw.WorkforceSkills.FundInvestmentRegulation

namespace QuebecLaw.WorkforceSkills.FundInvestmentRegulation

example : shortTermInvestmentComplies ⟨True⟩ .regulatedBankDeposit True True := by
  simp [shortTermInvestmentComplies]

example : ¬ shortTermInvestmentComplies ⟨True⟩ .regulatedSavingsAndCreditUnionDeposit True False := by
  simp [shortTermInvestmentComplies]

example : ¬ shortTermInvestmentComplies ⟨True⟩ .other True True := by
  simp [shortTermInvestmentComplies]

example : ¬ shortTermInvestmentComplies ⟨False⟩
    .instrumentIssuedOrGuaranteedByEligibleInstitution True True := by
  simp [shortTermInvestmentComplies]

end QuebecLaw.WorkforceSkills.FundInvestmentRegulation

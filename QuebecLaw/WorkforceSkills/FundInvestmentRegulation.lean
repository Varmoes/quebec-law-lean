namespace QuebecLaw.WorkforceSkills.FundInvestmentRegulation

/-- Verify that the historical French regulation applies, including any transition
from its replacement effective 20 May 2010. -/
structure Context where
  historicalFrenchEditionApplies : Prop

inductive Investment
  | regulatedBankDeposit
  | regulatedSavingsAndCreditUnionDeposit
  | instrumentIssuedOrGuaranteedByEligibleInstitution
  | other
  deriving DecidableEq

/-- Section 1. The historical rule requires a short-term placement for the
portion of the Fund that is not required for payment of expenditures. -/
def shortTermInvestmentComplies (c : Context) (investment : Investment)
    (surplusNotRequiredForExpenses shortTerm : Prop) : Prop :=
  c.historicalFrenchEditionApplies ∧ surplusNotRequiredForExpenses ∧ shortTerm ∧
    investment ≠ .other

end QuebecLaw.WorkforceSkills.FundInvestmentRegulation

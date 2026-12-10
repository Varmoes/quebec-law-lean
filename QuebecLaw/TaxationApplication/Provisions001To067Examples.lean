import QuebecLaw.TaxationApplication.Provisions001To067

namespace QuebecLaw.TaxationApplication.Provisions001To067

private def verified : Applicability := ⟨True, True⟩
private def unknownEdition : Applicability := ⟨False, True⟩

example : deemedRetirementTrustInvestmentDate verified 19710619 19720101 True := by
  simp [deemedRetirementTrustInvestmentDate, Applicability.verified, verified]
example : ¬ deemedRetirementTrustInvestmentDate verified 19710618 19720101 True := by
  simp [deemedRetirementTrustInvestmentDate, Applicability.verified, verified]
example : ¬ deemedRetirementTrustInvestmentDate unknownEdition 19710619 19720101 True := by
  simp [deemedRetirementTrustInvestmentDate, Applicability.verified, unknownEdition]
example : historicDepreciationDifferences verified 1000 1250 0 250 := by
  simp [historicDepreciationDifferences, Applicability.verified, verified]
example : annualHistoricDeductionCap verified 100000 0 100000 1 50000 True := by
  simp [annualHistoricDeductionCap, Applicability.verified, verified]
example : ¬ annualHistoricDeductionCap verified 100000 0 100000 1 50001 True := by
  simp [annualHistoricDeductionCap, Applicability.verified, verified]
example : lateJoiningPartnerLimit verified 20000 2000 True True := by
  simp [lateJoiningPartnerLimit, Applicability.verified, verified]
example : valuationDay verified 19711222 True := by
  simp [valuationDay, Applicability.verified, verified]
example : ¬ valuationDay verified 19711222 False := by
  simp [valuationDay, Applicability.verified, verified]
example : historicObligationAmortizedCost verified 950 1000 1000 True := by
  simp [historicObligationAmortizedCost, Applicability.verified, verified]

end QuebecLaw.TaxationApplication.Provisions001To067

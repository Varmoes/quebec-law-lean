import QuebecLaw.FinancialAdministration.Provisions157To206

namespace QuebecLaw.FinancialAdministration.Provisions157To206

example : referenceToFormerActReadAsCurrentAct True false := by
  simp [referenceToFormerActReadAsCurrentAct]

example : ¬ referenceToFormerActReadAsCurrentAct True true := by
  simp [referenceToFormerActReadAsCurrentAct]

example : formerFinancialOrderRemainsInForce False True false := by
  simp [formerFinancialOrderRemainsInForce]

example : ¬ formerFinancialOrderRemainsInForce True False true := by
  simp [formerFinancialOrderRemainsInForce]

example : ¬ financingFundContinues False True := by
  simp [financingFundContinues]

end QuebecLaw.FinancialAdministration.Provisions157To206

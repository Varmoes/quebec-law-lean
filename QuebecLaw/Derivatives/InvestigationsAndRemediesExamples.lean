import QuebecLaw.Derivatives.InvestigationsAndRemedies

namespace QuebecLaw.Derivatives.InvestigationsAndRemedies

example : ¬ mayExtendFreezeOrder 14 False False := by simp [mayExtendFreezeOrder]
example : ¬ mayExtendFreezeOrder 15 True True := by simp [mayExtendFreezeOrder]

example : ¬ depositedAssetsPassSpecificNamingRequirement True False := by
  simp [depositedAssetsPassSpecificNamingRequirement]

example : mustOrderDistributionProposal True True False := by simp [mustOrderDistributionProposal]

example : administrationRegime false = .simpleAdministrationOfPropertyOfOthers := by decide

example : ¬ stopOrderEffective False False False True := by simp [stopOrderEffective]

example : ¬ administrativePenaltyWithinCap 2000001 := by simp [administrativePenaltyWithinCap]

example : recognizedEntityAdministrationContribution 300 200 = 300 := by decide
example : recognizedEntityAdministrationContribution 300 400 = 400 := by decide

example : ¬ useOfInvestmentProgramInformationProhibited True True False := by
  simp [useOfInvestmentProgramInformationProhibited]

end QuebecLaw.Derivatives.InvestigationsAndRemedies

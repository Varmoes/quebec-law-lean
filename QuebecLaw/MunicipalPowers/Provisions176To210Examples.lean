import QuebecLaw.MunicipalPowers.Provisions176To210

namespace QuebecLaw.MunicipalPowers.Provisions176To210

example : ¬ ArchivedRuleApplies False (TechnicalAssistance122 True True) := by
  simp [ArchivedRuleApplies]

example : ArchivedRuleApplies True (InvestmentFund125 True False True True 500000) := by
  simp [ArchivedRuleApplies, InvestmentFund125]

example : ¬ InvestmentFund125 True True False True 500001 := by
  simp [InvestmentFund125]

example : ¬ AgreementAidLimit126_3 15000001 none := by unfold AgreementAidLimit126_3; decide
example : AgreementAidLimit126_3 16000000 (some 16500000) := by unfold AgreementAidLimit126_3; decide

example : ¬ DelegationTerms126_4 True True True False True := by
  simp [DelegationTerms126_4]

example : ¬ DeemedRegionalCountyMunicipality126_5 True False True False := by
  simp [DeemedRegionalCountyMunicipality126_5]

example : ¬ CategoryIIIProjectCollaboration126_5 True False := by
  simp [CategoryIIIProjectCollaboration126_5]

end QuebecLaw.MunicipalPowers.Provisions176To210

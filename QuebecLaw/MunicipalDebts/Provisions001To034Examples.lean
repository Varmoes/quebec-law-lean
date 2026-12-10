import QuebecLaw.MunicipalDebts.Provisions001To034

namespace QuebecLaw.MunicipalDebts.Provisions001To034

example : ¬ originalLoanTermGate 41 50 := by simp [originalLoanTermGate]
example : ¬ originalLoanTermGate 30 29 := by simp [originalLoanTermGate]
example : subsequentIssueExtensionGate True True True 12 := by simp [subsequentIssueExtensionGate]
example : ¬ subsequentIssueExtensionGate True True True 13 := by
  simp [subsequentIssueExtensionGate]
example : ¬ earlyRefinancingGate True True 6 100 30 71 := by simp [earlyRefinancingGate]
example : ¬ facsimileIncontestabilityCondition True False := by
  simp [facsimileIncontestabilityCondition]
example : noteMayBearCertificate 50000 True := by simp [noteMayBearCertificate]
example : financeAuthorizationTrigger False True := by simp [financeAuthorizationTrigger]
example : earlyRedemptionNoticeGate True True True True True 60 := by
  simp [earlyRedemptionNoticeGate]
example : ¬ earlyRedemptionNoticeGate True True True True True 61 := by
  simp [earlyRedemptionNoticeGate]
example : municipalGuaranteeVoid True True True := by simp [municipalGuaranteeVoid]

end QuebecLaw.MunicipalDebts.Provisions001To034

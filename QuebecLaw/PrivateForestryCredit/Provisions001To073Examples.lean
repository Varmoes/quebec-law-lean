import QuebecLaw.PrivateForestryCredit.Provisions001To073

namespace QuebecLaw.PrivateForestryCredit.Provisions001To073

example : ¬ certificatePrerequisiteSatisfied False True True := by simp [certificatePrerequisiteSatisfied]
example : applicationReceiptWithinOriginationCutoff True 19960620 := by
  simp [applicationReceiptWithinOriginationCutoff]
example : ¬ applicationReceiptWithinOriginationCutoff True 19960621 := by
  simp [applicationReceiptWithinOriginationCutoff]
example : ordinaryMovableSecurityLoanCap True 180000 200000 := by simp [ordinaryMovableSecurityLoanCap]
example : ¬ ordinaryMovableSecurityLoanCap True 180001 200000 := by simp [ordinaryMovableSecurityLoanCap]
example : ¬ repaymentTermWithinCeiling True true 16 := by simp [repaymentTermWithinCeiling]
example : periodicDemandAvailable True True True True 90 := by simp [periodicDemandAvailable]
example : ¬ securedAssetDispositionApprovals True True False True True := by
  simp [securedAssetDispositionApprovals]
example : civilCodeProvisionDisapplied True True 3014 := by simp [civilCodeProvisionDisapplied]
example : ¬ civilCodeProvisionDisapplied True True 3015 := by simp [civilCodeProvisionDisapplied]
example : ¬ workingFundCap True 1000001 := by simp [workingFundCap]

end QuebecLaw.PrivateForestryCredit.Provisions001To073

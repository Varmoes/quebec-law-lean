import QuebecLaw.PublicContracting.Provisions001To082

namespace QuebecLaw.PublicContracting.Provisions001To082

example : generalPublicTenderThresholdGate True 10000 10000 := by
  simp [generalPublicTenderThresholdGate]

example : ¬ generalPublicTenderThresholdGate True 9999 10000 := by
  simp [generalPublicTenderThresholdGate]

example : directAwardNoticeLeadTime 15 := by simp [directAwardNoticeLeadTime]
example : ¬ decisionOnInterestLeadTime 6 := by simp [decisionOnInterestLeadTime]

example : ¬ ordinaryContractAmendmentGate True True := by
  simp [ordinaryContractAmendmentGate]

example : ¬ enterpriseStatutoryIneligibilityGate True true := by
  simp [enterpriseStatutoryIneligibilityGate]

example : ¬ contractPerformanceDefaultDeemed True True true false false := by
  simp [contractPerformanceDefaultDeemed]

example : ¬ contractPerformanceDefaultDeemed True True false false true := by
  simp [contractPerformanceDefaultDeemed]

example : contractPerformanceDefaultDeemed True True false false false := by
  simp [contractPerformanceDefaultDeemed]

example : externalEnterpriseAuthorizationException True True := by
  simp [externalEnterpriseAuthorizationException]

example : ¬ quebecTaxCertificateIssueWindow 31 := by
  simp [quebecTaxCertificateIssueWindow]

end QuebecLaw.PublicContracting.Provisions001To082

import QuebecLaw.Securities.ReportingIssuerDisclosure

namespace QuebecLaw.Securities.ReportingIssuerDisclosure

example : ¬ specialDisclosureDistributionPermitted True True False := by
  simp [specialDisclosureDistributionPermitted]

example : reportingIssuerDistributionEstablished False False False False False True False False
    False := by
  simp [reportingIssuerDistributionEstablished]

example : mayApplyToRevokeFollowingUnrealizedDistribution False False True True := by
  simp [mayApplyToRevokeFollowingUnrealizedDistribution]

example : auditFirmReviewApplicationAvailable True True True 30 := by
  simp [auditFirmReviewApplicationAvailable]

example : ¬ auditFirmReviewApplicationAvailable True True True 31 := by
  simp [auditFirmReviewApplicationAvailable]

example : ¬ otherIssuerDisclosureComplies True True False := by
  simp [otherIssuerDisclosureComplies]

end QuebecLaw.Securities.ReportingIssuerDisclosure

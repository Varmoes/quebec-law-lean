import QuebecLaw.FireSafety.Provisions068To134

namespace QuebecLaw.FireSafety.Provisions068To134

example : ¬ boardMeetingQuorumSatisfied True 8 False False := by
  simp [boardMeetingQuorumSatisfied]

example : boardMeetingQuorumSatisfied True 7 True True := by
  simp [boardMeetingQuorumSatisfied]

example : ¬ schoolReportingTimely True 4 31 True True := by
  simp [schoolReportingTimely]

example : ¬ investigativePremisesEntryGate True True True False False := by
  simp [investigativePremisesEntryGate]

example : ¬ ministerRequestedInquiryRequired True True False := by
  simp [ministerRequestedInquiryRequired]

example : pendingCriminalCaseBarsFireInquiry True True False := by
  simp [pendingCriminalCaseBarsFireInquiry]

example : ¬ youthProtectionCustodyRequired True True 18 := by
  simp [youthProtectionCustodyRequired]

example : ¬ appendedFireReportDocumentPublic True True True False := by
  simp [appendedFireReportDocumentPublic]

example : ¬ unredactedReportAccessAvailable True True True False := by
  simp [unredactedReportAccessAvailable]

example : ¬ minorIdentityDisclosureProhibited False True True 17 := by
  simp [minorIdentityDisclosureProhibited]

end QuebecLaw.FireSafety.Provisions068To134

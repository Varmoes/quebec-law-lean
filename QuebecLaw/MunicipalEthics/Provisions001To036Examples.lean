import QuebecLaw.MunicipalEthics.Provisions001To036

namespace QuebecLaw.MunicipalEthics.Provisions001To036

example : ¬ codeRequired false false true false false true True := by
  simp [codeRequired]

example : codeRequired false false true false false false True := by
  simp [codeRequired]

example : councilCodeApplies True False False True False False := by
  simp [councilCodeApplies]

example : ¬ councilCodeApplies True False False True True False := by
  simp [councilCodeApplies]

example : nonProhibitedBenefitDisclosureDue false false 20001 20000 := by
  unfold nonProhibitedBenefitDisclosureDue
  decide

example : ¬ nonProhibitedBenefitDisclosureDue false false 20000 20000 := by
  unfold nonProhibitedBenefitDisclosureDue
  decide

example : ¬ nonProhibitedBenefitDisclosureDue true false 20001 20000 := by
  unfold nonProhibitedBenefitDisclosureDue
  decide

example : ¬ politicalFinancingAnnouncementProhibited True True true := by
  simp [politicalFinancingAnnouncementProhibited]

example : noticeLeadTimeSatisfied 7 := by
  unfold noticeLeadTimeSatisfied
  decide
example : ¬ noticeLeadTimeSatisfied 6 := by
  unfold noticeLeadTimeSatisfied
  decide
example : certifiedCopySubmissionTimely 30 := by
  unfold certifiedCopySubmissionTimely
  decide
example : councilTrainingDeadlineMonths true = 6 := rfl
example : councilTrainingDeadlineMonths false = 9 := rfl
example : officePersonnelNonparticipationNoticeDay 30 := by
  unfold officePersonnelNonparticipationNoticeDay
  decide
example : ¬ officePersonnelCodeImportsSection15Paragraph 5 := by
  unfold officePersonnelCodeImportsSection15Paragraph
  decide
example : officePersonnelExcludedSanction 1 4 := by
  unfold officePersonnelExcludedSanction
  decide
example : ¬ officePersonnelExcludedSanction 2 4 := by
  unfold officePersonnelExcludedSanction
  decide

example : ¬ reportMayOverrideConfidentiality True false true := by
  simp [reportMayOverrideConfidentiality]

example : commissionInquiryGate True True false := by
  simp [commissionInquiryGate]

example : ¬ commissionInquiryGate True True true := by
  simp [commissionInquiryGate]

example : requestedHearingSequence 1 2 3 := by
  unfold requestedHearingSequence
  decide

end QuebecLaw.MunicipalEthics.Provisions001To036

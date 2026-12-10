import QuebecLaw.PublicTransitAuthorities.Provisions172To228

namespace QuebecLaw.PublicTransitAuthorities.Provisions172To228

example : charitableGiftGate True 1000000 := by simp [charitableGiftGate]
example : ¬ charitableGiftGate True 1000001 := by simp [charitableGiftGate]

example : ¬ alienationMustAppearInNotice True 1000000 := by
  simp [alienationMustAppearInNotice]

example : coownershipBoardAppointmentRequired True 25 75 := by
  simp [coownershipBoardAppointmentRequired]

example : ¬ coownershipBoardAppointmentRequired True 24 75 := by
  simp [coownershipBoardAppointmentRequired]

example : subsidyLoanExemptFromMinisterialApproval True True True 1100 1000 := by
  simp [subsidyLoanExemptFromMinisterialApproval]

example : ¬ subsidyLoanExemptFromMinisterialApproval True True False 1100 1000 := by
  simp [subsidyLoanExemptFromMinisterialApproval]

example : ¬ subwayLoanRequiresMetropolitanApproval True 5 := by
  simp [subwayLoanRequiresMetropolitanApproval]

example : subwayLoanRequiresMetropolitanApproval True 6 := by
  simp [subwayLoanRequiresMetropolitanApproval]

example : subwayWorksConsultationNoticeTimingGate True 7 := by
  simp [subwayWorksConsultationNoticeTimingGate]

end QuebecLaw.PublicTransitAuthorities.Provisions172To228

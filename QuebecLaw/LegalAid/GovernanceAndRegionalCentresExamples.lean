import QuebecLaw.LegalAid.GovernanceAndRegionalCentres

namespace QuebecLaw.LegalAid.GovernanceAndRegionalCentres

example : ¬ commissionQuorumMet False 7 := by simp [commissionQuorumMet]

example : telephoneAdviceDutyApplies True True True := by simp [telephoneAdviceDutyApplies]

example : ¬ temporaryManagementHearingComplies True True 31 := by
  simp [temporaryManagementHearingComplies]

example : ¬ regionalBoardCompositionComplies True True True 12 3 5 := by
  simp [regionalBoardCompositionComplies]

end QuebecLaw.LegalAid.GovernanceAndRegionalCentres

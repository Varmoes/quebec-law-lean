import QuebecLaw.ProfessionalCode.OrderRegulationGovernanceAndDisclosure

namespace QuebecLaw.ProfessionalCode.OrderRegulationGovernanceAndDisclosure

example : officeProgressReportDue True True 150 := by
  unfold officeProgressReportDue
  decide

example : ¬ officeProgressReportDue True False 150 := by
  unfold officeProgressReportDue
  decide

example : ¬ committeeSizeValid 3 6 := by
  unfold committeeSizeValid
  decide

example : committeeSizeValid 3 7 := by
  unfold committeeSizeValid
  decide

example : ¬ specialMeetingMemberRequest True 9 8 100 := by
  unfold specialMeetingMemberRequest
  decide

example : specialMeetingMemberRequest True 10 8 100 := by
  unfold specialMeetingMemberRequest
  decide

example : refusalRequired False False False False True := by
  unfold refusalRequired
  decide

example : ¬ memberInformationRequestEligible True True False True True := by
  unfold memberInformationRequestEligible
  decide

end QuebecLaw.ProfessionalCode.OrderRegulationGovernanceAndDisclosure

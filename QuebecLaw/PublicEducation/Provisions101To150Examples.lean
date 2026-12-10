import QuebecLaw.PublicEducation.Provisions101To150

namespace QuebecLaw.PublicEducation.Provisions101To150

example : ¬ schoolGoverningBoardMeetingRulesCompliant True 5 6 True := by
  simp [schoolGoverningBoardMeetingRulesCompliant]

example : ¬ schoolBoardRemoteMeetingParticipationPermitted True True False False := by
  simp [schoolBoardRemoteMeetingParticipationPermitted]

example : schoolBoardMinutesReadingMayBeOmitted True True 6 := by
  simp [schoolBoardMinutesReadingMayBeOmitted]

example : ¬ schoolBoardMemberConflictDutiesSatisfied True True True True False := by
  simp [schoolBoardMemberConflictDutiesSatisfied]

example : ¬ schoolBoardMemberDefenceCostRepaymentAvailable True True False True False := by
  simp [schoolBoardMemberDefenceCostRepaymentAvailable]

example : ¬ schoolEducationalProjectPublicationTimely True True True 31 := by
  simp [schoolEducationalProjectPublicationTimely]

example : schoolBoardAdviceToPrincipalAvailable True 9 6 True False := by
  simp [schoolBoardAdviceToPrincipalAvailable]

example : ¬ schoolBoardAdviceToPrincipalAvailable True 9 5 True False := by
  simp [schoolBoardAdviceToPrincipalAvailable]

example : ¬ schoolStudentConsultationDutySatisfied True True True 0 := by
  simp [schoolStudentConsultationDutySatisfied]

example : ¬ longSchoolPremisesUseAgreementAuthorized True True True False := by
  simp [longSchoolPremisesUseAgreementAuthorized]

end QuebecLaw.PublicEducation.Provisions101To150

import QuebecLaw.InternationalRelations.Provisions044To086

namespace QuebecLaw.InternationalRelations.Provisions044To086

example : ¬ foreignRepresentationPropertySecurityAvailable True True True True False := by
  simp [foreignRepresentationPropertySecurityAvailable]

example : foreignAssignmentOrRecruitmentAuthorized True true False True True True := by
  simp [foreignAssignmentOrRecruitmentAuthorized]

example : ¬ foreignAssignmentOrRecruitmentAuthorized True false False True True True := by
  simp [foreignAssignmentOrRecruitmentAuthorized]

example : ¬ foreignAssignmentOrRecruitmentAuthorized True true True False True False := by
  simp [foreignAssignmentOrRecruitmentAuthorized]

example : internationalConferencePositionProhibitedWithoutMandate True True True False := by
  simp [internationalConferencePositionProhibitedWithoutMandate]

example : ¬ internationalConferencePositionProhibitedWithoutMandate True True True True := by
  simp [internationalConferencePositionProhibitedWithoutMandate]

example : ¬ foreignMissionPositionProhibitedWithoutMandate False True True False := by
  simp [foreignMissionPositionProhibitedWithoutMandate]

end QuebecLaw.InternationalRelations.Provisions044To086

import QuebecLaw.Cooperatives.MembershipAndGeneralMeetings

open QuebecLaw.Cooperatives.MembershipAndGeneralMeetings

example : ¬ membershipExpulsionGrounds True True False := by
  simp [membershipExpulsionGrounds]

example : memberDisciplineVoteSufficient 4 6 := by
  simp [memberDisciplineVoteSufficient]

example : directorlessYearAgreementComplies 20 18 True := by
  simp [directorlessYearAgreementComplies]

example : ¬ directorlessYearAgreementComplies 25 25 True := by
  simp [directorlessYearAgreementComplies]

example : ¬ remoteVoteMethodComplies True True True True False := by
  simp [remoteVoteMethodComplies]

example : specialMeetingRequisitionThresholdMet 1999 500 := by
  simp [specialMeetingRequisitionThresholdMet]

example : ¬ specialMeetingRequisitionThresholdMet 2000 499 := by
  simp [specialMeetingRequisitionThresholdMet]

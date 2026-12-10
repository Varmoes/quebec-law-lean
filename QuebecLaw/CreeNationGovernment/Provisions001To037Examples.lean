import QuebecLaw.CreeNationGovernment.Provisions001To037

namespace QuebecLaw.CreeNationGovernment.Provisions001To037

example : governmentDesignation .cree = "Eeyou Tapayatachesoo" := rfl

example : affirmationEffectiveDate 12 19 True := by
  simp [affirmationEffectiveDate]

example : ¬ affirmationEffectiveDate 12 19 False := by
  simp [affirmationEffectiveDate]

example : ¬ agreementPerformancePowersApply True True False True False False := by
  simp [agreementPerformancePowersApply]

example : ¬ memberMayVote True True False True := by simp [memberMayVote]
example : requestedSpecialMeetingRequired 45 True True := by simp [requestedSpecialMeetingRequired]

example : ¬ annualMeetingNoticeCompliant True True True 15 14 := by
  simp [annualMeetingNoticeCompliant]

example : generalMeetingQuorum 45 5 9 := by simp [generalMeetingQuorum]
example : ¬ generalMeetingQuorum 45 4 9 := by simp [generalMeetingQuorum]
example : ¬ decisionWinsMajority 3 6 := by simp [decisionWinsMajority]
example : secretBallotRequired 5 := by simp [secretBallotRequired]

example : leadershipTermYears .villageRepresentative = 3 := rfl

example : ¬ runoffCompliant True True True 31 := by simp [runoffCompliant]

example : ¬ vacancyElectionCompliant True True False 60 := by
  simp [vacancyElectionCompliant]

end QuebecLaw.CreeNationGovernment.Provisions001To037

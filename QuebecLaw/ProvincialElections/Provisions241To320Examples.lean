import QuebecLaw.ProvincialElections.Provisions241To320

namespace QuebecLaw.ProvincialElections.Provisions241To320

example : leadershipCampaignContributionCap True True 50000 := by
  simp [leadershipCampaignContributionCap]

example : ¬ leadershipCampaignContributionCap True True 50001 := by
  simp [leadershipCampaignContributionCap]

example : thirdPersonNoticeThreshold True True True False 100000 := by
  simp [thirdPersonNoticeThreshold]

example : ¬ thirdPersonNoticeThreshold True True True False 100001 := by
  simp [thirdPersonNoticeThreshold]

example : partyPreElectionStart True true true 1 182 10 10 := by
  simp [partyPreElectionStart]

example : ordinaryElectionPollingDay True False false true 35 42 43 := by
  simp [ordinaryElectionPollingDay]

example : prepareElectionLists True True True True False False := by
  simp [prepareElectionLists]

example : ¬ prepareElectionLists True True True True True False := by
  simp [prepareElectionLists]

example : ¬ leadershipCampaignContributionCap False True 1 := by
  simp [leadershipCampaignContributionCap]

end QuebecLaw.ProvincialElections.Provisions241To320

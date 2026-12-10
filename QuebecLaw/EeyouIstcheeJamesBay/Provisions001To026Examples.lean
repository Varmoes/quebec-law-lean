import QuebecLaw.EeyouIstcheeJamesBay.Provisions001To026

namespace QuebecLaw.EeyouIstcheeJamesBay.Provisions001To026

example : ¬ regionalTerritoryContains True True := by simp [regionalTerritoryContains]

example : doubleMajorityMet 15 15 3 3 := by
  simp [doubleMajorityMet, groupApprovalMet]

example : ¬ doubleMajorityMet 14 22 3 3 := by
  simp [doubleMajorityMet, groupApprovalMet]

example : ¬ doubleMajorityMet 22 22 2 3 := by
  simp [doubleMajorityMet, groupApprovalMet]

example : ¬ councilQuorum 10 5 := by simp [councilQuorum]
example : specialMeetingCallThreshold 5 5 := by simp [specialMeetingCallThreshold]
example : ¬ specialMeetingNoticeCompliant True 47 := by simp [specialMeetingNoticeCompliant]

example : ¬ remoteParticipationAllowed True True True False := by
  simp [remoteParticipationAllowed]

example : ¬ inPersonMeetingRemoteException False True False False False := by
  simp [inPersonMeetingRemoteException]

example : ¬ remoteMeetingRecordCompliant True True True False := by
  simp [remoteMeetingRecordCompliant]

example : affirmationEffectiveDateCompliant 10 13 (some 13) := by
  simp [affirmationEffectiveDateCompliant]

example : ¬ affirmationEffectiveDateCompliant 10 12 (some 13) := by
  simp [affirmationEffectiveDateCompliant]

example : ¬ categoryIOrEnclaveAffirmationAllowed True True True False := by
  simp [categoryIOrEnclaveAffirmationAllowed]

end QuebecLaw.EeyouIstcheeJamesBay.Provisions001To026

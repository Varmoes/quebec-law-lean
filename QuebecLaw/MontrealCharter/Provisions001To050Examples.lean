import QuebecLaw.MontrealCharter.Provisions001To050

namespace QuebecLaw.MontrealCharter.Provisions001To050

example : citySucceedsToPredecessor "Ville de Verdun" 20011231 := by
  unfold citySucceedsToPredecessor
  decide

example : ¬ exclusiveBoardAgreementEnded True True True 20011231 := by
  simp [exclusiveBoardAgreementEnded]

example : boroughBoundaryRequestGate True True True True True 8 := by
  simp [boroughBoundaryRequestGate]

example : ¬ boroughBoundaryRequestGate True True True True True 7 := by
  simp [boroughBoundaryRequestGate]

example : minimumRegularBoroughMeetings 10 := by simp [minimumRegularBoroughMeetings]

example : executiveCommitteeQuorum 4 7 := by simp [executiveCommitteeQuorum]

example : ¬ executiveOpenContractAwardGate True True True 100000 100000 := by
  simp [executiveOpenContractAwardGate]

example : executiveOpenContractAwardGate True True False 100000 100000 := by
  simp [executiveOpenContractAwardGate]

example : withinExecutiveAssistanceOrPropertyLimit 150000 := by
  simp [withinExecutiveAssistanceOrPropertyLimit]

example : ¬ withinExecutiveAssistanceOrPropertyLimit 150001 := by
  simp [withinExecutiveAssistanceOrPropertyLimit]

end QuebecLaw.MontrealCharter.Provisions001To050

import QuebecLaw.GatineauCharter.Provisions121To177

namespace QuebecLaw.GatineauCharter.Provisions121To177

example : ¬ transitionCommitteeMembershipComplies 8 True True := by
  simp [transitionCommitteeMembershipComplies]

example : ¬ formerTransitionMemberEmploymentBarred 2 True True := by
  simp [formerTransitionMemberEmploymentBarred]

example : ¬ transitionInstrumentSignatureComplies True True True False := by
  simp [transitionInstrumentSignatureComplies]

example : ¬ transitionCommitteeDecisionProcedureComplies 6 3 True := by
  simp [transitionCommitteeDecisionProcedureComplies]

example : gatineauFirstElectionPollingDate = 20011104 := by decide

example : ¬ firstGatineauBudgetTransmissionTimely 31 True True := by
  simp [firstGatineauBudgetTransmissionTimely]

end QuebecLaw.GatineauCharter.Provisions121To177

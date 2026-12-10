import QuebecLaw.MobiliteInfraQuebec.Provisions001To035

namespace QuebecLaw.MobiliteInfraQuebec.Provisions001To035

example : ¬ exclusivePlanningOrDelivery True True := by simp [exclusivePlanningOrDelivery]
example : ¬ necessaryImmovableAcquisitionGate True True True True True True := by
  simp [necessaryImmovableAcquisitionGate]
example : ¬ controlledLegalPersonGate 5000 False := by simp [controlledLegalPersonGate]
example : controlledLegalPersonGate 5000 True := by simp [controlledLegalPersonGate]
example : boardCandidateDisqualified True True False False := by simp [boardCandidateDisqualified]
example : ¬ meetingQuorum 9 5 False := by simp [meetingQuorum]
example : meetingQuorum 9 5 True := by simp [meetingQuorum]
example : ¬ actingChiefExecutiveGate True True True 25 := by simp [actingChiefExecutiveGate]
example : ¬ roadInterventionNoticeGate True True True True False := by
  simp [roadInterventionNoticeGate]
example : followupDocumentsTimely 30 := by simp [followupDocumentsTimely]
example : ¬ followupDocumentsTimely 31 := by simp [followupDocumentsTimely]

end QuebecLaw.MobiliteInfraQuebec.Provisions001To035

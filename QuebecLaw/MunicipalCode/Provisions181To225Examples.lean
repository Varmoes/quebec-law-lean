import QuebecLaw.MunicipalCode.Provisions181To225

namespace QuebecLaw.MunicipalCode.Provisions181To225

example : DelegateBoardQuorumSatisfied 4 := by
  simp [DelegateBoardQuorumSatisfied]

example : ¬ DelegateBoardQuorumSatisfied 3 := by
  simp [DelegateBoardQuorumSatisfied]

example : ¬ MunicipalSpecialSittingOffNoticeMatterAllowed False True := by
  simp [MunicipalSpecialSittingOffNoticeMatterAllowed]

example : MunicipalNoQuorumAdjournmentAvailable True 2 60 := by
  simp [MunicipalNoQuorumAdjournmentAvailable]

example : ¬ MunicipalRemoteParticipationSpecialSittingAvailable True True True False := by
  simp [MunicipalRemoteParticipationSpecialSittingAvailable]

end QuebecLaw.MunicipalCode.Provisions181To225

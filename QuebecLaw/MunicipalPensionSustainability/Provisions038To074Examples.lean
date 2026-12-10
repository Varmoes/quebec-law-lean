import QuebecLaw.MunicipalPensionSustainability.Provisions038To074

namespace QuebecLaw.MunicipalPensionSustainability.Provisions038To074

example : arbitratorDecisionDeadline True True 6 := by
  unfold arbitratorDecisionDeadline
  decide

example : ¬ arbitratorDecisionDeadline True True 7 := by
  unfold arbitratorDecisionDeadline
  decide

example : ¬ arbitratorDecisionDeadline False True 6 := by
  unfold arbitratorDecisionDeadline
  decide

example : singleAssociationSigningBallot True True 100 51 := by
  unfold singleAssociationSigningBallot
  decide

example : ¬ singleAssociationSigningBallot True True 100 50 := by
  unfold singleAssociationSigningBallot
  decide

example : ¬ unrepresentedMemberObjectionGate True False 10 3 := by
  unfold unrepresentedMemberObjectionGate
  decide

example : unrepresentedMemberObjectionGate True True 10 3 := by
  unfold unrepresentedMemberObjectionGate
  decide

example : actuarialReportLateFee True True 50 6 50 := by
  unfold actuarialReportLateFee
  decide

example : actuarialReportLateFee True True 50 2 20 := by
  unfold actuarialReportLateFee
  decide

end QuebecLaw.MunicipalPensionSustainability.Provisions038To074

import QuebecLaw.ElectionAct1984.Provisions191To285

namespace QuebecLaw.ElectionAct1984.Provisions191To285

private def historical : Applicability := ⟨True⟩

example : candidateWithdrawalDeclaration historical True True 2 := by
  simp [candidateWithdrawalDeclaration, historical]

example : ¬ withdrawnNameOmittedFromPrintedBallot historical True 4 := by
  simp [withdrawnNameOmittedFromPrintedBallot, historical]

example : ¬ advancePollingImportedRule historical 249 True := by
  simp [advancePollingImportedRule, historical]

example : ordinaryAdvancePollHours historical True 14 22 := by
  simp [ordinaryAdvancePollHours, historical]

example : detentionAdvancePollHours historical True 10 20 := by
  simp [detentionAdvancePollHours, historical]

example : ¬ pollVoterListMandateValidity historical True True False := by
  simp [pollVoterListMandateValidity, historical]

example : prePollMaterialsAndBallotCap historical True True True 100 125 := by
  simp [prePollMaterialsAndBallotCap, historical]

example : ¬ prePollMaterialsAndBallotCap historical True True True 100 126 := by
  simp [prePollMaterialsAndBallotCap, historical]

example : ¬ employeeVotingLeave historical 239 True True := by
  simp [employeeVotingLeave, historical]

example : ballotCountRejectionGrounds historical False True False False False False False False := by
  simp [ballotCountRejectionGrounds, historical]

example : ordinarySoleGroundCannotReject historical True := by
  simp [ordinarySoleGroundCannotReject, historical]

example : ¬ oathRefusalBarsBallot ⟨False⟩ True := by
  simp [oathRefusalBarsBallot]

end QuebecLaw.ElectionAct1984.Provisions191To285

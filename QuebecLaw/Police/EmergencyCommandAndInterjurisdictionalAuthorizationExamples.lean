import QuebecLaw.Police.EmergencyCommandAndInterjurisdictionalAuthorization

namespace QuebecLaw.Police

example : ¬ emergencyMunicipalCommandAllowed 31 True True True True := by
  simp [emergencyMunicipalCommandAllowed]

example : emergencyOrderTablingDeadline (.sitting 41) = 41 := rfl
example : emergencyOrderTablingDeadline (.notInSession 41) = 56 := rfl

example : ¬ incomingPoliceRequestComplies ⟨True, True, True, True, True⟩
    True False True True False := by
  simp [incomingPoliceRequestComplies, IncomingPoliceRequestContent.complete]

example : incomingPoliceDecisionTimely 20 30 False False := by
  simp [incomingPoliceDecisionTimely]

example : ¬ incomingPoliceUrgentDurationAllowed 73 := by simp [incomingPoliceUrgentDurationAllowed]
example : ¬ incomingPoliceRenewalAllowed 1 True := by simp [incomingPoliceRenewalAllowed]

example : ¬ incomingPoliceDistributionTimely 10 15 360 360 := by
  simp [incomingPoliceDistributionTimely]

example : incomingPoliceProofObligations True True False True False := by
  simp [incomingPoliceProofObligations]

example : outgoingPoliceStatementUseProhibited True True False := by
  simp [outgoingPoliceStatementUseProhibited]

example : ¬ outgoingPoliceDefaultIndemnityDue True True False True True := by
  simp [outgoingPoliceDefaultIndemnityDue]

end QuebecLaw.Police

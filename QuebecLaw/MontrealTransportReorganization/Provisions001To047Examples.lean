import QuebecLaw.MontrealTransportReorganization.Provisions001To047

namespace QuebecLaw.MontrealTransportReorganization.Provisions001To047

example : transitionCommitteeComposition 3 2 := by simp [transitionCommitteeComposition]
example : ¬ transitionCommitteeComposition 2 3 := by simp [transitionCommitteeComposition]

example : committeeMandateEndedByDefault True false := by
  simp [committeeMandateEndedByDefault]

example : ¬ committeeMandateEndedByDefault True true := by
  simp [committeeMandateEndedByDefault]

example : committeeMeetingQuorum 3 5 := by simp [committeeMeetingQuorum]
example : ¬ committeeMeetingQuorum 2 5 := by simp [committeeMeetingQuorum]

example : ¬ financialCommitmentNeedsCommitteeAuthorization True True true := by
  simp [financialCommitmentNeedsCommitteeAuthorization]

example : ¬ reassignmentAgreementLimits false true := by simp [reassignmentAgreementLimits]

example : particularDisagreementAuthorizationApplicationTimely 10 := by
  simp [particularDisagreementAuthorizationApplicationTimely]

example : ¬ particularDisagreementAuthorizationApplicationTimely 11 := by
  simp [particularDisagreementAuthorizationApplicationTimely]

example : ¬ settledMatterConsignedUnamended True True true := by
  simp [settledMatterConsignedUnamended]

end QuebecLaw.MontrealTransportReorganization.Provisions001To047

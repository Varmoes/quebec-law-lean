import QuebecLaw.Insurers.FederationFormationAndGovernance

namespace QuebecLaw.Insurers.FederationFormationAndGovernance

example : federationConstitutionEligible True True 5 := ⟨trivial, trivial, by decide⟩

example : ¬ federationConstitutionEligible True True 4 :=
  fun eligible => (by decide : ¬ 5 ≤ 4) eligible.2.2

example : maximumStatutorySuretyPayment 800 1200 = 800 := rfl

example : federationMayControlGroup True True := Or.inr trivial

example : ¬ complaintNoticeCompliant True 11 :=
  fun compliant => (by decide : ¬ 11 ≤ 10) compliant.2

example : ¬ federationBoardCompositionCompliant True True 9 5 4 4 none :=
  fun compliant => (by decide : ¬ 3 * 4 ≤ 9) compliant.2.2.2.2

example : auxiliaryMembershipBylawsCompliant True True True True 5 2 :=
  ⟨trivial, trivial, trivial, trivial, by decide, by decide⟩

example : admissionAuthorizationMet false False 20 30 := ⟨by decide, by decide⟩

example : ¬ admissionAuthorizationMet false False 19 30 :=
  fun compliant => (by decide : ¬ 2 * 30 ≤ 3 * 19) compliant.2

end QuebecLaw.Insurers.FederationFormationAndGovernance

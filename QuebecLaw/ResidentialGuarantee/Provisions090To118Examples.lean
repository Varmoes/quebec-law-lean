import QuebecLaw.ResidentialGuarantee.Provisions090To118

namespace QuebecLaw.ResidentialGuarantee.Provisions090To118Examples

open QuebecLaw.ResidentialGuarantee.Provisions090To118

example : ¬ contractorMembershipTerm False 1 :=
  fun term => term.1

example : typeASecurityRule True True True true 100000 :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ typeASecurityRule True True True true 99999 :=
  fun security => (by decide : ¬ 100000 ≤ 99999) security.2.2.2

example : typeBSecurityRule True True True false 55000 :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : fundThresholdCollectionSuspension True 100000000 True True :=
  ⟨True.intro, fun _ => ⟨True.intro, True.intro⟩⟩

example : ¬ contractorMembershipRenewalGate True True True True 29 :=
  fun renewal => (by decide : ¬ 30 ≤ 29) renewal.2.2.2.2

example : postDeathBusinessContinuationGate True True True 90 :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

end QuebecLaw.ResidentialGuarantee.Provisions090To118Examples

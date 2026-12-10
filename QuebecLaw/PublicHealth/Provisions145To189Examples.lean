import QuebecLaw.PublicHealth.Provisions145To189

namespace QuebecLaw.PublicHealth.Provisions145To189

private def verified (label : String) : Context :=
  ⟨fun provision => provision = label⟩

example : domesticHealthDisclosureAuthority (verified "133") True True True True :=
  ⟨rfl, trivial, trivial, trivial, trivial⟩

example : ¬ domesticHealthDisclosureAuthority (verified "133") True True False True :=
  fun h => h.2.2.2.1

example : ¬ commissionerInformationPowers (verified "135") True True True true :=
  fun h => Bool.noConfusion h.2.2.2.2

example : repeatOffenceFineBounds (verified "142") True 600 1200 1200 2400 :=
  ⟨rfl, trivial, rfl, rfl⟩

example : ¬ repeatOffenceFineBounds (verified "141") True 600 1200 1200 2400 :=
  fun h => (by decide : "142" ≠ "141") h.1

example : formerActReferenceInUnamendedAct (verified "166")
    True True False 20011220 "L-0.2" :=
  ⟨rfl, trivial, trivial, id, by decide, rfl⟩

example : ¬ formerActReferenceInUnamendedAct (verified "166")
    True True True 20011220 "L-0.2" :=
  fun h => h.2.2.2.1 trivial

example : historicalVaccinationRegistryRelease (verified "174")
    True True False True 20130414 :=
  ⟨rfl, by decide, trivial, trivial, Or.inr trivial⟩

example : ¬ historicalVaccinationRegistryRelease (verified "174")
    True True True True 20130415 :=
  fun h => (by decide : ¬ (20130415 < (20130415 : Nat))) h.2.1

end QuebecLaw.PublicHealth.Provisions145To189

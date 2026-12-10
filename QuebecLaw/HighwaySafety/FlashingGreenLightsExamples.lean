import QuebecLaw.HighwaySafety.FlashingGreenLights

namespace QuebecLaw.HighwaySafety.FlashingGreenLights

example : initialCertificateIssuer .french ≠ initialCertificateIssuer .english := by decide

example : renewalCertificateIssuer = .municipalAuthority := rfl

example : renewalRequired ⟨True, True, True, True, True⟩ :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

example : onOrBeforeExpiry 2027 2027 9 15 := Or.inr ⟨rfl, Or.inr ⟨rfl, by decide⟩⟩

example : ¬ certificateFormCompliant True 0 := fun h => (by decide : ¬ 1 ≤ 0) h.2

example : lightStandardSatisfied True False 4000 := Or.inl ⟨trivial, by decide, by decide⟩

example : ¬ lightStandardSatisfied True False 4001 := by
  intro compliant
  rcases compliant with led | sae
  · exact (by decide : ¬ 4001 ≤ 4000) led.2.2
  · exact sae

example : ¬ towDirectionCompliant [⟨159, 61, 185⟩, ⟨158, 61, 185⟩] 5 6 := by
  intro compliant
  have tooWide := compliant.2.2 ⟨159, 61, 185⟩ (by simp)
  exact (by decide : ¬ 159 ≤ 158) tooWide.1

end QuebecLaw.HighwaySafety.FlashingGreenLights

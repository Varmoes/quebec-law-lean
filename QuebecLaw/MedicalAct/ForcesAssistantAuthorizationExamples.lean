import QuebecLaw.MedicalAct.ForcesAssistantAuthorization

namespace QuebecLaw.MedicalAct.ForcesAssistantAuthorization

private def verifiedEdition : Applicability := ⟨True, True⟩

example : forcesPhysicianAssistantStatus verifiedEdition True False True True :=
  ⟨⟨trivial, trivial⟩, trivial, Or.inr ⟨trivial, trivial⟩⟩

example : ¬ physicianAssistantFacilityGate verifiedEdition False True False :=
  fun h => h.2.2

example : orderedActivityPresenceGate verifiedEdition True True False True False :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, Or.inr (Or.inl trivial)⟩

example : ¬ frenchSection6ActivityGate verifiedEdition True True True False False := by
  intro h
  exact h.2.2.2.2.elim id id

example : englishSection6PrescriptionGate verifiedEdition True True True False True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, trivial, Or.inr trivial⟩

end QuebecLaw.MedicalAct.ForcesAssistantAuthorization

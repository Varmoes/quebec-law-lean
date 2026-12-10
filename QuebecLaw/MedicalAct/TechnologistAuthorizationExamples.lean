import QuebecLaw.MedicalAct.TechnologistAuthorization

namespace QuebecLaw.MedicalAct.TechnologistAuthorization

private def verifiedCentre : Applicability := ⟨True, True⟩

example : medicalTechnologistClassification verifiedCentre False True False :=
  ⟨⟨trivial, trivial⟩, Or.inr ⟨trivial, id⟩⟩

example : ¬ medicalTechnologistClassification verifiedCentre False True True := by
  intro h
  rcases h.2 with member | grandfathered
  · exact member
  · exact grandfathered.2 trivial

example : hemaEmployeeRoleGate verifiedCentre True True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, trivial⟩

example : ¬ studentTrainingGate verifiedCentre True True True False :=
  fun h => h.2.2.2.2

end QuebecLaw.MedicalAct.TechnologistAuthorization

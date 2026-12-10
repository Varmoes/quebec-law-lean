import QuebecLaw.ChildcarePensions.Provisions001To010

namespace QuebecLaw.ChildcarePensions.Provisions001To010

private def verified : Context := ⟨fun _ => True⟩

example : mandatoryAdhesion verified .accreditedCoordinatingOffice False 100 150 150 :=
  ⟨trivial, (by
    intro h
    cases h), id, rfl⟩

example : ¬ mandatoryAdhesion verified .associationRepresentingCoveredPermitHolders False
    100 150 150 := by
  intro h
  exact h.2.1 rfl

example : authorizedPersonalInformationDisclosure verified .planParty .administrator True :=
  ⟨trivial, by decide, trivial⟩

example : reportAndPublicationWithinWindows verified True 10 40 42 72 :=
  ⟨trivial, trivial, by decide, by decide, by decide, by decide, by decide⟩

example : ¬ reportAndPublicationWithinWindows verified True 10 40 42 73 := by
  intro h
  exact (by decide : ¬ 73 ≤ 42 + 30) h.2.2.2.2.2.2

example : ¬ retroactiveRegulation ⟨fun _ => False⟩ True True 10 20 := by
  intro h
  exact h.1

end QuebecLaw.ChildcarePensions.Provisions001To010

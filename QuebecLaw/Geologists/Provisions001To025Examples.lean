import QuebecLaw.Geologists.Provisions001To025

namespace QuebecLaw.Geologists.Provisions001To025

example : quebecGeologistsOrderNameRecognized "Ordre des géologues du Québec" True :=
  ⟨True.intro, Or.inr rfl⟩

example : ¬ geologistReservedProfessionalActUnauthorized
    True True True False True False False True :=
  fun facts => facts.2.2.2.2 (Or.inr (Or.inl True.intro))

example : geologistsFoundingAdmissionCore False False True True :=
  ⟨True.intro, Or.inr ⟨id, id, True.intro⟩⟩

example : ¬ geologistsFormerAssociationRulesApply True True True True :=
  fun facts => facts.2.2.2 True.intro

example : geologistsInitialExternalPractitionerAuthorizationApplies 20010822 True True :=
  ⟨True.intro, by decide, by decide, True.intro⟩

example : ¬ geologistsInitialExternalPractitionerAuthorizationApplies 20020822 True True :=
  fun facts => Nat.lt_irrefl _ facts.2.2.1

end QuebecLaw.Geologists.Provisions001To025

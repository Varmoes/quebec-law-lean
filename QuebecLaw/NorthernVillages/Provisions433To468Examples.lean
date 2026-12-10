import QuebecLaw.NorthernVillages.Provisions433To468

namespace QuebecLaw.NorthernVillages.Provisions433To468

example : regionalTenderDecisionTimingComplies True True 7 := ⟨trivial, trivial, by decide⟩
example : ¬ regionalMinisterialTenderExceptionAvailable False True := fun h => h.1
example : longTermRegionalCommitmentAuthorizationRequired True False 37 :=
  ⟨trivial, id, by decide⟩
example : regionalPoliceChiefAppointmentComplies True True True := ⟨trivial, trivial, trivial⟩
example : regionalDecemberBudgetCirculationComplies True 15 := ⟨trivial, by decide, by decide⟩
example : ¬ regionalBudgetCopiesRequired True False := fun h => h.2

end QuebecLaw.NorthernVillages.Provisions433To468

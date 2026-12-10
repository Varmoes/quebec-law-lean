import QuebecLaw.CitiesAndTowns.Provisions071To105

namespace QuebecLaw.CitiesAndTowns.Provisions071To105

example : stateLandReceiptsFundGate True True True False False :=
  fun _ => Or.inr (Or.inl ⟨trivial, trivial⟩)
example : ¬ publicDomainStructureMustBeRemoved True True True := fun h => h.2.2 trivial
example : publicDomainOccupationAmountSecured True True := ⟨trivial, trivial⟩
example : ¬ mayoralSuspensionComplies True True True True := fun h => h.2.1 trivial
example : ¬ councilInstrumentReaffirmationOverridesRefusal True True True True :=
  fun h => h.2.2.2 trivial
example : mayoralMinisterialCommunicationsDutiesComply True True False False :=
  ⟨fun _ => trivial, id⟩

end QuebecLaw.CitiesAndTowns.Provisions071To105

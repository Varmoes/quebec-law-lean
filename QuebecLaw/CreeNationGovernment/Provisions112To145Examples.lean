import QuebecLaw.CreeNationGovernment.Provisions112To145

namespace QuebecLaw.CreeNationGovernment.Provisions112To145

example : publicTenderRequired True False 50000 := ⟨trivial, id, by decide⟩
example : ¬ publicTenderRequired True True 50000 := fun h => h.2.1 trivial
example : ¬ expenditureInstrumentEffectGate True False := fun h => h trivial
example : ministerialFallbackAuditorAppointmentAvailable True True True :=
  ⟨trivial, trivial, trivial⟩
example : ¬ windingUpPlanGate False True True := fun h => h.1
example : coveredIntergovernmentalProvisionsExcluded.length = 2 := rfl

end QuebecLaw.CreeNationGovernment.Provisions112To145

import QuebecLaw.CitiesAndTowns.Provisions211To245

namespace QuebecLaw.CitiesAndTowns.Provisions211To245

example : subsidizedEntityMustObtainAudit True 250000 := ⟨trivial, by decide⟩
example : ordinaryExternalAuditorAppointmentComplies True 5 := ⟨trivial, by decide, by decide⟩
example : commissionAuditBylawEffectiveFiscalYearOffset false = 2 := rfl
example : ¬ otherExternalAuditRequestAvailable True True := fun h => h.2 trivial
example : ¬ externalAuditorDisqualified False False False True True := by
  intro h
  rcases h with h | h | h | h
  · exact h
  · exact h
  · exact h
  · exact h.2 trivial
example : municipalArchiveAccessRefusalAvailable False False True True :=
  Or.inr ⟨trivial, trivial⟩

end QuebecLaw.CitiesAndTowns.Provisions211To245

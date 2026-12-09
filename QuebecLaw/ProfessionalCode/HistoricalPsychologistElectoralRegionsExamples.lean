import QuebecLaw.ProfessionalCode.HistoricalPsychologistElectoralRegions

namespace QuebecLaw.ProfessionalCode.HistoricalPsychologistElectoralRegions

variable (historical : VerifiedHistoricalApplicability)

example : directorSeats historical .montrealLaval = 10 := rfl
example : directorSeats historical .quebecChaudiereAppalaches = 3 := rfl
example : administrativeRegions historical .montrealLaval = [6, 13] := rfl
example : administrativeRegions historical .outaouaisAbitibiTemiscamingueNordDuQuebec =
    [7, 8, 10] := rfl

example : ¬ incumbentRepresentationalTransitionApplies historical True False := by
  simp [incumbentRepresentationalTransitionApplies]

end QuebecLaw.ProfessionalCode.HistoricalPsychologistElectoralRegions

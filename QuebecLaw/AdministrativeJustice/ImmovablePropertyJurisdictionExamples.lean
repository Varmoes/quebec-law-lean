import QuebecLaw.AdministrativeJustice.ImmovablePropertyJurisdiction

namespace QuebecLaw.AdministrativeJustice.ImmovablePropertyJurisdiction

example : paragraph (.expropriationAct (.indemnityOrDamages .reserve)) = "4" := rfl

example : paragraph .jamesBay191point29ExpropriationCompensation = "10" := rfl

example : paragraph .quebecMetropolitan97 = "3.4" := rfl

example : "3.1" ∈ repealedParagraphs := by decide

example : jurisdictionUnderScheduleII True (some .municipalPowers107WatercourseDamageIndemnity) := by
  simp [jurisdictionUnderScheduleII]

example : ¬ jurisdictionUnderScheduleII True none := by
  simp [jurisdictionUnderScheduleII]

end QuebecLaw.AdministrativeJustice.ImmovablePropertyJurisdiction

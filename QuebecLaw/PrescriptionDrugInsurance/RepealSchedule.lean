namespace QuebecLaw.PrescriptionDrugInsurance

/-- A-29.01 repeal schedule. Sections expressly excepted from repeal. -/
def exceptedSections : List Nat := [119]

/-- The revised chapter must come into force for the repeal of the specified historical text. -/
def scheduleRepealsSection
    (revisedChapterInForce sectionInHistoricalText : Prop) (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ sectionInHistoricalText ∧ sectionNumber ∉ exceptedSections

end QuebecLaw.PrescriptionDrugInsurance

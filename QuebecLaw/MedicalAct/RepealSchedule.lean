namespace QuebecLaw.MedicalAct

/-- M-9 repeal schedule. Sections expressly excepted from repeal. -/
def exceptedSections : List Nat := [43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 56]

/-- The revised chapter must come into force for the repeal of the specified historical text. -/
def scheduleRepealsSection
    (revisedChapterInForce sectionInHistoricalText : Prop) (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ sectionInHistoricalText ∧ sectionNumber ∉ exceptedSections

end QuebecLaw.MedicalAct

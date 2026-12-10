namespace QuebecLaw.PharmacyAct

/-- P-10 repeal schedule. Sections expressly excepted from repeal. -/
def exceptedSections : List Nat := [39, 40, 41, 44, 45, 46, 47, 48, 49, 51]

/-- The revised chapter must come into force for the repeal of the specified historical text. -/
def scheduleRepealsSection
    (revisedChapterInForce sectionInHistoricalText : Prop) (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ sectionInHistoricalText ∧ sectionNumber ∉ exceptedSections

end QuebecLaw.PharmacyAct

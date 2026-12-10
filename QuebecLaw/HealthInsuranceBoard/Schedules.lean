namespace QuebecLaw.HealthInsuranceBoard

def exceptedSections : List Nat := [25, 27]

def scheduleRepealsSection
    (revisedChapterInForce sectionInHistoricalText savedPartOfSection24 : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ sectionInHistoricalText ∧ sectionNumber ∉ exceptedSections ∧ (sectionNumber = 24 → ¬ savedPartOfSection24)

end QuebecLaw.HealthInsuranceBoard

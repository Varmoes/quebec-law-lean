namespace QuebecLaw.NursesAct

def exceptedSections : List Nat := [43, 44, 45, 46, 47, 48, 49, 50, 51, 53]

def scheduleRepealsSection
    (revisedChapterInForce sectionInHistoricalText : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ sectionInHistoricalText ∧ sectionNumber ∉ exceptedSections

end QuebecLaw.NursesAct

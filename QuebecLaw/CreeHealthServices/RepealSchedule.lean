namespace QuebecLaw.CreeHealthServices

/-- S-5 repeal schedule. The expressly excepted sections of 1971, c. 48. -/
def exceptedSections : List Nat := [132, 136, 149, 159, 160, 161, 162, 163, 165, 166, 168]

/-- The schedule repeals covered provisions as they stood on December 31, 1977
when revised chapter S-5 comes into force. -/
def scheduleRepealsSection
    (revisedChapterInForce sectionInDecember1977Text : Prop) (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ sectionInDecember1977Text ∧ sectionNumber ∉ exceptedSections

end QuebecLaw.CreeHealthServices

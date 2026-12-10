namespace QuebecLaw.TransportMinistry.Schedules

/-- The December 1977 version of S.Q. 1972, c. 54 was repealed upon commencement
    of revised M-28, except for sections 30 to 33. -/
def december1977VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ ¬ (30 ≤ sectionNumber ∧ sectionNumber ≤ 33)

end QuebecLaw.TransportMinistry.Schedules

namespace QuebecLaw.HistoricalLandTransfer.RepealSchedule

/-- The schedule identifies S.Q. 1976, c. 23 as in force on December 31, 1977. -/
def predecessorVersionDate : Nat := 19771231

/-- The provision number denotes a section of the identified version of S.Q. 1976, c. 23. -/
def predecessorProvisionRepealed (sectionNumber : Nat) (revisedChapterD17InForce : Prop) : Prop :=
  revisedChapterD17InForce ∧ sectionNumber ≠ 51

end QuebecLaw.HistoricalLandTransfer.RepealSchedule

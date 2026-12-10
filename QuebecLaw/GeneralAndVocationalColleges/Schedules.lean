namespace QuebecLaw.GeneralAndVocationalColleges.Schedules

inductive ArchiveLanguage where
  | french
  | english
  deriving DecidableEq, Repr

/-- C-29 repeal schedule. The archive editions give different predecessor chapter numbers. -/
def citedPredecessorChapter : ArchiveLanguage → Nat
  | .french => 17
  | .english => 71

/-- Records the selected archive reading. Applicable predecessor text must be verified. -/
def repealScheduleRepealsSection (language : ArchiveLanguage)
    (predecessorChapter predecessorSection : Nat)
    (sectionInCited1966Or1967ChapterAsInForceDecember31_1977 revisedChapterC29InForce
      verifiedApplicableArchiveReading : Prop) : Prop :=
  verifiedApplicableArchiveReading ∧ predecessorChapter = citedPredecessorChapter language ∧
    sectionInCited1966Or1967ChapterAsInForceDecember31_1977 ∧ revisedChapterC29InForce ∧
    predecessorSection ≠ 31 ∧ predecessorSection ≠ 34

end QuebecLaw.GeneralAndVocationalColleges.Schedules

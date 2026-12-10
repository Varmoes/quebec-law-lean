namespace QuebecLaw.EducationMinistry.Schedules

/-- First M-15 repeal clause, for chapter 233 of the 1964 Revised Statutes as in force
    December 31, 1977. It excepts the predecessor preamble. -/
def firstClauseRepealsPredecessorText
    (textInSpecified1977PredecessorEdition isPredecessorPreamble revisedChapterM15InForce
      verifiedScheduleApplicability : Prop) : Prop :=
  verifiedScheduleApplicability ∧ textInSpecified1977PredecessorEdition ∧
    revisedChapterM15InForce ∧ ¬ isPredecessorPreamble

/-- Second M-15 repeal clause, for the predecessor preamble as in force November 1, 1980. -/
def secondClauseRepealsPredecessorPreamble
    (isSpecified1980PredecessorPreamble revisedNovember1980UpdateInForce
      verifiedScheduleApplicability : Prop) : Prop :=
  verifiedScheduleApplicability ∧ isSpecified1980PredecessorPreamble ∧
    revisedNovember1980UpdateInForce

end QuebecLaw.EducationMinistry.Schedules

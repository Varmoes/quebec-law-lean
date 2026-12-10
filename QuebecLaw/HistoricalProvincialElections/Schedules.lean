namespace QuebecLaw.HistoricalProvincialElections.Schedules

/-- Classify the exact predecessor unit being assessed. A section with an
    exception must be assessed by its constituent units. -/
inductive PredecessorUnit where
  | section256SecondParagraph
  | section311
  | section314
  | otherUnit
  deriving DecidableEq, Repr

/-- E-3.1 repeal schedule under R-3, s. 17. The referenced predecessor
    is S.Q. 1979, c. 56 as in force on November 1, 1980. -/
def consolidationRepealsPredecessor
    (verifiedScheduleApplies targetInNovember1980Edition revisedChapterCommenced : Prop)
    (target : PredecessorUnit) : Prop :=
  verifiedScheduleApplies ∧ targetInNovember1980Edition ∧ revisedChapterCommenced ∧
    target = .otherUnit

/-- E-3.1, chapter notice and nk-nb:1. Replacement by E-3.2 takes effect
    with S.Q. 1984, c. 51, s. 519 on the government-proclaimed date. -/
def successorReplacementApplies
    (verifiedReplacementRule proclamationDateEstablished section519InForceAtRelevantTime : Prop) :
    Prop :=
  verifiedReplacementRule ∧ proclamationDateEstablished ∧ section519InForceAtRelevantTime

end QuebecLaw.HistoricalProvincialElections.Schedules

import QuebecLaw.HistoricalProvincialElections.Schedules

namespace QuebecLaw.HistoricalPoliticalFinancing.Schedules

/-- First F-2 repeal clause. The source is S.Q. 1977, c. 11 as in force
    December 31, 1977. -/
def originalConsolidationRepeals
    (verifiedScheduleApplies belongsToDecember1977Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ belongsToDecember1977Edition ∧ revisedChapterCommenced ∧
    ¬ (124 ≤ targetSection ∧ targetSection ≤ 129) ∧
    ¬ (131 ≤ targetSection ∧ targetSection ≤ 134) ∧ targetSection ≠ 137

/-- The June 1979 update reaches only its listed sections or the specified
    paragraph of section 39. A larger unit containing paragraph d needs separate treatment. -/
def juneUpdateRepeals
    (verifiedScheduleApplies belongsToJune1979Edition updateCommenced : Prop)
    (targetSection : Nat) (targetParagraph : Option Char) : Prop :=
  verifiedScheduleApplies ∧ belongsToJune1979Edition ∧ updateCommenced ∧
    (targetSection ∈ [2, 3, 33, 41, 54] ∨
      (targetSection = 39 ∧ targetParagraph = some 'd') ∨
      (43 ≤ targetSection ∧ targetSection ≤ 45) ∨
      (49 ≤ targetSection ∧ targetSection ≤ 51) ∨
      (62 ≤ targetSection ∧ targetSection ≤ 122) ∨
      (124 ≤ targetSection ∧ targetSection ≤ 129) ∨
      (131 ≤ targetSection ∧ targetSection ≤ 133))

/-- The F-2 note names the same proclamation-triggered replacement authority
    as the E-3.1 note. Verify its application to F-2 independently. -/
def successorReplacementApplies
    (verifiedF2ReplacementRule proclamationDateEstablished section519InForceAtRelevantTime :
      Prop) : Prop :=
  HistoricalProvincialElections.Schedules.successorReplacementApplies
    verifiedF2ReplacementRule proclamationDateEstablished section519InForceAtRelevantTime

end QuebecLaw.HistoricalPoliticalFinancing.Schedules

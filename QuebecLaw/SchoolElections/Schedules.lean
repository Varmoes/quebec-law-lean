namespace QuebecLaw.SchoolElections.Schedules

/-- The archived section 99 specimen provides distinct obverse and reverse faces. -/
def prescribedBallotSpecimen
    (verifiedScheduleApplies matchesObverse matchesReverse : Prop) : Prop :=
  verifiedScheduleApplies ∧ matchesObverse ∧ matchesReverse

/-- First repeal schedule clause. The exceptions refer to the 1990 predecessor
version of S.Q. 1989, c. 36. -/
def initialConsolidationRepeals
    (verifiedScheduleApplies belongsToMarch1990Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ belongsToMarch1990Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 279 ∧ targetSection ≠ 285

/-- Second repeal schedule clause. The target is section 12, paragraph 4 of
S.Q. 1989, c. 36 as it read on September 1, 1990. -/
def updateRepealsParagraph4
    (verifiedScheduleApplies isSeptember1990Section12Paragraph4 updateCommenced : Prop) :
    Prop :=
  verifiedScheduleApplies ∧ isSeptember1990Section12Paragraph4 ∧ updateCommenced

end QuebecLaw.SchoolElections.Schedules

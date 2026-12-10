namespace QuebecLaw.CivilServiceAct1978.Schedules

/-- First repeal clause. The target comes from S.Q. 1978, c. 15
    as in force June 1, 1979. -/
def originalConsolidationRepeals
    (verifiedScheduleApplies belongsToJune1979Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ belongsToJune1979Edition ∧ revisedChapterCommenced ∧
    targetSection ∉ [130, 131, 133, 134, 135, 137]

/-- Second clause. The November 1980 update reaches the specified version of section 77. -/
def novemberUpdateRepeals
    (verifiedScheduleApplies targetIsNovember1980Section77 updateCommenced : Prop) : Prop :=
  verifiedScheduleApplies ∧ targetIsNovember1980Section77 ∧ updateCommenced

end QuebecLaw.CivilServiceAct1978.Schedules

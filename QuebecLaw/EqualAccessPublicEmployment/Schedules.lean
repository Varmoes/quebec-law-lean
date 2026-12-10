namespace QuebecLaw.EqualAccessPublicEmployment.Schedules

/-- The repeal schedule concerns S.Q. 2000, c. 45 as in force April 1, 2001.
    Section 35 is expressly excepted. -/
def consolidationRepeals
    (verifiedScheduleApplies targetInApril2001Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInApril2001Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 35

end QuebecLaw.EqualAccessPublicEmployment.Schedules

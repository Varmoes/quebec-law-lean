namespace QuebecLaw.NorthernVillages.Schedule

/-- S.Q. 1978, c. 87 as in force on June 1, 1979. -/
def predecessorChapterVersionDate : Nat := 19790601

/-- The fourth paragraph of S.Q. 1978, c. 87, s. 251 as in force on December 31, 1981. -/
def section251FourthParagraphVersionDate : Nat := 19811231

/-- The excepted portion of s. 13 is classified independently from the repeal trigger. -/
def predecessorChapterRepealApplies
    (revisedChapterInForce withinExceptedPartOfSection13 : Prop) : Prop :=
  revisedChapterInForce ∧ ¬ withinExceptedPartOfSection13

/-- Separate repeal triggered by the entry into force of the December 31, 1981 updating. -/
def section251FourthParagraphRepealApplies (december1981UpdateInForce : Prop) : Prop :=
  december1981UpdateInForce

end QuebecLaw.NorthernVillages.Schedule

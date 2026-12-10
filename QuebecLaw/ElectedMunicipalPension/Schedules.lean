namespace QuebecLaw.ElectedMunicipalPension.Schedules

/-- The repeal schedule reaches S.Q. 1988, c. 85 as in force March 1, 1989,
    except sections 102 and 104. -/
def consolidationRepeals
    (verifiedScheduleApplies targetInMarch1989Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInMarch1989Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 102 ∧ targetSection ≠ 104

end QuebecLaw.ElectedMunicipalPension.Schedules

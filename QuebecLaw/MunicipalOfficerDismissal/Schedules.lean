namespace QuebecLaw.MunicipalOfficerDismissal.Schedules

/-- D-6 repeal schedule, under R-3, s. 17. The date D-6 came into force is an input. -/
def predecessorRepealTriggered (revisedStatutesYear chapter : Nat)
    (versionDateYYYYMMDD : Nat) (chapterD6CameIntoForce : Prop) : Prop :=
  revisedStatutesYear = 1964 ∧ chapter = 196 ∧ versionDateYYYYMMDD = 19771231 ∧
    chapterD6CameIntoForce

end QuebecLaw.MunicipalOfficerDismissal.Schedules

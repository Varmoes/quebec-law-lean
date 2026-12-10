namespace QuebecLaw.MunicipalAidProhibition.Schedules

/-- The predecessor text referred to in the repeal schedule is the version
    in force on December 31, 1977. The date uses YYYYMMDD encoding. -/
def predecessorVersionDate : Nat := 19771231

/-- Under the repeal schedule and R-3 section 17, the identified predecessor
    chapter is repealed when I-15 of the Revised Statutes comes into force. -/
def predecessorRepealed (revisedStatutesYear chapter predecessorVersion : Nat)
    (i15CameIntoForce : Prop) : Prop :=
  revisedStatutesYear = 1964 ∧ chapter = 176 ∧
    predecessorVersion = predecessorVersionDate ∧ i15CameIntoForce

end QuebecLaw.MunicipalAidProhibition.Schedules

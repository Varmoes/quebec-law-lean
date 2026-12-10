namespace QuebecLaw.MunicipalPublicBuildings.Schedules

/-- R-18 repeal schedule, under R-3 s. 17. The predecessor is R.S.Q. 1964,
    c. 198 in force on December 31, 1977. The trigger is commencement of revised R-18. -/
def predecessorChapterRepealed
    (matches1964Chapter198AsInForceDecember31_1977 revisedR18Commenced : Prop) : Prop :=
  matches1964Chapter198AsInForceDecember31_1977 ∧ revisedR18Commenced

end QuebecLaw.MunicipalPublicBuildings.Schedules

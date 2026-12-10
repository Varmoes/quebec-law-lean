namespace QuebecLaw.MunicipalWorks

/-- T-14, Repeal Schedule. The predecessor edition is R.S.Q. 1964, c. 177
as in force on December 31, 1977. The event is commencement of revised T-14. -/
def repealScheduleApplies (predecessorEditionVerified revisedChapterInForce : Prop) : Prop :=
  predecessorEditionVerified ∧ revisedChapterInForce

end QuebecLaw.MunicipalWorks

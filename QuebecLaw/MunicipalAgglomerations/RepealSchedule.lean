namespace QuebecLaw.MunicipalAgglomerations.RepealSchedule

/-- The schedule identifies S.Q. 2004, c. 29 as in force on March 1, 2005. -/
def predecessorVersionDate : Nat := 20050301

/-- Repeal on commencement of the revised chapter preserves the listed former sections. -/
def predecessorProvisionRepealed (sectionNumber : Nat) (revisedChapterInForce : Prop) : Prop :=
  revisedChapterInForce ∧ ¬ (155 ≤ sectionNumber ∧ sectionNumber ≤ 162) ∧ sectionNumber ≠ 185

end QuebecLaw.MunicipalAgglomerations.RepealSchedule

namespace QuebecLaw.PrivateEducation.Schedules

/-- E-9.1 repeal schedule, first clause. The target must be part of S.Q. 1992,
    c. 68 as in force on March 1, 1993. -/
def originalConsolidationRepeals
    (verifiedScheduleApplies targetBelongsToMarch1993Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetBelongsToMarch1993Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 178

inductive UpdateTarget where
  | wholeSection (number : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)

def updateListsTarget : UpdateTarget → Prop
  | .wholeSection number =>
    (1 ≤ number ∧ number ≤ 153) ∨ number = 155 ∨ number = 156 ∨
      (158 ≤ number ∧ number ≤ 161) ∨ number = 167 ∨ number = 169 ∨ number = 170 ∨
      (173 ≤ number ∧ number ≤ 176)
  | .paragraph sectionNumber paragraphNumber =>
    paragraphNumber = 1 ∧ (sectionNumber = 171 ∨ sectionNumber = 177)

/-- E-9.1 repeal schedule, second clause. Targets refer to the unit expressly
    listed, in the predecessor edition as in force on September 1, 1993. -/
def consolidationUpdateRepeals
    (verifiedScheduleApplies targetBelongsToSeptember1993Edition updateCommenced : Prop)
    (target : UpdateTarget) : Prop :=
  verifiedScheduleApplies ∧ targetBelongsToSeptember1993Edition ∧ updateCommenced ∧
    updateListsTarget target

end QuebecLaw.PrivateEducation.Schedules

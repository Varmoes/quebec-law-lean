namespace QuebecLaw.Cooperatives.RepealSchedules

/-- Repeal of the July 1983 text of 1982, c. 26 on commencement of the revised chapter. -/
def initialRepealApplies (sectionNumber : Nat)
    (sectionInForceOnJuly1_1983 revisedChapterCommenced : Prop) : Prop :=
  sectionNumber ≠ 329 ∧ sectionInForceOnJuly1_1983 ∧ revisedChapterCommenced

def listedForJanuary1984Update (sectionNumber : Nat) : Prop :=
  (1 ≤ sectionNumber ∧ sectionNumber ≤ 243) ∨
  (246 ≤ sectionNumber ∧ sectionNumber ≤ 270) ∨
  (272 ≤ sectionNumber ∧ sectionNumber ≤ 278) ∨
  sectionNumber = 280 ∨ sectionNumber = 281 ∨
  (283 ≤ sectionNumber ∧ sectionNumber ≤ 327)

/-- Repeal of the January 1984 text on commencement of the corresponding update. -/
def january1984UpdateRepealApplies (sectionNumber : Nat)
    (sectionInForceOnJanuary1_1984 updateCommenced : Prop) : Prop :=
  listedForJanuary1984Update sectionNumber ∧ sectionInForceOnJanuary1_1984 ∧ updateCommenced

end QuebecLaw.Cooperatives.RepealSchedules

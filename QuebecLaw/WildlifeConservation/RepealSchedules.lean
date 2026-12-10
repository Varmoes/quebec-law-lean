namespace QuebecLaw.WildlifeConservation.RepealSchedules

inductive Revision where
  | march1986 | march1988 | march1989 | march1990 | march1993 | september1993 | april2000
  deriving DecidableEq

def revisionRepealsSection (revision : Revision) (sectionNumber : Nat) : Bool :=
  let sections := match revision with
    | .march1986 => [140, 141]
    | .march1988 => [148]
    | .march1989 => [49, 51, 75, 76, 149]
    | .march1990 => [29]
    | .march1993 => [42, 67, 68]
    | .september1993 => [26]
    | .april2000 => [43]
  sections.contains sectionNumber

def initialRepealApplies (sectionNumber : Nat)
    (inForceOnJuly1_1984 revisedChapterCommenced : Prop) : Prop :=
  sectionNumber ≠ 197 ∧ inForceOnJuly1_1984 ∧ revisedChapterCommenced

def revisionRepealApplies (revision : Revision) (sectionNumber : Nat)
    (inForceOnRevisionDate revisionCommenced : Prop) : Prop :=
  revisionRepealsSection revision sectionNumber = true ∧ inForceOnRevisionDate ∧ revisionCommenced

end QuebecLaw.WildlifeConservation.RepealSchedules

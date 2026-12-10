namespace QuebecLaw.LandUsePlanning.RepealSchedules

inductive Revision where
  | january1984
  | september1985
  | september1993
  | march1996
  deriving DecidableEq

inductive OriginalProvision where
  | wholeSection (sectionNumber : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)
  deriving DecidableEq

def originalRepealApplies (sectionNumber : Nat)
    (inForceOnNovember1_1980 revisedChapterCommenced : Prop) : Prop :=
  sectionNumber ∉ [247, 248, 269] ∧ inForceOnNovember1_1980 ∧ revisedChapterCommenced

def listedForRevision (revision : Revision) (provision : OriginalProvision) : Prop :=
  match revision with
  | .january1984 => provision ∈ [.wholeSection 247, .wholeSection 248]
  | .september1985 => provision ∈ [.paragraph 261 4, .paragraph 261 7]
  | .september1993 => provision = .paragraph 261 6
  | .march1996 => provision = .paragraph 261 10

def revisionRepealApplies (revision : Revision) (provision : OriginalProvision)
    (inForceOnRevisionDate revisionCommenced : Prop) : Prop :=
  listedForRevision revision provision ∧ inForceOnRevisionDate ∧ revisionCommenced

end QuebecLaw.LandUsePlanning.RepealSchedules

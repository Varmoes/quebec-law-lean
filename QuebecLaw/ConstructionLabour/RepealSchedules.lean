namespace QuebecLaw.ConstructionLabour.RepealSchedules

/-- The first stage concerns the 1977 version of chapter 45 of the statutes of
1968. It takes effect when the revised chapter R-20 comes into force. -/
def initialRepealExceptions : List Nat := [60, 61, 70]

def initialRepealApplies (sectionOfTargetVersion revisedChapterCommenced : Bool)
    (sectionNumber : Nat) : Bool :=
  sectionOfTargetVersion && revisedChapterCommenced && !initialRepealExceptions.contains sectionNumber

structure HistoricalProvision where
  sectionLabel : String
  part : List String
  deriving DecidableEq

/-- The English text repeats its first two references. Each distinct target is
represented once. This list concerns the November 1, 1980 update. -/
def updatingRepealTargets : List HistoricalProvision :=
  [⟨"1", ["t"]⟩, ⟨"2", ["2"]⟩, ⟨"2", ["3"]⟩, ⟨"32d", ["1", "b1"]⟩, ⟨"32s", ["4"]⟩]

def updatingRepealApplies (provisionOfTargetVersion updateCommenced : Bool)
    (provision : HistoricalProvision) : Bool :=
  provisionOfTargetVersion && updateCommenced && updatingRepealTargets.contains provision

end QuebecLaw.ConstructionLabour.RepealSchedules

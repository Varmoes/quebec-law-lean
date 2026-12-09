import QuebecLaw.Property.NeighbourAccessAndPassage

namespace QuebecLaw.Property

example : article986TreeRemovalMayBeRequired true true true false false 500 = true := by decide
example : article986TreeRemovalMayBeRequired true true true false false 501 = false := by decide
example : article986TreeRemovalMayBeRequired true true true true false 490 = false := by decide
example : article987AccessRequired .verbal .plantation true true = true := rfl
example : article988ReparationAvailable true false = false := rfl
example : article988RestorationOwed true = true := rfl

example : article989MustAllowSearchAndRemoval true true = false := rfl
example : article989LandownerAcquires true true true = false := rfl
example : article990PreventiveWorkRequired .publicRoad true true true = true := rfl
example : article991WorksProhibitedByNeighbourImpact .works true false true = true := rfl
example : article992GoodFaithElectionAvailable .compensateTemporaryLossOfUse true false = false := rfl
example : article992AggravatedElectionAvailable .removeConstructionsAndRestore true false true false
    = true := rfl

example : article993DirectViewBarred true none 149 = true := by decide
example : article993DirectViewBarred true none 150 = false := by decide
example : article993DirectViewBarred true (some .publicPark) 149 = false := by decide
example : article994RelevantDistanceCm (.projectingWindow 140) = 140 := rfl
example : article995FixedTranslucentLightPermitted true false = true := rfl
example : article996CommonWallOpeningBarred true false = true := rfl
example : article997NecessaryPassageMayBeClaimed .difficult true true true = true := rfl
example : article997NecessaryPassageMayBeClaimed .adequate true true true = false := rfl
example : article998PreferredPassageLand true = true := rfl
example : article999TargetQualifies .will .otherNeighbour = false := rfl
example : article999TargetQualifies .partition .copartitioner = true := rfl
example : article999PassageWithoutIndemnity true = true := rfl
example : article1000RequiredWorksPerformance true false true = false := rfl

end QuebecLaw.Property

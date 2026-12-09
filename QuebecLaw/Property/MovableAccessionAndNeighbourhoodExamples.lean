import QuebecLaw.Property.MovableAccessionAndNeighbourhood

namespace QuebecLaw.Property

example : mostContributingOwnerAcquiresCombinedMovable true true true false true = true := rfl
example : workerAcquiresProcessedMovable true true 20 20 = false := by decide
example : newMovableOwnerOwesValueToSupplier true true = true := rfl
example : participantsCoownNewMovableInIndivision true true = true := rfl
example : personMayRetainNewMovableUntilPaid true false = false := rfl
example : equitablePrinciplesGovernMovableAccession true = true := rfl
example : neighbourMustTolerateAnnoyance true true false = false := rfl
example : landBoundaryEvidenceMayBeUsed .title false = true := rfl
example : landBoundaryEvidenceMayBeUsed .otherUsefulIndicationOrDocument false = false := rfl
example : ownerMayCompelBoundaryDetermination .restoreDisplacedOrMissingMarkers
    true false false = false := rfl
example : boundaryMarkingMinutesMustBeRegistered = true := rfl
example : lowerLandMustReceiveWaterAndMayNotObstructFlow true = true := rfl
example : upperLandAggravationNotPresumed false true true = true := rfl
example : upperLandWorksProhibitedForAggravation true = true := rfl
example : ownerMayUseAndDisposeOfSpring true = true := rfl
example : ownerMayUseEntirelyOnSiteLakeOrPond true true false = false := rfl
example : RiparianWaterUse.meetsArticle981 ⟨true, true, true, true, true, false, true⟩ =
    false := rfl
example : waterUserMayRequireDestructionOrModification true true true = false := rfl
example : roofPrecipitationFallsOnOwnersLand true false true = false := rfl
example : fallenFruitBelongsToTreeOwner true = true := rfl
example : ownerMayRequestCuttingOfBranchesOrRoots true true = true := rfl
example : ownerMayCompelCuttingOfBranchesOrRoots true true false = false := rfl
example : ownerMayCompelFellingOrRightingOfTree true true = true := rfl

end QuebecLaw.Property

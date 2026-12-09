import QuebecLaw.Property.PropertyHoldingAndPossession

namespace QuebecLaw.Property

example : article911RecognizesRole .trusteeOfPropertyAppropriatedToPurpose = true := rfl
example : article912MaySeekJudicialRecognition true = true := rfl
example : article913CommonUseRulesApply true = true := rfl
example : article913WaterOrAirMayBeAppropriated true false true = false := rfl
example : article913WaterOrAirMayBeAppropriated true true true = true := rfl
example : article914MayAppropriateByOccupation true true false = false := rfl
example : article915RecognizesAllocation .appropriatedToPurpose = true := rfl
example : article916PrivateAcquisitionBarApplies (.stateProperty true false) .occupation =
    false := rfl
example : article916PrivateAcquisitionBarApplies (.stateProperty true true) .prescription =
    true := rfl
example : article916PrivateAcquisitionBarApplies
    .publicInterestLegalPersonPropertyAppropriatedToPublicUtility .contract = true := rfl
example : article917OwnerUponConfiscation true true =
    some .lawfullyAuthorizedPublicInterestLegalPerson := rfl
example : article917OwnerUponConfiscation true false = some .state := rfl
example : article918PartOfStateDomain true false true = false := rfl
example : article918PartOfStateDomain true false false = true := rfl
example : article919BedOwnershipRule .lake .navigableAndFloatable
    .noQualifyingAlienationTimeEstablished false = .stateToHighWaterLine := rfl
example : article919BedOwnershipRule .watercourse .neitherNavigableNorFloatable
    .beforeFebruaryNinth1918 false = .carriedWithRiparianLandAtAlienation := rfl
example : article919BedOwnershipRule .lake .neitherNavigableNorFloatable
    .beforeFebruaryNinth1918 false = .notDeterminedUnderModeledBranches := rfl
example : article919BedOwnershipRule .lake .neitherNavigableNorFloatable
    .afterFebruaryNinth1918 true = .lawOrConcessionControls := rfl
example : article920TravelOnLakeOrWatercoursePermitted true true false true = false := rfl
example : article921Relationship true .presumedAndNotRebutted = .possession := rfl
example : article921Relationship true .absent = .detentionOnly := rfl
example : article922PossessionProducesLegalEffects true true false true = false := rfl
example : article923DetentionQualityPresumedToContinue true true = false := rfl
example : article923DetentionQualityPresumedToContinue true false = true := rfl
example : article924ActDoesNotFoundPossession true = true := rfl
example : article925ContinuityPresumedSinceEntry true = true := rfl
example : article925MayJoinPossession true false = false := rfl
example : article925TemporaryInterferenceDoesNotBreakContinuity true = true := rfl

end QuebecLaw.Property

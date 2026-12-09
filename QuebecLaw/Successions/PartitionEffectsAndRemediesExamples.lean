import QuebecLaw.Successions.PartitionEffectsAndRemedies

namespace QuebecLaw.Successions

example : article882ReturnOpposableToPersonalCreditors .imputationToHeirsShare true true = true :=
  rfl
example : article883InterestStarts 5 2 = 5 := by decide
example : article883InterestStarts 5 7 = 7 := by decide
example : article883ReturnValue 10 2 = 12 := rfl
example : article884Ownership .partialPartition true = .ownedAloneAndDirectlyFromDeath := rfl
example : article884Ownership .complete false = .neverOwned := rfl
example : article885ActEquivalentToPartition true = true := rfl
example : article886DispositionInopposable .realRightGrantedByHeir true false true = false := rfl
example : article887RecipientDeemedToHaveActed true false = false := rfl
example : article888AllotmentOpposableToDebtor false = false := rfl

example : article889WarrantyGround .eviction false true = true := rfl
example : article889WarrantyGround .disturbance false true = false := rfl
example : article890InsolvencyAsEviction true false = false := rfl
example : article891WarrantyRemains false true = false := rfl
example : article892PersonalIndemnityProportion 120 1 4 30 = true := by decide
example : article892PersonalIndemnityProportion 120 1 4 31 = false := by decide
example : article893ParticipatesInRedistribution true true false = true := rfl
example : article893ParticipatesInRedistribution false true false = false := rfl
example : article893RedistributionProportion 60 3 2 40 = true := by decide
example : article894PrescriptionStartingDay (.disturbance 33) = 33 := rfl
example : article894WarrantyActionWithinDeadline 91 90 = false := by decide

example : article895PartitionMayBeAnnulled .partialPartition true = true := rfl
example : article896OmissionAloneDoesNotGroundNullity true = true := rfl
example : article896SupplementAvailable true = true := rfl
example : article897ValuationForLesion 24 = 24 := rfl
example : article898DefendantMayEndNullityAction .inKind true false = false := rfl

end QuebecLaw.Successions

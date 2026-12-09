namespace QuebecLaw.Property

def article1191_servitudeExtinguished (sameOwnerOfBothLands dominantOwnerExpresslyRenounced
    termExpired redeemed nonUseForTenYears : Prop) : Prop :=
  sameOwnerOfBothLands ∨ dominantOwnerExpresslyRenounced ∨ termExpired ∨ redeemed ∨ nonUseForTenYears

inductive ServitudeContinuity where
  | discontinuous | continuous

def article1192_prescriptionStart (dominantOwnerCeasedExercisingOn contraryActOn : Option Nat) :
    ServitudeContinuity → Option Nat
  | .discontinuous => dominantOwnerCeasedExercisingOn
  | .continuous => contraryActOn

def article1193_modePrescribedOnSameBasis (prescribedUnderSameRulesAsServitude : Prop) : Prop :=
  prescribedUnderSameRulesAsServitude

def article1194_changeInLandDoesNotStopPrescription
    (wouldOtherwiseRun : Prop) (_changeMakesExerciseImpossible : Prop) : Prop :=
  wouldOtherwiseRun

inductive EmphyteusisConstitutingInstrument where
  | contract | will

def article1195_emphyteusisRequirements (_instrument : EmphyteusisConstitutingInstrument)
    (limitedDuration fullUseAndBenefit immovableOwnedByAnother existenceNotEndangered
      obligationToMakeLastingValueIncreasingImprovements : Prop) : Prop :=
  limitedDuration ∧ fullUseAndBenefit ∧ immovableOwnedByAnother ∧ existenceNotEndangered ∧
    obligationToMakeLastingValueIncreasingImprovements

def article1196_coEmphyteusisDeclarationAvailable (coversLandAndExistingBuilding : Prop) : Prop :=
  coversLandAndExistingBuilding

def article1196_coEmphyteusisRules (followsCoOwnershipDeclarationRules
    followsAdaptedCoOwnershipRulesForBuildingBuiltByEmphyteuta : Prop) : Prop :=
  followsCoOwnershipDeclarationRules ∧ followsAdaptedCoOwnershipRulesForBuildingBuiltByEmphyteuta

/-- Returns the modeled effective term in years for an otherwise qualifying emphyteusis. -/
def article1197_effectiveTerm (stipulatedYears : Option Nat) : Option Nat := do
  let years ← stipulatedYears
  if years < 10 then none else some (min years 100)

def article1198_renewalWithoutNewImprovementsBeyondUsefulDisbursements
    (landWithBuildingHeldInCoOwnership landAndExistingBuilding : Prop) : Prop :=
  landWithBuildingHeldInCoOwnership ∨ landAndExistingBuilding

inductive EmphyteusisCreditor where
  | ofOwner | ofEmphyteuta

def article1199_creditorMaySeizeAndSellDebtorRights
    (respectsOwnersRights respectsEmphyteutasRights : Prop) : EmphyteusisCreditor → Prop
  | .ofOwner => respectsEmphyteutasRights
  | .ofEmphyteuta => respectsOwnersRights

def article1200_emphyteutaMayExerciseOwnershipRight
    (rightAttachesToOwnership restrictedByChapter restrictedByConstitutingAct : Prop) : Prop :=
  rightAttachesToOwnership ∧ ¬ restrictedByChapter ∧ ¬ restrictedByConstitutingAct

inductive EmphyteusisRestrictionPurpose where
  | preserveValue | ensureConservationYieldOrUtility | preservePartyRights
  | regulatePerformanceOfConstitutingObligations

def article1200_constitutingActMayLimitForListedPurpose (_purpose : EmphyteusisRestrictionPurpose) :
    Prop :=
  True

def article1201_statementDuty (ownerExempted emphyteutaArrangedStatement
    atEmphyteutasExpense previouslyConvenedOwner : Prop) : Prop :=
  ¬ ownerExempted → emphyteutaArrangedStatement ∧ atEmphyteutasExpense ∧ previouslyConvenedOwner

def article1202_emphyteutaBearsPartialLoss (partialLoss : Prop) : Prop := partialLoss

def article1202_fullPriceRemainsPayableOnPartialLoss (partialLoss : Prop)
    (stipulatedPrice priceStillDue : Nat) : Prop :=
  partialLoss → priceStillDue = stipulatedPrice

def article1203_repairDuty (repairConcernsImmovableOrStipulatedImprovements : Prop)
    (_majorRepair : Prop) (emphyteutaPerformsRepair : Prop) : Prop :=
  repairConcernsImmovableOrStipulatedImprovements → emphyteutaPerformsRepair

def article1204_forfeitureGround (commitsWaste allowsDecline endangersOwnersRights : Prop) : Prop :=
  commitsWaste ∨ allowsDecline ∨ endangersOwnersRights

inductive EmphyteusisProtectiveCourtRemedy where
  | resiliationWithImmediateIndemnity | resiliationWithInstalmentIndemnity
  | resiliationWithoutIndemnity | additionalSecurity | otherObligationOrCondition

def article1204_courtRemedyGround (forfeitureGround circumstancesWarrantSelectedRemedy : Prop)
    (_remedy : EmphyteusisProtectiveCourtRemedy) : Prop :=
  forfeitureGround ∧ circumstancesWarrantSelectedRemedy

def article1204_creditorMayInterveneAndOfferRemediation
    (creditorOfEmphyteuta seekingToPreserveRights : Prop) : Prop :=
  creditorOfEmphyteuta ∧ seekingToPreserveRights

def article1205_propertyChargeDuty (isPropertyChargeOnImmovable emphyteutaPays : Prop) : Prop :=
  isPropertyChargeOnImmovable → emphyteutaPays

def article1206_ownerOwesSellerObligations {Obligation : Type}
    (ownerObligations sellerObligations : Obligation → Prop) : Prop :=
  ∀ obligation, ownerObligations obligation ↔ sellerObligations obligation

def article1207_nonPaymentResiliationApplicationAvailable
    (lumpSumOrInstalmentPriceStipulated nonPaymentForThreeYears
      dividedCoOwnershipOfBuildingBuiltByEmphyteuta hasCoEmphyteusisDeclaration : Prop)
    (noticeDays : Nat) : Prop :=
  lumpSumOrInstalmentPriceStipulated ∧ nonPaymentForThreeYears ∧ 90 ≤ noticeDays ∧
    ¬ dividedCoOwnershipOfBuildingBuiltByEmphyteuta ∧ ¬ hasCoEmphyteusisDeclaration

inductive EmphyteusisTerminationGround where
  | termExpiry | totalLoss | totalExpropriation | resiliation
  | agreedResiliation | unifiedOwnerAndEmphyteuta | tenYearsNonUse | abandonment

def article1208_emphyteusisTerminates (_establishedGround : EmphyteusisTerminationGround) : Prop :=
  True

def article1209_ownerRecoversFreeOfRightsAndChargesGrantedByEmphyteuta :
    EmphyteusisTerminationGround → Prop
  | .agreedResiliation | .unifiedOwnerAndEmphyteuta => False
  | _ => True

def article1210_returnRequirements (returnsImmovableInGoodRepair
    stipulatedImprovementsPerishedBySuperiorForce returnsStipulatedImprovements : Prop) : Prop :=
  returnsImmovableInGoodRepair ∧
    (¬ stipulatedImprovementsPerishedBySuperiorForce → returnsStipulatedImprovements)

def article1210_unrequiredAdditionTreatedAsGoodFaithDisbursement
    (emphyteutaMadeAddition underObligationToMakeAddition : Prop) : Prop :=
  emphyteutaMadeAddition ∧ ¬ underObligationToMakeAddition

def article1211_abandonmentAvailable (emphyteutaAlreadyRenounced
    fulfilledAllPastObligations immovableLeftFreeOfAllCharges : Prop) : Prop :=
  ¬ emphyteutaAlreadyRenounced ∧ fulfilledAllPastObligations ∧ immovableLeftFreeOfAllCharges

end QuebecLaw.Property

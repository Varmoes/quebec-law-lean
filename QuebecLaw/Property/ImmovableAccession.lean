namespace QuebecLaw.Property

def article956_ownerAccessionWithOthersMaterials
    (ownerMadeImprovement incorporatedMaterialsOfAnother : Prop) : Prop :=
  ownerMadeImprovement ∧ incorporatedMaterialsOfAnother

def article956_paymentOwed (valueAtIncorporation : Nat) : Nat := valueAtIncorporation

def article956_formerMaterialsOwnerMayRemove : Prop := False

def article956_formerMaterialsOwnerMustTakeBack : Prop := False

inductive ImmovableDisbursementKind where
  | necessary | useful | amenity

def article957_ownerAcquiresImprovementByAccession (possessorMadeImprovementOnImmovable : Prop)
    (_kind : ImmovableDisbursementKind) : Prop :=
  possessorMadeImprovementOnImmovable

def article958_necessaryDisbursementReimbursementRequired (necessaryDisbursement : Prop) : Prop :=
  necessaryDisbursement

def article958_netFruitsAndRevenues (fruitsAndRevenuesCollected productionCosts : Int) : Int :=
  fruitsAndRevenuesCollected - productionCosts

def article958_mayClaimOffsetForNetFruits (possessorInBadFaith : Prop) : Prop :=
  possessorInBadFaith

inductive AccessionReimbursementBasis where
  | cost | increaseInValue

def article959_compensationAmount (cost increaseInValue : Nat) : AccessionReimbursementBasis → Nat
  | .cost => cost
  | .increaseInValue => increaseInValue

def article959_goodFaithPaymentRequired (improvementStillExists : Prop) : Prop :=
  improvementStillExists

def article959_badFaithPaymentAvailable (improvementStillExists : Prop) : Prop :=
  improvementStillExists

def article959_badFaithOffsetAvailable (ownerElectsPayment fruitsAndRevenuesOwed : Prop) : Prop :=
  ownerElectsPayment ∧ fruitsAndRevenuesOwed

inductive BadFaithAccessionRemedy where
  | removalAndRestoration | retentionWithoutIndemnity | removalWithoutRestoration

def BadFaithAccessionRemedy.available
    (restorationPossible : Prop) : BadFaithAccessionRemedy → Prop
  | .removalAndRestoration => restorationPossible
  | .retentionWithoutIndemnity | .removalWithoutRestoration => ¬ restorationPossible

def article959_badFaithUsefulImprovementRemedy (restorationPossible : Prop) :
    BadFaithAccessionRemedy → Prop :=
  BadFaithAccessionRemedy.available restorationPossible

def article960_ownerMayCompelAcquisition
    (usefulDisbursementsCostly considerableProportionOfImmovableValue : Prop) : Prop :=
  usefulDisbursementsCostly ∧ considerableProportionOfImmovableValue

def article960_compelledAcquisitionPayment (immovableValue : Nat) : Nat := immovableValue

inductive GoodFaithAmenityDisposition where
  | removal | abandonment

def article961_ownerMayChooseDisposition (removalAdvantageous removalWithoutDamage : Prop) :
    GoodFaithAmenityDisposition → Prop
  | .removal => removalAdvantageous ∧ removalWithoutDamage
  | .abandonment => True

def article961_abandonmentReimbursement (cost increaseInValue : Nat) : Nat :=
  min cost increaseInValue

def article962_badFaithAmenityRemedy (restorationPossible : Prop) :
    BadFaithAccessionRemedy → Prop :=
  BadFaithAccessionRemedy.available restorationPossible

def article963_mayRetainUntilReimbursed (qualifyingAmountUnreimbursed possessorInGoodFaith : Prop) :
    ImmovableDisbursementKind → Prop
  | .necessary => qualifyingAmountUnreimbursed
  | .useful => qualifyingAmountUnreimbursed ∧ possessorInGoodFaith
  | .amenity => False

def article964_detainerGovernedByBadFaithDisbursementRules : Prop := True

def article964_detainerCanBeCompelledToAcquire : Prop := False

def article965_alluvionToRiparianOwner
    (depositOrIncrease onRiparianLandOfWatercourse gradual imperceptible : Prop) : Prop :=
  depositOrIncrease ∧ onRiparianLandOfWatercourse ∧ gradual ∧ imperceptible

inductive RecedingWaterLandAllocation where
  | bankOwner | state

def article966_recedingWaterLandAllocation
    (imperceptibleRecessionWithOppositeBankEncroachment accretionFromSea : Bool) :
    Option RecedingWaterLandAllocation :=
  if accretionFromSea then some .state
  else if imperceptibleRecessionWithOppositeBankEncroachment then some .bankOwner
  else none

def article966_oppositeBankClaimDenied
    (qualifyingRunningWaterRecession accretionFromSea : Prop) : Prop :=
  qualifyingRunningWaterRecession ∧ ¬ accretionFromSea

def article967_avulsedLandClaimGround
    (suddenForce largeAndRecognizablePart carriedToLowerLandOrOppositeBank originalOwner : Prop) :
    Prop :=
  suddenForce ∧ largeAndRecognizablePart ∧ carriedToLowerLandOrOppositeBank ∧ originalOwner

def article967_claimNotForfeited
    (receivingLandownerTookPossession oneYearFromThatPossessionExpired reclaimedInTime : Prop) :
    Prop :=
  (receivingLandownerTookPossession ∧ oneYearFromThatPossessionExpired) → reclaimedInTime

def article968_bedOwnerTakesIsland (islandFormedInBedOfWatercourse : Prop) : Prop :=
  islandFormedInBedOfWatercourse

def article969_riparianOwnerRetainsIsland
    (newBranchCutRiparianLandFormingIsland : Prop) : Prop :=
  newBranchCutRiparianLandFormingIsland

def article970_formerBedShare (watercourseAbandonedOldBedAndFormedNewBed
    ownerOfNewlyOccupiedLand : Prop) (totalLost claimantsLostArea formerBedArea allocatedShare : Nat) :
    Prop :=
  watercourseAbandonedOldBedAndFormedNewBed ∧ ownerOfNewlyOccupiedLand ∧
    0 < totalLost ∧ allocatedShare * totalLost = formerBedArea * claimantsLostArea

end QuebecLaw.Property

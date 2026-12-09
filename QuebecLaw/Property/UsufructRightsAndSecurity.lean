import QuebecLaw.Property.ImmovableAccession

namespace QuebecLaw.Property

def article1128DisposalPermitted
    (nonConsumablePropertyRapidlyDeterioratesWithUse prudentAndDiligentAdministration : Bool) :
    Bool :=
  nonConsumablePropertyRapidlyDeterioratesWithUse && prudentAndDiligentAdministration

def article1128RestitutionAtEnd (qualifyingDisposal usufructEnded : Bool)
    (valueAtDisposal : Nat) : Option Nat :=
  if qualifyingDisposal && usufructEnded then some valueAtDisposal else none

def article1129UsufructuaryTakesAttachedFruits
    (fruitsAttachedAtBeginning stillAttachedAtCessation : Bool) : Bool :=
  fruitsAttachedAtBeginning && !stillAttachedAtCessation

inductive UsufructParty where
  | usufructuary
  | bareOwner
  deriving Repr, DecidableEq

/-- The indemnity benefits whoever did the necessary work or incurred the
necessary expense. The applicable liable party is classified separately. -/
def article1129IndemnityOwed
    (personDidNecessaryWorkOrIncurredNecessaryExpense : Bool)
    (liableParty : UsufructParty) : Option UsufructParty :=
  if personDidNecessaryWorkOrIncurredNecessaryExpense then some liableParty else none

inductive Article1130Receipts where
  | nonDividendRevenue (accrualDayWithinUsufruct : Bool)
  | dividend (declaredDuringUsufruct : Bool)
  deriving Repr, DecidableEq

/-- The non-dividend branch concerns the accrual day, independent of payment and exigibility. -/
def article1130RevenueBelongsToUsufructuary : Article1130Receipts → Bool
  | .nonDividendRevenue accrualDayWithinUsufruct => accrualDayWithinUsufruct
  | .dividend declaredDuringUsufruct => declaredDuringUsufruct

inductive UsufructCapitalReceiptDuty where
  | receiveAndAccountAtEnd
  | receiveGiveAcquittanceAndAccountAtEnd
  deriving Repr, DecidableEq

/-- Accounts for exceptional gains to the bare owner at the end of the usufruct. -/
def article1131GainReceiptDuty (extraordinaryGainDerivedFromPropertyOwnership : Bool) :
    Option UsufructCapitalReceiptDuty :=
  if extraordinaryGainDerivedFromPropertyOwnership then some .receiveAndAccountAtEnd else none

def article1132ClaimReceiptDuty (claimSubjectToUsufructBecamePayableDuringUsufruct : Bool) :
    Option UsufructCapitalReceiptDuty :=
  if claimSubjectToUsufructBecamePayableDuringUsufruct then
    some .receiveGiveAcquittanceAndAccountAtEnd
  else none

def article1133MayExerciseCapitalIncreaseRight (party : UsufructParty) : Bool :=
  party == .bareOwner

def article1133UsufructExtendsToCapitalIncrease (capitalSubjectToUsufructIncreased : Bool) :
    Bool :=
  capitalSubjectToUsufructIncreased

def article1133AlienationProceedsReceiptDuty (bareOwnerAlienatedCapitalIncreaseRight : Bool) :
    Option UsufructCapitalReceiptDuty :=
  if bareOwnerAlienatedCapitalIncreaseRight then some .receiveAndAccountAtEnd else none

inductive Article1134VoteEffect where
  | ordinary
  | alterSubstanceOfPrincipalProperty
  | changeDestination
  | terminateLegalPersonEnterpriseOrGroup
  deriving Repr, DecidableEq

def article1134VoteHolder : Article1134VoteEffect → UsufructParty
  | .ordinary => .usufructuary
  | .alterSubstanceOfPrincipalProperty | .changeDestination | .terminateLegalPersonEnterpriseOrGroup =>
    .bareOwner

def article1134VotingAllocationInopposableToThirdPerson (assertedAgainstThirdPerson : Bool) :
    Bool :=
  assertedAgainstThirdPerson

inductive Article1135UsufructuaryAct where
  | transferUsufruct
  | leasePropertyIncludedInUsufruct
  deriving Repr, DecidableEq

def article1135ActPermitted (_act : Article1135UsufructuaryAct) : Bool :=
  true

/-- Enforcement concerns the rights of the creditor's own debtor and remains
subject to the rights of the other party. -/
def article1136CreditorMaySeizeAndSell (creditorsDebtor personWhoseRightsAreBeingSold : UsufructParty)
    (otherPartysRightsPreserved : Bool) : Bool :=
  creditorsDebtor == personWhoseRightsAreBeingSold && otherPartysRightsPreserved

/-- Necessary expenditures take the good-faith possessor reimbursement route. -/
def article1137_necessaryReimbursementOwed (necessaryDisbursementByUsufructuary : Prop) : Prop :=
  article958_necessaryDisbursementReimbursementRequired necessaryDisbursementByUsufructuary

inductive Article1138UsefulDisbursementDisposition where
  | retentionWithoutIndemnity
  | optionalRemovalAndRestoration
  deriving Repr, DecidableEq

def article1138UsefulDisbursementDisposition
    (usufructEnded usufructuaryElectsRemovalAndRestoration : Bool) :
    Option Article1138UsefulDisbursementDisposition :=
  if usufructEnded then
    some (if usufructuaryElectsRemovalAndRestoration then .optionalRemovalAndRestoration
          else .retentionWithoutIndemnity)
  else none

def article1138BareOwnerMayCompelRemovalOfUsefulImprovements : Bool :=
  false

def article1139FellingPermitted (repairsMaintenanceOrExploitationOfLand : Bool) : Bool :=
  repairsMaintenanceOrExploitationOfLand

def article1139MayDisposeOfTree (treeFellOrDiedNaturally : Bool) : Bool :=
  treeFellOrDiedNaturally

inductive Article1139DestroyedTrees where
  | ordinaryTrees
  | orchardOrSugarBushTrees (mostDestroyed : Bool)
  deriving Repr, DecidableEq

def article1139ReplacementRequired : Article1139DestroyedTrees → Bool
  | .ordinaryTrees => true
  | .orchardOrSugarBushTrees mostDestroyed => !mostDestroyed

def article1139ReplacementFollowsApplicableUsageOrCustom
    (replacementRequired compliesWithUsageOfPlaceOrOwnersCustom : Bool) : Bool :=
  !replacementRequired || compliesWithUsageOfPlaceOrOwnersCustom

inductive Article1140PlanApproval where
  | bareOwner
  | courtAfterFailureToObtainBareOwnerApproval
  | none
  deriving Repr, DecidableEq

inductive Article1140Operation where
  | agricultural
  | sylvicultural (planApprovedBeforeOperationsBegin : Article1140PlanApproval)
  deriving Repr, DecidableEq

/-- Land suitability is checked on a new operation. Both new and continued
operations must protect soil and forest regrowth. -/
def article1140OperationRequirementsMet (startingNewOperation landSuitableForOperation
    avoidsExhaustingSoil avoidsPreventingForestRegrowth : Bool)
    (operation : Article1140Operation) : Bool :=
  (!startingNewOperation || landSuitableForOperation) && avoidsExhaustingSoil &&
    avoidsPreventingForestRegrowth &&
    match operation with
    | .agricultural => true
    | .sylvicultural approval => approval != .none

def article1141MineralExtractionPermitted
    (forRepairOrMaintenanceOfLand extractionSourceOfOwnersIncomeBeforeUsufruct
      continuesInSameManner : Bool) : Bool :=
  forRepairOrMaintenanceOfLand ||
    (extractionSourceOfOwnersIncomeBeforeUsufruct && continuesInSameManner)

def article1142UsufructuaryInventoryRequired
    (constitutingPersonAlreadyMadeInventory exemptedUsufructuary successiveUsufruct : Bool) :
    Bool :=
  !constitutingPersonAlreadyMadeInventory && (!exemptedUsufructuary || successiveUsufruct)

def article1142OwnInventoryDutiesMet
    (usufructuaryMakesInventory inventoryAsAdministratorOfPropertyOfOthers
      usufructuaryPaysExpenses copyFurnishedToBareOwner : Bool) : Bool :=
  !usufructuaryMakesInventory ||
    (inventoryAsAdministratorOfPropertyOfOthers && usufructuaryPaysExpenses && copyFurnishedToBareOwner)

/-- Tests the inventory bar to compelled delivery. The relation between
this bar and an article 1142 exemption is assessed separately. -/
def article1143CompelledDeliveryBarApplies (qualifyingInventoryMade : Bool) : Bool :=
  !qualifyingInventoryMade

def article1144InitialSecurityRequired
    (sellerOrDonorReservedUsufruct unableToProvideSecurity constitutingPersonProvidedExemption :
      Bool) : Bool :=
  !sellerOrDonorReservedUsufruct && !unableToProvideSecurity && !constitutingPersonProvidedExemption

/-- A classified insurance policy or other security must guarantee performance
and be provided within the statutory 60-day period. -/
def article1144InitialSecurityTimely
    (qualifyingInsuranceOrOtherSecurityDaysFromOpening : Option Nat) : Bool :=
  match qualifyingInsuranceOrOtherSecurityDaysFromOpening with
  | none => false
  | some days => decide (days ≤ 60)

def article1144AdditionalSecurityRequired
    (obligationsIncreasedWhileUsufructLasts unableToProvideSecurity
      constitutingPersonProvidedExemption : Bool) : Bool :=
  obligationsIncreasedWhileUsufructLasts && !unableToProvideSecurity &&
    !constitutingPersonProvidedExemption

def article1145BareOwnerMaySeekSequestration
    (requiredSecurityNotFurnishedWithinApplicableTime : Bool) : Bool :=
  requiredSecurityNotFurnishedWithinApplicableTime

inductive Article1145SequestratorFunds where
  | sumsIncludedInUsufruct
  | proceedsOfSaleOfPerishableProperty
  | paymentsOfClaimsSubjectToUsufruct
  deriving Repr, DecidableEq

def article1145SequestratorInvestsAsSimpleAdministrator (_funds : Article1145SequestratorFunds) :
    Bool :=
  true

structure Article1146ForfeiturePeriod (Time : Type) where
  fromOpeningOfUsufruct : Time
  untilPerformance : Option Time
  deriving Repr, DecidableEq

/-- An unjustified delay in either required obligation deprives the usufructuary
of fruits and revenues from opening until performance. -/
def article1146FruitAndRevenueForfeiture
    (unjustifiedInventoryDelayOrSecurityDelay : Bool) (opening : Time)
    (performance : Option Time) : Option (Article1146ForfeiturePeriod Time) :=
  if unjustifiedInventoryDelayOrSecurityDelay then some ⟨opening, performance⟩ else none

end QuebecLaw.Property

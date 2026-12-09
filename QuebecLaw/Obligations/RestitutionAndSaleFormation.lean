import QuebecLaw.Obligations.CivilLiabilityAndDefenses

namespace QuebecLaw.Obligations

structure RestitutionPartyConduct where
  badFaith : Bool
  causeOfRestitutionDueToPartyFault : Bool
  deriving Repr

def RestitutionPartyConduct.triggersFaultOrBadFaithRule
    (conduct : RestitutionPartyConduct) : Bool :=
  conduct.badFaith || conduct.causeOfRestitutionDueToPartyFault

structure Article1701PropertyValues where
  atReceiptInCents : Nat
  atLossOrAlienationInCents : Nat
  atRestitutionInCents : Nat
  deriving Repr

inductive Article1701Indemnity where
  | none
  | received (amountInCents : Nat)
  | rightNotYetReceived
  deriving Repr, DecidableEq

inductive Article1701PropertyEvent where
  | alienation
  | totalLossWithoutSuperiorForce
  | perishedBySuperiorForce (wouldAlsoPerishWithCreditor : Bool) (indemnity : Article1701Indemnity)
  deriving Repr, DecidableEq

inductive Article1701RestitutionEffect where
  | returnValue (amountInCents : Nat)
  | excusedFromRestitutionButTransferApplicableIndemnity (indemnity : Article1701Indemnity)
  deriving Repr, DecidableEq

def article1701RestitutionEffect (conduct : RestitutionPartyConduct)
    (event : Article1701PropertyEvent) (values : Article1701PropertyValues) :
    Article1701RestitutionEffect :=
  let useHighest := conduct.triggersFaultOrBadFaithRule
  let ordinaryValue :=
    if useHighest then max values.atReceiptInCents
      (max values.atLossOrAlienationInCents values.atRestitutionInCents)
    else min values.atReceiptInCents
      (min values.atLossOrAlienationInCents values.atRestitutionInCents)
  match event with
  | .alienation | .totalLossWithoutSuperiorForce => .returnValue ordinaryValue
  | .perishedBySuperiorForce wouldAlsoPerish indemnity =>
    if !useHighest || wouldAlsoPerish then
      .excusedFromRestitutionButTransferApplicableIndemnity indemnity
    else .returnValue ordinaryValue

/-- Applies to a classified portion of partial loss in the returned property. -/
def article1702PartialLossIndemnityInCents (lossInCents : Nat)
    (resultsFromNormalUse : Bool) : Nat :=
  if resultsFromNormalUse then 0 else lossInCents

inductive Article1703DisbursementRule where
  | propertyBookGoodFaithPossessorRules
  | propertyBookBadFaithPossessorRules
  deriving Repr, DecidableEq

def article1703DisbursementRule (conduct : RestitutionPartyConduct) :
    Article1703DisbursementRule :=
  if conduct.triggersFaultOrBadFaithRule then .propertyBookBadFaithPossessorRules
  else .propertyBookGoodFaithPossessorRules

inductive Article1704FruitAndRevenueRule where
  | restitutionDebtorKeepsFruitsAndRevenuesAndBearsProductionCosts
  | returnFruitsAndRevenuesAfterCompensatingProductionCosts
  deriving Repr, DecidableEq

structure Article1704Effect where
  fruitAndRevenueRule : Article1704FruitAndRevenueRule
  indemnifiesEnjoymentDerived : Bool
  deriving Repr, DecidableEq

def article1704Effect (conduct : RestitutionPartyConduct)
    (enjoymentWasPrimaryObject propertySubjectToRapidDepreciation : Bool) : Article1704Effect :=
  if conduct.triggersFaultOrBadFaithRule then
    ⟨.returnFruitsAndRevenuesAfterCompensatingProductionCosts, true⟩
  else
    ⟨.restitutionDebtorKeepsFruitsAndRevenuesAndBearsProductionCosts,
      enjoymentWasPrimaryObject || propertySubjectToRapidDepreciation⟩

inductive Article1705CostAllocation where
  | borneByPartiesProportionallyWhereApplicable
  | firstPartyAlone
  | secondPartyAlone
  | bothMeetFaultOrBadFaithConditionNeedsAssessment
  deriving Repr, DecidableEq

def article1705CostAllocation (first second : RestitutionPartyConduct) :
    Article1705CostAllocation :=
  match first.triggersFaultOrBadFaithRule, second.triggersFaultOrBadFaithRule with
  | false, false => .borneByPartiesProportionallyWhereApplicable
  | true, false => .firstPartyAlone
  | false, true => .secondPartyAlone
  | true, true => .bothMeetFaultOrBadFaithConditionNeedsAssessment

inductive Article1706Party where
  | minor
  | adultUnderTutorship
  | adultUnderProtectionMandate
  | outsideProtectedCategories
  deriving Repr, DecidableEq

inductive Article1706Effect where
  | limitedToProvedRetainedEnrichment (amountInCents : Nat)
  | claimantMustProveRetainedEnrichment
  | fullRestitutionMayBeRequired
  | outsideSpecialLimitation
  deriving Repr, DecidableEq

/-- The supplied degree is the person's own fault that made restitution impossible. -/
def article1706Effect (party : Article1706Party) (provedRetainedEnrichmentInCents : Option Nat)
    (faultThatRenderedRestitutionImpossible : Option CivilFaultDegree) : Article1706Effect :=
  match party with
  | .outsideProtectedCategories => .outsideSpecialLimitation
  | .minor | .adultUnderTutorship | .adultUnderProtectionMandate =>
    if faultThatRenderedRestitutionImpossible.any CivilFaultDegree.isIntentionalOrGross then
      .fullRestitutionMayBeRequired
    else
      match provedRetainedEnrichmentInCents with
      | none => .claimantMustProveRetainedEnrichment
      | some amount => .limitedToProvedRetainedEnrichment amount

inductive Article1707Act where
  | alienationByOnerousTitle (thirdPersonInGoodFaith : Bool)
  | alienationByGratuitousTitle (prescriptionAllowsOpposability : Bool)
  | otherAct (thirdPersonInGoodFaith : Bool)
  deriving Repr, DecidableEq

/-- The act is assessed against the person to whom restitution is owed. -/
def Article1707Act.isOpposable (act : Article1707Act) : Bool :=
  match act with
  | .alienationByOnerousTitle goodFaith | .otherAct goodFaith => goodFaith
  | .alienationByGratuitousTitle prescriptionAllows => prescriptionAllows

inductive Article1708Subject where
  | ownershipOfProperty
  | dismembermentOfOwnership
  | otherRightHeldBySeller
  | outsideSpecifiedTransfer
  deriving Repr, DecidableEq

/-- The buyer's obligation is to pay a price in money for the transfer. -/
def article1708MeetsSaleDefinition (subject : Article1708Subject)
    (contractTransfersSubjectToBuyer buyerObligatedToPayMoneyPrice : Bool) : Bool :=
  (subject != .outsideSpecifiedTransfer) && contractTransfersSubjectToBuyer &&
    buyerObligatedToPayMoneyPrice

inductive Article1709Role where
  | chargedWithSaleOfAnothersProperty
  | administrator (authorizationUnderArticle1312Applies : Bool)
  | supervisesAdministration
  | outsideCoveredRoles
  deriving Repr, DecidableEq

/-- Applies to acquisition of the relevant property, directly or through an intermediary. -/
def Article1709Role.acquisitionBarred (role : Article1709Role) : Bool :=
  match role with
  | .chargedWithSaleOfAnothersProperty | .supervisesAdministration => true
  | .administrator authorized => !authorized
  | .outsideCoveredRoles => false

def Article1709Role.ownPropertySaleBarred (role : Article1709Role)
    (priceFromPropertyOrPatrimonyAdministeredOrSupervised : Bool) : Bool :=
  role.acquisitionBarred && priceFromPropertyOrPatrimonyAdministeredOrSupervised

/-- This bar concerns an application by a person acting in a covered role in the relevant sale. -/
def Article1709Role.barredFromSeekingAnnulment (role : Article1709Role) : Bool :=
  match role with
  | .chargedWithSaleOfAnothersProperty | .administrator _ | .supervisesAdministration => true
  | .outsideCoveredRoles => false

def article1710PromiseEquivalentToSale (promiseOfSale delivery actualPossession : Bool) : Bool :=
  promiseOfSale && delivery && actualPossession

theorem article1710_promiseEquivalentToSale_iff (promise delivery possession : Bool) :
    article1710PromiseEquivalentToSale promise delivery possession = true ↔
      promise = true ∧ delivery = true ∧ possession = true := by
  simp [article1710PromiseEquivalentToSale, and_assoc]

def article1711PresumedPaymentOnAccount (sumPaidOnOccasionOfPromiseOfSale
    contractStipulatesOtherwise : Bool) : Bool :=
  sumPaidOnOccasionOfPromiseOfSale && !contractStipulatesOtherwise

/-- Applies to the beneficiary of a promise on failure by either promisor to execute title. -/
def article1712BeneficiaryMayObtainJudgmentInLieuOfTitle (isBeneficiaryOfPromise
    promisorFailedToExecuteTitle : Bool) : Bool :=
  isBeneficiaryOfPromise && promisorFailedToExecuteTitle

end QuebecLaw.Obligations

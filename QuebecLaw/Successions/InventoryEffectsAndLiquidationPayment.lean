import QuebecLaw.Successions.Acceptance

namespace QuebecLaw.Successions

inductive Article796InventoryNoticeRecipient where
  | heir
  | successorWhoHasNotOpted
  | legateeByParticularTitle
  | creditor (known : Bool)
  deriving Repr, DecidableEq

def article796NoticeOfRegistrationAndConsultationPlaceRequired :
    Article796InventoryNoticeRecipient → Bool
  | .heir | .successorWhoHasNotOpted | .legateeByParticularTitle => true
  | .creditor known => known

def article796CopyOfInventoryRequired (recipient : Article796InventoryNoticeRecipient)
    (copyCanEasilyBeSent : Bool) : Bool :=
  article796NoticeOfRegistrationAndConsultationPlaceRequired recipient && copyCanEasilyBeSent

inductive Article797InventoryParticipant where
  | successionCreditor
  | heir
  | successor
  | legateeByParticularTitle
  deriving Repr, DecidableEq

inductive Article797InventoryAction where
  | contestInventoryOrItem
  | agreeToRevision
  | requestNewInventory
  deriving Repr, DecidableEq

def article797InventoryActionAvailable (_participant : Article797InventoryParticipant)
    (_action : Article797InventoryAction) : Bool :=
  true

def article798ExistingInventoryRequirementsMet
    (inventoryMadeByHeirOrOtherInterestedPerson liquidatorVerifiedInventory
      closureNoticeRegistered allRequiredPersonsInformed : Bool) : Bool :=
  !inventoryMadeByHeirOrOtherInterestedPerson ||
    (liquidatorVerifiedInventory && closureNoticeRegistered && allRequiredPersonsInformed)

def article799ExemptionPermitted (allHeirsAndSuccessorsConsented : Bool) : Bool :=
  allHeirsAndSuccessorsConsented

/-- An heir, including a successor made heir by the consent, can be liable
beyond the value taken when the inventory exemption has been granted. -/
def article799HeirLiableBeyondValueTaken
    (exemptionFromInventoryGranted allHeirsAndSuccessorsConsented : Bool) : Bool :=
  exemptionFromInventoryGranted && article799ExemptionPermitted allHeirsAndSuccessorsConsented

/-- The six-month period and succeeding 60-day deadline are assessed as in
article 640. This rule applies to heirs and gives the distinct liability effect. -/
def article800HeirLiableBeyondValueTaken
    (heirKnewOfRefusalOrNeglect heirMadeInventoryOrSoughtOrderOrReplacementInTime
      sixtyDaysAfterSixMonthDeliberationPeriodElapsed : Bool) : Bool :=
  article640AcceptancePresumed heirKnewOfRefusalOrNeglect
    heirMadeInventoryOrSoughtOrderOrReplacementInTime sixtyDaysAfterSixMonthDeliberationPeriodElapsed

inductive Article801Mingling where
  | beforeInventory (alreadyMingledBeforeDeath : Bool)
  | afterInventoryBeforeEndOfLiquidation (valueOfMingledProperty : Nat)
  | other
  deriving Repr, DecidableEq

inductive Article801Liability where
  | noSpecialLiabilityEstablished
  | liableBeyondValueTaken
  | personallyLiableUpToMingledValue (value : Nat)
  deriving Repr, DecidableEq

def article801Liability : Article801Mingling → Article801Liability
  | .beforeInventory false => .liableBeyondValueTaken
  | .afterInventoryBeforeEndOfLiquidation value => .personallyLiableUpToMingledValue value
  | .beforeInventory true | .other => .noSpecialLiabilityEstablished

def article802LiquidatorActsAsSimpleAdministrator (propertyBelongsToSuccession : Bool) : Bool :=
  propertyBelongsToSuccession

def article803WillSearchRequired (actingAsLiquidator : Bool) : Bool :=
  actingAsLiquidator

def article803MustArrangeVerificationAndExecution (deceasedMadeWill : Bool) : Bool :=
  deceasedMadeWill

inductive Article804SuccessionPropertyClass where
  | perishableRapidlyDepreciatingOrCostlyToPreserveMovable
  | otherProperty (heirsConsented courtAuthorized : Bool)
  deriving Repr, DecidableEq

def article804AlienationPermitted
    (realizationNecessaryToPayDebtsOrParticularLegacies : Bool)
    (propertyClass : Article804SuccessionPropertyClass) : Bool :=
  realizationNecessaryToPayDebtsOrParticularLegacies &&
    match propertyClass with
    | .perishableRapidlyDepreciatingOrCostlyToPreserveMovable => true
    | .otherProperty consent authorized => consent || authorized

inductive Article805LiquidatorAdHoc where
  | ministerOfRevenueByOffice
  | personDesignatedByHeirsOrCourt
  deriving Repr, DecidableEq

def article805NoticeToMinisterRequired (liquidatorHasActionAgainstSuccession : Bool) : Bool :=
  liquidatorHasActionAgainstSuccession

def article805AdHocAppointment (liquidatorHasActionAgainstSuccession
    heirsOrCourtDesignatedAnotherPerson : Bool) : Option Article805LiquidatorAdHoc :=
  if liquidatorHasActionAgainstSuccession then some (
    if heirsOrCourtDesignatedAnotherPerson then .personDesignatedByHeirsOrCourt
    else .ministerOfRevenueByOffice)
  else none

def article806AnnualAccountDue
    (liquidationExtendsBeyondOneYear endOfFirstYearOrLaterAnnualAccountDue
      recipientUnpaidHeirCreditorOrParticularLegatee : Bool) : Bool :=
  liquidationExtendsBeyondOneYear && endOfFirstYearOrLaterAnnualAccountDue &&
    recipientUnpaidHeirCreditorOrParticularLegatee

inductive Article807AdvanceRecipient where
  | supportCreditor
  | heir
  | particularLegateeOfMoney
  deriving Repr, DecidableEq

/-- An authorized advance is imputed to the recipient's share. -/
def article807AdvancePermitted (successionManifestlySolvent
    verifiedAllCreditorsAndParticularLegateesCanBePaid : Bool)
    (_recipient : Article807AdvanceRecipient) : Bool :=
  successionManifestlySolvent && verifiedAllCreditorsAndParticularLegateesCanBePaid

def article807ShareRemainingAfterAdvance (recipientsShare advancePaid : Nat) : Nat :=
  recipientsShare - advancePaid

inductive Article808PaymentItem where
  | knownCreditorOrParticularLegatee (presented : Bool)
  | ordinaryUtilityBill
  | outstandingTermDebt (dueOrPayableUnderAgreedTerms : Bool)
  deriving Repr, DecidableEq

def article808MustPay (propertySufficientForAllCreditorsAndParticularLegatees
    provisionForAnyClaimsInProceedingsMet : Bool) (item : Article808PaymentItem) : Bool :=
  propertySufficientForAllCreditorsAndParticularLegatees && provisionForAnyClaimsInProceedingsMet &&
    match item with
    | .knownCreditorOrParticularLegatee presented => presented
    | .ordinaryUtilityBill => true
    | .outstandingTermDebt due => due

inductive Article809PatrimonialClaim where
  | survivingSpousesCompensatoryAllowance
  | otherClaimFromMarriedCivilUnionOrParentalUnionPatrimonialLiquidation
  deriving Repr, DecidableEq

inductive Article809AssessmentSource where
  | agreementOfHeirsParticularLegateesAndSpouse
  | courtDetermination
  deriving Repr, DecidableEq

/-- A covered claim is paid as another succession debt, subject to its
determination by agreement or, in default, by the court. -/
def article809AssessmentSource (_claim : Article809PatrimonialClaim)
    (heirsParticularLegateesAndSpouseAgreed : Bool) : Article809AssessmentSource :=
  if heirsParticularLegateesAndSpouseAgreed then .agreementOfHeirsParticularLegateesAndSpouse
  else .courtDetermination

inductive Article810PaymentClass where
  | ordinaryUtilityBill
  | urgentDebt
  | otherDebtOrParticularLegacy
  deriving Repr, DecidableEq

/-- This tests the waiting-period bar alone. The statutory period is measured
from registration of inventory closure or from the inventory exemption. -/
def article810WaitingPeriodBarApplies (successionManifestlySolvent
    sixtyDayPeriodExpired circumstancesRequireEarlierPayment : Bool)
    (item : Article810PaymentClass) : Bool :=
  !successionManifestlySolvent && !sixtyDayPeriodExpired &&
    !(circumstancesRequireEarlierPayment && item != .otherDebtOrParticularLegacy)

def article811InsufficiencyPaymentBarApplies
    (successionPropertyInsufficient fullStatementPrepared interestedPersonsNotified
      courtHomologatedPaymentProposal reserveNecessary reserveProvided : Bool) : Bool :=
  successionPropertyInsufficient &&
    !(fullStatementPrepared && interestedPersonsNotified && courtHomologatedPaymentProposal &&
      (!reserveNecessary || reserveProvided))

structure SuccessionPaymentFraction where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- Apportion a creditor's assessed claim within a class. A zero class total
does not define a proportional payment. -/
def article812ClassPayment (availableForClass claimantAmount totalClaimsInClass : Nat) :
    Option SuccessionPaymentFraction :=
  if totalClaimsInClass == 0 || totalClaimsInClass < claimantAmount then none
  else some ⟨min availableForClass totalClaimsInClass * claimantAmount, totalClaimsInClass⟩

structure Article812PaymentClassAmounts where
  paidPriorOrHypothecaryClaims : Nat
  paidOtherNonSupportClaims : Nat
  paidSupportClaims : Nat
  availableForParticularLegacies : Nat
  deriving Repr, DecidableEq

/-- Claims are assessed under the payment proposal. This computes aggregate
availability by class. Ranking within the first class is assessed separately. -/
def article812PaymentByClass (estateProperty priorOrHypothecaryClaims otherNonSupportClaims
    supportClaims : Nat) : Article812PaymentClassAmounts :=
  let paidPrior := min estateProperty priorOrHypothecaryClaims
  let afterPrior := estateProperty - paidPrior
  let paidOther := min afterPrior otherNonSupportClaims
  let afterOther := afterPrior - paidOther
  let paidSupport := min afterOther supportClaims
  ⟨paidPrior, paidOther, paidSupport, afterOther - paidSupport⟩

inductive Article813LegacyPriority where
  | nonPreferredAndNotCertainDeterminate
  | certainDeterminateWithoutPreference
  | preferredUnderWill
  deriving Repr, DecidableEq

def article813MayAlienateOrReduceParticularLegacy (otherPropertyInsufficientForDebts : Bool) :
    Bool :=
  otherPropertyInsufficientForDebts

/-- Without agreement, ordinary nonpreferred legacies are reduced first, then
subjects of certain determinate legacies, then those with preference. -/
def article813DefaultReductionStage : Article813LegacyPriority → Nat
  | .nonPreferredAndNotCertainDeterminate => 1
  | .certainDeterminateWithoutPreference => 2
  | .preferredUnderWill => 3

def article813AgreedOrderAndProportionsApply (legateesAgreed : Bool) : Bool :=
  legateesAgreed

/-- For a class undergoing proportional reduction under the default order.
The required reduction is capped at the class value. -/
def article813ProportionalReduction (shortfall legacyValue totalValueOfReducedClass : Nat) :
    Option SuccessionPaymentFraction :=
  article812ClassPayment shortfall legacyValue totalValueOfReducedClass

inductive Article813LegateeAlternative where
  | agreementOnDifferentSettlement
  | returnLegacy
  | returnEquivalentValue
  deriving Repr, DecidableEq

def article813LegateeAlternativeAvailable (_alternative : Article813LegateeAlternative)
    (applicableAgreementOrReturnMade : Bool) : Bool :=
  applicableAgreementOrReturnMade

end QuebecLaw.Successions

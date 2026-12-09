namespace QuebecLaw.Obligations

/-- Amounts are assessed at registration of the prior notice in the same unit. -/
def article2778CourtAuthorizationRequired
    (securedObligation dischargedByPriorNoticeRegistration : Nat)
    (personSubjectToRightSurrenderedVoluntarily : Bool) : Bool :=
  !personSubjectToRightSurrenderedVoluntarily &&
    decide (0 < securedObligation) && decide (securedObligation ≤ 2 * dischargedByPriorNoticeRegistration)

inductive TakingInPaymentSaleRequester where
  | debtor
  | laterRankingHypothecaryCreditor
  deriving Repr, DecidableEq

structure Article2779SaleDemandFacts where
  requester : TakingInPaymentSaleRequester
  withinSurrenderPeriod : Bool
  noticePreviouslyRegistered : Bool
  noticeServedOnRequiredPersons : Bool
  registrationDeclaredAsRequired : Bool
  creditorCostsReimbursed : Bool
  necessarySaleAmountsAdvanced : Bool
  securityForFullPaymentFurnished : Bool
  deriving Repr

/-- The request can seek a creditor sale or a sale under judicial authority.
This check applies the later-ranking creditors' security requirement; it does not
resolve whether the sale route affects that requirement. -/
def Article2779SaleDemandFacts.meetsRequirements (facts : Article2779SaleDemandFacts) : Bool :=
  facts.withinSurrenderPeriod && facts.noticePreviouslyRegistered &&
    facts.noticeServedOnRequiredPersons && facts.registrationDeclaredAsRequired &&
    facts.creditorCostsReimbursed && facts.necessarySaleAmountsAdvanced &&
    (facts.requester != .laterRankingHypothecaryCreditor || facts.securityForFullPaymentFurnished)

inductive Article2780SaleDemandOutcome where
  | noQualifyingSaleDemand
  | enforcingCreditorMustSell
  | noticeRegisteringCreditorsPaid
  | courtAuthorizedTakingInPaymentOnConditions
  deriving Repr, DecidableEq

def article2780SaleDemandOutcome (requester : TakingInPaymentSaleRequester)
    (qualifyingDemand paysLaterRankingNoticeRegisteringCreditors
      courtAuthorizesTakingOnDebtorDemand : Bool) : Article2780SaleDemandOutcome :=
  if !qualifyingDemand then .noQualifyingSaleDemand
  else
    match requester with
    | .laterRankingHypothecaryCreditor =>
      if paysLaterRankingNoticeRegisteringCreditors then .noticeRegisteringCreditorsPaid
      else .enforcingCreditorMustSell
    | .debtor =>
      if courtAuthorizesTakingOnDebtorDemand then .courtAuthorizedTakingInPaymentOnConditions
      else .enforcingCreditorMustSell

/-- The court may then permit the notice registrant or another designee to sell. -/
def article2780CourtMayAuthorizeAlternateSeller
    (creditorRequiredToSell creditorFailedToAct : Bool) : Bool :=
  creditorRequiredToSell && creditorFailedToAct

inductive Article2781OwnershipTitle where
  | surrenderJudgment
  | voluntaryActAcceptedByCreditor
  deriving Repr, DecidableEq

/-- Other prerequisites, including any court authorization under article 2778,
are assumed. -/
def article2781TakingInPaymentTitle
    (unremediedDefaultOrUnmadePaymentWithinSurrenderTime qualifyingSaleDemand : Bool)
    (title : Option Article2781OwnershipTitle) : Option Article2781OwnershipTitle :=
  if unremediedDefaultOrUnmadePaymentWithinSurrenderTime && !qualifyingSaleDemand then title
  else none

def article2782SecuredObligationExtinguished (propertyTakenInPayment : Bool) : Bool :=
  propertyTakenInPayment

/-- The bar covers recovery of the payment and subrogation against the former debtor. -/
def article2782RecoveryAndSubrogationBarred
    (propertyTakenInPayment paidPreferredPriorOrHypothecaryCreditor : Bool) : Bool :=
  propertyTakenInPayment && paidPreferredPriorOrHypothecaryCreditor

/-- Ownership by taking in payment relates back to registration of prior notice. -/
def article2783OwnershipEffectiveDate (propertyTakenInPayment : Bool)
    (priorNoticeRegistrationDate : Date) : Option Date :=
  if propertyTakenInPayment then some priorNoticeRegistrationDate else none

def article2783HypothecRemoved (hypothecPublishedAfterTakingCreditorsHypothec : Bool) : Bool :=
  hypothecPublishedAfterTakingCreditorsHypothec

def article2783LaterRealRightInopposable
    (rightCreatedAfterRegistrationOfPriorNotice takingCreditorConsented : Bool) : Bool :=
  rightCreatedAfterRegistrationOfPriorNotice && !takingCreditorConsented

inductive HypothecCreditorSaleMethod where
  | agreement
  | tenders
  | auction
  deriving Repr, DecidableEq

def article2784CreditorSalePermitted
    (hypothecOnEnterpriseProperty priorNoticeFiledOfIntendedCreditorSale propertySurrendered : Bool)
    (_method : HypothecCreditorSaleMethod) : Bool :=
  hypothecOnEnterpriseProperty && priorNoticeFiledOfIntendedCreditorSale && propertySurrendered

def article2785SaleDutiesMet
    (withoutUnnecessaryDelay commerciallyReasonablePrice bestInterestOfPersonSubjectToRight :
      Bool) : Bool :=
  withoutUnnecessaryDelay && commerciallyReasonablePrice && bestInterestOfPersonSubjectToRight

def article2785GroupingOptionAvailable (numberOfProperties : Nat) : Bool :=
  decide (2 ≤ numberOfProperties)

def article2786ActedAndDisclosedAsRequired
    (actedInOwnersName disclosedCapacityToAcquirerAtSale : Bool) : Bool :=
  actedInOwnersName && disclosedCapacityToAcquirerAtSale

inductive HypothecTenderCallForm where
  | invitation
  | publicCall
  deriving Repr, DecidableEq

def article2787TenderCallRequirementMet (_form : HypothecTenderCallForm)
    (informationSufficientForInterestedPersonToOfferAtProperTimeAndPlace : Bool) : Bool :=
  informationSufficientForInterestedPersonToOfferAtProperTimeAndPlace

def article2787MustAcceptHighestOffer
    (highestOfferExists conditionsMakeLowerOfferMoreAdvantageous highestPriceCommerciallyReasonable :
      Bool) : Bool :=
  highestOfferExists && !conditionsMakeLowerOfferMoreAdvantageous &&
    highestPriceCommerciallyReasonable

structure Article2788AuctionFacts where
  heldAtDateTimeAndPlaceInNotice : Bool
  noticeServedOnPersonSubjectToRightAndGrantor : Bool
  notifiedOtherCreditorsWithPublishedRights : Bool
  interestedPersonRequestedUpdates : Bool
  requestingInterestedPersonInformed : Bool
  deriving Repr

def Article2788AuctionFacts.requirementsMet (facts : Article2788AuctionFacts) : Bool :=
  facts.heldAtDateTimeAndPlaceInNotice && facts.noticeServedOnPersonSubjectToRightAndGrantor &&
    facts.notifiedOtherCreditorsWithPublishedRights &&
    (!facts.interestedPersonRequestedUpdates || facts.requestingInterestedPersonInformed)

structure Article2789SaleDistribution where
  paidExerciseCosts : Nat
  paidPrecedingClaims : Nat
  paidEnforcingClaim : Nat
  surplus : Nat
  creditorBalanceOwedByDebtor : Nat
  deriving Repr, DecidableEq

/-- Preceding claims are supplied as an assessed aggregate. This model computes
only the statutory order between classes and the enforcing creditor's balance. -/
def article2789SaleDistribution (proceeds exerciseCosts precedingClaims enforcingClaim : Nat) :
    Article2789SaleDistribution :=
  let paidCosts := min proceeds exerciseCosts
  let afterCosts := proceeds - paidCosts
  let paidPreceding := min afterCosts precedingClaims
  let afterPreceding := afterCosts - paidPreceding
  let paidEnforcing := min afterPreceding enforcingClaim
  ⟨paidCosts, paidPreceding, paidEnforcing, afterPreceding - paidEnforcing,
    exerciseCosts - paidCosts + (enforcingClaim - paidEnforcing)⟩

inductive Article2789AccountingRecipient where
  | clerkOfCompetentCourt
  | ownerWithinTenDays
  deriving Repr, DecidableEq

/-- The same recipient receives the amount remaining after imputation. -/
def article2789AccountingRecipient (otherCreditorsHaveRightsToAssert : Bool) :
    Article2789AccountingRecipient :=
  if otherCreditorsHaveRightsToAssert then .clerkOfCompetentCourt else .ownerWithinTenDays

inductive Article2790RealRight where
  | preExisting (sellingCreditorsHypothecOrPrecedingClaim : Bool)
  | createdAfterPriorNoticeRegistration (acquirerConsented : Bool)
  deriving Repr, DecidableEq

def Article2790RealRight.opposableToAcquirer : Article2790RealRight → Bool
  | .preExisting excluded => !excluded
  | .createdAfterPriorNoticeRegistration consented => consented

end QuebecLaw.Obligations

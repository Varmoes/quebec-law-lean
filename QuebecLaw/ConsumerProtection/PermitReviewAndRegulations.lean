namespace QuebecLaw.ConsumerProtection.PermitReviewAndRegulations

/-- Section 329.1. Suspension or cancellation on Société recommendation. -/
def dealerOrRecyclerPermitSanctionAvailable (holdsDealerOrRecyclerPermit societeRecommended foundGuiltyOfOccupationRelatedHighwaySafetyCodeOffence pardoned : Prop) : Prop :=
  holdsDealerOrRecyclerPermit ∧ societeRecommended ∧ foundGuiltyOfOccupationRelatedHighwaySafetyCodeOffence ∧ ¬ pardoned

/-- Section 329.2. Conditional continuation for specified period. -/
def conditionalPermitMaintenanceAvailable (presidentDecidedDealerOrRecyclerSuspensionOrCancellation specifiedConditions specifiedPeriod : Prop) : Prop :=
  presidentDecidedDealerOrRecyclerSuspensionOrCancellation ∧ specifiedConditions ∧ specifiedPeriod

/-- Section 329.3. Return and confiscation of suspended or cancelled permits. -/
def permitSurrenderComplies (dealerOrRecyclerPermitSuspendedOrCancelled presidentRequested returnImmediate : Prop) : Prop :=
  dealerOrRecyclerPermitSuspendedOrCancelled ∧ presidentRequested → returnImmediate

/-- Section 330. Québec business establishment. -/
def permitHolderEstablishmentComplies (establishmentInQuebec establishmentInImmovableWhereHolderDoesBusiness : Prop) : Prop :=
  establishmentInQuebec ∧ establishmentInImmovableWhereHolderDoesBusiness

/-- Section 331. Fifteen-day notice of relevant changes. -/
def changeNotificationComplies (coveredChange notifiedPresident : Prop) (daysAfterChange : Nat) : Prop :=
  coveredChange → notifiedPresident ∧ daysAfterChange ≤ 15

/-- Section 332. Application misrepresentation as sanction ground. -/
def applicationMisrepresentationGroundApplies (permitApplication misrepresentedOrDistortedImportantFact : Prop) : Prop :=
  permitApplication ∧ misrepresentedOrDistortedImportantFact

/-- Section 333. Pre-decision notice and opportunity to make observations. -/
def adversePermitPriorNoticeComplies (adversePermitDecision writtenNoticeUnderJ3Section5 : Prop) (daysAllowedForObservations : Nat) : Prop :=
  adversePermitDecision → writtenNoticeUnderJ3Section5 ∧ 10 ≤ daysAllowedForObservations

/-- Section 334. Reasons and written notification. -/
def adversePermitDecisionNotificationComplies (adversePermitDecision reasonsGiven writtenDecisionNoticeToPerson : Prop) : Prop :=
  adversePermitDecision → reasonsGiven ∧ writtenDecisionNoticeToPerson

/-- Section 335. Ordinary two-year permit and shorter term. -/
def permitTermComplies (shorterPeriodJustifiedByPublicInterestOrAdministration : Prop) (termMonths : Nat) : Prop :=
  termMonths = 24 ∨ (0 < termMonths ∧ termMonths < 24 ∧ shorterPeriodJustifiedByPublicInterestOrAdministration)

/-- Section 336. Business continuation under same permit and security. -/
def bankruptcyContinuationApplies (holderBankrupt trusteeContinuesBusiness : Prop) : Prop :=
  holderBankrupt ∧ trusteeContinuesBusiness

/-- Section 337. Transfer exception on death. -/
def permitTransferAvailable (holderDied presidentAuthorized dutiesPaid applicableConditionsMet : Prop) : Prop :=
  holderDied ∧ presidentAuthorized ∧ dutiesPaid ∧ applicableConditionsMet

/-- Section 338. Ordinary security payment priority. -/
def ordinarySecurityRegimeApplies (securityOtherThanDealerOrRecycler regulatoryConditionsMet : Prop) : Prop :=
  securityOtherThanDealerOrRecycler ∧ regulatoryConditionsMet

/-- Section 338.1. Dealer or recycler security priority and restrictions. -/
def vehicleTradeSecurityRegimeApplies (dealerOrRecyclerSecurity regulatoryConditionsMet : Prop) : Prop :=
  dealerOrRecyclerSecurity ∧ regulatoryConditionsMet


/-- Section 335. A qualifying pending renewal keeps the existing permit in force. -/
def permitRemainsInForcePendingRenewal (renewalAppliedFor presidentDecidedRenewal : Prop) :
    Prop :=
  renewalAppliedFor ∧ ¬ presidentDecidedRenewal

inductive SecurityPayment where
  | consumerClaim
  | trueOwnerReimbursement
  | stolenVehicleValue
  | fine
  | monetaryAdministrativePenalty
  deriving DecidableEq

/-- Sections 338 and 338.1. Each list records the required order, subject to regulatory terms. -/
def securityPriority (vehicleDealerOrRecycler : Bool) : List SecurityPayment :=
  if vehicleDealerOrRecycler then
    [.consumerClaim, .trueOwnerReimbursement, .stolenVehicleValue, .fine,
      .monetaryAdministrativePenalty]
  else [.consumerClaim, .fine, .monetaryAdministrativePenalty]

/-- Section 338.1(b). Certain sale and lease interests exclude recourse against the surety. -/
def trueOwnerRecourseBarred
    (transfereeOfReservedTitleSaleOrLongTermLease
      dealerSellerRetainingTitleOrLongTermLessor : Prop) : Prop :=
  transfereeOfReservedTitleSaleOrLongTermLease ∨ dealerSellerRetainingTitleOrLongTermLessor

end QuebecLaw.ConsumerProtection.PermitReviewAndRegulations

namespace QuebecLaw.ConsumerProtection.OversightAndPermits

/-- Section 251. No charge for cashing public payment orders. -/
def publicPaymentCashingChargeProhibited (consumerCharged exchangingOrCashing qualifyingPublicPaymentOrder : Prop) : Prop :=
  consumerCharged ∧ exchangingOrCashing ∧ qualifyingPublicPaymentOrder

/-- Section 251.1. Credit card hold disclosure and regulatory limits. -/
def creditCardHoldComplies (holdsAmountBeforeCardPayment disclosedAmountReasonDurationBeforeTransaction regulatoryLimitsRespected : Prop) : Prop :=
  holdsAmountBeforeCardPayment → disclosedAmountReasonDurationBeforeTransaction ∧ regulatoryLimitsRespected

/-- Section 251.2. Protection against reporting exercise of consumer rights. -/
def adverseReportingProhibited (recipientIsPersonalInformationAgent reportedQualifyingCancellationOrResiliation reportedUnfavourableInformationAboutCancelledAmount reportedNonpaymentAfterSpecifiedCourtSuspension : Prop) : Prop :=
  recipientIsPersonalInformationAgent ∧ (reportedQualifyingCancellationOrResiliation ∨ reportedUnfavourableInformationAboutCancelledAmount ∨ reportedNonpaymentAfterSpecifiedCourtSuspension)

/-- Section 252. Advertising activities for specified sections. -/
def advertisingDefinitionMet (preparesUsesDistributesPublishesBroadcasts causesDistributionPublicationOrBroadcast : Prop) : Prop :=
  preparesUsesDistributesPublishesBroadcasts ∨ causesDistributionPublicationOrBroadcast

/-- Section 253. Presumption of non-agreement or lower price. -/
def consumerDecisionPresumptionApplies (merchantManufacturerOrAdvertiser prohibitedPractice immovableSaleLeaseOrConstruction enumeratedProhibitedPractice : Prop) : Prop :=
  merchantManufacturerOrAdvertiser ∧ prohibitedPractice ∧ (immovableSaleLeaseOrConstruction ∨ enumeratedProhibitedPractice)

/-- Section 254. Pre-contract funds in trust until specified event. -/
def preContractMoneyHeldInTrust (merchantReceivedConsumerFundsBeforeContract consumerRepaidOnDemand contractMade : Prop) : Prop :=
  merchantReceivedConsumerFundsBeforeContract ∧ ¬ (consumerRepaidOnDemand ∨ contractMade)

/-- Section 255. Trust for payments under section 56. -/
def itinerantContractMoneyHeldInTrust (moneyCollectedUnderSection56 cancellationPeriodExpired contractCancelledUnder59FirstParagraph : Prop) : Prop :=
  moneyCollectedUnderSection56 ∧ ¬ (cancellationPeriodExpired ∨ contractCancelledUnder59FirstParagraph)

/-- Section 256. Trust until deferred principal performance. -/
def delayedPerformanceMoneyHeldInTrust (moneyCollectedFromConsumer contractProvidesPerformanceAfterMoreThanTwoMonths principalObligationPerformed : Prop) : Prop :=
  moneyCollectedFromConsumer ∧ contractProvidesPerformanceAfterMoreThanTwoMonths ∧ ¬ principalObligationPerformed

/-- Section 257. Single trust account and notification. -/
def ordinaryTrustAccountComplies (qualifyingDepositInstitution accountLocationAndNumberNotifiedUponOpening : Prop) (trustAccountCount : Nat) : Prop :=
  qualifyingDepositInstitution ∧ accountLocationAndNumberNotifiedUponOpening ∧ trustAccountCount = 1

/-- Section 258. Books and consumer accounting on demand. -/
def trustAccountingComplies (appropriateEntriesForTrustableReceipts consumerDemanded accountingRenderedForAllReceipts : Prop) : Prop :=
  appropriateEntriesForTrustableReceipts ∧ (consumerDemanded → accountingRenderedForAllReceipts)

/-- Section 259. Ownership of trust-account interest. -/
def trustInterestBelongsToMerchant (interestFromTrustAccountUnderTitle : Prop) : Prop :=
  interestFromTrustAccountUnderTitle

/-- Section 260. Director solidarity and good-faith defence. -/
def directorSolidaryLiabilityApplies (merchantIsLegalPerson isDirector fundsTransferredUnder254To256 directorProvedGoodFaith : Prop) : Prop :=
  merchantIsLegalPerson ∧ isDirector ∧ fundsTransferredUnder254To256 ∧ ¬ directorProvedGoodFaith

/-- Section 260.5. Application of reserve title. -/
def additionalWarrantyReserveTitleApplies (merchantRequiredToHoldPermitUnder321d : Prop) : Prop :=
  merchantRequiredToHoldPermitUnder321d

/-- Section 260.7. Continuous sufficiency of reserves. -/
def reserveSufficiencyComplies (continuouslySufficientForAdditionalWarrantyObligations : Prop) : Prop :=
  continuouslySufficientForAdditionalWarrantyObligations

/-- Section 260.8. Immediate deposit of at least half of warranty consideration. -/
def reserveDepositComplies (forthwith separateIdentifiedTrustAccount : Prop) (receivedAmount depositedAmount : Nat) : Prop :=
  forthwith ∧ separateIdentifiedTrustAccount ∧ receivedAmount ≤ 2 * depositedAmount

/-- Section 260.9. Location, institution, undertaking and notice. -/
def reserveAccountComplies (openContinuouslyInQuebec authorizedTrustCompany writtenUndertakingInPrescribedForm notifiedPresidentOnOpening andTransmittedUndertaking : Prop) : Prop :=
  openContinuouslyInQuebec ∧ authorizedTrustCompany ∧ writtenUndertakingInPrescribedForm ∧ notifiedPresidentOnOpening ∧ andTransmittedUndertaking

/-- Section 260.10. Statement of operations. -/
def reserveStatementsComply (providedToPresident prescribedIntervals prescribedManner : Prop) : Prop :=
  providedToPresident ∧ prescribedIntervals ∧ prescribedManner

/-- Section 260.11. Permitted reserve disbursements and investment. -/
def reserveDisbursementAllowed (claimForWarrantyWithDeposit refundAfterDissolutionOrCancellationOfWarrantyWithDeposit : Prop) : Prop :=
  claimForWarrantyWithDeposit ∨ refundAfterDissolutionOrCancellationOfWarrantyWithDeposit

/-- Section 260.12. Institution approval and evidence requirements. -/
def trustCompanyDisbursementComplies (allowedPurpose supportingDocumentsPresented : Prop) : Prop :=
  allowedPurpose ∧ supportingDocumentsPresented

/-- Section 260.13. Separate records and ongoing consumer register. -/
def reserveAccountingComplies (separateDetailedOperationsRecords currentRegisterAllWarrantyConsumers requiredContractAndAmountFields : Prop) : Prop :=
  separateDetailedOperationsRecords ∧ currentRegisterAllWarrantyConsumers ∧ requiredContractAndAmountFields

/-- Section 260.14. Deemed separate consumer trust fund and residual valuation. -/
def deemedReserveFundApplies (collectedForSection260point8 accountableAmountStillHeldInTrust : Prop) : Prop :=
  collectedForSection260point8 ∧ accountableAmountStillHeldInTrust

/-- Section 260.15. Reserve account funds unassignable and unseizable. -/
def reserveFundsProtected (fundsInReserveAccount : Prop) : Prop :=
  fundsInReserveAccount


/-- Section 260.11. Merchant investment choice does not expand authorized investment classes. -/
def reserveInvestmentComplies
    (merchantReservedChoice investmentInPrescribedClass madeByAuthorizedTrustCompany : Prop) :
    Prop :=
  merchantReservedChoice → investmentInPrescribedClass ∧ madeByAuthorizedTrustCompany

/-- Section 260.14. The statutory valuation date is linked to a qualifying event. -/
inductive ResidualValuationEvent where
  | windingUpOrder
  | assignmentOfProperty
  | seizureOfProperty
  | takingPossessionOfProperty
  | receivingOrder
  | provisionalAdministratorDate
  deriving DecidableEq

end QuebecLaw.ConsumerProtection.OversightAndPermits

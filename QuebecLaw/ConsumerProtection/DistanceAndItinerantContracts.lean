namespace QuebecLaw.ConsumerProtection.DistanceAndItinerantContracts

/-- Section 53.1. Models the declaration gates through independently determined repair and timing facts. -/
def seriouslyDefectiveAutomobileCriteria
    (ownerOrLongTermLessee appliesToCourt basicFreeManufacturerWarranty threeFailedForSameDefect
    oneOrTwoFailedAndQualifyingPossession twelveAttemptsForUnrelatedDefects
    appearedWithinThreeYears noMoreThan60000Km unfitOrSubstantiallyLessUseful : Prop) : Prop :=
  ownerOrLongTermLessee ∧ appliesToCourt ∧ basicFreeManufacturerWarranty ∧
    (threeFailedForSameDefect ∨ oneOrTwoFailedAndQualifyingPossession ∨
    twelveAttemptsForUnrelatedDefects) ∧ appearedWithinThreeYears ∧ noMoreThan60000Km ∧
    unfitOrSubstantiallyLessUseful

/-- Section 54. Models direct manufacturer actions including the subsequent purchaser's right. -/
def maySueManufacturerForWarranty
    (relevantWarrantyObligation originalConsumer subsequentConsumerPurchaser : Prop) : Prop :=
  relevantWarrantyObligation ∧ (originalConsumer ∨ subsequentConsumerPurchaser)

/-- Section 54.1. Models contract classification and the deemed offer rule. -/
def isDistanceContract
    (formedWithoutMutualPresence merchantOffered proposalHasAllEssentialElements : Prop) : Prop
    :=
  formedWithoutMutualPresence ∧ (merchantOffered ∨ proposalHasAllEssentialElements)

/-- Section 54.2. Models the designated address for formation. -/
def deemedFormationAddress
    (consumerAddress : String) : String :=
  consumerAddress

/-- Section 54.3. Models the collection prohibition and chargeback exception. -/
def preperformanceCollectionProhibited
    (offersOrEntersDistanceContract madeOrOfferedCollection principalObligationPerformed
    chargebackAvailable : Prop) : Prop :=
  offersOrEntersDistanceContract ∧ madeOrOfferedCollection ∧ ¬ principalObligationPerformed ∧ ¬
    chargebackAvailable

/-- Section 54.4. Models the timing and presentation requirements with the required particulars abstracted. -/
def precontractDisclosurePresentationComplies
    (beforeFormation statutoryDetails prominent comprehensible expressAttention writtenOffer
    retainableAndPrintable : Prop) : Prop :=
  beforeFormation ∧ statutoryDetails ∧ prominent ∧ comprehensible ∧ expressAttention ∧
    (writtenOffer → retainableAndPrintable)

/-- Section 54.5. Models the pre-contract opportunities for choice and correction. -/
def precontractOpportunityComplies
    (beforeFormation expressAcceptOrDecline expressCorrectErrors : Prop) : Prop :=
  beforeFormation ∧ expressAcceptOrDecline ∧ expressCorrectErrors

/-- Section 54.6. Models writing and mandatory contents. -/
def distanceWritingComplies
    (inWriting consumerNameAndAddress formationDate reproducedPrecontractDisclosure : Prop) :
    Prop :=
  inWriting ∧ consumerNameAndAddress ∧ formationDate ∧ reproducedPrecontractDisclosure

/-- Section 54.7. Models the fifteen-day dispatch requirement and usable copy. -/
def copyDeliveryComplies
    (daysAfterFormation : Nat) (sentCopy easilyRetained easilyPrinted : Prop) : Prop :=
  daysAfterFormation ≤ 15 ∧ sentCopy ∧ easilyRetained ∧ easilyPrinted

/-- Section 54.8. Models distinct thirty-day and seven-day cancellation routes. -/
def mayCancelForMissingOrDeficientCopy
    (notSentWithinSection54_7 within30DaysOfFormation withinSevenDaysOfApplicableTrigger
    defectiveDisclosure noExpressPrecontractOpportunity deficientWriting
    nonretainableOrNonprintable : Prop) : Prop :=
  (notSentWithinSection54_7 ∧ within30DaysOfFormation) ∨ (withinSevenDaysOfApplicableTrigger ∧
    (defectiveDisclosure ∨ noExpressPrecontractOpportunity ∨ deficientWriting ∨
    nonretainableOrNonprintable))

/-- Section 54.9. Models both cancellation bases during nonperformance. -/
def mayCancelBeforePerformance
    (principalObligationUnperformed thirtyDayDelayExceeded qualifyingServiceOrTicketDocsLate :
    Prop) : Prop :=
  principalObligationUnperformed ∧ (thirtyDayDelayExceeded ∨ qualifyingServiceOrTicketDocsLate)

/-- Section 54.9.1. Models the two special resale-ticket cancellation paths. -/
def resaleTicketCancellationAvailable
    (resaleTicket eventCancelled inCancellationWindow qualifying236_3Situation
    afterPerformanceBeforeEvent : Prop) : Prop :=
  resaleTicket ∧ ((eventCancelled ∧ inCancellationWindow) ∨ (qualifying236_3Situation ∧
    afterPerformanceBeforeEvent))

/-- Section 54.10. Models the presumption of performance. -/
def performancePresumed
    (attemptedPerformance validContractAgreedOrNotifiedDate consumerActOrNegligencePrevented :
    Prop) : Prop :=
  attemptedPerformance ∧ validContractAgreedOrNotifiedDate ∧ consumerActOrNegligencePrevented

/-- Section 54.11. Models the dispatch required to exercise a cancellation right. -/
def cancellationRightExercised
    (cancellationNoticeSentToMerchant : Prop) : Prop :=
  cancellationNoticeSentToMerchant

/-- Section 54.12. Models automatic cancellation of qualifying third-party credit. -/
def relatedThirdPartyCreditCancelled
    (validDistanceCancellation linkedCredit creditResultedFromDistanceMerchantAction : Prop) :
    Prop :=
  validDistanceCancellation ∧ linkedCredit ∧ creditResultedFromDistanceMerchantAction

/-- Section 54.13. Models the merchant's full refund requirement and deadline. -/
def refundDeadlineMet
    (daysAfterCancellation : Nat) (allRequiredSumsRefunded : Prop) : Prop :=
  daysAfterCancellation ≤ 15 ∧ allRequiredSumsRefunded

/-- Section 54.14. Models the statutory chargeback gate and deadline. -/
def mayRequestChargeback
    (daysAfterDefault : Nat) (merchantRefundDefault consumerPaidByCreditCard : Prop) : Prop :=
  daysAfterDefault ≤ 60 ∧ merchantRefundDefault ∧ consumerPaidByCreditCard

/-- Section 54.15. Models required categories of information in the written request. -/
def chargebackRequestComplies
    (written cardholderAndCardDetails merchantIdentity contractDate amountAndRefundSums
    goodsOrServices reason cancellationDateAndMethod : Prop) : Prop :=
  written ∧ cardholderAndCardDetails ∧ merchantIdentity ∧ contractDate ∧ amountAndRefundSums ∧
    goodsOrServices ∧ reason ∧ cancellationDateAndMethod

/-- Section 54.16. Models acknowledgement and the earlier completion deadline. -/
def issuerChargebackTimingComplies
    (acknowledgementDays chargebackDays daysToTwoCompletePeriods : Nat) : Prop :=
  acknowledgementDays ≤ 30 ∧ chargebackDays ≤ min 90 daysToTwoCompletePeriods

/-- Section 55. Models itinerant merchant classification. -/
def isItinerantMerchant
    (actsPersonallyOrByRepresentative awayFromMerchantAddress solicitsSpecificConsumerToContract
    contractsWithConsumer : Prop) : Prop :=
  actsPersonallyOrByRepresentative ∧ awayFromMerchantAddress ∧
    (solicitsSpecificConsumerToContract ∨ contractsWithConsumer)

/-- Section 56. Models scope of sections 58 to 65. -/
def itinerantContractRulesApply
    (itinerantMerchant saleOrLeaseOfGoodsOrService regulatedExclusion : Prop) : Prop :=
  itinerantMerchant ∧ saleOrLeaseOfGoodsOrService ∧ ¬ regulatedExclusion

/-- Section 57. Models the exception for consumer-initiated contracts at their address. -/
def consumerHomeContractExcluded
    (regulationsAllow atConsumerAddress consumerExpressDemand solicitedAwayFromMerchantAddress :
    Prop) : Prop :=
  regulationsAllow ∧ atConsumerAddress ∧ consumerExpressDemand ∧ ¬
    solicitedAwayFromMerchantAddress

/-- Section 58. Models contract evidence and cancellation documents. -/
def itinerantWritingComplies
    (inWriting allApplicableDetails cancellationStatementAndFormAttachedToConsumerDuplicate :
    Prop) : Prop :=
  inWriting ∧ allApplicableDetails ∧ cancellationStatementAndFormAttachedToConsumerDuplicate

/-- Section 59. Models the ordinary and extended cancellation windows. -/
def itinerantCancellationAvailable
    (withinTenDaysAfterBothHoldDuplicate withinOneYearOfFormation statutoryExtensionGround :
    Prop) : Prop :=
  withinTenDaysAfterBothHoldDuplicate ∨ (withinOneYearOfFormation ∧ statutoryExtensionGround)

/-- Section 60. Models the joint conditions prohibiting advance payment. -/
def itinerantPaymentProhibited
    (ordinaryCancellationPeriodStillOpen goodsNotReceived : Prop) : Prop :=
  ordinaryCancellationPeriodStillOpen ∧ goodsNotReceived

/-- Section 60.1. Models the service restriction, including installation. -/
def itinerantServicePerformanceProhibited
    (contractedService ordinaryCancellationPeriodStillOpen : Prop) : Prop :=
  contractedService ∧ ordinaryCancellationPeriodStillOpen

/-- Section 61. Models all three cancellation methods. -/
def itinerantCancellationMethodComplies
    (goodsReturned formReturned writtenNoticeToMerchantOrRepresentative : Prop) : Prop :=
  goodsReturned ∨ formReturned ∨ writtenNoticeToMerchantOrRepresentative

end QuebecLaw.ConsumerProtection.DistanceAndItinerantContracts

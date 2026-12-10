namespace QuebecLaw.ConsumerProtection.RepresentationsAndSalesPractices

structure WarrantyDisclosure where
  paidAdditionalWarrantyProposed : Bool
  priorOralAndWrittenStatutoryInformation : Bool
  manufacturerWarrantyApplies : Bool
  priorOralManufacturerExistenceAndDuration : Bool
  consumerRequestedFurtherExplanation : Bool
  priorOralExplanationOfHowToExamine : Bool
  specificStatutoryWarrantyApplies : Bool
  priorPrescribedOralSpecificExistenceAndDuration : Bool

def importantFactOmitted228_1 (f : WarrantyDisclosure) : Bool :=
  f.paidAdditionalWarrantyProposed &&
    (!f.priorOralAndWrittenStatutoryInformation ||
      (f.manufacturerWarrantyApplies && !f.priorOralManufacturerExistenceAndDuration) ||
      (f.consumerRequestedFurtherExplanation && !f.priorOralExplanationOfHowToExamine))

def importantFactOmitted228_2 (f : WarrantyDisclosure) : Bool :=
  f.paidAdditionalWarrantyProposed && f.specificStatutoryWarrantyApplies &&
    !f.priorPrescribedOralSpecificExistenceAndDuration

structure WarrantyResolution where
  eligibleAdditionalWarranty : Bool
  underwriterAuthorizedInsurer : Bool
  writtenNoticeSentToMerchantOrRepresentative : Bool
  withinTenDays : Bool
  withinOneYear : Bool
  applicableDisclosureOrLabelOmitted : Bool

def resolvedOnSending228_3 (f : WarrantyResolution) : Bool :=
  f.eligibleAdditionalWarranty && !f.underwriterAuthorizedInsurer &&
    f.writtenNoticeSentToMerchantOrRepresentative &&
    (f.withinTenDays || (f.applicableDisclosureOrLabelOmitted && f.withinOneYear))

def falseBusinessOpportunity229 (coveredActor solicitingOrMaking consumerOpportunity
    falseRepresentation : Bool) : Bool :=
  coveredActor && solicitingOrMaking && consumerOpportunity && falseRepresentation

def unsupportedTimeshareInvestment229_1 (makingOrPromoting impliesInvestment
    providedSupportingDocument : Bool) : Bool :=
  makingOrPromoting && impliesInvestment && !providedSupportingDocument

def undisclosedTimeshareBusiness229_2 (merchantInTimeshareBusiness promotesTimeshare
    identifiesBusiness : Bool) : Bool :=
  merchantInTimeshareBusiness && promotesTimeshare && !identifiesBusiness

def prohibitedSolicitation230 (coveredActor chargeForUnorderedSupply pretextForSolicitation
    demandsOptOutAfterFixedFreeOrDiscountedSupply : Bool) : Bool :=
  coveredActor && (chargeForUnorderedSupply || pretextForSolicitation ||
    demandsOptOutAfterFixedFreeOrDiscountedSupply)

def prohibitedBrokerPayment230_1 (creditIntermediary professionalOrderMember
    chargesOrCollectsForConsumerServices : Bool) : Bool :=
  creditIntermediary && !professionalOrderMember && chargesOrCollectsForConsumerServices

def prohibitedSuretyPayment230_2 (surety chargesOrCollectsToEnableConsumerCredit : Bool) : Bool :=
  surety && chargesOrCollectsToEnableConsumerCredit

def insufficientSupplyAdvertisement231 (coveredActor advertisesInsufficientSupply
    statesLimitedQuantity indicatesQuantity : Bool) : Bool :=
  coveredActor && advertisesInsufficientSupply && !(statesLimitedQuantity && indicatesQuantity)

def defence231 (reasonableGroundsEstablishedInCourt offeredSameNatureAtSamePrice
    equalOrGreaterCostPrice : Bool) : Bool :=
  reasonableGroundsEstablishedInCourt || (offeredSameNatureAtSamePrice && equalOrGreaterCostPrice)

def inaccurateAdvertisingImage231_1 (coveredActor advertisesSpecificOfferWithPriceOrRetailValue
    showsInaccurateImage : Bool) : Bool :=
  coveredActor && advertisesSpecificOfferWithPriceOrRetailValue && showsInaccurateImage

def premiumOveremphasis232 (coveredActor premiumWithinDefinition
    advertisementEmphasizesPremiumMoreThanOffer : Bool) : Bool :=
  coveredActor && premiumWithinDefinition && advertisementEmphasizesPremiumMoreThanOffer

def debtSettlementIncentive232_1 (premiumWithinDefinition offeredToInduceConsumerContract : Bool) :
    Bool :=
  premiumWithinDefinition && offeredToInduceConsumerContract

def undisclosedContestTerms233 (coveredActor contestOrDrawingOffer allTermsClearlyDisclosed :
    Bool) : Bool :=
  coveredActor && contestOrDrawingOffer && !allTermsClearlyDisclosed

def prohibitedPaymentRebateResponse234 (refusesOrTerminatesMerchantAgreement
    becauseConsumerCashOrPaymentInstrumentRebate : Bool) : Bool :=
  refusesOrTerminatesMerchantAgreement && becauseConsumerCashOrPaymentInstrumentRebate

def prohibitedReferralCondition235 (consumerContract benefitConditionalOnSameNatureContract
    withThirdPartyByPersonOrConsumer : Bool) : Bool :=
  consumerContract && benefitConditionalOnSameNatureContract && withThirdPartyByPersonOrConsumer

inductive ListedReferralSale236 where
  | byReference
  | multilevel
  | pyramid
  | chain
  deriving DecidableEq

def listedReferralCondition236 (_ : ListedReferralSale236) (consumerContract
    benefitConditionalOnSameNatureContract withThirdPartyByPersonOrConsumer : Bool) : Bool :=
  prohibitedReferralCondition235 consumerContract benefitConditionalOnSameNatureContract
    withThirdPartyByPersonOrConsumer

inductive TicketPlatform where
  | dedicatedResale
  | mixed
  | other

def platformDisclosure236_0_1 (platform : TicketPlatform) (prominentIntelligibleOnAccess
    identifiesResalePlatform possibleLowerPriceAtAuthorizedVendor identifiesSomeTicketsResold :
    Bool) : Bool :=
  match platform with
  | .dedicatedResale =>
    prominentIntelligibleOnAccess && identifiesResalePlatform && possibleLowerPriceAtAuthorizedVendor
  | .mixed => prominentIntelligibleOnAccess && identifiesSomeTicketsResold
  | .other => true

structure TicketResale where
  priorExpressAuthorizedVendorInformation : Bool
  priorExpressResaleDisclosure : Bool
  assignedPlaceOrSeat : Bool
  priorExpressPlaceOrSeat : Bool
  priorExpressLastOwner : Bool
  authorizedVendorPriceCents : Nat
  resalePriceCents : Nat
  priorWrittenProducerAndApplicablePresenterConsent : Bool
  compliesWithProducerAndApplicablePresenterAgreement : Bool
  priorExpressMaximumResalePrice : Bool

def resaleConditions236_1 (f : TicketResale) : Bool :=
  f.priorExpressAuthorizedVendorInformation && f.priorExpressResaleDisclosure &&
    (!f.assignedPlaceOrSeat || f.priorExpressPlaceOrSeat) && f.priorExpressLastOwner &&
    (f.resalePriceCents <= f.authorizedVendorPriceCents ||
      (f.priorWrittenProducerAndApplicablePresenterConsent &&
        f.compliesWithProducerAndApplicablePresenterAgreement && f.priorExpressMaximumResalePrice))

def prohibitedTicketPractice236_2 (sellsOrUsesStatutorilyProhibitedSoftware
    resellsOrFacilitatesResaleOfTicketObtainedWithIt : Bool) : Bool :=
  sellsOrUsesStatutorilyProhibitedSoftware || resellsOrFacilitatesResaleOfTicketObtainedWithIt

inductive EventChange where
  | cancellation
  | schedule
  | location

def producerNotifications236_2_1 (_ : EventChange) (authorizedVendorNotifiedPromptly
    contractedResellerExists contractedResellerNotifiedPromptly : Bool) : Bool :=
  authorizedVendorNotifiedPromptly && (!contractedResellerExists || contractedResellerNotifiedPromptly)

def consumerNotification236_2_2 (_ : EventChange) (sellsOrResellsToConsumer
    consumerNotifiedPromptly : Bool) : Bool :=
  !sellsOrResellsToConsumer || consumerNotifiedPromptly

def refundDisclosure236_3 (priorNoticeCancellation priorNoticeNoAdmission
    priorNoticeMismatchWithRepresentations : Bool) : Bool :=
  priorNoticeCancellation && priorNoticeNoAdmission && priorNoticeMismatchWithRepresentations

def ticketPossessedOrControlled236_4 (possesses controls : Bool) : Bool :=
  possesses || controls

def priorPriceBreakdown236_5 (prominentIntelligiblePriorBreakdown
    clearlyIndicatesValueAtIssue clearlyIndicatesNatureOfAllFees : Bool) : Bool :=
  prominentIntelligiblePriorBreakdown && clearlyIndicatesValueAtIssue &&
    clearlyIndicatesNatureOfAllFees

inductive DeemedTicketPractice236_6 where
  | resaleDisclosureAndPrice
  | resaleOfProhibitedTicket
  | consumerEventNotification
  | refundDisclosure
  | priceBreakdown

def deemedParticipant236_6 (_ : DeemedTicketPractice236_6)
    (enablesThirdPartyResaleByTechnology enablesThirdPartyToReceivePayment : Bool) : Bool :=
  enablesThirdPartyResaleByTechnology && enablesThirdPartyToReceivePayment

def thirdPartyPossessionCheck236_6 (enablesThirdPartyResaleByTechnology
    enablesThirdPartyToReceivePayment ensuresThirdPartyPossessesOrControls : Bool) : Bool :=
  !(enablesThirdPartyResaleByTechnology && enablesThirdPartyToReceivePayment) ||
    ensuresThirdPartyPossessesOrControls

def prohibitedOdometerAct237 (altersToReadInaccurately repairsOrReplaces : Bool)
    (beforeReading afterReading : Nat) : Bool :=
  altersToReadInaccurately || (repairsOrReplaces && beforeReading != afterReading)

end QuebecLaw.ConsumerProtection.RepresentationsAndSalesPractices

namespace QuebecLaw.ConsumerProtection.AdvertisingAndProhibitedPractices

/-- Section 237.1. Models the duty to disclose a serious defect declaration in an advertisement. -/
def seriouslyDefectiveAutomobileAdvertisingProhibited
    (advertisesAutomobile declaredSeriouslyDefective disclosed : Prop) : Prop :=
  advertisesAutomobile ∧ declaredSeriouslyDefective ∧ ¬ disclosed

/-- Section 238. Models the three classes of false representation. -/
def falseStatusOrEndorsementProhibited
    (merchantManufacturerOrAdvertiser falseRepresentation ownEndorsementOrAffiliation
    productOrServiceEndorsement particularStatusOrIdentity : Prop) : Prop :=
  merchantManufacturerOrAdvertiser ∧ falseRepresentation ∧ (ownEndorsementOrAffiliation ∨
    productOrServiceEndorsement ∨ particularStatusOrIdentity)

/-- Section 238.1. Models unauthorized use and permission or tolerance of use. -/
def unauthorizedIdentityOrImageUseProhibited
    (consumerRepresentationPurpose usesAllowsOrToleratesUse ofAnotherPersonsIdentityOrImage
    consented : Prop) : Prop :=
  consumerRepresentationPurpose ∧ usesAllowsOrToleratesUse ∧ ofAnotherPersonsIdentityOrImage ∧ ¬
    consented

/-- Section 239. Models misrepresentation of information and falsely scientific materials. -/
def informationDistortionProhibited
    (merchantManufacturerOrAdvertiser distortsInformationOpinionOrTestimony
    reliesOnFalselyScientificMaterial : Prop) : Prop :=
  merchantManufacturerOrAdvertiser ∧ (distortsInformationOpinionOrTestimony ∨
    reliesOnFalselyScientificMaterial)

/-- Section 240. Models using a permit, security or representative status to claim recognition. -/
def permitOrSecurityEndorsementProhibited
    (contraryProvision invokesCoveredPermitSecurityOrRepresentation claimsRecognitionOrApproval
    : Prop) : Prop :=
  ¬ contraryProvision ∧ invokesCoveredPermitSecurityOrRepresentation ∧
    claimsRecognitionOrApproval

/-- Section 241. Models the specific advertising prohibition subject to exceptions. -/
def permitOrSecurityAdvertisingProhibited
    (contraryProvision advertisement invokesCoveredPermitSecurityOrRepresentation : Prop) : Prop
    :=
  ¬ contraryProvision ∧ advertisement ∧ invokesCoveredPermitSecurityOrRepresentation

/-- Section 242. Models the two disclosures in an advertisement. -/
def merchantAdvertisementDisclosuresComply
    (identifiesMerchant disclosesMerchantStatus : Prop) : Prop :=
  identifiesMerchant ∧ disclosesMerchantStatus

/-- Section 243. Models the requirement to state the address when giving a post office box. -/
def postOfficeBoxOnlyProhibited
    (merchantOrManufacturer advertisesConsumerGoodsOrServices givesPostOfficeBox
    alsoMentionsAddress : Prop) : Prop :=
  merchantOrManufacturer ∧ advertisesConsumerGoodsOrServices ∧ givesPostOfficeBox ∧ ¬
    alsoMentionsAddress

/-- Section 244. Models the advertising bar and narrow exception. -/
def creditOfferInGoodsAdvertisementProhibited
    (advertisementForGoodsOrServices advisesOfOfferedCredit mereAvailabilityInPrescribedForm :
    Prop) : Prop :=
  advertisementForGoodsOrServices ∧ advisesOfOfferedCredit ∧ ¬ mereAvailabilityInPrescribedForm

/-- Section 244.1. Models the prohibited type of credit representation. -/
def misleadingCreditBenefitsProhibited
    (advertisement falseOrMisleading representationImprovesFinancesOrSolvesDebt : Prop) : Prop
    :=
  advertisement ∧ falseOrMisleading ∧ representationImprovesFinancesOrSolvesDebt

/-- Section 244.2. Models misleading representations about credit report improvement. -/
def misleadingImprovementOfCreditReportsProhibited
    (merchant falseOrMisleading promisesImprovedCreditReports : Prop) : Prop :=
  merchant ∧ falseOrMisleading ∧ promisesImprovedCreditReports

/-- Section 244.3. Models the express consent exception. -/
def claimsOfObligationReductionProhibited
    (merchant representsReductionOfObligation creditorExpresslyConsents : Prop) : Prop :=
  merchant ∧ representsReductionOfObligation ∧ ¬ creditorExpresslyConsents

/-- Section 244.4. Models the restriction on credit contracts at formation or performance of settlement services. -/
def creditInConnectionWithDebtSettlementProhibited
    (merchant enteringOrPerformingDebtSettlement offersEntersHelpsOrEncouragesCreditContract :
    Prop) : Prop :=
  merchant ∧ enteringOrPerformingDebtSettlement ∧ offersEntersHelpsOrEncouragesCreditContract

/-- Section 244.5. Models the disclosure prohibition and both recipient exceptions. -/
def thirdPartyDebtSettlementDisclosureProhibited
    (debtSettlementMerchant disclosesConsumerInformation recipientSurety creditor
    authorizedToCommunicate : Prop) : Prop :=
  debtSettlementMerchant ∧ disclosesConsumerInformation ∧ ¬ recipientSurety ∧ ¬ (creditor ∧
    authorizedToCommunicate)

/-- Section 244.6. Models the restriction on interference with communications. -/
def restrictingDebtorCreditorContactProhibited
    (debtSettlementMerchant restrictsConsumerCreditorCommunication : Prop) : Prop :=
  debtSettlementMerchant ∧ restrictsConsumerCreditorCommunication

/-- Section 244.7. Models the three contract categories and prohibited activity. -/
def itinerantProhibitedContractActivity
    (itinerantMerchant creditContract longTermLeaseOfGoods contractProhibitedByRegulation
    offersEntersHelpsEncouragesOrSolicits : Prop) : Prop :=
  itinerantMerchant ∧ (creditContract ∨ longTermLeaseOfGoods ∨ contractProhibitedByRegulation) ∧
    offersEntersHelpsEncouragesOrSolicits

/-- Section 245. Models the two content prohibitions. -/
def creditAdvertisementContentProhibited
    (creditAdvertisement urgesAcquisitionOnCredit illustratesGoodsOrServices : Prop) : Prop :=
  creditAdvertisement ∧ (urgesAcquisitionOnCredit ∨ illustratesGoodsOrServices)

/-- Section 245.1. Models the written application gate for a qualifying credit offer or document. -/
def sendingCreditDocumentProhibited
    (sentCoveredCreditDocument appliedInWriting : Prop) : Prop :=
  sentCoveredCreditDocument ∧ ¬ appliedInWriting

/-- Section 245.2. Models the required assessment gate for all three categories. -/
def transactionWithoutAssessmentProhibited
    (merchant consumerCreditContract longTermGoodsLease creditLimitIncrease
    requisiteAssessmentDone : Prop) : Prop :=
  merchant ∧ (consumerCreditContract ∨ longTermGoodsLease ∨ creditLimitIncrease) ∧ ¬
    requisiteAssessmentDone

/-- Section 245.3. Models the restriction and merchant establishment exception. -/
def onCampusOpenCreditProposalProhibited
    (merchantOrRepresentative inPersonProposalOfOpenCredit specifiedInstitution
    merchantsEstablishmentThere : Prop) : Prop :=
  merchantOrRepresentative ∧ inPersonProposalOfOpenCredit ∧ specifiedInstitution ∧ ¬
    merchantsEstablishmentThere

/-- Section 246. Models rate disclosure, equal emphasis and cash discount treatment. -/
def creditRateAdvertisingComplies
    (mentionsCreditRate disclosedCreditRate disclosesCreditRelatedRate
    statutoryRateEquallyEmphasized cashDiscountOffered statutoryRateIncludesDiscount : Prop) :
    Prop :=
  (mentionsCreditRate → disclosedCreditRate) ∧ (disclosesCreditRelatedRate →
    statutoryRateEquallyEmphasized ∧ (cashDiscountOffered → statutoryRateIncludesDiscount))

/-- Section 247. Models the regulated disclosure requirement. -/
def creditTermsAdvertisingComplies
    (advertisesNonRateCreditTerms prescribedParticularsIncluded : Prop) : Prop :=
  advertisesNonRateCreditTerms → prescribedParticularsIncluded

/-- Section 247.1. Models express identification of the offer and prescribed particulars. -/
def longTermLeaseAdvertisingComplies
    (advertisesLongTermGoodsLeaseTerms expresslyIdentifiesLongTermLease
    prescribedParticularsPresented : Prop) : Prop :=
  advertisesLongTermGoodsLeaseTerms → expresslyIdentifiesLongTermLease ∧
    prescribedParticularsPresented

/-- Section 247.2. Models disclosure of the later rate when a charge-free period is implied. -/
def zeroChargePeriodRepresentationComplies
    (impliesNoChargesDuringPeriod clearlyStatesRateAfterPeriodIfUnpaid : Prop) : Prop :=
  impliesNoChargesDuringPeriod → clearlyStatesRateAfterPeriodIfUnpaid

/-- Section 248. Models the prohibition and regulated exceptions. -/
def commercialAdvertisingToChildrenProhibited
    (commercialAdvertising directedAtUnder13 regulatoryException : Prop) : Prop :=
  commercialAdvertising ∧ directedAtUnder13 ∧ ¬ regulatoryException

/-- Section 249. Models factors to be accounted for in a contextual assessment. -/
def childDirectedAdvertisingAssessmentComplies
    (considersPresentationContext considersNatureAndPurpose considersPresentationManner
    considersTimeOrPlace : Prop) : Prop :=
  considersPresentationContext ∧ considersNatureAndPurpose ∧ considersPresentationManner ∧
    considersTimeOrPlace

/-- Section 250. Models the ban on advertising exchange or acceptance of specified public payments. -/
def governmentPaymentAcceptanceAdvertisingProhibited
    (advertisesMerchantExchangesOrAcceptsAsPayment qualifyingGovernmentOrMunicipalPaymentOrder :
    Prop) : Prop :=
  advertisesMerchantExchangesOrAcceptsAsPayment ∧ qualifyingGovernmentOrMunicipalPaymentOrder

end QuebecLaw.ConsumerProtection.AdvertisingAndProhibitedPractices

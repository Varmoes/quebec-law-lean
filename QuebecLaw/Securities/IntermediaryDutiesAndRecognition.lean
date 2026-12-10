/-! Partial V-1.1 model of intermediary duties, complaints and recognition. -/
namespace QuebecLaw.Securities.IntermediaryDutiesAndRecognition

inductive CommissionRecipient where
  | securitiesDealerOrAdviser | distributionFirmOrIndependentRepresentativeOrPartnership
  | realEstateLicenceHolder | derivativesDealerOrAdviser | authorizedDepositInstitution | bank
  | authorizedForeignBank | authorizedTrustCompany | authorizedInsurer | cooperativeFederation
  | other

def CommissionRecipient.allowed : CommissionRecipient → Prop
  | .other => False
  | _ => True

def authorCopySupplyCompliant (requested copiesNeededSentPromptlyAtAuthorsExpense : Prop) :
    Prop :=
  requested → copiesNeededSentPromptlyAtAuthorsExpense

def creditBalancePayableOnDemand (creditBalanceNotPledged : Prop) : Prop :=
  creditBalanceNotPledged

def governmentMayExemptContingencyFund (approvedByAuthorityForThisPurpose : Prop) : Prop :=
  approvedByAuthorityForThisPurpose

def dealerReferralCompliant (eligibleComplainantRequestsExam fileSentToAuthority : Prop) : Prop :=
  eligibleComplainantRequestsExam → fileSentToAuthority

def authorityComplaintExaminationCompliant (recordReceived examined : Prop) : Prop :=
  recordReceived → examined

def sessionRecordAccessBarApplies (containedInConciliationOrMediationRecord : Prop) : Prop :=
  containedInConciliationOrMediationRecord

def facilitatorCompulsionBarApplies
    (conciliatorOrMediator materialLearnedPreparedOrObtainedInFunctions coveredForum : Prop) :
    Prop :=
  conciliatorOrMediator ∧ materialLearnedPreparedOrObtainedInFunctions ∧ coveredForum

inductive MarketEntity where
  | exchange | clearingHouse | centralDepositary | settlementSystem | informationProcessor
  | tradingPlatform | matchingService | regulationServices | other

def MarketEntity.recognitionRequired : MarketEntity → Prop
  | .other => False
  | _ => True

def conductRuleInstrumentAllowed (recognized : Prop) (entity : MarketEntity) : Prop :=
  recognized ∧
    match entity with
    | .exchange | .clearingHouse | .centralDepositary | .settlementSystem => True
    | _ => False

inductive AlternativeTradingRoute where
  | exchangeRecognition | dealerRegistration | other

def AlternativeTradingRoute.permitted : AlternativeTradingRoute → Prop
  | .other => False
  | _ => True

inductive TransposedRuleCategory where
  | qualifyingExchangeClearingDepositaryOrSettlement
  | processorOrMatchingUtility | other

def TransposedRuleCategory.applies (category : TransposedRuleCategory) (label : Nat) : Prop :=
  match category with
  | .qualifyingExchangeClearingDepositaryOrSettlement =>
    (70 ≤ label ∧ label ≤ 71) ∨ (74 ≤ label ∧ label ≤ 79) ∨
    (81 ≤ label ∧ label ≤ 84) ∨ (86 ≤ label ∧ label ≤ 91)
  | .processorOrMatchingUtility => (78 ≤ label ∧ label ≤ 80) ∨ label = 87 ∨ label = 89
  | .other => False

/-- Section 159.3. Fund manager best interests or purpose, care and loyalty duties. -/
def fundManagerDutiesCompliant
    (fundAndBeneficiaryInterestsOrPurposeServed prudent diligent skilled loyal honest goodFaith : Prop) : Prop :=
  fundAndBeneficiaryInterestsOrPurposeServed ∧ prudent ∧ diligent ∧ skilled ∧ loyal ∧ honest ∧ goodFaith

/-- Section 160. Fair and loyal client dealings by registered dealer, adviser or representative. -/
def registrantFairDealingCompliant
    (fair honest loyal goodFaith : Prop) : Prop :=
  fair ∧ honest ∧ loyal ∧ goodFaith

/-- Section 160.1. Professional care standard for dealings and mandate performance. -/
def professionalCareSatisfied
    (careExpectedOfKnowledgeableProfessionalInLikeCircumstances : Prop) : Prop :=
  careExpectedOfKnowledgeableProfessionalInLikeCircumstances

/-- Section 160.1.1. Eligible counterparties, method and register for commission sharing. -/
def commissionSharingCompliant
    (eligibleDealer : Prop) (recipient : CommissionRecipient) (regulatoryMethod recordedAsPrescribed : Prop) : Prop :=
  eligibleDealer ∧ recipient.allowed ∧ regulatoryMethod ∧ recordedAsPrescribed

/-- Section 164. No own-account voting of client securities and comply with written instructions. -/
def dealerVotingCompliant
    (registeredInDealerName notBeneficiallyOwned votedForOwnAccount writtenOwnerInstructions instructionsFollowed : Prop) : Prop :=
  ¬ (registeredInDealerName ∧ notBeneficiallyOwned ∧ votedForOwnAccount) ∧ (writtenOwnerInstructions → instructionsFollowed)

/-- Section 165. Forwarding with prescribed conditions and separate copies duty of the author. -/
def securityDocumentForwardingCompliant
    (holdingReportingIssuerSecuritiesForClients forwardedAllReceivedDocuments regulatedCostRateAndConditions : Prop) : Prop :=
  holdingReportingIssuerSecuritiesForClients → forwardedAllReceivedDocuments ∧ regulatedCostRateAndConditions

/-- Section 165.1. Client information including quantity and language under issuer request, with objection exception. -/
def clientListDisclosureCompliant
    (holderOfReportingIssuerSecurities issuerRequestForDocumentDuty writtenClientObjection informationProvided : Prop) : Prop :=
  holderOfReportingIssuerSecurities ∧ issuerRequestForDocumentDuty ∧ ¬ writtenClientObjection → informationProvided

/-- Section 166. Prescribed statements for actual or reasonably anticipated conflicts. -/
def conflictDisclosureCompliant
    (existingOrReasonablyForeseeableClientConflict prescribedStatementMade : Prop) : Prop :=
  existingOrReasonablyForeseeableClientConflict → prescribedStatementMade

/-- Section 168. Unpledged balances payable on demand and limited dealer use. -/
def clientCreditBalanceUseCompliant
    (notPledged usedByDealer forWorkingCapital underRegulatoryConditions : Prop) : Prop :=
  notPledged ∧ usedByDealer → forWorkingCapital ∧ underRegulatoryConditions

/-- Section 168.1. Required participation and separate approved fund exemption authority. -/
def contingencyFundParticipationCompliant
    (prescribedCase participatesOnPrescribedConditions : Prop) : Prop :=
  prescribedCase → participatesOnPrescribedConditions

/-- Section 168.1.1. Fair processing, required policy and register, with adoption exception. -/
def complaintHandlingCompliant
    (processedFairly followsPolicy keepsRegister regulationFullySpecifiesPolicy adoptedPolicy : Prop) : Prop :=
  processedFairly ∧ followsPolicy ∧ keepsRegister ∧ (¬ regulationFullySpecifiesPolicy → adoptedPolicy)

/-- Section 168.1.2. Complaint definition and records, with public summary obligations. -/
def complaintPolicySummaryCompliant
    (policyDefiningComplaintsAndRecordRules summaryIncludesRequiredElements hasWebsite publishedOnWebsite disseminatedToClientele : Prop) : Prop :=
  policyDefiningComplaintsAndRecordRules ∧ summaryIncludesRequiredElements ∧ (hasWebsite → publishedOnWebsite) ∧ disseminatedToClientele

/-- Section 168.1.3. Registration notice and review right within ten days. -/
def complaintRegistrationNoticeCompliant
    (sentRegistrationDateAndRightToExamination : Prop) (daysSinceRegistration : Nat) : Prop :=
  sentRegistrationDateAndRightToExamination ∧ daysSinceRegistration ≤ 10

/-- Section 168.1.4. Request Authority review on dissatisfaction and mandatory referral when requested. -/
def complainantMayRequestAuthorityReview
    (registered dissatisfiedWithProcessingOrResult : Prop) : Prop :=
  registered ∧ dissatisfiedWithProcessingOrResult

/-- Section 168.1.5. Examination, consensual free mediation or conciliation and 60-day cap absent consent. -/
def conciliationOrMediationCompliant
    (partiesConsentedToProcess partiesConsentToExtension noCharge : Prop) (daysFromFirstSession : Nat) : Prop :=
  partiesConsentedToProcess ∧ noCharge ∧ (daysFromFirstSession ≤ 60 ∨ partiesConsentToExtension)

/-- Section 168.1.6. Confidentiality of session evidence, non-compellability and file access bar. -/
def sessionMaterialInadmissible
    (saidOrWrittenInSession coveredAdjudicativeForum partiesAgreeOtherwise : Prop) : Prop :=
  saidOrWrittenInSession ∧ coveredAdjudicativeForum ∧ ¬ partiesAgreeOtherwise

/-- Section 168.1.7. Authorization required to communicate complaint record despite access legislation. -/
def complaintFileCommunicationAllowed
    (authorizationFromSendingDealerOrAdviser : Prop) : Prop :=
  authorizationFromSendingDealerOrAdviser

/-- Section 168.1.8. Report date, period, complaint number and nature. -/
def complaintReportCompliant
    (sentOnAuthorityDate coveredAuthorityPeriod includesNumberAndNatureOfRegisteredComplaints : Prop) : Prop :=
  sentOnAuthorityDate ∧ coveredAuthorityPeriod ∧ includesNumberAndNatureOfRegisteredComplaints

/-- Section 169. Recognition prerequisite for listed market actors. -/
def quebecSecuritiesActivityCompliant
    (entity : MarketEntity) (carriesOnSecuritiesActivityInQuebec recognizedByAuthority : Prop) : Prop :=
  entity.recognitionRequired ∧ carriesOnSecuritiesActivityInQuebec → recognizedByAuthority

/-- Section 169.1. Filing and notice, except notice for modifications without significant activity change. -/
def recognitionApplicationCompliant
    (documentsAndInformationFiled minorModificationOnly bulletinNoticeWithWrittenCommentInvitation : Prop) : Prop :=
  documentsAndInformationFiled ∧ (¬ minorModificationOnly → bulletinNoticeWithWrittenCommentInvitation)

/-- Section 170. Recognition conditions and possible SRO status, with separate conduct-rule gate. -/
def recognitionConditionsSatisfied
    (authorityConditionsMet additionalSroRecognitionRequired sroRecognitionObtained : Prop) : Prop :=
  authorityConditionsMet ∧ (additionalSroRecognitionRequired → sroRecognitionObtained)

/-- Section 171. Authority may recognize as exchange or register as dealer. -/
def alternativeTradingSystemMayBeAuthorized
    (isAlternativeTradingSystem : Prop) (route : AlternativeTradingRoute) : Prop :=
  isAlternativeTradingSystem ∧ route.permitted

/-- Section 171.1. Distinct E-6.1 section sets for market infrastructure and for processors or matching utilities. -/
def financialSectorSectionApplies
    (category : TransposedRuleCategory) (label : Nat) : Prop :=
  category.applies label

/-- Section 171.2. Regulatory power including operating rule review and ownership or control restrictions. -/
def authorityMayRegulateMarketEntity
    (personUnder169Or171 subjectOfRegulatoryRules : Prop) : Prop :=
  personUnder169Or171 ∧ subjectOfRegulatoryRules

end QuebecLaw.Securities.IntermediaryDutiesAndRecognition

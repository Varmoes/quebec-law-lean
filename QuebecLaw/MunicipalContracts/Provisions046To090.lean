namespace QuebecLaw.MunicipalContracts.Provisions046To090

-- Sections 46–53
def tenderAmendmentPublicationComplies (electronicPublication onlyAvailableOnSystem
    priorRequestersInformed recommendationStatusAndComplaintProcessIncluded : Prop) : Prop :=
  electronicPublication ∧ onlyAvailableOnSystem ∧ priorRequestersInformed ∧
    recommendationStatusAndComplaintProcessIncluded

def ordinaryPriceAmendmentExtensionDays (daysBetweenPublicationAndOriginalClose : Nat) : Nat :=
  7 - daysBetweenPublicationAndOriginalClose

def tenderSubmissionMediumAllowed (paper viaTenderSystem documentsPermitElectronic : Prop) : Prop :=
  paper ∨ (viaTenderSystem ∧ documentsPermitElectronic)

def preOpeningIdentityDisclosureProhibited (preOpening identifiesOrQuantifiesCoveredParticipants
    operatorIdentifiesConsentingDocumentRequester
    municipalityIdentifiesConsentingPartnershipParticipant : Prop) : Prop :=
  preOpening ∧ identifiesOrQuantifiesCoveredParticipants ∧
    ¬ (operatorIdentifiesConsentingDocumentRequester ∨
      municipalityIdentifiesConsentingPartnershipParticipant)

def ordinaryPublicTenderOpeningComplies (witnesses : Nat)
    (publicOpening tendererNamesReadAloud pricesReadAloud unverifiableElectronicTenderAtOpening
    deferredPricePublicationComplies : Prop) : Prop :=
  2 ≤ witnesses ∧ publicOpening ∧ tendererNamesReadAloud ∧
    (unverifiableElectronicTenderAtOpening → deferredPricePublicationComplies) ∧
    (¬ unverifiableElectronicTenderAtOpening → pricesReadAloud)

def electronicTenderIntegrityCureTimely (workingDays : Nat) (integrityNowAscertained : Prop) : Prop :=
  workingDays ≤ 2 ∧ integrityNowAscertained

def deferredTenderPricePublicationTimely (workingDaysAfterOpening : Nat) : Prop :=
  workingDaysAfterOpening ≤ 4

def lowestPriceAwardComplies (compliant selectedLowestPrice ministerAuthorizesDifferentAward :
    Prop) : Prop :=
  compliant ∧ (selectedLowestPrice ∨ ministerAuthorizesDifferentAward)

def qualifiedQuotationNoticeComplies (qualificationProcessAllows noticesToQualifiedOnSystem
    requiredSection38Fields : Prop) : Prop :=
  qualificationProcessAllows ∧ noticesToQualifiedOnSystem ∧ requiredSection38Fields

def qualifiedQuotePriceAmendmentExtension (daysFromOriginalNoticeToOriginalClose : Nat) : Nat :=
  min 7 daysFromOriginalNoticeToOriginalClose

def qualifiedQuoteAmendmentNoticeComplies (onlyQualifiedEnterprisesInformed : Prop) : Prop :=
  onlyQualifiedEnterprisesInformed

def qualifiedQuoteOpeningAndAwardComplies (witnesses : Nat)
    (lowestPriceCompliantTenderSelected : Prop) : Prop :=
  witnesses = 1 ∧ lowestPriceCompliantTenderSelected

-- Sections 54–65
def overallCriteriaAwardComplies (compliant highestApplicableScore : Prop) : Prop :=
  compliant ∧ highestApplicableScore

def selectionCommitteeFormationComplies (members : Nat)
    (noCouncilOrBoardMembers secretaryCoordinates authorizedDesignations : Prop) : Prop :=
  3 ≤ members ∧ noCouncilOrBoardMembers ∧ secretaryCoordinates ∧ authorizedDesignations

def committeeMemberIdentificationDisclosureBarred (municipalBodyDisclosure identifiesCommitteeMember :
    Prop) : Prop :=
  municipalBodyDisclosure ∧ identifiesCommitteeMember

def committeeCriterionScore (points : List Nat) : Nat := points.sum

def tenderEvaluationSequenceComplies (individualEvaluations followedByCollectiveScoring : Prop) :
    Prop :=
  individualEvaluations ∧ followedByCollectiveScoring

def discussionAndNegotiationTenderStagesComply (documentsProvideForDiscussionAndNegotiation
    preliminaryAndFinalTendersPresented : Prop) : Prop :=
  documentsProvideForDiscussionAndNegotiation → preliminaryAndFinalTendersPresented

def preliminaryTenderHandlingComplies (openingOnlyInSecretarysPresence individuallyDiscussed
    technicalOrFinancialDefinitionPurpose : Prop) : Prop :=
  openingOnlyInSecretarysPresence ∧ individuallyDiscussed ∧ technicalOrFinancialDefinitionPurpose

def callForFinalTendersComplies (afterDiscussions reflectsDiscussions requiredSection38Fields
    sentToTenderersAndPublishedOnSystem : Prop) : Prop :=
  afterDiscussions ∧ reflectsDiscussions ∧ requiredSection38Fields ∧
    sentToTenderersAndPublishedOnSystem

def finalEvaluationAndOpeningComply (adaptedSection56Evaluation secretaryOnlyOpening : Prop) :
    Prop :=
  adaptedSection56Evaluation ∧ secretaryOnlyOpening

def compliantUnsuccessfulTendererCompensationAvailable (ministerAuthorized conditionsMet
    compliantFinalTender awardRecipient : Prop) : Prop :=
  ministerAuthorized ∧ conditionsMet ∧ compliantFinalTender ∧ ¬ awardRecipient

def finalTenderNegotiationPermitted (highestFinalTenderEvaluationScore provisionRequiredForContract
    conservesBasicElements : Prop) : Prop :=
  highestFinalTenderEvaluationScore ∧ provisionRequiredForContract ∧ conservesBasicElements

def negotiationAndEvaluationReportsComply (responsiblePersonReported secretaryReported
    requiredDetails complianceAndEqualTreatmentCertified : Prop) : Prop :=
  responsiblePersonReported ∧ secretaryReported ∧ requiredDetails ∧ complianceAndEqualTreatmentCertified

def negotiatedAwardAfterReportsGate (reportsTabledBeforeCouncilOrBoard : Prop) : Prop :=
  reportsTabledBeforeCouncilOrBoard

def t14ExceptionForSection65 (worksUnderPartnershipContractAwardedUnderApplicableDivision : Prop) :
    Prop :=
  worksUnderPartnershipContractAwardedUnderApplicableDivision

-- Sections 66–78
def deferredPriceAwardComplies (criteria : Nat) (highestFinalScoreUnderSection72 : Prop) : Prop :=
  4 ≤ criteria ∧ highestFinalScoreUnderSection72

def deferredPriceFactorPreparationComplies (factor : Nat)
    (fixedBeforePublication inaccessibleBeforeOpening : Prop) : Prop :=
  factor ≤ 50 ∧ fixedBeforePublication ∧ inaccessibleBeforeOpening

def openingPriceNondisclosureRequired (deferredPriceProcedure : Prop) : Prop :=
  deferredPriceProcedure

def deferredPriceCommitteeRule (section55Committee : Prop) : Prop := section55Committee

def priceBlindPreliminaryEvaluationComplies (interim : Nat)
    (eachMemberFirstEvaluates committeeScoresByCriteria membersKeptUnawareOfPrice : Prop) : Prop :=
  interim ≤ 100 ∧ eachMemberFirstEvaluates ∧ committeeScoresByCriteria ∧ membersKeptUnawareOfPrice

def tenderRejectedAtInterimStage (interim : Nat) (allPerCriterionMinimumsMet : Prop) : Prop :=
  interim < 70 ∨ ¬ allPerCriterionMinimumsMet

/-- Represent the exact final score as a numerator and denominator if price
    is positive. No score rounding is applied. -/
def finalTenderScoreFraction (interim factor proposedPrice : Nat) : Option (Nat × Nat) :=
  if proposedPrice = 0 then none else some ((interim + factor) * 10000, proposedPrice)

def partnershipAwardAuthorizationGate (ministerAuthorized conditionsMet : Prop) : Prop :=
  ministerAuthorized ∧ conditionsMet

def multipartTenderStageAdaptationComplies (interested consenting : Nat)
    (stagesDefinedInDocuments : Prop) : Prop :=
  stagesDefinedInDocuments ∧ consenting ≤ interested ∧ interested < 2 * consenting

def stagedTenderNegotiationGate (openProcedureConditionsAndAmendmentTermsComplied
    enterpriseSelected preservesBasicElements : Prop) : Prop :=
  openProcedureConditionsAndAmendmentTermsComplied ∧ enterpriseSelected ∧ preservesBasicElements

def unsuccessfulSelectedEnterpriseCompensationAvailable (ministerAuthorized conditionsMet selected
    awardRecipient : Prop) : Prop :=
  ministerAuthorized ∧ conditionsMet ∧ selected ∧ ¬ awardRecipient

def stagedPartnershipContractContentsComply (disputeResolutionProcedure informationSupplyObligation :
    Prop) : Prop :=
  disputeResolutionProcedure ∧ informationSupplyObligation

def t14ExceptionForSection78 (worksUnderContractAwardedUnderApplicableDivision : Prop) : Prop :=
  worksUnderContractAwardedUnderApplicableDivision

-- Sections 79–90
def designCompetitionAwardGate (coveredProfessionalService competitionCompliesWithRegulation
    winnerSelected : Prop) : Prop :=
  coveredProfessionalService ∧ competitionCompliesWithRegulation ∧ winnerSelected

def writtenInvitationMinimumComplies (enterprises : Nat) (invitationContainsTenderDocuments : Prop) :
    Prop :=
  2 ≤ enterprises ∧ invitationContainsTenderDocuments

def invitedTenderMediumComplies (mediumSpecifiedInTenderDocuments : Prop) : Prop :=
  mediumSpecifiedInTenderDocuments

def invitedTenderPreOpeningDisclosureProhibited (beforeOpening municipalBodyDisclosure
    identifiesOrQuantifiesTenderers : Prop) : Prop :=
  beforeOpening ∧ municipalBodyDisclosure ∧ identifiesOrQuantifiesTenderers

def writtenInvitationChapterIVExceptions : List String :=
  ["38", "41", "46(1)", "46(2)", "47", "48", "52 first sentence"]

def deliveryOrderTenderDocumentsComply (estimateOrApproximateValue includedSubstitutionOrPriceOption
    amendmentAndNotificationProcedureSpecified : Prop) : Prop :=
  estimateOrApproximateValue ∧
    (includedSubstitutionOrPriceOption → amendmentAndNotificationProcedureSpecified)

def deliveryOrderMultipleSupplierGate (optionDisclosedInTenderDocuments : Prop) : Prop :=
  optionDisclosedInTenderDocuments

def deliveryOrderConstructionTermComplies (yearsIncludingRenewal : Nat) : Prop :=
  yearsIncludingRenewal ≤ 5

def supplyLeasingWithOtherLessorComplies (optionDisclosed tendererContractsOnNotifiedTerms : Prop) :
    Prop :=
  optionDisclosed ∧ tendererContractsOnNotifiedTerms

def bulkMaterialTruckingConditionWithinScope (bulkMaterialTransport smallEnterprise
    subscribesToLicensedBrokerage : Prop) : Prop :=
  bulkMaterialTransport ∧ smallEnterprise ∧ subscribesToLicensedBrokerage

def insuranceRenewalPremiumModificationGate (awardedOpenOrWrittenInvitation renewalOption
    premiumDeterminationTermsInTenderDocuments : Prop) : Prop :=
  awardedOpenOrWrittenInvitation ∧ renewalOption ∧ premiumDeterminationTermsInTenderDocuments

def publicTransitAdaptationGate (publicTransitInfrastructure overallCriteriaSystem
    statutoryAdaptation governmentAuthorized : Prop) : Prop :=
  publicTransitInfrastructure ∧ overallCriteriaSystem ∧ statutoryAdaptation ∧ governmentAuthorized

def tenderPriceAbnormallyLow (seriousDocumentedMunicipalAnalysis
    priceCannotSupportPerformanceOnTenderTermsWithoutJeopardy : Prop) : Prop :=
  seriousDocumentedMunicipalAnalysis ∧ priceCannotSupportPerformanceOnTenderTermsWithoutJeopardy

end QuebecLaw.MunicipalContracts.Provisions046To090

namespace QuebecLaw.Derivatives.ClientDutiesAndQualification

def clientInformationSufficient69 (ordinaryRelationshipInformation informedDecisionAndTradeInstructions
    marginRequirementsAndConsequences : Bool) : Bool :=
  ordinaryRelationshipInformation && informedDecisionAndTradeInstructions &&
    marginRequirementsAndConsequences

inductive ArchiveEdition where
  | french
  | english

def riskDisclosureExempt70 (notAccreditedCounterparty fullDiscretionaryMandate : Bool) : Bool :=
  notAccreditedCounterparty && fullDiscretionaryMandate

def firstTradeDisclosureSufficient70 (edition : ArchiveEdition)
    (riskDocumentGivenBeforeFirstTrade createdByQualifiedPerson marketedByQualifiedPerson
    prescribedAdditionalInformationGiven : Bool) : Bool :=
  let supplementaryInformationRequired := match edition with
    | .french => createdByQualifiedPerson || marketedByQualifiedPerson
    | .english => createdByQualifiedPerson && marketedByQualifiedPerson
  riskDocumentGivenBeforeFirstTrade &&
    (!supplementaryInformationRequired || prescribedAdditionalInformationGiven)

def conflictHandlingSufficient71 (impartialityAffectingConflict unavoidable
    informedClientBeforeTrade loyalFairTransparentSafeguardsTakenBeforeTrade : Bool) : Bool :=
  !impartialityAffectingConflict ||
    (unavoidable && informedClientBeforeTrade && loyalFairTransparentSafeguardsTakenBeforeTrade)

def clientPropertyHandlingSufficient72 (governingException segregated separatelyAccounted :
    Bool) : Bool :=
  governingException || (segregated && separatelyAccounted)

def conductReportRequired73 (accreditedCounterpartyGivenDirectPublishedMarketAccess
    apparentlyContraryConduct : Bool) : Bool :=
  accreditedCounterpartyGivenDirectPublishedMarketAccess && apparentlyContraryConduct

def complaintHandlingSufficient74 (fairProcessing followsPolicy keepsRegister
    regulationFullySetsPolicy adoptedOwnPolicy : Bool) : Bool :=
  fairProcessing && followsPolicy && keepsRegister &&
    (regulationFullySetsPolicy || adoptedOwnPolicy)

def complaintPolicySummarySufficient75 (definesRegistrableComplaint requiresRecordAndKeepingRules
    summaryIncludesBoth hasWebsite postedOnWebsite disseminatedToReachClients : Bool) : Bool :=
  definesRegistrableComplaint && requiresRecordAndKeepingRules && summaryIncludesBoth &&
    (!hasWebsite || postedOnWebsite) && disseminatedToReachClients

def complaintNoticeSufficient76 (daysAfterRegistration : Nat)
    (sentToComplainant givesDate explainsExaminationRight : Bool) : Bool :=
  daysAfterRegistration <= 10 && sentToComplainant && givesDate && explainsExaminationRight

def examinationRequestAvailable77 (registeredComplaint dissatisfiedWithHandling
    dissatisfiedWithOutcome : Bool) : Bool :=
  registeredComplaint && (dissatisfiedWithHandling || dissatisfiedWithOutcome)

def referralRequired77 (eligibleRequestMadeToDealerOrAdviser : Bool) : Bool :=
  eligibleRequestMadeToDealerOrAdviser

def authorityExaminationRequired77_1 (recordSentToAuthority : Bool) : Bool :=
  recordSentToAuthority

def conciliationOrMediationAvailable77_1 (partiesConsent : Bool) : Bool :=
  partiesConsent

def conciliationConditions77_1 (daysAfterFirstSession : Nat) (extensionConsent free : Bool) : Bool :=
  (daysAfterFirstSession <= 60 || extensionConsent) && free

def sessionMaterialInadmissible77_2 (beforeJudicialOrAdjudicativeForum
    saidOrWrittenInSession partiesAgreeOtherwise : Bool) : Bool :=
  beforeJudicialOrAdjudicativeForum && saidOrWrittenInSession && !partiesAgreeOtherwise

def intermediaryProtectedFromCompulsion77_2 (beforeJudicialOrAdjudicativeForum
    mediatorOrConciliator protectedMaterialLearnedPreparedOrObtainedInFunctions : Bool) : Bool :=
  beforeJudicialOrAdjudicativeForum && mediatorOrConciliator &&
    protectedMaterialLearnedPreparedOrObtainedInFunctions

def accessRightExcluded77_2 (documentInConciliationOrMediationFile : Bool) : Bool :=
  documentInConciliationOrMediationFile

def disclosureBarred77_3 (authorityComplaintRecord transmittingDealerOrAdviserAuthorized : Bool) :
    Bool :=
  authorityComplaintRecord && !transmittingDealerOrAdviserAuthorized

def reportSufficient77_4 (sentOnAuthorityDate coversSpecifiedPeriod concernsSection74Policy
    givesNumberAndNatureOfRegisteredComplaints : Bool) : Bool :=
  sentOnAuthorityDate && coversSpecifiedPeriod && concernsSection74Policy &&
    givesNumberAndNatureOfRegisteredComplaints

def registrationChangeNoticeRequired78 (registrationInformationChanged prescribedCase : Bool) :
    Bool :=
  registrationInformationChanged && prescribedCase

def registrationChangePermitted78 (regulationRequiresClearance approvedAsPrescribed
    objectionPeriodExpiredWithoutObjection : Bool) : Bool :=
  !regulationRequiresClearance || approvedAsPrescribed || objectionPeriodExpiredWithoutObjection

def naturalPersonDisclosureRequirementAvailable78_1 (relatesToDealerOrAdviser
    prescribedPersonsAndMaterial : Bool) : Bool :=
  relatesToDealerOrAdviser && prescribedPersonsAndMaterial

def reportSufficient79 (submittedAsOfAuthoritySpecifiedDate concernsComplaintExaminationPolicy
    includesNumberAndDescription : Bool) : Bool :=
  submittedAsOfAuthoritySpecifiedDate && concernsComplaintExaminationPolicy &&
    includesNumberAndDescription

def surrenderAcceptance80 (priorApplicationFiled authorityConsidersClientsAndPublicProtected
    authorityConditionsMet : Bool) : Bool :=
  priorApplicationFiled && authorityConsidersClientsAndPublicProtected && authorityConditionsMet

def jurisdictionRetained80 (actPerformedBeforeSurrender : Bool) : Bool :=
  actPerformedBeforeSurrender

structure RegistrationInterventionFacts80_1 where
  qualifyingRepresentativeOrOfficer : Bool
  coveredInsolvencyEvent : Bool
  convictionAuthorityConsidersActivityRelated : Bool
  tutorshipOrProtectionMandate : Bool
  qualifyingRegulatorySuspensionRevocationRestrictionOrCondition : Bool
  noLongerMeetsActRegistrationCondition : Bool

def authorityRegistrationInterventionAvailable80_1 (f : RegistrationInterventionFacts80_1) :
    Bool :=
  f.qualifyingRepresentativeOrOfficer &&
    (f.coveredInsolvencyEvent || f.convictionAuthorityConsidersActivityRelated ||
      f.tutorshipOrProtectionMandate ||
      f.qualifyingRegulatorySuspensionRevocationRestrictionOrCondition ||
      f.noLongerMeetsActRegistrationCondition)

def tribunalRegistrationInterventionAvailable81 (authorityOrInterestedPersonRequested
    tribunalFindsCoveredNoncompliance necessaryToProtectPublic : Bool) : Bool :=
  authorityOrInterestedPersonRequested && (tribunalFindsCoveredNoncompliance || necessaryToProtectPublic)

def authorityRestrictionAvailable81_1 (eligibleRegistrant lostRegistrationCondition
    breached75Or77_4 changedDeclaredAuthorizedActivities failedRequiredFiling : Bool) : Bool :=
  eligibleRegistrant &&
    (lostRegistrationCondition || breached75Or77_4 || changedDeclaredAuthorizedActivities ||
      failedRequiredFiling)

def authorityRevocationAvailable81_1 (eligibleRegistrant repeatOffence breached75Or77_4 : Bool) :
    Bool :=
  eligibleRegistrant && repeatOffence && breached75Or77_4

def qualificationRequired82 (createsOrMarketsDerivative regulatedEntity publicOffering : Bool) :
    Bool :=
  createsOrMarketsDerivative && !regulatedEntity && publicOffering

def publicOfferingConditions82 (qualificationRequired qualifiedAsPrescribed marketingAuthorized :
    Bool) : Bool :=
  !qualificationRequired || (qualifiedAsPrescribed && marketingAuthorized)

def resourceStructureSufficient82_1 (effectiveCorporateAndOrganizationalStructure
    adequateHumanFinancialAndTechnologyResources : Bool) : Bool :=
  effectiveCorporateAndOrganizationalStructure && adequateHumanFinancialAndTechnologyResources

def governanceSufficient82_2 (appropriateBusinessPoliciesAndProcedures
    properGovernancePractices : Bool) : Bool :=
  appropriateBusinessPoliciesAndProcedures && properGovernancePractices

def securityMeasuresSufficient82_3 (necessaryForSecurityAndReliabilityTaken : Bool) : Bool :=
  necessaryForSecurityAndReliabilityTaken

def publicOfferingChannelSufficient82_4 (throughDealer qualifiedPersonRegisteredAsDealer :
    Bool) : Bool :=
  throughDealer || qualifiedPersonRegisteredAsDealer

def qualificationChangeNoticeRequired82_5 (informationInQualificationApplicationChanged :
    Bool) : Bool :=
  informationInQualificationApplicationChanged

def tradingChangeNoticeSufficient82_6 (authorityNotified allCounterpartiesIncludingWaitingNotified
    prescribedTimeMet : Bool) : Bool :=
  authorityNotified && allCounterpartiesIncludingWaitingNotified && prescribedTimeMet

def counterpartyPropertySufficient82_7 (segregated separatelyAccounted : Bool) : Bool :=
  segregated && separatelyAccounted

def marketingAuthorized83 (expressAuthorization regulatoryPeriodExpired authorityObjected :
    Bool) : Bool :=
  expressAuthorization || (regulatoryPeriodExpired && !authorityObjected)

def qualificationInterventionAvailable83_1 (authorityOrInterestedPersonRequested
    tribunalConsidersQualifiedPersonNoncompliant : Bool) : Bool :=
  authorityOrInterestedPersonRequested && tribunalConsidersQualifiedPersonNoncompliant

def cessationNoticeSufficient84 (authorityNotified : Bool) (advanceDays : Nat) : Bool :=
  authorityNotified && advanceDays >= 30

def ongoingDisclosureSufficient85 (periodicBusinessAndInternalAffairs timelyMaterialChange
    otherPrescribedDisclosure prescribedConditionsAndManner : Bool) : Bool :=
  periodicBusinessAndInternalAffairs && timelyMaterialChange && otherPrescribedDisclosure &&
    prescribedConditionsAndManner

def exemptionAvailable86 (coveredSubject authorityConsidersNoPrejudiceToPublicInterest : Bool) :
    Bool :=
  coveredSubject && authorityConsidersNoPrejudiceToPublicInterest

def equivalenceRoute87 (edition : ArchiveEdition) (prescribedRulesMet equivalentBusiness
    equivalentKnowledgeAndExperience equivalentAssets : Bool) : Bool :=
  prescribedRulesMet && match edition with
  | .french => equivalentBusiness || equivalentKnowledgeAndExperience || equivalentAssets
  | .english => equivalentBusiness && equivalentKnowledgeAndExperience && equivalentAssets

def filingRefusalAvailable88 (personPreparedOrSignedAllOrPart
    convictedOfDerivativeTradingRelatedOffenceWithinFiveYearsBeforeFiling pardoned :
    Bool) : Bool :=
  personPreparedOrSignedAllOrPart &&
    convictedOfDerivativeTradingRelatedOffenceWithinFiveYearsBeforeFiling && !pardoned

end QuebecLaw.Derivatives.ClientDutiesAndQualification

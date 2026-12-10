namespace QuebecLaw.TrustCompanies.RestrictedPartiesAndAudit

structure RestrictedPartyFacts where
  companyDirectorOrOfficer : Prop
  controllingGroupDirectorOrOfficer : Prop
  significantInterestHolder : Prop
  economicTiesWithCoveredPersons : Prop
  groupControlledByCompany : Prop
  majorityBoardOverlap : Prop
  authorityDesignated : Prop
  authorizedFinancialInstitution : Prop
  exclusivelyControlsCompany : Prop
  controlsCompanyAndCommonExclusiveController : Prop

def restrictedParty (f : RestrictedPartyFacts) : Prop :=
  (f.companyDirectorOrOfficer ∨ f.controllingGroupDirectorOrOfficer ∨
    f.significantInterestHolder ∨
    (f.economicTiesWithCoveredPersons ∧ ¬ f.groupControlledByCompany) ∨
    f.majorityBoardOverlap ∨ f.authorityDesignated) ∧
  ¬ (f.authorizedFinancialInstitution ∧
    (f.exclusivelyControlsCompany ∨ f.controlsCompanyAndCommonExclusiveController))

def exclusiveCorporateControl (aloneChoosesAllDirectors aloneExercisesAllShareVotes
    holdsAllApplicableConvertibleSecuritiesAndAcquisitionRights : Prop) : Prop :=
  aloneChoosesAllDirectors ∧ aloneExercisesAllShareVotes ∧
    holdsAllApplicableConvertibleSecuritiesAndAcquisitionRights

def designationPermitted (authorityFindsPreferentialTreatmentLikelyAndDetrimental : Prop) :
    Prop := authorityFindsPreferentialTreatmentLikelyAndDetrimental

def designationReviewAvailable (requestByDesignatedPartyOrCompany : Prop) : Prop :=
  requestByDesignatedPartyOrCompany

def designationProcessCompliant (makingDesignationOrRefusingReview opportunityForBoth
    bothNotifiedOfDecision : Prop) : Prop :=
  (makingDesignationOrRefusingReview → opportunityForBoth) ∧ bothNotifiedOfDecision

def contractApprovalRequired (authorizedQuebecCompany restrictedParty
    coveredSecuritiesAssetsOrServiceContract obligationsMinimal : Prop) : Prop :=
  authorizedQuebecCompany ∧ restrictedParty ∧ coveredSecuritiesAssetsOrServiceContract ∧
    ¬ obligationsMinimal

def contractApprovalCompliant (boardApproves ethicsCommitteeOpinionObtainedFirst : Prop) :
    Prop := boardApproves ∧ ethicsCommitteeOpinionObtainedFirst

def restrictedCreditPermitted (authorizedQuebecCompany coveredBorrower
    permittedByEthicsRules : Prop) : Prop :=
  (authorizedQuebecCompany ∧ coveredBorrower) → permittedByEthicsRules

def booksAndAccountsAuditRequired (authorizedTrustCompany : Prop) : Prop :=
  authorizedTrustCompany

def auditorQualified (quebecOrderMember publicAccountancyPermit nonQuebecAuthorizedCompany
    activitiesInQuebecAndElsewhereInCanada equivalentOtherCanadianAuthorization : Prop) :
    Prop :=
  (quebecOrderMember ∧ publicAccountancyPermit) ∨
  (nonQuebecAuthorizedCompany ∧ activitiesInQuebecAndElsewhereInCanada ∧
    equivalentOtherCanadianAuthorization)

def constitutingActAuditorAssignmentCompliant (selectedUnderConstitutingAct qualifies
    differentQualifiedAuditorAssignedWhenNeeded : Prop) : Prop :=
  selectedUnderConstitutingAct ∧ (qualifies ∨ differentQualifiedAuditorAssignedWhenNeeded)

inductive TermEndingEvent where
  | successorAppointed | death | resignation | dismissal | bankruptcy
  | adultTutorshipInstituted | protectionMandateHomologated | qualificationsLost

def auditorTermEnded (occurred : TermEndingEvent → Prop) : Prop :=
  ∃ event, occurred event

def termEndNoticeCompliant (authorityInformed : Prop) (daysAfterEnd : Nat) : Prop :=
  authorityInformed ∧ daysAfterEnd ≤ 10

def authorityMayAppointAndSetPay (noAuditorChargedByAuthorityDeadline : Prop) : Prop :=
  noAuditorChargedByAuthorityDeadline

def dismissalNoticeCompliant (writtenNoticeContainsReasons copySentToAuthority
    authorityAuthorizesEarlierProceeding : Prop) (daysPrior : Nat) : Prop :=
  writtenNoticeContainsReasons ∧ copySentToAuthority ∧
    (10 ≤ daysPrior ∨ authorityAuthorizesEarlierProceeding)

def auditorDeclarationRequired (resigns orBelievesDismissalConnectedToFunctionsOrGroupBusiness :
    Prop) : Prop := resigns ∨ orBelievesDismissalConnectedToFunctionsOrGroupBusiness

def auditorDeclarationCompliant (writtenReasonsToAuthority copyToCompanySecretary : Prop)
    (daysAfterResignationLetterOrLearningDismissal : Nat) : Prop :=
  writtenReasonsToAuthority ∧ copyToCompanySecretary ∧
    daysAfterResignationLetterOrLearningDismissal ≤ 10

def successorInquiryCompliant (askedSecretaryBeforeAcceptance priorDeclarationExists
    secretarySuppliedCopy : Prop) : Prop :=
  askedSecretaryBeforeAcceptance ∧ (priorDeclarationExists → secretarySuppliedCopy)

def companyProductionRequired (auditorRequestsWithinFunctions relevantCompanyControlledOrConsolidatedGroupMaterial :
    Prop) : Prop :=
  auditorRequestsWithinFunctions ∧ relevantCompanyControlledOrConsolidatedGroupMaterial

def auditReportRequired (likelyAppreciableLimitOnFulfillingObligations
    auditorBelievesNonproductionHindersFunctions : Prop) : Prop :=
  likelyAppreciableLimitOnFulfillingObligations ∨ auditorBelievesNonproductionHindersFunctions

def auditReportDeliveryCompliant (sentToBoard designatedAttorneyExists attorneyReceivedCopy :
    Prop) : Prop :=
  sentToBoard ∧ (designatedAttorneyExists → attorneyReceivedCopy)

def financialStatementErrorReportRequired (auditedStatementErrorOrMisstatementKnown
    auditorFindsMaterial : Prop) : Prop :=
  auditedStatementErrorOrMisstatementKnown ∧ auditorFindsMaterial

def shareholderReportDeliveryCompliant (copiedToShareholders : Prop)
    (daysAfterBoardReceives : Nat) : Prop :=
  copiedToShareholders ∧ daysAfterBoardReceives ≤ 15

def unresolvedReportEscalationRequired (section106SituationUncorrected : Prop) : Prop :=
  section106SituationUncorrected

def escalatedReportCompliant (copyToAuthority subsequentRelevantEventsDescribed
    otherRelevantInformation : Prop) : Prop :=
  copyToAuthority ∧ subsequentRelevantEventsDescribed ∧ otherRelevantInformation

def civilImmunityApplies (coveredReportDeclarationOrProduction goodFaith : Prop) : Prop :=
  coveredReportDeclarationOrProduction ∧ goodFaith

def specialAuditOrderAvailable (authorityConsidersNecessary : Prop) : Prop :=
  authorityConsidersNecessary

def companyPaysAdditionalAuditCosts (authorityApprovedCosts : Prop) : Prop :=
  authorityApprovedCosts

def annualStatementCompliant (asOfAuthorityDate auditedBySection98Auditor authorityFormContentAndDeadline :
    Prop) (certifiedByTwoDirectors : Prop) : Prop :=
  asOfAuthorityDate ∧ auditedBySection98Auditor ∧ authorityFormContentAndDeadline ∧
    certifiedByTwoDirectors

def annualDocumentsCompliant (authorityDates financialStatements auditorsReports
    missingDirectorsAndOfficersResumesSent quebecAuthorizedCompany overdueAndUnproductiveStatement :
    Prop) : Prop :=
  authorityDates ∧ financialStatements ∧ auditorsReports ∧ missingDirectorsAndOfficersResumesSent ∧
    (quebecAuthorizedCompany → overdueAndUnproductiveStatement)

def appraisalAvailable (authorityThinksReportedAssetOvervalued
    authorityAppraisesOrApprovesAppraiser : Prop) : Prop :=
  authorityThinksReportedAssetOvervalued ∧ authorityAppraisesOrApprovesAppraiser

def correctionAvailable (appraisalResultsWarrantIt reflectsApplicableMarketOrRealizationValue :
    Prop) : Prop :=
  appraisalResultsWarrantIt ∧ reflectsApplicableMarketOrRealizationValue

def appraisalPriorObservationCompliant (daysGranted : Nat) : Prop := 10 ≤ daysGranted

def appraisalCostBorneByCompany (orderedOvervaluationAppraisal authorityDecidesOtherwise :
    Prop) : Prop :=
  orderedOvervaluationAppraisal ∧ ¬ authorityDecidesOtherwise

def qualifyingControlAcquisitionReportable (section6Paragraph1Operation significantEffect
    section6Paragraph2To5Operation acquiredInRelevantHalfYear : Prop) : Prop :=
  acquiredInRelevantHalfYear ∧
    ((section6Paragraph1Operation ∧ ¬ significantEffect) ∨ section6Paragraph2To5Operation)

def controlAcquisitionNoticeCompliant (annualDateOrSixMonthsLater namesAndAddresses : Prop) :
    Prop := annualDateOrSixMonthsLater ∧ namesAndAddresses

def halfYearStatementsCompliant (authorityDate showsPriorHalfYearInvestmentAndLoanChanges
    certifiedByTwoDirectors : Prop) : Prop :=
  authorityDate ∧ showsPriorHalfYearInvestmentAndLoanChanges ∧ certifiedByTwoDirectors

def complianceDocumentsSentCompliantly (authorityRequiredUsefulDocuments
    metPrescribedContentFormAndTiming : Prop) : Prop :=
  authorityRequiredUsefulDocuments → metPrescribedContentFormAndTiming

inductive ProductionRecipient where
  | company | controllingParty | financialGroupMember | auditor

def productionRequestAuthorized (recipient : ProductionRecipient)
    (usefulForAct heldByAuditorRegardingCompany : Prop) : Prop :=
  match recipient with
  | .auditor => heldByAuditorRegardingCompany
  | _ => usefulForAct

def productionResponseTimely (replyByAuthorityDate : Prop) : Prop := replyByAuthorityDate

def controlOrInterestNoticeRequired (controlChangeOrIntention
    companyIsBusinessCorporation significantDecisionInterestChangeOrIntention : Prop) : Prop :=
  controlChangeOrIntention ∨ (companyIsBusinessCorporation ∧
    significantDecisionInterestChangeOrIntention)

def controlOrInterestNoticeCompliant (nameAndAddressSentToAuthority : Prop)
    (daysAfterAwareness : Nat) : Prop := nameAndAddressSentToAuthority ∧ daysAfterAwareness ≤ 10

end QuebecLaw.TrustCompanies.RestrictedPartiesAndAudit

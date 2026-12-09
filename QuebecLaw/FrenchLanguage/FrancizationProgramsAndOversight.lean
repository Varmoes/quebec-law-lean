namespace QuebecLaw.FrenchLanguage

structure Section141ProgramMeasures where
  frenchKnowledgeAmongManagementProfessionalsAndPersonnel : Bool
  numbersWithFrenchKnowledgeIncreasedWhereNecessaryIncludingBoard : Bool
  frenchForWorkAndInternalCommunication : Bool
  frenchWorkDocumentsAndTools : Bool
  frenchWithAdministrationClientsSuppliersAndPublic : Bool
  closedCompany : Bool
  frenchWithShareholders : Bool
  frenchTerminology : Bool
  frenchPublicSignsAndCommercialAdvertising : Bool
  appropriateHiringPromotionAndTransferPolicies : Bool
  frenchInformationTechnologies : Bool
  deriving Repr

def section141ProgramMeasuresMet (facts : Section141ProgramMeasures) : Bool :=
  facts.frenchKnowledgeAmongManagementProfessionalsAndPersonnel &&
    facts.numbersWithFrenchKnowledgeIncreasedWhereNecessaryIncludingBoard &&
    facts.frenchForWorkAndInternalCommunication && facts.frenchWorkDocumentsAndTools &&
    facts.frenchWithAdministrationClientsSuppliersAndPublic &&
    (facts.closedCompany || facts.frenchWithShareholders) && facts.frenchTerminology &&
    facts.frenchPublicSignsAndCommercialAdvertising &&
    facts.appropriateHiringPromotionAndTransferPolicies && facts.frenchInformationTechnologies

structure Section142ProgramFactors where
  nearRetirementOrLongServiceConsidered : Bool
  externalRelationsConsidered : Bool
  applicableHeadOfficeOrResearchCentreSituationConsidered : Bool
  applicableCulturalProductionUnitsConsidered : Bool
  sectorConsidered : Bool
  deriving Repr

def section142FactorsConsidered (facts : Section142ProgramFactors) : Bool :=
  facts.nearRetirementOrLongServiceConsidered && facts.externalRelationsConsidered &&
    facts.applicableHeadOfficeOrResearchCentreSituationConsidered &&
    facts.applicableCulturalProductionUnitsConsidered && facts.sectorConsidered

def section142CulturalProductionExcluded (directlyRelatedToNonFrenchLanguageCulturalGoods
    cannotBeCarriedOutOtherwiseThanInThatLanguage : Bool) : Bool :=
  directlyRelatedToNonFrenchLanguageCulturalGoods &&
    cannotBeCarriedOutOtherwiseThanInThatLanguage

def section143OfficeMustIssueImplementationAttestation (approvedProgram : Bool) : Bool :=
  approvedProgram

structure Section143Implementation where
  elementsAndStagesFollowed : Bool
  personnelKeptInformed : Bool
  reportsSubmittedEveryTwelveMonths : Bool
  applicableCommitteeEnsuredDrafting : Bool
  programAndReportsDisseminatedToPersonnel : Bool
  deriving Repr

def section143EnterpriseImplementationCompliant (facts : Section143Implementation) : Bool :=
  facts.elementsAndStagesFollowed && facts.personnelKeptInformed &&
    facts.reportsSubmittedEveryTwelveMonths && facts.applicableCommitteeEnsuredDrafting &&
    facts.programAndReportsDisseminatedToPersonnel

inductive Section144Facility where
  | headOffice
  | researchCentre
  | other
  deriving Repr, DecidableEq

def section144SpecialAgreementAvailable (facility : Section144Facility)
    (regulatoryCasesConditionsAndTermsMet : Bool) (termYears : Nat) : Bool :=
  facility != .other && regulatoryCasesConditionsAndTermsMet && decide (termYears ≤ 5)

def section144RenewalAvailable (facility : Section144Facility)
    (regulatoryCasesConditionsAndTermsMet : Bool) (renewedTermYears : Nat) : Bool :=
  section144SpecialAgreementAvailable facility regulatoryCasesConditionsAndTermsMet renewedTermYears

def section144DeemedChapterCompliance (eligibleFacilityAgreementInForce : Bool) : Bool :=
  eligibleFacilityAgreementInForce

def section144_1ExtensionRequestAvailableAndTimely (enterpriseExpectsLateCompletion
    sentAtLeastThreeMonthsBeforeExpiry : Bool) : Bool :=
  enterpriseExpectsLateCompletion && sentAtLeastThreeMonthsBeforeExpiry

def section145OfficeMustIssueCertificate (implementationCompleted
    officeConsidersFrenchGeneralizedUnder141 : Bool) : Bool :=
  implementationCompleted && officeConsidersFrenchGeneralizedUnder141

def section146CertificateHolderCompliant (holdsCertificate continuedGeneralizedFrenchUnder141
    progressionReportSubmittedEveryThreeYears applicableCommitteeEnsuredDrafting : Bool) : Bool :=
  !holdsCertificate || (continuedGeneralizedFrenchUnder141 &&
    progressionReportSubmittedEveryThreeYears && applicableCommitteeEnsuredDrafting)

def section146_1OfficeMustOrderActionPlan (examinedReportUnder146
    concludesFrenchNoLongerGeneralizedAtAllLevels : Bool) : Bool :=
  examinedReportUnder146 && concludesFrenchNoLongerGeneralizedAtAllLevels

def section146_1PriorNoticeCompliant (writtenPriorNoticeWithAdministrativeJusticeActSection5Content
    notifiedToEnterprise : Bool) (daysAllowedForObservations : Nat) : Bool :=
  writtenPriorNoticeWithAdministrativeJusticeActSection5Content && notifiedToEnterprise &&
    decide (15 ≤ daysAllowedForObservations)

def section146_2PlanSubmissionCompliant (submittedForOfficeApproval
    withinTwoMonthsOfReceivingDecision : Bool) : Bool :=
  submittedForOfficeApproval && withinTwoMonthsOfReceivingDecision

def section146_2AdaptedProgramRulesApply (actionPlanUnder146_1 : Bool) : Bool :=
  actionPlanUnder146_1

inductive Section147Decision where
  | refuse
  | suspend
  | cancel
  deriving Repr, DecidableEq

inductive Section147Instrument where
  | implementationAttestation
  | francizationCertificate
  deriving Repr, DecidableEq

def section147OfficeDecisionAvailable (_decision : Section147Decision)
    (_instrument : Section147Instrument) (enterpriseNotComplyingWithActOrRegulations : Bool) :
    Bool :=
  enterpriseNotComplyingWithActOrRegulations

def section147MayReceiveInterestedPersonsViews (personInterested decisionStillPending : Bool) :
    Bool :=
  personInterested && decisionStillPending

inductive Section148ProcedureSubject where
  | issueSuspendOrCancelAttestationOrCertificate
  | interestedPersonsObservationsUnder147
  deriving Repr, DecidableEq

def section148GovernmentDeterminesProcedureByRegulation : List Section148ProcedureSubject :=
  [.issueSuspendOrCancelAttestationOrCertificate, .interestedPersonsObservationsUnder147]

def section148InstrumentProcedureMayVaryByGovernmentClass
    (issueSuspensionOrCancellationProcedure : Bool) : Bool :=
  issueSuspensionOrCancellationProcedure

def section149EnterpriseFallsWithinSelectionPool (selectedSector subjectToP_44_1
    coveredBy139 : Bool) (employees : Nat) : Bool :=
  selectedSector && subjectToP_44_1 && !coveredBy139 && decide (5 ≤ employees)

structure Section149OfferProcedure where
  determinedAnnuallyAfterConsultingFrancisationQuebec : Bool
  offerAndAcceptanceDeadlineNotifiedToEnterprise : Bool
  applicableDeadlineForAgreeingTermsNotified : Bool
  copySentToFrancisationQuebec : Bool
  deriving Repr

def section149OfferProcedureCompliant (facts : Section149OfferProcedure) : Bool :=
  facts.determinedAnnuallyAfterConsultingFrancisationQuebec &&
    facts.offerAndAcceptanceDeadlineNotifiedToEnterprise &&
    facts.applicableDeadlineForAgreeingTermsNotified &&
    facts.copySentToFrancisationQuebec

def section150EnterpriseMustAllowAccessAndApplyAdapted137_1
    (enterpriseImplementsFrancisationQuebecServices employeeCannotCommunicateInFrench : Bool) :
    Bool :=
  enterpriseImplementsFrancisationQuebecServices && employeeCannotCommunicateInFrench

def section151OfficeMayRequireAnalysisAndProgram (ministerApproved noticeInGazetteOfficielle : Bool)
    (employeeCount : Nat) : Bool :=
  ministerApproved && noticeInGazetteOfficielle && decide (employeeCount < 50)

def section151AssistanceAndAgreementAvailable (subjectToSection151Requirement needsTimeToComply :
    Bool) : Bool :=
  subjectToSection151Requirement && needsTimeToComply

def section151OfficeExemptionAvailable (specialAgreement termsAndPeriodSetByOffice : Bool) : Bool :=
  specialAgreement && termsAndPeriodSetByOffice

def section151AnnualReportCompliant (measuresAndExemptionsReportedToMinisterAnnually : Bool) : Bool :=
  measuresAndExemptionsReportedToMinisterAnnually

def section151_1ObligationCompliant (obligationUnder136Through146_2Or151Applies
    enterpriseComplied : Bool) : Bool :=
  !obligationUnder136Through146_2Or151Applies || enterpriseComplied

def section152EnterpriseMustBeListed (attestationRefused attestationOrCertificateSuspendedOrCancelled :
    Bool) : Bool :=
  attestationRefused || attestationOrCertificateSuspendedOrCancelled

def section152ListCompliant (published keptUpdated : Bool) : Bool :=
  published && keptUpdated

structure Section152_1EnterpriseStatus where
  divisionIIApplies : Bool
  hasRegistrationDocument : Bool
  languageAnalysisProvidedInTime : Bool
  implementationAttestationOrCertificate : Bool
  listedUnder152 : Bool
  divisionIIIApplies : Bool
  refused149Offer : Bool
  laterAgreedToImplementLearningServices : Bool
  noncompliantWithAgreedTerms : Bool
  deriving Repr

inductive Section152_1Transaction where
  | civilAdministrationContract
  | civilAdministrationSubsidy
  | francisationQuebecContractForFrenchLearningServices
  deriving Repr, DecidableEq

def section152_1TransactionBarApplies (transaction : Section152_1Transaction)
    (facts : Section152_1EnterpriseStatus) : Bool :=
  transaction != .francisationQuebecContractForFrenchLearningServices &&
    ((facts.divisionIIApplies &&
      (!facts.hasRegistrationDocument || !facts.languageAnalysisProvidedInTime ||
        !facts.implementationAttestationOrCertificate || facts.listedUnder152)) ||
    (facts.divisionIIIApplies &&
      ((facts.refused149Offer && !facts.laterAgreedToImplementLearningServices) ||
        facts.noncompliantWithAgreedTerms)))

inductive Section153ExemptionGround where
  | issuesRegistrationDocument
  | issuesFrancizationCertificate
  | approvedProgramBeingImplemented
  | other
  deriving Repr, DecidableEq

def section153OfficeMayExempt (ground : Section153ExemptionGround) (periodSetByOffice : Bool) :
    Bool :=
  ground != .other && periodSetByOffice

def section153OfficeMustNotifyMinister (exemptionGranted : Bool) : Bool :=
  exemptionGranted

def section154SubmissionFormCompliant (requiredChapterSubmission
    minutesOfFrancizationCommitteeMeeting usesOfficeFormOrModel : Bool) : Bool :=
  !requiredChapterSubmission || minutesOfFrancizationCommitteeMeeting || usesOfficeFormOrModel

end QuebecLaw.FrenchLanguage

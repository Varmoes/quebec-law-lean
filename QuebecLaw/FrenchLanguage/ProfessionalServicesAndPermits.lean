namespace QuebecLaw.FrenchLanguage

inductive PublicLanguageServiceProvider where
  | publicUtilityEnterprise
  | professionalOrder
  | memberOfProfessionalOrder

def section30FrenchServiceRequired (_provider : PublicLanguageServiceProvider) : Bool := true

def section30FrenchPublicMaterialsRequired (_provider : PublicLanguageServiceProvider)
    (noticeCommunicationOrPrintedMatterIntendedForPublic validMediaException : Bool) : Bool :=
  noticeCommunicationOrPrintedMatterIntendedForPublic && !validMediaException

def section30_1FrenchCopyRequired
    (documentDrawnUpByProfessional authorizedRequester requestedFrenchCopy : Bool) : Bool :=
  documentDrawnUpByProfessional && authorizedRequester && requestedFrenchCopy

inductive ProfessionalDocumentTranslationCost where
  | noTranslationChargeToRequester
  | legalPersonClientPays
  deriving DecidableEq

def section30_1TranslationCost (clientIsLegalPerson requesterIsClient : Bool) :
    ProfessionalDocumentTranslationCost :=
  if clientIsLegalPerson && !requesterIsClient then .legalPersonClientPays
  else .noTranslationChargeToRequester

inductive InstitutionalFrenchCorrespondent where
  | publicUtilityEnterprise
  | professionalOrder

inductive InstitutionalFrenchRecipient where
  | civilAdministration
  | legalPerson

def section31FrenchWrittenCommunicationRequired (_sender : InstitutionalFrenchCorrespondent)
    (_recipient : InstitutionalFrenchRecipient) (written validMediaException : Bool) : Bool :=
  written && !validMediaException

inductive ProfessionalOrderAudience where
  | allOrSomeMembersOrApplicants
  | individualMemberOrApplicant

def section32FrenchOnlyRequired (audience : ProfessionalOrderAudience)
    (actProvidesIndividualException : Bool) : Bool :=
  match audience with
  | .allOrSomeMembersOrApplicants => true
  | .individualMemberOrApplicant => !actProvidesIndividualException

def section33ExemptsSections30And31
    (communiqueOrPublicity intendedForMediaPublishingInAnotherLanguage : Bool) : Bool :=
  communiqueOrPublicity && intendedForMediaPublishingInAnotherLanguage

def section34DesignationComplies (professionalOrderDesignatedByFrenchNameAlone : Bool) : Bool :=
  professionalOrderDesignatedByFrenchNameAlone

structure FrenchPermitEvidence where
  fullTimeSecondaryOrPostsecondaryYearsTaughtInFrench : Nat
  passedFourthOrFifthSecondaryFrenchFirstLanguageExam : Bool
  quebecSecondaryCertificateFromSchoolYear1985_86Onward : Bool
  obtainedOfficeCertificate : Bool
  holdsCertificateDeclaredEquivalentByRegulation : Bool

def section35KnowledgeDeemedAppropriate (evidence : FrenchPermitEvidence) : Bool :=
  decide (3 ≤ evidence.fullTimeSecondaryOrPostsecondaryYearsTaughtInFrench) ||
    evidence.passedFourthOrFifthSecondaryFrenchFirstLanguageExam ||
    evidence.quebecSecondaryCertificateFromSchoolYear1985_86Onward

def section35LanguageRequirementMet (evidence : FrenchPermitEvidence) : Bool :=
  section35KnowledgeDeemedAppropriate evidence || evidence.obtainedOfficeCertificate ||
    evidence.holdsCertificateDeclaredEquivalentByRegulation

inductive FrenchKnowledgeRegulationTopic where
  | officeCertificationConditionsAndProcedure
  | examiningCommitteeCompositionAndOperation
  | evaluationCriteriaAndMethods

def section35GovernmentRegulationTopicRecognized (_topic : FrenchKnowledgeRegulationTopic) :
    Bool :=
  true

def section35_1KnowledgeMustBeMaintained (section35PermitStillHeld : Bool) : Bool :=
  section35PermitStillHeld

def section35_1RefusalProhibited
    (holdsPermitWithinScope refusalSolelyBecauseFrenchRequested
      activitiesInherentlyUseAnotherLanguage frenchRequestedInProfessionalRelationship : Bool) :
    Bool :=
  holdsPermitWithinScope && refusalSolelyBecauseFrenchRequested &&
    (!activitiesInherentlyUseAnotherLanguage || frenchRequestedInProfessionalRelationship)

def section35_2OrderMayRequireOfficeCertificate
    (memberOfOrder orderFindsInadequateKnowledgeForSeriousReasons : Bool) : Bool :=
  memberOfOrder && orderFindsInadequateKnowledgeForSeriousReasons

def section35_2RefresherObligationMayTargetFrenchRecovery
    (authorizedRefresherOrOtherSection90RegulatoryObligation : Bool) : Bool :=
  authorizedRefresherOrOtherSection90RegulatoryObligation

def section36ProofMayBeGivenBeforeDiploma
    (enrolledAtInstitutionIssuingQualifyingDiploma withinLastTwoYearsBeforeDiploma
      provesSection35Knowledge : Bool) : Bool :=
  enrolledAtInstitutionIssuingQualifyingDiploma && withinLastTwoYearsBeforeDiploma &&
    provesSection35Knowledge

inductive TemporaryPermitProfessionalCodeBasis where
  | sections40Through42_2
  | section187_3_1_1

def section37TemporaryPermitException (_basis : TemporaryPermitProfessionalCodeBasis)
    (knowledgeNotAppropriate permitTemporary requisiteProfessionalCompetenceAcquiredOutsideQuebec
      validForNoMoreThanOneYear : Bool) : Bool :=
  knowledgeNotAppropriate && permitTemporary && requisiteProfessionalCompetenceAcquiredOutsideQuebec &&
    validForNoMoreThanOneYear

def section38RenewalAvailable
    (section37Permit officeAuthorized publicInterestWarrants satRequiredExamination : Bool)
    (priorRenewals : Nat) : Bool :=
  section37Permit && officeAuthorized && publicInterestWarrants && satRequiredExamination &&
    decide (priorRenewals < 3)

def section38AnnualActivitiesReportRequirements
    (reportsNumberOfPermitRenewalsOfficeAuthorized : Bool) : Bool :=
  reportsNumberOfPermitRenewalsOfficeAuthorized

def section40RestrictedPermitAvailable
    (alreadyAuthorizedUnderAnotherProvinceOrCountryLaw publicInterestWarrants
      officeGavePriorAuthorization : Bool) : Bool :=
  alreadyAuthorizedUnderAnotherProvinceOrCountryLaw && publicInterestWarrants &&
    officeGavePriorAuthorization

def section40RestrictedPracticeInScope
    (forExclusiveAccountOfSingleEmployer positionDoesNotDealWithPublic : Bool) : Bool :=
  forExclusiveAccountOfSingleEmployer && positionDoesNotDealWithPublic

def section40PermitMayAlsoBeIssuedToSpouse (qualifyingSection40Case proposedHolderIsSpouse : Bool) :
    Bool :=
  qualifyingSection40Case && proposedHolderIsSpouse

def section40OfficeMaySetTerm (officeAuthorizingIssuance : Bool) : Bool :=
  officeAuthorizingIssuance

structure AnnualProfessionalLanguageCounts where
  temporaryPermitsUnderSection37 : Nat
  specialAuthorizationsUnderProfessionalCodeSection42_4 : Nat
  renewalsOfThoseSpecialAuthorizations : Nat
  deriving DecidableEq

def section40_1AnnualReportMatchesTransmittedCounts
    (transmittedForEachOrderAnnually : Bool) (sent reported : AnnualProfessionalLanguageCounts) :
    Bool :=
  transmittedForEachOrderAnnually && decide (sent = reported)

inductive ParticularCommunicationRecipient where
  | applicantRequestingSection37Permit
  | applicantRequestingSection40Permit
  | memberExemptFromAppropriateFrenchKnowledge

inductive ParticularCommunicationMode where
  | written (alsoUsesFrench : Bool)
  | oral

def section40_2OtherLanguagePermitted (_recipient : ParticularCommunicationRecipient)
    (particularCommunication : Bool) (mode : ParticularCommunicationMode) : Bool :=
  particularCommunication &&
    match mode with
    | .written alsoUsesFrench => alsoUsesFrench
    | .oral => true

inductive PsychotherapistInclusionScope where
  | section30
  | section30_1
  | section32
  | sections35Through40_2
  | outsideListedScope

def section40_2_1PsychotherapistPermitAndHolderIncluded (scope : PsychotherapistInclusionScope)
    (permitUnderProfessionalCodeSection187_1SecondParagraph : Bool) : Bool :=
  permitUnderProfessionalCodeSection187_1SecondParagraph &&
    match scope with
    | .outsideListedScope => false
    | _ => true

def section40_3Employee (employeeCoveredByLabourStandardsChapterIVDivisionV_2 : Bool) : Bool :=
  employeeCoveredByLabourStandardsChapterIVDivisionV_2

def section40_3Worker (qualifyingEmployee qualifyingGroupAgreementSetsConditionsOrRates : Bool) :
    Bool :=
  qualifyingEmployee || qualifyingGroupAgreementSetsConditionsOrRates

def section40_3GroupAgreement
    (isCollectiveLabourAgreement negotiatedByStatutorilyEmpoweredAssociationOrGroup
      appliesByLawToNonmembers : Bool) : Bool :=
  !isCollectiveLabourAgreement && negotiatedByStatutorilyEmpoweredAssociationOrGroup &&
    appliesByLawToNonmembers

def section40_3Employer
    (hasWorkDoneByEmployee governedByApplicableAgreement givesWorkToWorkerOrCoordinatesServices :
      Bool) : Bool :=
  hasWorkDoneByEmployee || (governedByApplicableAgreement && givesWorkToWorkerOrCoordinatesServices)

def section40_3AssociationOfWorkers
    (labourCodeAssociationOfEmployees paragraphThreeAssociationOrGroup : Bool) : Bool :=
  labourCodeAssociationOfEmployees || paragraphThreeAssociationOrGroup

end QuebecLaw.FrenchLanguage

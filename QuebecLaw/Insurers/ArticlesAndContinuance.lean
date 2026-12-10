import Std

namespace QuebecLaw.Insurers.ArticlesAndContinuance

inductive PermissionAuthority where
  | authority | minister
  deriving DecidableEq

inductive ArticlesAction where
  | ordinaryAmendment | amendmentOfCoveredEntrenchedProvision | consolidation
  | obviousErrorCorrection | otherCorrection | cancellationOfAmalgamationOrContinuance
  | otherCancellation
  deriving DecidableEq

/-- Section 291. -/
def requiredArticlesPermission : ArticlesAction → Option PermissionAuthority
  | .amendmentOfCoveredEntrenchedProvision | .cancellationOfAmalgamationOrContinuance =>
    some .minister
  | .obviousErrorCorrection => none
  | _ => some .authority

/-- Section 292, applicable even when the Minister is the decision-maker. -/
def permissionApplicationProperlyFiled (filedWithAuthorityByInsuranceCompany : Prop) : Prop :=
  filedWithAuthorityByInsuranceCompany

/-- Section 293. Supply the applicable Regulation's information requirements. -/
def permissionApplicationInformationComplies (_permissionBody : PermissionAuthority)
    (containsInformationRequiredByApplicableRegulation : Prop) : Prop :=
  containsInformationRequiredByApplicableRegulation

/-- Section 294. -/
def permissionAttachmentsComply (action : ArticlesAction)
    (proposedAmendmentFiled proposedConsolidationFiled prescribedDocumentsAndFeesFiled : Prop) :
    Prop :=
  prescribedDocumentsAndFeesFiled ∧
    match action with
    | .ordinaryAmendment | .amendmentOfCoveredEntrenchedProvision | .otherCorrection =>
      proposedAmendmentFiled
    | .consolidation => proposedConsolidationFiled
    | _ => True

/-- Section 295. -/
def authorityPermissionDispositionComplies (permissionBody : PermissionAuthority)
    (completeApplicationReceived reasonedReportPrepared considersGrantAdvisable
      permissionGranted : Prop) : Prop :=
  completeApplicationReceived →
    match permissionBody with
    | .minister => reasonedReportPrepared
    | .authority => considersGrantAdvisable → permissionGranted

/-- Section 296. -/
def ministerMayPermitCancellation (concernsAmalgamationOrContinuanceArticles
    ministerConsidersAdvisable : Prop) : Prop :=
  concernsAmalgamationOrContinuanceArticles ∧ ministerConsidersAdvisable

/-- Section 297. -/
def authorityMayOrderConsolidation (isInsuranceCompany : Prop) : Prop := isInsuranceCompany

/-- Section 298. -/
def corporateDecisionNotificationComplies (sentToRegulatedCorporation documentJustifiesDecision :
    Prop) : Prop :=
  sentToRegulatedCorporation ∧ documentJustifiesDecision

/-- Section 299. -/
def maySendAuthorizedArticlesOrCancellationToRegistrar (permissionDocumentReceived
    appropriatePreviouslyFiledArticlesOrCancellationApplication permissionDocumentAttached : Prop) :
    Prop :=
  permissionDocumentReceived ∧ appropriatePreviouslyFiledArticlesOrCancellationApplication ∧
    permissionDocumentAttached

/-- Section 300. -/
def certifiedCopyTransmissionRequired (regulatedCorporationAmendedOrConsolidatedArticlesDeposited :
    Prop) : Prop :=
  regulatedCorporationAmendedOrConsolidatedArticlesDeposited

/-- Section 301, also applicable to requested cancellation. -/
def mutualInterestArticlesChangeWithoutEffect (affectsMutualLegalPersonOrMemberRights
    affectsMutualLegalPersonsControlOrCapitalHoldingDuty : Prop) : Prop :=
  affectsMutualLegalPersonOrMemberRights ∨ affectsMutualLegalPersonsControlOrCapitalHoldingDuty

/-- Section 302. -/
def mutualCompanyDecisionProcessingComplies (ministerDecided ministerAttestationSentToAuthority
    authorityReceivesAttestationOrGrants processedArticlesOrCancellation
    appropriateCertificateIssued sentRequiredCopiesToRegistrar : Prop) : Prop :=
  (ministerDecided → ministerAttestationSentToAuthority) ∧
    (authorityReceivesAttestationOrGrants →
      processedArticlesOrCancellation ∧ appropriateCertificateIssued ∧ sentRequiredCopiesToRegistrar)

/-- Section 303. -/
def eligibleForContinuanceAsInsuranceCompany (constitutedOutsideQuebec
    governingLawConfersInsurerCapacity authorizedUnderPrivateQuebecAct : Prop) : Prop :=
  (constitutedOutsideQuebec ∧ governingLawConfersInsurerCapacity) ∨ authorizedUnderPrivateQuebecAct

inductive ContinuedCompanyForm where
  | businessCorporation | mutualCompany
  deriving DecidableEq

def requiredContinuedCompanyForm (isOfBusinessCorporationNature : Bool) : ContinuedCompanyForm :=
  if isOfBusinessCorporationNature then .businessCorporation else .mutualCompany

/-- Section 304. -/
def continuanceApplicationRequirementsMet (articlesUnderSection289Filed
    applicationFiledWithAuthority ministerPermitted authorizedInsurerOfBusinessCorporationNature
    significantInterestHoldersNamesAndAddressesIncluded : Prop) : Prop :=
  articlesUnderSection289Filed ∧ applicationFiledWithAuthority ∧ ministerPermitted ∧
    (authorizedInsurerOfBusinessCorporationNature → significantInterestHoldersNamesAndAddressesIncluded)

/-- Section 305. -/
def continuanceAttachmentsComply (articlesAndSection292Documents ministerPrescribedDocuments
    governmentPrescribedProcessingFees : Prop) : Prop :=
  articlesAndSection292Documents ∧ ministerPrescribedDocuments ∧ governmentPrescribedProcessingFees

/-- Section 306. The additional application is filed at the same time. -/
def accompanyingAuthorizationApplicationRequired (constitutedOutsideQuebec
    applicantsContinuanceFiled alreadyAuthorizedInsurer : Prop) : Prop :=
  constitutedOutsideQuebec ∧ applicantsContinuanceFiled ∧ ¬ alreadyAuthorizedInsurer

/-- Section 307. -/
def authorityContinuanceReportComplies (addressedAnyRequiredAuthorizationApplication
    reasonsForGrantOrDenial includedSection216Information : Prop) : Prop :=
  addressedAnyRequiredAuthorizationApplication ∧ reasonsForGrantOrDenial ∧
    includedSection216Information

/-- Section 308. -/
def mustSendContinuanceRecordToMinister (reportPrepared accompanyingAuthorizationDenied : Prop) :
    Prop :=
  reportPrepared ∧ ¬ accompanyingAuthorizationDenied

/-- Section 309. -/
def ministerMayAllowContinuance (authorizedInsurer ministerConsidersAdvisable : Prop) : Prop :=
  authorizedInsurer ∧ ministerConsidersAdvisable

/-- Section 310. -/
def continuanceDecisionNoticeComplies (attestationSentToInsurer attestationSentToAuthority :
    Prop) : Prop :=
  attestationSentToInsurer ∧ attestationSentToAuthority

/-- Section 311, for continuance as a regulated business corporation. -/
def maySendContinuanceArticlesToRegistrar (ministerPermissionAttestationReceived
    sameArticlesAsContinuanceApplication ministerPermissionAttestationAttached : Prop) : Prop :=
  ministerPermissionAttestationReceived ∧ sameArticlesAsContinuanceApplication ∧
    ministerPermissionAttestationAttached

/-- Section 312. Use the effective date and time, if any, shown on the certificate. -/
def continuanceEffectiveTimestamp (registrarCertificateTimestamp : Nat) : Nat :=
  registrarCertificateTimestamp

inductive PrivateActContinuanceEffect where
  | actReplacedByArticles | actContinuesWithUpdatedInsurerReferences
  deriving DecidableEq

def privateActEffectOnCorporateContinuance (mutualInterestInsurer : Bool) :
    PrivateActContinuanceEffect :=
  if mutualInterestInsurer then .actContinuesWithUpdatedInsurerReferences else .actReplacedByArticles

def mutualInterestContinuanceTermDeemedUnwritten (impairsProtectedRightsOrControlDuty : Prop) :
    Prop :=
  impairsProtectedRightsOrControlDuty

/-- Section 313. -/
def registrarMustSendCertifiedContinuanceArticles
    (corporateContinuanceArticlesDeposited : Prop) : Prop :=
  corporateContinuanceArticlesDeposited

/-- Section 314. -/
def mutualContinuanceProcessingComplies (ministerAttestationReceived
    processedArticlesAndIssuedChapterXVIIICertificate sentCopiesToRegistrarForDeposit : Prop) :
    Prop :=
  ministerAttestationReceived →
    processedArticlesAndIssuedChapterXVIIICertificate ∧ sentCopiesToRegistrarForDeposit

/-- Section 315. -/
def privateActInsurerMayApply (authorizedInsurerConstitutedUnderQuebecPrivateAct
    membersSpecialResolutionAuthorizes : Prop) : Prop :=
  authorizedInsurerConstitutedUnderQuebecPrivateAct ∧ membersSpecialResolutionAuthorizes

/-- Section 316. -/
def ministerMayEntrenchProvision (qualifyingQuebecPrivateActInsurer
    conditionOrRestrictionInPrivateAct alreadyPrescribedByInsurersAct : Prop) : Prop :=
  qualifyingQuebecPrivateActInsurer ∧ conditionOrRestrictionInPrivateAct ∧
    ¬ alreadyPrescribedByInsurersAct

/-- Section 317. -/
def mayApplyToContinueOutsideQuebec (ministerPermission mutualCompanyIsFederationMember
    federationAuthorizedMinisterialApplication mutualInterestRegulatedBusinessCorporation : Prop) :
    Prop :=
  ministerPermission ∧
    (mutualCompanyIsFederationMember → federationAuthorizedMinisterialApplication) ∧
    ¬ mutualInterestRegulatedBusinessCorporation

/-- Section 318. -/
def outboundPermissionApplicationComplies (filedWithAuthority
    showsNoInjuryToPolicyholdersOtherCreditorsAndMembers : Prop) : Prop :=
  filedWithAuthority ∧ showsNoInjuryToPolicyholdersOtherCreditorsAndMembers

/-- Section 319. -/
def outboundPermissionAttachmentsComply (section150Notice applicableCertifiedFederationResolution
    prescribedDocuments prescribedFees : Prop) : Prop :=
  section150Notice ∧ applicableCertifiedFederationResolution ∧ prescribedDocuments ∧ prescribedFees

/-- Section 320. -/
def authorityOutboundReviewComplies (completeApplicationReceived
    section155PublicationAndReviewCompleted reasonedReportPrepared includesAuthorityNoInjuryAssessment :
    Prop) : Prop :=
  completeApplicationReceived →
    section155PublicationAndReviewCompleted ∧ reasonedReportPrepared ∧ includesAuthorityNoInjuryAssessment

end QuebecLaw.Insurers.ArticlesAndContinuance

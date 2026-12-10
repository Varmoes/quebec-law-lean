import Std

namespace QuebecLaw.TrustCompanies.CorporateContinuanceAndAmalgamation

inductive PermissionBody where
  | authority | minister

inductive ArticlesApplication where
  | amendOrCorrect | consolidate | cancel

/-- Section 210. Supply information under the applicable regulation. -/
def permissionApplicationInformationComplies (_body : PermissionBody)
    (informationPrescribedByApplicableRegulationIncluded : Prop) : Prop :=
  informationPrescribedByApplicableRegulationIncluded

/-- Section 211. -/
def permissionApplicationAttachmentsComply (kind : ArticlesApplication)
    (proposedArticlesOfAmendment proposedConsolidatedArticles prescribedDocuments
      governmentPrescribedFees : Prop) : Prop :=
  prescribedDocuments ∧ governmentPrescribedFees ∧
    match kind with
    | .amendOrCorrect => proposedArticlesOfAmendment
    | .consolidate => proposedConsolidatedArticles
    | .cancel => True

/-- Section 212. -/
def authorityProcessingComplies (body : PermissionBody)
    (completeApplicationReceived reasonedReportPrepared regardsOwnPermissionAsAdvisable
      grantedPermission : Prop) : Prop :=
  completeApplicationReceived →
    match body with
    | .minister => reasonedReportPrepared
    | .authority => regardsOwnPermissionAsAdvisable → grantedPermission

/-- Section 213. -/
def ministerMayPermitCancellation (articlesOfAmalgamationOrContinuance considersAdvisable : Prop) :
    Prop :=
  articlesOfAmalgamationOrContinuance ∧ considersAdvisable

/-- Section 214. -/
def rulingNotificationComplies (sentToCorporation providesReasons : Prop) : Prop :=
  sentToCorporation ∧ providesReasons

/-- Section 215. -/
def maySendAuthorizedArticlesOrCancellationToRegistrar (permissionDocumentReceived
    transmittedPreviouslyFiledArticlesOrCancellationApplication permissionDocumentAttached : Prop) :
    Prop :=
  permissionDocumentReceived ∧ transmittedPreviouslyFiledArticlesOrCancellationApplication ∧
    permissionDocumentAttached

/-- Section 216. -/
def registrarMustSendCertifiedAmendedOrConsolidatedArticles (regulatedCorporationArticlesDeposited :
    Prop) : Prop :=
  regulatedCorporationArticlesDeposited

/-- Section 217. Keep the two connective readings explicit. -/
inductive Edition where
  | french | english

def depositCapacityInEdition (edition : Edition) (canSolicit canReceivePublicDeposits : Prop) :
    Prop :=
  match edition with
  | .french => canSolicit ∧ canReceivePublicDeposits
  | .english => canSolicit ∨ canReceivePublicDeposits

def eligibleToContinueAsRegulatedCorporation (outsideQuebecAndOfBusinessCorporationNature
    governingLawConfersTrustCompanyCapacity statutoryDepositCapacity
    cooperativeGroupLegalPersonCoveredBySection40_26 : Prop) : Prop :=
  (outsideQuebecAndOfBusinessCorporationNature ∧
    (governingLawConfersTrustCompanyCapacity ∨ statutoryDepositCapacity)) ∨
    cooperativeGroupLegalPersonCoveredBySection40_26

/-- Section 218. -/
def inboundContinuanceApplicationComplies (section289ArticlesFiled applicationFiledWithAuthority
    ministerPermitted namesAndAddressesOfSignificantInterestHoldersIncluded : Prop) : Prop :=
  section289ArticlesFiled ∧ applicationFiledWithAuthority ∧ ministerPermitted ∧
    namesAndAddressesOfSignificantInterestHoldersIncluded

/-- Section 219. -/
def inboundContinuanceAttachmentsComply (articlesAndSection292Documents
    ministerPrescribedDocuments governmentPrescribedProcessingFees : Prop) : Prop :=
  articlesAndSection292Documents ∧ ministerPrescribedDocuments ∧ governmentPrescribedProcessingFees

/-- Section 220. -/
def mustSubmitConcurrentAuthorizationApplication (appliedToContinue authorizedTrustCompany
    authorizedDepositInstitution : Prop) : Prop :=
  appliedToContinue ∧ ¬ authorizedTrustCompany ∧ ¬ authorizedDepositInstitution

/-- Section 221. -/
def inboundContinuanceReportComplies (processedAnyApplicableAuthorizationApplication
    reportProvidesReasonsForGrantOrDenial reportIncludesSection171Information : Prop) : Prop :=
  processedAnyApplicableAuthorizationApplication ∧ reportProvidesReasonsForGrantOrDenial ∧
    reportIncludesSection171Information

/-- Section 222. -/
def mustSendInboundRecordToMinister (reportPrepared accompanyingAuthorizationApplicationDenied :
    Prop) : Prop :=
  reportPrepared ∧ ¬ accompanyingAuthorizationApplicationDenied

/-- Section 223. -/
def ministerMayAllowInboundContinuance (authorizedTrustCompany authorizedDepositInstitution
    ministerConsidersAdvisable : Prop) : Prop :=
  (authorizedTrustCompany ∨ authorizedDepositInstitution) ∧ ministerConsidersAdvisable

/-- Section 224. -/
def inboundDecisionNoticeComplies (attestationSentToApplicant attestationSentToAuthority : Prop) :
    Prop :=
  attestationSentToApplicant ∧ attestationSentToAuthority

/-- Section 225. -/
def maySendInboundContinuanceArticlesToRegistrar (ministerPermissionAttestationReceived
    transmittedArticlesOriginallyFiled attestationAttached : Prop) : Prop :=
  ministerPermissionAttestationReceived ∧ transmittedArticlesOriginallyFiled ∧ attestationAttached

/-- Section 226. The date and any effective time come from the certificate. -/
structure CertificateTime where
  date : Nat
  time : Option Nat
  deriving DecidableEq

def inboundContinuanceEffectiveAt (registrarCertificateTime : CertificateTime) : CertificateTime :=
  registrarCertificateTime

/-- Section 227. -/
def registrarMustSendCertifiedContinuanceArticles (continuanceArticlesDeposited : Prop) : Prop :=
  continuanceArticlesDeposited

/-- Section 228. -/
def mayApplyToContinueOutsideQuebec (ministerPermitted followsSection297Procedure : Prop) : Prop :=
  ministerPermitted ∧ followsSection297Procedure

/-- Section 229. -/
def outboundPermissionApplicationComplies (filedWithAuthority
    noInjuryToAuthorizedContractParties noInjuryToOtherAuthorizedActRightHolders
    noInjuryToOtherCreditors noInjuryToShareholders : Prop) : Prop :=
  filedWithAuthority ∧ noInjuryToAuthorizedContractParties ∧ noInjuryToOtherAuthorizedActRightHolders ∧
    noInjuryToOtherCreditors ∧ noInjuryToShareholders

/-- Section 230. -/
def outboundPermissionAttachmentsComply (section130NoticeOfRegulatorChange
    ministerPrescribedDocuments governmentPrescribedFees : Prop) : Prop :=
  section130NoticeOfRegulatorChange ∧ ministerPrescribedDocuments ∧ governmentPrescribedFees

/-- Section 231. The assessment here follows this section's enumerated
list, which differs from section 229's application showing. -/
def authorityOutboundReportComplies (section134PublicationAndReviewCompleted
    reasonedReportPrepared addressesInjuryToAuthorizedContractPartiesOtherCreditorsAndShareholders :
    Prop) : Prop :=
  section134PublicationAndReviewCompleted ∧ reasonedReportPrepared ∧
    addressesInjuryToAuthorizedContractPartiesOtherCreditorsAndShareholders

/-- Section 232. -/
def outboundRecordTransmissionComplies (report application accompanyingDocumentsSentToMinister :
    Prop) : Prop :=
  report ∧ application ∧ accompanyingDocumentsSentToMinister

/-- Section 233. -/
def ministerMayPermitOutboundApplication (regulatedCorporation considersPermissionAdvisable :
    Prop) : Prop :=
  regulatedCorporation ∧ considersPermissionAdvisable

/-- Section 234. The French expressly names the regulated corporation among
the attestation recipients; both require filing the attestation with registrar. -/
def outboundAttestationComplies (edition : Edition) (sentToAuthority sentToCorporation
    corporationAttachedAttestationToRegistrarApplication : Prop) : Prop :=
  sentToAuthority ∧ corporationAttachedAttestationToRegistrarApplication ∧
    match edition with
    | .french => sentToCorporation
    | .english => True

/-- Section 235. -/
def discontinuanceEffectiveAt (section302CertificateTime : CertificateTime) : CertificateTime :=
  section302CertificateTime

def discontinuanceCertificateRoutingComplies (certifiedCopySentByRegistrarToAuthority : Prop) :
    Prop :=
  certifiedCopySentByRegistrarToAuthority

/-- Section 236. -/
def amalgamationPermissionRequirementsMet (ministerPermitted applicationFiledWithAuthority
    section129NoticeAttached articlesFiled agreementFiledIfApplicable : Prop) : Prop :=
  ministerPermitted ∧ applicationFiledWithAuthority ∧ section129NoticeAttached ∧ articlesFiled ∧
    agreementFiledIfApplicable

/-- Section 237. Supply the activity set for each constituent regulated
corporation, and authorization of the resulting corporation. -/
def amalgamatedCorporationAuthorizedForAllActivities {Activity : Type}
    (regulatedConstituentActivities : List (List Activity))
    (amalgamatedCorporationAuthorized : Activity → Prop) : Prop :=
  ∀ activities ∈ regulatedConstituentActivities, ∀ activity ∈ activities,
    amalgamatedCorporationAuthorized activity

/-- Section 238. -/
def amalgamationApplicationComplies (regulatedCorporations : Nat)
    (section129Information includedAuthorityPrescribedInformation
      identifiesAllSignificantInterestHoldersIfAny jointApplication : Prop) : Prop :=
  section129Information ∧ includedAuthorityPrescribedInformation ∧
    identifiesAllSignificantInterestHoldersIfAny ∧ (1 < regulatedCorporations → jointApplication)

/-- Section 239. -/
def amalgamationAttachmentsComply (notice articles shortFormAmalgamation
    hasRegulatedBusinessCorporation agreementAttached shareholderSpecialResolutions
    boardResolutions ministerPrescribedDocuments governmentPrescribedFees : Prop) : Prop :=
  notice ∧ articles ∧
    ((shortFormAmalgamation ∧ hasRegulatedBusinessCorporation) ∨ agreementAttached) ∧
    (shortFormAmalgamation → boardResolutions) ∧
    (¬ shortFormAmalgamation → shareholderSpecialResolutions) ∧
    ministerPrescribedDocuments ∧ governmentPrescribedFees

end QuebecLaw.TrustCompanies.CorporateContinuanceAndAmalgamation

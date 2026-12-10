import Std

namespace QuebecLaw.Cooperatives.ContinuanceAndMinisterialFilings

inductive Edition where
  | french | english

inductive OutboundEntity where
  | businessCorporation | companiesActPartIIILegalPerson
  deriving DecidableEq

/-- Section 257. Approval precedes authorization by members. -/
def outboundContinuanceRequirementsMet (_form : OutboundEntity)
    (liableToDissolutionUnderSection188 planSubmitted ministerApproved thenMembersAuthorized : Prop) :
    Prop :=
  liableToDissolutionUnderSection188 ∧ planSubmitted ∧ ministerApproved ∧ thenMembersAuthorized

/-- Section 258. -/
def outboundPlanContentsComply (form : OutboundEntity)
    (directorNamesAndDomiciles electionMethod generalReserveAgreement shareSubstitutionPayment
      fractionalSharePayment organizationTermsIfNeeded informationRequiredByMinister
      conversionTerms : Prop) : Prop :=
  directorNamesAndDomiciles ∧ electionMethod ∧ generalReserveAgreement ∧ shareSubstitutionPayment ∧
    fractionalSharePayment ∧ organizationTermsIfNeeded ∧ informationRequiredByMinister ∧
    match form with
    | .businessCorporation => conversionTerms
    | .companiesActPartIIILegalPerson => True

/-- Section 259. Both versions mention approval with or without amendment.
Only the French phrasing states the approval as a duty. -/
def approvalStatedAsDuty : Edition → Bool
  | .french => true
  | .english => false

/-- Section 259.1. -/
def outboundAuthorizationMeetingComplies (specialMeetingCalledForContinuance
    membersAdoptedAuthorizationResolution : Prop) : Prop :=
  specialMeetingCalledForContinuance ∧ membersAdoptedAuthorizationResolution

/-- Section 259.2. Counts only votes cast at the special meeting. -/
def outboundResolutionComplies (form : OutboundEntity) (votesCast votesFor signersAuthorized : Nat) :
    Prop :=
  0 < votesCast ∧ votesFor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesFor ∧
    match form with
    | .businessCorporation => signersAuthorized = 1
    | .companiesActPartIIILegalPerson => 3 ≤ signersAuthorized

/-- Section 260. Dates are comparable chronological indices. -/
def inboundContinuanceEffectiveDate (ministerApprovalDate : Nat) (laterArticlesDate : Option Nat) :
    Nat :=
  max ministerApprovalDate (laterArticlesDate.getD ministerApprovalDate)

/-- Section 261. -/
def inboundPlanPreparedProperly (preparedByBusinessCorporationDirectors : Prop) : Prop :=
  preparedByBusinessCorporationDirectors

/-- Section 262. Supply the conditions that are applicable to the resulting
cooperative and the contents of its plan. -/
def businessCorporationInboundPlanComplies (directorNamesAndDomiciles electionMethod conversionTerms
    paymentIfSomeSharesNotConverted resultingCooperativeBylaws agriculturalDivisionElectionIfApplicable
    laterEffectiveDateIfApplicable necessaryOrganizationTerms : Prop) : Prop :=
  directorNamesAndDomiciles ∧ electionMethod ∧ conversionTerms ∧ paymentIfSomeSharesNotConverted ∧
    resultingCooperativeBylaws ∧ agriculturalDivisionElectionIfApplicable ∧ laterEffectiveDateIfApplicable ∧
    necessaryOrganizationTerms

/-- Section 263. -/
def shareholderAuthorizationForInboundContinuanceComplies (shareholdersAuthorizedUnderSection298 :
    Prop) : Prop :=
  shareholdersAuthorizedUnderSection298

/-- Section 264. -/
def directorsMayAbandonInboundContinuance (shareholdersSpecialResolutionAuthorizes : Prop) : Prop :=
  shareholdersSpecialResolutionAuthorizes

/-- Section 265. -/
def inboundArticlesContentsComply (nameOfBusinessCorporation section9Paragraphs1And3
    section10 section262Paragraph5_2 : Prop) : Prop :=
  nameOfBusinessCorporation ∧ section9Paragraphs1And3 ∧ section10 ∧ section262Paragraph5_2

/-- Section 265.1. The repealed paragraph 1 adds no attachment requirement. -/
def businessCorporationInboundAttachmentsComply (planExceptBylaws directorsListWithNamesAndDomiciles
    cooperativeDomicileNotice section263ComplianceAttestation otherMinisterRequiredMaterial :
    Prop) : Prop :=
  planExceptBylaws ∧ directorsListWithNamesAndDomiciles ∧ cooperativeDomicileNotice ∧
    section263ComplianceAttestation ∧ otherMinisterRequiredMaterial

/-- Section 265.2. -/
def inboundFilingComplies (applicationSignedByAuthorizedDirector applicationAndArticlesSentToMinister :
    Prop) : Prop :=
  applicationSignedByAuthorizedDirector ∧ applicationAndArticlesSentToMinister

/-- Section 266. -/
def ministerMayContinueBusinessCorporationAsCooperative (applicationArticlesAttachmentsFeesAndOtherMaterialReceived
    ministerConsidersAdvisable : Prop) : Prop :=
  applicationArticlesAttachmentsFeesAndOtherMaterialReceived ∧ ministerConsidersAdvisable

/-- Section 268. -/
def continuanceArticlesServeAsCooperativeArticles (effectiveDateReached : Prop) : Prop :=
  effectiveDateReached

/-- Section 269. -/
def rightsAndObligationsPreservedOnContinuance (subjectToChapterException : Prop) : Prop :=
  ¬ subjectToChapterException

/-- Section 269.1. The exclusions apply even when Chapter III otherwise
governs with necessary modifications. -/
inductive PartIIIChapterIIIException where
  | section260Paragraph1 | section262Paragraph3 | section262Paragraph4
  | section263 | section264 | section265_1Paragraph5

def partIIIContinuanceUsesAdaptedChapterIII (partIIILegalPerson : Prop) : Prop :=
  partIIILegalPerson

/-- Section 269.1.1. Use the explicit French and English terms for the last
item while preserving the shared plan approval and signing requirements. -/
def partIIIDirectorResolutionProcessComplies (edition : Edition)
    (approvedPlan authorizedOneDirectorAsSigner adoptedResultingBylaws adoptedResultingResolutions :
      Prop) : Prop :=
  approvedPlan ∧ authorizedOneDirectorAsSigner ∧
    match edition with
    | .french => adoptedResultingBylaws
    | .english => adoptedResultingResolutions

/-- Section 269.1.2. -/
def partIIIMemberRatificationComplies (votesCast votesFor : Nat)
    (specialGeneralMeetingCalledForRatification : Prop) : Prop :=
  specialGeneralMeetingCalledForRatification ∧ 0 < votesCast ∧ votesFor ≤ votesCast ∧
    2 * votesCast ≤ 3 * votesFor

/-- Respect the respective bilingual readings of the annulment authority. -/
def partIIIDirectorsMayAnnul (edition : Edition)
    (beforeMinisterIssuesArticles ministerAuthorizes resolutionAuthorizes : Prop) : Prop :=
  beforeMinisterIssuesArticles ∧
    match edition with
    | .french => ministerAuthorizes
    | .english => resolutionAuthorizes

/-- Section 269.1.3. -/
def partIIIAttestationComplies (accompaniesApplicationAndArticles attestsSections269_1_1And269_1_2 :
    Prop) : Prop :=
  accompaniesApplicationAndArticles ∧ attestsSections269_1_1And269_1_2

/-- Section 269.2. -/
def partIIIPlanShareRequirementsComply (planProvidesForSharesSubscription
    planProvidesForSharesPayment : Prop) : Prop :=
  planProvidesForSharesSubscription ∧ planProvidesForSharesPayment

/-- Section 269.3. -/
def documentsComplyWithMinisterialFormat (formAndTransmissionMethodSetForMediumFollowed :
    Prop) : Prop :=
  formAndTransmissionMethodSetForMediumFollowed

/-- Section 269.4. Input all actual receipt instants for a complete bundle. -/
def accompanyingBundleDeemedReceipt : List Nat → Option Nat
  | [] => none
  | head :: tail => some (tail.foldl max head)

/-- Section 269.5. -/
def ministerMustRefuseDeficientDocuments (missingRequiredStatements missingFeesOrDocuments
    nameContravenesListedProvision : Prop) : Prop :=
  missingRequiredStatements ∨ missingFeesOrDocuments ∨ nameContravenesListedProvision

/-- Section 269.6. -/
def ministerRegistrationComplies (allRequiredDocumentsRegisteredInGovernmentPrescribedManner : Prop) :
    Prop :=
  allRequiredDocumentsRegisteredInGovernmentPrescribedManner

/-- Section 269.7. -/
def copyEquivalentToOriginalAndProofOfRegistration (documentRequiredToBeRegistered
    certifiedByMinisterOrDesignee : Prop) : Prop :=
  documentRequiredToBeRegistered ∧ certifiedByMinisterOrDesignee

/-- Section 269.8. -/
def ministerMayIssueNoDissolutionProceedingsCertificate (requested cooperativeGovernedByAct
    noProceedingsBroughtUnderAct : Prop) : Prop :=
  requested ∧ cooperativeGovernedByAct ∧ noProceedingsBroughtUnderAct

/-- Section 269.9. -/
def technologyDocumentSignatureComplies (technologyDocumentRequiredToBeFiled
    meetsMinisterSignatureOrSubstituteRequirements : Prop) : Prop :=
  technologyDocumentRequiredToBeFiled → meetsMinisterSignatureOrSubstituteRequirements

/-- Section 269.10. Where a representative delegates transmission, it is
the representative who must perform the pre-transmission checks. -/
def electronicFilerPresumedAuthorized (filedElectronicallyWithMinisterForRequiredSigner
    responsibleVerifierCheckedIdentityBeforeSending responsibleVerifierCheckedConsentBeforeSending :
    Prop) : Prop :=
  filedElectronicallyWithMinisterForRequiredSigner ∧ responsibleVerifierCheckedIdentityBeforeSending ∧
    responsibleVerifierCheckedConsentBeforeSending

end QuebecLaw.Cooperatives.ContinuanceAndMinisterialFilings

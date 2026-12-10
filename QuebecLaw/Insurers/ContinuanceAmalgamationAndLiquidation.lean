namespace QuebecLaw.Insurers.ContinuanceAmalgamationAndLiquidation

def continuanceReportSentCompliantly (report application accompanyingDocuments sentToMinister :
    Prop) : Prop := report ∧ application ∧ accompanyingDocuments ∧ sentToMinister

def continuancePermissionAvailable (ministerConsidersAdvisable entailsDemutualization
    likelySurplusAppropriation : Prop) : Prop :=
  ministerConsidersAdvisable ∧ ¬ entailsDemutualization ∧ ¬ likelySurplusAppropriation

def continuanceDecisionTransmissionCompliant (attestationSentToCompany sentToAuthority
    includedWithRegistrarApplication : Prop) : Prop :=
  attestationSentToCompany ∧ sentToAuthority ∧ includedWithRegistrarApplication

/-- Chronologically ordered instants preserve any legally specified time of day. -/
def regulationCeasesByDiscontinuance (qualifyingCertificateIssued : Prop)
    (certificateInstant consideredInstant : Nat) : Prop :=
  qualifyingCertificateIssued ∧ certificateInstant ≤ consideredInstant

def discontinuanceCopyRequired (registrarIssuedCertificateForRegulatedCorporation : Prop) :
    Prop := registrarIssuedCertificateForRegulatedCorporation

def insuranceAmalgamationFilingCompliant (ministerPermission authorityApplication
    section149Notice articlesFiled applicableAgreementFiled : Prop) : Prop :=
  ministerPermission ∧ authorityApplication ∧ section149Notice ∧ articlesFiled ∧
    applicableAgreementFiled

def regulatedCorporationAmalgamationAllowed (amalgamatedCorporationAuthorizedInsurer : Prop) :
    Prop := amalgamatedCorporationAuthorizedInsurer

def mutualAmalgamationAllowed (allParticipantsMutual shortForm : Prop) : Prop :=
  allParticipantsMutual ∧ ¬ shortForm

structure MutualAgreementFields where
  requiredSuccessorArticlesProvisions : Prop
  eachDirectorNameAndDomicile : Prop
  participationCertificateRightsAndDutiesIfApplicable : Prop
  shareNumbersContributionsInterestAndApplicableConversion : Prop
  proposedOrRetainedBylaws : Prop
  federationNameIfApplicable : Prop
  necessaryCompletionAndManagementArrangements : Prop

def mutualAgreementCompliant (f : MutualAgreementFields) : Prop :=
  f.requiredSuccessorArticlesProvisions ∧ f.eachDirectorNameAndDomicile ∧
    f.participationCertificateRightsAndDutiesIfApplicable ∧
    f.shareNumbersContributionsInterestAndApplicableConversion ∧
    f.proposedOrRetainedBylaws ∧ f.federationNameIfApplicable ∧
    f.necessaryCompletionAndManagementArrangements

def applicationInformationCompliant (noticeInformation prescribedInformation
    significantHoldersNamedAndAddressedIfAny jointApplication : Prop)
    (participatingInsuranceCompanies : Nat) : Prop :=
  noticeInformation ∧ prescribedInformation ∧ significantHoldersNamedAndAddressedIfAny ∧
    (1 < participatingInsuranceCompanies → jointApplication)

def amalgamationDocumentsCompliant (articles specialResolutions boardResolutions
    shortForm regulatedCorporationParticipating agreement
    federationResolutionIfApplicable otherPrescribedDocuments fees : Prop) : Prop :=
  articles ∧ (shortForm → boardResolutions) ∧ (¬ shortForm → specialResolutions) ∧
    ((¬ shortForm ∨ ¬ regulatedCorporationParticipating) → agreement) ∧
    federationResolutionIfApplicable ∧ otherPrescribedDocuments ∧ fees

def authorityReportRequired (completeApplicationWithDocumentsAndFeesReceived : Prop) :
    Prop := completeApplicationWithDocumentsAndFeesReceived

def authorityReportCompliant (reasonsForGrantOrDenial includesSection216Information : Prop) :
    Prop := reasonsForGrantOrDenial ∧ includesSection216Information

def authorityMustForwardAmalgamationReport (reportReady
    authorityDeterminesSuccessorWouldNotBeAuthorized : Prop) : Prop :=
  reportReady ∧ ¬ authorityDeterminesSuccessorWouldNotBeAuthorized

def ministerialAmalgamationPermissionAvailable (ministerConsidersAdvisable : Prop) : Prop :=
  ministerConsidersAdvisable

def entrenchedProvisionMayBeRequired (inPredecessorArticles qualifiesUnderSection316 : Prop) :
    Prop := inPredecessorArticles ∧ qualifiesUnderSection316

def amalgamationDecisionAttestationCompliant (sentToAuthority sentToAmalgamatingCompanies :
    Prop) : Prop := sentToAuthority ∧ sentToAmalgamatingCompanies

def businessCorporationRegistrarFilingAllowed (permissionDocumentReceived
    sameArticlesAsFiledWithApplication permissionDocumentAccompaniesArticles : Prop) : Prop :=
  permissionDocumentReceived ∧ sameArticlesAsFiledWithApplication ∧
    permissionDocumentAccompaniesArticles

def regulatedSuccessorFromCertificate (certificateIssued : Prop)
    (certificateInstant consideredInstant : Nat) : Prop :=
  certificateIssued ∧ certificateInstant ≤ consideredInstant

def mutualInterestStatusContinues (regulatedSuccessor anyPredecessorMutualInterest : Prop) :
    Prop := regulatedSuccessor ∧ anyPredecessorMutualInterest

def privateActDeparturePermitted (articleConsistentWithBothActs
    preservesProtectedRightsAndControlObligations : Prop) : Prop :=
  articleConsistentWithBothActs ∧ preservesProtectedRightsAndControlObligations

def contraryArticleDeemedUnwritten (contradictsProtectedRightsOrObligations : Prop) : Prop :=
  contradictsProtectedRightsOrObligations

def registrarCertifiedCopyRequired (regulatedCorporationArticlesDeposited : Prop) : Prop :=
  regulatedCorporationArticlesDeposited

def mutualAmalgamationProcessingCompliant (articlesProcessed chapterXVIIICertificateIssued
    copiesSentToRegistrar copiesDeposited : Prop) : Prop :=
  articlesProcessed ∧ chapterXVIIICertificateIssued ∧ copiesSentToRegistrar ∧ copiesDeposited

def titleCessationGate (continuedOutsideQuebec fullFinalRevocation : Prop) : Prop :=
  continuedOutsideQuebec ∨ fullFinalRevocation

def corporationCeasesTitleRegulation (fullRevocation finalRevocation : Prop) : Prop :=
  fullRevocation ∧ finalRevocation

def corporationFullRevocationApplicationAllowed (shareholdersAuthorizeApplication
    shareholdersAuthorizeNameChange newNameContainsReservedWordOrExpression : Prop) : Prop :=
  shareholdersAuthorizeApplication ∧ shareholdersAuthorizeNameChange ∧
    ¬ newNameContainsReservedWordOrExpression

def shareholderResolutionCompliant (specialResolution authorizesDirectorOrOfficerToPrepareAndSignBothSets :
    Prop) : Prop := specialResolution ∧ authorizesDirectorOrOfficerToPrepareAndSignBothSets

def dissolutionInstrumentHasLimitedEffect (section304InstrumentForRegulatedCorporation
    stillRegulatedByTitle : Prop) : Prop :=
  section304InstrumentForRegulatedCorporation ∧ stillRegulatedByTitle

def mutualActivitiesAllowedAfterFullFinalRevocation (onlyForLiquidationAndDissolution :
    Prop) : Prop := onlyForLiquidationAndDissolution

def mutualCeasesTitleRegulation (dissolved : Prop) : Prop := dissolved

def mutualFullRevocationApplicationAllowed (membersConsentToDissolution appointedLiquidator :
    Prop) : Prop := membersConsentToDissolution ∧ appointedLiquidator

def mutualDissolutionGround (membersConsent closedLiquidationOrderedWithinQualifyingReceivership :
    Prop) : Prop := membersConsent ∨ closedLiquidationOrderedWithinQualifyingReceivership

def mutualDissolutionAllowed (liquidationCompleted qualifyingDissolutionGround : Prop) :
    Prop := liquidationCompleted ∧ qualifyingDissolutionGround

def mutualLiquidationMayBegin (fullRevocation finalRevocation : Prop) : Prop :=
  fullRevocation ∧ finalRevocation

def propertyProceedingsStayed (section173FullRevocationIntentionNoticePublished
    courtAuthorizesProceedingOrEndsStay : Prop) : Prop :=
  section173FullRevocationIntentionNoticePublished ∧ ¬ courtAuthorizesProceedingOrEndsStay

def creditorCostsExcluded (incurredAfterCreditorInformedOfLiquidation : Prop) : Prop :=
  incurredAfterCreditorInformedOfLiquidation

def stayExceptionAvailable (superiorCourtJudgeInHeadOfficeDistrict
    judicialConditionsSatisfied : Prop) : Prop :=
  superiorCourtJudgeInHeadOfficeDistrict ∧ judicialConditionsSatisfied

def authoritySupervisionRequired (mutualCompanyLiquidation : Prop) : Prop :=
  mutualCompanyLiquidation

def courtApplicationNoticeRequired (courtApplicationUnderBusinessCorporationsAct : Prop) :
    Prop := courtApplicationUnderBusinessCorporationsAct

end QuebecLaw.Insurers.ContinuanceAmalgamationAndLiquidation

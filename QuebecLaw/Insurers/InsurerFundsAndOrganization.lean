import QuebecLaw.DepositProtection.GuaranteeAndConfidentiality

namespace QuebecLaw.Insurers.InsurerFundsAndOrganization

/-- Section 177. Declaration of insurer register changes due within 30 days unless Authority already informed by compliant means. -/
def registerChangeDeclarationCompliant
    (authorizedInsurerRegisterChange authorityAlreadyInformedUnderAct : Prop) (daysAfterEvent : Nat) : Prop :=
   (authorizedInsurerRegisterChange ∧ ¬ authorityAlreadyInformedUnderAct) → daysAfterEvent ≤ 30

/-- Section 178. Privileged prescribed information and bar on compelled testimony or production. -/
def supervisoryEvidencePrivileged
    (ministerPrescribedInformation heldByAuthorizedInsurer relatedToAuthoritySupervision civilOrAdministrativeProceeding : Prop) : Prop :=
  QuebecLaw.DepositProtection.GuaranteeAndConfidentiality.supervisoryInformationPrivileged ministerPrescribedInformation heldByAuthorizedInsurer relatedToAuthoritySupervision civilOrAdministrativeProceeding

/-- Section 179. Evidence exceptions for officials, Office des professions where applicable, insurer and other compellable parties. -/
def supervisoryEvidenceUseAllowed
    (attorneyGeneralMinisterOrAuthority professionalOrderInsurer officeDesProfessions usingByConcernedInsurer underMinisterRegulation insurerCoveredProceeding compellablePerson compelledPersonCoveredProceeding qualifiedInitiator : Prop) : Prop :=
  attorneyGeneralMinisterOrAuthority ∨ (professionalOrderInsurer ∧ officeDesProfessions) ∨ (usingByConcernedInsurer ∧ underMinisterRegulation ∧ insurerCoveredProceeding ∧ qualifiedInitiator) ∨ (compellablePerson ∧ compelledPersonCoveredProceeding ∧ qualifiedInitiator)

/-- Section 180. Communication outside authorized routes or of protected material to Authority does not waive protection. -/
def communicationDoesNotWaiveProtection
    (outsidePermittedSupervisoryDisclosure protectedEvidenceCommunicatedToAuthority : Prop) : Prop :=
  QuebecLaw.DepositProtection.GuaranteeAndConfidentiality.communicationDoesNotWaiveProtection outsidePermittedSupervisoryDisclosure protectedEvidenceCommunicatedToAuthority

/-- Section 181. Excludes legally public information and material in documents sent under another Act. -/
def supervisoryChapterExcluded
    (informationLegallyPublic heldByAuthorizedInsurer includedInDocumentSentUnderAnotherAct : Prop) : Prop :=
  QuebecLaw.DepositProtection.GuaranteeAndConfidentiality.supervisoryConfidentialityChapterExcluded informationLegallyPublic heldByAuthorizedInsurer includedInDocumentSentUnderAnotherAct

/-- Section 182. SRO prudent management and separate due liability asset and sufficiency of capital standards. -/
def sroInsuranceFundManagementCompliant
    (soundPrudentFinancialManagement adequateAssetsToMeetDueLiabilities adequateCapitalForSustainability : Prop) : Prop :=
  soundPrudentFinancialManagement ∧ adequateAssetsToMeetDueLiabilities ∧ adequateCapitalForSustainability

/-- Section 183. SRO must be able to demonstrate prudent financial management to Authority. -/
def sroManagementDemonstrationRequired
    (sroInsuranceBusiness : Prop) : Prop :=
  sroInsuranceBusiness

/-- Section 184. Authority may order increased premiums and other sums with at least ten days for observations. -/
def sroIncreaseOrderAvailable
    (authorityAnticipatesContractHolderReceiptsInsufficientForAssetsOrCapital : Prop) (daysAllowedForObservations : Nat) : Prop :=
  authorityAnticipatesContractHolderReceiptsInsufficientForAssetsOrCapital ∧ 10 ≤ daysAllowedForObservations

/-- Section 185. Receivership limited to insurance business, possession of fund or insurance property and fund liquidation. -/
def sroReceivershipWithinScope
    (authorizedSro orderUnderFinancialSectorAct limitedToInsuranceBusiness receiverActionOnlyPossessCoveredPropertyOrLiquidateFund : Prop) : Prop :=
  authorizedSro ∧ orderUnderFinancialSectorAct ∧ limitedToInsuranceBusiness ∧ receiverActionOnlyPossessCoveredPropertyOrLiquidateFund

/-- Section 186. Applies listed chapters, divisions and §112 to SRO insurance business. -/
def sroInsuranceBusinessProvisionApplies
    (authorizedSroInsuranceBusiness enumeratedProvision : Prop) : Prop :=
  authorizedSroInsuranceBusiness ∧ enumeratedProvision

/-- Section 187. Exclusive-purpose and exclusive-class limitations for regulations and guidelines. -/
def sroRegulationOrGuidelineApplies
    (specificallyApplicableOnlyToAuthorizedSros concernsOnlyPrudentInsuranceFinancialManagement : Prop) : Prop :=
  specificallyApplicableOnlyToAuthorizedSros ∧ concernsOnlyPrudentInsuranceFinancialManagement

/-- Section 188. Required constituting contract content across active paragraphs. -/
def reciprocalUnionContractCompliant
    (name organsAndOperations representativeDesignation membershipAndDissolutionRules auditorAndActuary poolingAndAssessmentRules prescribedAdditionalMeasures : Prop) : Prop :=
  name ∧ organsAndOperations ∧ representativeDesignation ∧ membershipAndDissolutionRules ∧ auditorAndActuary ∧ poolingAndAssessmentRules ∧ prescribedAdditionalMeasures

/-- Section 189. Authorized reciprocal union pooled sums sufficient against due liabilities. -/
def reciprocalUnionPoolingSufficient
    (pooledMemberSums : Nat) (liabilitiesAsDue : Nat) : Prop :=
  liabilitiesAsDue ≤ pooledMemberSums

/-- Section 190. Contract amendment triggers authorization review and prompt submission in lieu of unpublished notice route. -/
def reciprocalAmendmentSubmissionCompliant
    (section188ContractAmended authorizationReviewed amendedContractSentWithoutDelay amendedContractSubstitutesForNoticeAndIsNotPublished : Prop) : Prop :=
  section188ContractAmended → authorizationReviewed ∧ amendedContractSentWithoutDelay ∧ amendedContractSubstitutesForNoticeAndIsNotPublished

/-- Section 191. Union representative or designated attorney can enforce or defend union rights in own name. -/
def reciprocalCourtRepresentationAvailable
    (unionRepresentativeOrDesignatedAttorney actingInCapacityAndOwnName exercisesUnionRightsAsPlaintiffOrDefendant : Prop) : Prop :=
  unionRepresentativeOrDesignatedAttorney ∧ actingInCapacityAndOwnName ∧ exercisesUnionRightsAsPlaintiffOrDefendant

/-- Section 192. Authority may order increased member collections after notice period. -/
def reciprocalIncreaseOrderAvailable
    (authorityAnticipatesInsufficientPoolForDueLiabilities : Prop) (daysAllowedForObservations : Nat) : Prop :=
  authorityAnticipatesInsufficientPoolForDueLiabilities ∧ 10 ≤ daysAllowedForObservations

/-- Section 193. Limited targets, activity scope and remedies for reciprocal receivership. -/
def reciprocalReceivershipWithinScope
    (authorizedReciprocalUnion orderTargetsOnlyListedPersonsOrOrgans limitedToInsurerActivities receiverActionOnlyPossessOrLiquidateUnionProperty : Prop) : Prop :=
  authorizedReciprocalUnion ∧ orderTargetsOnlyListedPersonsOrOrgans ∧ limitedToInsurerActivities ∧ receiverActionOnlyPossessOrLiquidateUnionProperty

/-- Section 194. Applies Chapters I–III and VII–XII to authorized reciprocal unions. -/
def reciprocalApplicableChapter
    (chapter : Nat) : Prop :=
   (1 ≤ chapter ∧ chapter ≤ 3) ∨ (7 ≤ chapter ∧ chapter ≤ 12)

/-- Section 195. Limited subject and body class for regulation and guideline coverage. -/
def reciprocalRegulationOrGuidelineApplies
    (onlyForAuthorizedReciprocalUnions solelyAboutFundsSufficientForDueLiabilities : Prop) : Prop :=
  onlyForAuthorizedReciprocalUnions ∧ solelyAboutFundsSufficientForDueLiabilities

/-- Section 196. Insurance company classes, written Civil Code associations, limited Title III application to SROs and private-Act insurers. -/
def insuranceCompanyClass
    (businessCorporationFormedContinuedOrAmalgamatedUnderBca mutualCompany : Prop) : Prop :=
  businessCorporationFormedContinuedOrAmalgamatedUnderBca ∨ mutualCompany

/-- Section 197. Mutual-interest class requires controlling or capital-interest connection prescribed by private Act. -/
def mutualInterestInsurer
    (regulatedBusinessCorporationOrOtherAuthorizedQuebecInsurer privateActConstitutesMutualLegalPerson privateActRequiresThatPersonToHoldControlOrCapitalInterest : Prop) : Prop :=
  regulatedBusinessCorporationOrOtherAuthorizedQuebecInsurer ∧ privateActConstitutesMutualLegalPerson ∧ privateActRequiresThatPersonToHoldControlOrCapitalInterest

/-- Section 198. Residual BCA application subject to Title III limits, statutory exclusions and deeming of unanimous shareholder agreement elements as unwritten. -/
def businessCorporationsActAppliesToInsuranceCompany
    (insuranceCompany titleThreeLimitsApplication onStatutoryExclusionList concernsUnanimousShareholderAgreement : Prop) : Prop :=
  insuranceCompany ∧ ¬ titleThreeLimitsApplication ∧ ¬ onStatutoryExclusionList ∧ ¬ concernsUnanimousShareholderAgreement

/-- Section 199. Additional excluded provisions and audit division exclusion where federation supplies auditor. -/
def businessCorporationsActAppliesToMutualCompany
    (section198RouteApplies statutoryMutualExclusion auditorDivision federationProvidesAuditor : Prop) : Prop :=
  section198RouteApplies ∧ ¬ statutoryMutualExclusion ∧ ¬ (auditorDivision ∧ federationProvidesAuditor)

/-- Section 200. Authority replaces registrar except maintaining register, with adjusted member/shareholder and dividend/interest terminology. -/
def authorityReplacesRegistrarForMutualCompany
    (maintainingEnterpriseRegister : Prop) : Prop :=
  ¬ maintainingEnterpriseRegister

/-- Section 201. Ministerial decision following filing and notice for corporations, associations and mutual companies. -/
def titleThreeRegulationCommenced
    (eligibleCorporationAssociationOrMutualCompany ministerDecision applicationFiledWithAuthority noticeOfIntentionPublished : Prop) : Prop :=
  eligibleCorporationAssociationOrMutualCompany ∧ ministerDecision ∧ applicationFiledWithAuthority ∧ noticeOfIntentionPublished

/-- Section 202. Corporate application depends on shareholder authorization. -/
def corporateApplicationPermitted
    (businessCorporation shareholderAuthorization : Prop) : Prop :=
  businessCorporation ∧ shareholderAuthorization

/-- Section 203. Special resolution also authorizes director/officer to prepare and sign regulatory and name-change documents. -/
def corporateAuthorizationResolutionCompliant
    (specialResolution directorOrOfficerAuthorizedToPrepareAndSignBothSetsOfDocuments : Prop) : Prop :=
  specialResolution ∧ directorOrOfficerAuthorizedToPrepareAndSignBothSetsOfDocuments

/-- Section 204. Repurchase right through BCA procedure, including right to put all shares for holders of exclusively nonvoting shares. -/
def shareRepurchaseRightTriggered
    (specialResolutionForTitleThreeAndNameChange shareholder : Prop) : Prop :=
  specialResolutionForTitleThreeAndNameChange ∧ shareholder

/-- Section 205. One ministerial decision links formation and regulatory acceptance or refusal. -/
def mutualIncorporationAndRegulationLinked
    (incorporationGranted regulationGranted : Prop) : Prop :=
  incorporationGranted ↔ regulationGranted

/-- Section 206. Director-qualified promoters and at least 200 qualifying one-year insurance undertakings, outside D-9.2 when obtaining undertakings. -/
def mutualCompanyApplicationPermitted
    (promoterInitiative promotersQualifiedAsDirectors undertakingForInsuranceOrGroupEnrollmentWithinYearOfAuthorization : Prop) (personsWithUndertaking : Nat) : Prop :=
  promoterInitiative ∧ promotersQualifiedAsDirectors ∧ undertakingForInsuranceOrGroupEnrollmentWithinYearOfAuthorization ∧ 200 ≤ personsWithUndertaking

/-- Section 196. An insurance association's membership contract is written under the Civil Code. -/
def insuranceAssociationClass (writtenCivilCodeAssociationContractsBindAllMembers : Prop) :
    Prop :=
  writtenCivilCodeAssociationContractsBindAllMembers

/-- Section 200. The AMF must send enterprise-register filings to the registrar. -/
def registrarTransmissionDutyMet (documentRequiredToBeFiled sentByAuthorityToRegistrar : Prop) :
    Prop :=
  documentRequiredToBeFiled → sentByAuthorityToRegistrar

/-- Section 204. A shareholder owning no voting shares may demand repurchase of all shares. -/
def repurchaseOfAllNonvotingSharesAvailable (qualifyingSpecialResolution
    shareholderOwnsNoVotingShares : Prop) : Prop :=
  qualifyingSpecialResolution ∧ shareholderOwnsNoVotingShares

end QuebecLaw.Insurers.InsurerFundsAndOrganization

namespace QuebecLaw.AccessAndPrivacy.AuthorizedCommunications

/-- Section 67. The legislation need not expressly provide for the communication. -/
def actApplicationReleaseAuthorized (publicBodyReleasesPersonalInformation
    necessaryForApplyingActInQuebec : Prop) : Prop :=
  publicBodyReleasesPersonalInformation ∧ necessaryForApplyingActInQuebec

inductive EmploymentInstrument where
  | collectiveAgreement | decree | order | directive | regulation
  deriving DecidableEq

/-- Section 67.1. The instrument must establish conditions of employment. -/
def employmentInstrumentReleaseAuthorized (publicBodyReleasesPersonalInformation
    instrumentEstablishesWorkingConditions necessaryForImplementation : Prop)
    (_instrument : EmploymentInstrument) : Prop :=
  publicBodyReleasesPersonalInformation ∧ instrumentEstablishesWorkingConditions ∧
    necessaryForImplementation

structure EntrustedReleaseFacts where
  entrustedByPublicBody : Prop
  necessaryToPerformMandateOrContract : Prop
  mandateOrContractInWriting : Prop
  specifiesApplicableProvisionsAndProtectionMeasures : Prop
  recipientAnotherPublicBody : Prop
  recipientMemberOfProfessionalOrder : Prop
  confidentialityUndertakingsObtainedBeforeRelease : Prop
  privacyOfficerConsidersUndertakingsUnnecessary : Prop

/-- Section 67.2. The exempt recipient classes remove the required contract terms,
but the independent writing and confidentiality undertaking rules still apply. -/
def entrustedReleaseAuthorized (facts : EntrustedReleaseFacts) : Prop :=
  facts.entrustedByPublicBody ∧ facts.necessaryToPerformMandateOrContract ∧
    facts.mandateOrContractInWriting ∧
    (facts.specifiesApplicableProvisionsAndProtectionMeasures ∨ facts.recipientAnotherPublicBody ∨
      facts.recipientMemberOfProfessionalOrder) ∧
    (facts.confidentialityUndertakingsObtainedBeforeRelease ∨
      facts.privacyOfficerConsidersUndertakingsUnnecessary)

def mandateRecipientConfidentialityDutiesMet (violationOrAttempt notifiedOfficerWithoutDelay
    permitsConfidentialityVerification : Prop) : Prop :=
  (violationOrAttempt → notifiedOfficerWithoutDelay) ∧ permitsConfidentialityVerification

structure ResearchPrivacyAssessment where
  objectiveRequiresIdentifiableForm : Prop
  consentRequirementUnreasonable : Prop
  publicInterestOutweighsPrivacyImpact : Prop
  useProtectsConfidentiality : Prop
  onlyNecessaryInformationReleased : Prop

/-- Section 67.2.1. All five findings are required. -/
def researchPrivacyAssessmentSupportsRelease (findings : ResearchPrivacyAssessment) : Prop :=
  findings.objectiveRequiresIdentifiableForm ∧ findings.consentRequirementUnreasonable ∧
    findings.publicInterestOutweighsPrivacyImpact ∧ findings.useProtectsConfidentiality ∧
    findings.onlyNecessaryInformationReleased

structure ResearchRequest where
  written : Prop
  detailedActivitiesPresented : Prop
  groundsForFiveCriteriaStated : Prop
  allOtherSimilarRequestsIdentified : Prop
  technologiesDescribedIfApplicable : Prop
  ethicsDecisionProvidedIfApplicable : Prop

/-- Section 67.2.2. An inapplicable technology or ethics requirement is supplied as satisfied. -/
def researchRequestConforms (request : ResearchRequest) : Prop :=
  request.written ∧ request.detailedActivitiesPresented ∧ request.groundsForFiveCriteriaStated ∧
    request.allOtherSimilarRequestsIdentified ∧ request.technologiesDescribedIfApplicable ∧
    request.ethicsDecisionProvidedIfApplicable

structure ResearchAgreement where
  accessLimitedToNeedAndSignedConfidentiality : Prop
  useLimitedToPresentedPurpose : Prop
  matchingLimitedToPresentedFiles : Prop
  prohibitsIdentifiablePublicationOrDisclosure : Prop
  specifiesInformationWhenContactingParticipants : Prop
  providesProtectionMeasures : Prop
  setsRetentionPeriod : Prop
  requiresDestructionNotice : Prop
  requiresImmediateBreachOrNoncomplianceNoticeToBodyAndCommission : Prop

/-- Section 67.2.3. Minimum substantive agreement terms. -/
def researchAgreementContainsRequiredTerms (agreement : ResearchAgreement) : Prop :=
  agreement.accessLimitedToNeedAndSignedConfidentiality ∧
    agreement.useLimitedToPresentedPurpose ∧ agreement.matchingLimitedToPresentedFiles ∧
    agreement.prohibitsIdentifiablePublicationOrDisclosure ∧
    agreement.specifiesInformationWhenContactingParticipants ∧ agreement.providesProtectionMeasures ∧
    agreement.setsRetentionPeriod ∧ agreement.requiresDestructionNotice ∧
    agreement.requiresImmediateBreachOrNoncomplianceNoticeToBodyAndCommission

def researchAgreementInForce (commissionReceivedAgreement : Prop) (daysSinceReceipt : Nat) :
    Prop :=
  commissionReceivedAgreement ∧ 30 ≤ daysSinceReceipt

def researchReleaseAuthorized (qualifyingPublicBodyAndResearchPurpose priorAgreementConcluded
    agreementInForce : Prop) (assessment : ResearchPrivacyAssessment) (request : ResearchRequest)
    (agreement : ResearchAgreement) : Prop :=
  qualifyingPublicBodyAndResearchPurpose ∧ researchPrivacyAssessmentSupportsRelease assessment ∧
    researchRequestConforms request ∧ priorAgreementConcluded ∧
    researchAgreementContainsRequiredTerms agreement ∧ agreementInForce

inductive RegisteredCommunicationBasis where
  | section66 | section67 | section67_1 | section67_2 | section67_2_1 | section68 | other
  deriving DecidableEq

/-- Section 67.3. The payroll-related exception applies only to the release record. -/
def communicationMustBeRegistered (basis : RegisteredCommunicationBasis)
    (requiredForStatutoryDeductionOrPaymentPosting : Prop) : Prop :=
  basis ≠ .other ∧ ¬ requiredForStatutoryDeductionOrPaymentPosting

def collectionAgreementMustBeRegistered (coveredBy64ThirdParagraph : Prop) : Prop :=
  coveredBy64ThirdParagraph

def secondaryUseMustBeRegistered (authorizedUnder65_1SecondParagraphFirstThreeSubparagraphs :
    Prop) : Prop :=
  authorizedUnder65_1SecondParagraphFirstThreeSubparagraphs

def communicationEntryConforms (informationType recipient purpose reason
    section70_1Applies section70_1Identified : Prop) : Prop :=
  informationType ∧ recipient ∧ purpose ∧ reason ∧ (section70_1Applies → section70_1Identified)

structure CollectionRegisterEntry where
  collectingForNamedBody : Prop
  programRightOrPowerIdentified : Prop
  natureOfServiceOrMission : Prop
  informationType : Prop
  purpose : Prop
  accessCategoriesInBothBodies : Prop

def collectionRegisterEntryConforms (entry : CollectionRegisterEntry) : Prop :=
  entry.collectingForNamedBody ∧ entry.programRightOrPowerIdentified ∧
    entry.natureOfServiceOrMission ∧ entry.informationType ∧ entry.purpose ∧
    entry.accessCategoriesInBothBodies

def secondaryUseEntryConforms (authorizingSubparagraph statedAccessCategory
    thirdSubparagraphApplies necessaryLawProvisionIdentified : Prop) : Prop :=
  authorizingSubparagraph ∧ statedAccessCategory ∧
    (thirdSubparagraphApplies → necessaryLawProvisionIdentified)

/-- Section 67.4. The right concerns a request under the section 10 modalities. -/
def registerAccessAvailable (requestedUnderSection10 confirmationMayBeRefusedUnderListedSection :
    Prop) : Prop :=
  requestedUnderSection10 ∧ ¬ confirmationMayBeRefusedUnderListedSection

end QuebecLaw.AccessAndPrivacy.AuthorizedCommunications

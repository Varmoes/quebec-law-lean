namespace QuebecLaw.ProfessionalCode.HistoricalAdministratorEthicsClientDuties

/-- Verify the applicable historical version. The archival note identifies
replacement on 27 February 2014; YYYYMMDD is used for that boundary. -/
def HistoricalScope (applicableArchivedRule : Prop) (substantiveDate : Nat) : Prop :=
  applicableArchivedRule ∧ substantiveDate < 20140227

/-- Sections 1–1.2. Duties apply regardless of contractual or practice form. -/
def codeApplies (historical professionalActivities : Prop) : Prop := historical ∧ professionalActivities

def organizationComplianceDutyMet (historical tookReasonableMeasures : Prop) : Prop :=
  historical ∧ tookReasonableMeasures

def dutiesRemainApplicableWithinFirm (historical partnershipOrCompanyPractice : Prop) : Prop :=
  historical ∧ partnershipOrCompanyPractice

/-- Sections 3–6. Conduct and responsibilities towards the public. -/
def unlawfulConductProhibited (historical contraryToLaw commitsOrEncourages : Prop) : Prop :=
  historical ∧ contraryToLaw ∧ commitsOrEncourages

def publicServiceQualitySupportRequired (historical likelyToImproveQualityAndAvailability withinPracticeField :
    Prop) : Prop :=
  historical ∧ likelyToImproveQualityAndAvailability ∧ withinPracticeField

def foreseeableConsequencesDutyMet (historical consideredForeseeableConsequences : Prop) : Prop :=
  historical ∧ consideredForeseeableConsequences

def educationDutyComplies (historical promotedEducationAndInformation
    performedNecessaryActsWherePossible : Prop) : Prop :=
  historical ∧ promotedEducationAndInformation ∧ performedNecessaryActsWherePossible

/-- Sections 7–11. Preparation, consultation, fitness and identification. -/
def undertakingAllowed (historical limitsConsidered sufficientlyPrepared
    necessaryAssistanceObtained clientInformed : Prop) : Prop :=
  historical ∧ limitsConsidered ∧ (sufficientlyPrepared ∨ (necessaryAssistanceObtained ∧ clientInformed))

def consultationDutiesComply (historical consultationRightRespected cooperationWhereNecessary
    clientInformedWhenOtherServicesInClientsInterest : Prop) : Prop :=
  historical ∧ consultationRightRespected ∧ cooperationWhereNecessary ∧
    clientInformedWhenOtherServicesInClientsInterest

def practiceConditionProhibited (historical mayImpairServicesAndProfessionalDignity : Prop) : Prop :=
  historical ∧ mayImpairServicesAndProfessionalDignity

def personalInterferenceProhibited (historical interferingWithClientAffairs outsideCompetence : Prop) :
    Prop :=
  historical ∧ interferingWithClientAffairs ∧ outsideCompetence

def identificationComplies (historical identifiedToClient signedAndDisclosedCapacityOnProfessionalDocuments :
    Prop) : Prop :=
  historical ∧ identifiedToClient ∧ signedAndDisclosedCapacityOnProfessionalDocuments

/-- Sections 12–19. Integrity, initial and changed mandates and advice. -/
def integrityComplies (historical actedWithIntegrity actedInClientBestInterest : Prop) : Prop :=
  historical ∧ actedWithIntegrity ∧ actedInClientBestInterest

def misrepresentationProhibited (historical misleadingCompetenceOrServiceEffectivenessClaim : Prop) :
    Prop :=
  historical ∧ misleadingCompetenceOrServiceEffectivenessClaim

def initialMandateComplies (historical costScopeAndConditionsPromptlyExplained clientConsented
    clientUnderstoodGoalsScopeAndBilling : Prop) : Prop :=
  historical ∧ costScopeAndConditionsPromptlyExplained ∧ clientConsented ∧
    clientUnderstoodGoalsScopeAndBilling

def problemExplanationComplies (historical complete objective basedOnAllFactsPresented : Prop) :
    Prop :=
  historical ∧ complete ∧ objective ∧ basedOnAllFactsPresented

def changedMandateComplies (historical clientInterestRequiresChange notifiedClient
    consentBeforeOpinionOrAdvice : Prop) : Prop :=
  historical ∧ (clientInterestRequiresChange → notifiedClient ∧ consentBeforeOpinionOrAdvice)

def adviceComplies (historical avoidsContradictionAndIncompleteness endeavouredToKnowFacts : Prop) :
    Prop :=
  historical ∧ avoidsContradictionAndIncompleteness ∧ endeavouredToKnowFacts

def professionalObjectivityComplies (historical independentOfClient groundedInObjectiveFactAnalysis :
    Prop) : Prop :=
  historical ∧ independentOfClient ∧ groundedInObjectiveFactAnalysis

def materialEventNoticeRequired (historical eventActuallyOrLikelyMaterial : Prop) : Prop :=
  historical ∧ eventActuallyOrLikelyMaterial

/-- Sections 20–23. Client property, offers and solicitation. -/
def entrustedPropertyComplies (historical reasonableCare lent usedForOtherPurpose : Prop) : Prop :=
  historical ∧ reasonableCare ∧ ¬ lent ∧ ¬ usedForOtherPurpose

def mustSubmitOfferToClient (historical receivedOfferForClientInPractice : Prop) : Prop :=
  historical ∧ receivedOfferForClientInPractice

def deceptiveSolicitationProhibited (historical misleadingMeans intendedToInduceServiceRequest : Prop) :
    Prop :=
  historical ∧ misleadingMeans ∧ intendedToInduceServiceRequest

def propertyUseOrDisclosureAllowed (historical propertyBelongsToAnother expressAuthority : Prop) :
    Prop :=
  historical ∧ (propertyBelongsToAnother → expressAuthority)

/-- Sections 25–32. Service, withdrawal, liability and non-guarantees. -/
def serviceDiligenceComplies (historical reasonablyAvailable reasonablyDiligent : Prop) : Prop :=
  historical ∧ reasonablyAvailable ∧ reasonablyDiligent

def serviceExplanationComplies (historical providedNecessaryExplanation : Prop) : Prop :=
  historical ∧ providedNecessaryExplanation

def accountingToClientRequired (historical clientRequestedAccount : Prop) : Prop :=
  historical ∧ clientRequestedAccount

def nonClientInformationResponseComplies (historical objective impartial : Prop) : Prop :=
  historical ∧ objective ∧ impartial

def cessationOrRefusalAllowed (historical compellingGround : Prop) : Prop := historical ∧ compellingGround

def cessationProcedureComplies (historical reasonablePriorNotice preventsPrejudice : Prop) : Prop :=
  historical ∧ reasonablePriorNotice ∧ preventsPrejudice

def personalLiabilityExclusionProhibited (historical excludesLiability invokesOthersLiabilityToExcludeOwn :
    Prop) : Prop :=
  historical ∧ (excludesLiability ∨ invokesOthersLiabilityToExcludeOwn)

def benefitGuaranteeProhibited (historical claimedOrImpliedServiceBenefitGuarantee : Prop) : Prop :=
  historical ∧ claimedOrImpliedServiceBenefitGuarantee

/-- Sections 33–37. Client interests, conflict and multiple roles. -/
def clientPrimacyComplies (historical clientInterestsPlacedFirst : Prop) : Prop :=
  historical ∧ clientInterestsPlacedFirst

def mustIgnoreThirdPartyIntervention (historical threatensClientInterests : Prop) : Prop :=
  historical ∧ threatensClientInterests

def conflictAvoidanceComplies (historical integrityObjectivityAndIndependencePreserved conflictsAvoided :
    Prop) : Prop :=
  historical ∧ integrityObjectivityAndIndependencePreserved ∧ conflictsAvoided

def conflictContinuationAllowed (historical likelyConflict clientNotified clientAuthorizedBeforeContinuation :
    Prop) : Prop :=
  historical ∧ (likelyConflict → clientNotified ∧ clientAuthorizedBeforeContinuation)

def competingRoleComplies (historical professionalDutiesRequireDifferentCourse informedBoth
    responsibilitiesExplained terminationConditionCommunicated : Prop) : Prop :=
  historical ∧ professionalDutiesRequireDifferentCourse ∧ informedBoth ∧ responsibilitiesExplained ∧
    terminationConditionCommunicated

/-- Sections 38–41. Fees and accepted practice. -/
def feeSharingAllowed (historical administratorOrOtherAuthorizedRecipient : Prop) : Prop :=
  historical ∧ administratorOrOtherAuthorizedRecipient

def compensationReceivedAllowed (historical usualCourtesyOrModestGift : Prop) : Prop :=
  historical ∧ usualCourtesyOrModestGift

def prohibitedCompensationPaidOrOffered (historical paidOfferedOrAgreedToPayCoveredCompensation : Prop) :
    Prop :=
  historical ∧ paidOfferedOrAgreedToPayCoveredCompensation

def feeSourceComplies (historical singleSource allPartiesExpresslyAgreedOtherwise
    clientOrRepresentativePays clientDirectedOtherwise : Prop) : Prop :=
  historical ∧ (singleSource ∨ allPartiesExpresslyAgreedOtherwise) ∧
    (clientOrRepresentativePays ∨ clientDirectedOtherwise)

def standardsOfPracticeComply (historical acceptedStandards managementPrinciples actingAsCMC
    cmcRulesAndProcessMet : Prop) : Prop :=
  historical ∧ acceptedStandards ∧ managementPrinciples ∧ (actingAsCMC → cmcRulesAndProcessMet)

/-- Sections 42–44. Confidentiality and collaborator safeguards. -/
def secrecyDutyApplies (historical confidentialInformationObtainedPractising : Prop) : Prop :=
  historical ∧ confidentialInformationObtainedPractising

def indiscreetConversationProhibited (historical aboutClientOrServices indiscreet : Prop) : Prop :=
  historical ∧ aboutClientOrServices ∧ indiscreet

def collaboratorSecrecyDutyMet (historical reasonableMeasuresTaken : Prop) : Prop :=
  historical ∧ reasonableMeasuresTaken

end QuebecLaw.ProfessionalCode.HistoricalAdministratorEthicsClientDuties

/-! Partial R-22.1 model of rights requests, provider access and research. -/
namespace QuebecLaw.HealthInformation.AccessRequestsAndResearch

def requestIdentificationAssistanceCompliant
    (insufficientlySpecific applicantRequestsHelp helpProvided : Prop) : Prop :=
  (insufficientlySpecific ∨ applicantRequestsHelp) → helpProvided

def missedDeadlineDeemedRefusal (respondedWithinApplicableTime : Prop) : Prop :=
  ¬ respondedWithinApplicableTime

structure RefusalFacts where
  reasonsGivenAndProvisionIdentified : Prop
  decisionWrittenAndCopiedToApplicant : Prop
  basedOnSection17Paragraph2 : Prop
  applicantToldWhenRightCanBeExercised : Prop
  provisionTextAndReviewNoticeWithDeadline : Prop
  informationRetainedUntilRecoursesExhaustible : Prop

def RefusalFacts.compliant (facts : RefusalFacts) : Prop :=
  facts.reasonsGivenAndProvisionIdentified ∧ facts.decisionWrittenAndCopiedToApplicant ∧
    (facts.basedOnSection17Paragraph2 → facts.applicantToldWhenRightCanBeExercised) ∧
    facts.provisionTextAndReviewNoticeWithDeadline ∧ facts.informationRetainedUntilRecoursesExhaustible

inductive ConfidentialSource where
  | youthProtection (actingUnderThatAct : Prop)
  | listedPublicHealthOrVaccinationInvestigation (applicableDirectorAuthorization : Prop)
  | other

def ConfidentialSource.gateSatisfied : ConfidentialSource → Prop
  | .youthProtection inScope | .listedPublicHealthOrVaccinationInvestigation inScope => inScope
  | .other => True

inductive ProviderRegulationSubject where
  | necessityGuidelines | standardAccessProfiles | procedureOrMeans | other

def ProviderRegulationSubject.authorized : ProviderRegulationSubject → Prop
  | .other => False
  | _ => True

def affiliatedResearchRequestCompliant
    (writtenToHighestAuthority detailedObjectivesInformationAndPairing privacyAssessmentReport
      designatedEthicsCommitteeDocumentedDecision : Prop) : Prop :=
  writtenToHighestAuthority ∧ detailedObjectivesInformationAndPairing ∧ privacyAssessmentReport ∧
    designatedEthicsCommitteeDocumentedDecision

def adverseResearchDecisionCompliant (adverse reasonedAndNotifiedInWriting : Prop) : Prop :=
  adverse → reasonedAndNotifiedInWriting

structure ResearchAgreement where
  writtenBetweenResearcherAndAffiliatedBody : Prop
  needToKnowAndSignedConfidentiality : Prop
  limitedPurposesAndPairing : Prop
  noIdentifyingDistribution : Prop
  participantContactTerms : Prop
  noDirectIdentificationWhereFeasible : Prop
  securityAndRetention : Prop
  destructionReportedToHighestAuthority : Prop
  immediateNonComplianceOrBreachNoticeToHighestAuthorityAndCommission : Prop
  outsideQuebec : Prop
  assessmentAndApplicableRiskMitigationsConsidered : Prop
  copiesToConsultedBodiesAndCommission : Prop

def ResearchAgreement.compliant (facts : ResearchAgreement) : Prop :=
  facts.writtenBetweenResearcherAndAffiliatedBody ∧ facts.needToKnowAndSignedConfidentiality ∧
    facts.limitedPurposesAndPairing ∧ facts.noIdentifyingDistribution ∧
    facts.participantContactTerms ∧ facts.noDirectIdentificationWhereFeasible ∧
    facts.securityAndRetention ∧ facts.destructionReportedToHighestAuthority ∧
    facts.immediateNonComplianceOrBreachNoticeToHighestAuthorityAndCommission ∧
    (facts.outsideQuebec → facts.assessmentAndApplicableRiskMitigationsConsidered) ∧
    facts.copiesToConsultedBodiesAndCommission

def statisticsInstituteUseCompliant
    (informationUsedOnlyForProject projectCompleted destroyed : Prop) : Prop :=
  informationUsedOnlyForProject ∧ (projectCompleted → destroyed)

inductive AccessCentreActivity where
  | processRequests | obtainAuthorizedInformation | produceAndCommunicateFilesOrAnalyses
  | other (entrustedByGovernment : Prop)

def AccessCentreActivity.withinFunctions : AccessCentreActivity → Prop
  | .other entrusted => entrusted
  | _ => True

/-- Section 30. Genetic relative access to verify disease even after cause-of-death refusal. -/
def geneticRelativeAccess
    (deceasedGeneticRelative bodyHoldsInformation necessaryToVerifyGeneticOrHereditaryDisease _refusedCauseOfDeathAccess : Prop) : Prop :=
  deceasedGeneticRelative ∧ bodyHoldsInformation ∧ necessaryToVerifyGeneticOrHereditaryDisease

/-- Section 31. Under-14 deceased minor access except psychosocial information. -/
def deceasedMinorAccess
    (ageAtDeath : Nat) (parentalAuthorityOrTutor bodyHoldsMinorInformation psychosocial : Prop) : Prop :=
  ageAtDeath < 14 ∧ parentalAuthorityOrTutor ∧ bodyHoldsMinorInformation ∧ ¬ psychosocial

/-- Section 32. Written request, proof, and a separate assistance duty. -/
def requestCompliant
    (writtenToInformationProtectionLead identityAndCapacityProved anyAdditionalConditionsProved : Prop) : Prop :=
  writtenToInformationProtectionLead ∧ identityAndCapacityProved ∧ anyAdditionalConditionsProved

/-- Section 33. Written acknowledgement with date, time limits, consequences and review route. -/
def receiptNoticeCompliant
    (writtenNoticeDate responseDeadlineAndEffectOfMissedDeadline chapterIXReviewNotice : Prop) : Prop :=
  writtenNoticeDate ∧ responseDeadlineAndEffectOfMissedDeadline ∧ chapterIXReviewNotice

/-- Section 34. Prompt response within 30 days; missed deadline deemed refusal. -/
def responseCompliant
    (prompt : Prop) (daysAfterReceipt : Nat) : Prop :=
  prompt ∧ daysAfterReceipt ≤ 30

/-- Section 35. Qualified professional assistance following a grant on request. -/
def professionalAssistanceCompliant
    (requestGranted assistanceRequested qualifiedProfessionalAssistance : Prop) : Prop :=
  requestGranted ∧ assistanceRequested → qualifiedProfessionalAssistance

/-- Section 36. Reasoned written refusal with statutory text, review notice, s. 17 timing when applicable and retention. -/
def refusalCompliant
    (facts : RefusalFacts) : Prop :=
  facts.compliant

/-- Section 37. Register refused rectification request with information when requested. -/
def rectificationRegisterCompliant
    (rectificationRefusedInWholeOrPart applicantRequestedRegistration registeredWithInformation : Prop) : Prop :=
  rectificationRefusedInWholeOrPart ∧ applicantRequestedRegistration → registeredWithInformation

/-- Section 38. Professional access for care or teaching, training or reflective practice. -/
def professionalProviderAccess
    (date : Nat) (professionalUnderCode needsForCare needsForTeachingTrainingOrReflection : Prop) : Prop :=
  20241201 ≤ date ∧ professionalUnderCode ∧ (needsForCare ∨ needsForTeachingTrainingOrReflection)

/-- Section 39. Non-professional access subject to regulation and defined purpose. -/
def nonprofessionalProviderAccess
    (date : Nat) (nonprofessional regulationConditionsMet needsForCare needsForTechnicalOrAdministrativeSupportToCareProvider : Prop) : Prop :=
  20241201 ≤ date ∧ nonprofessional ∧ regulationConditionsMet ∧ (needsForCare ∨ needsForTechnicalOrAdministrativeSupportToCareProvider)

/-- Section 40. Restriction override and reasons documentation. -/
def providerRestrictionGate
    (restricted lifeOrIntegrityMayBeEndangered timelyConsentImpossible reasonsDocumented : Prop) : Prop :=
  restricted → lifeOrIntegrityMayBeEndangered ∧ timelyConsentImpossible ∧ reasonsDocumented

/-- Section 41. Youth protection purpose and public health director authorization for listed records or investigations. -/
def specialSourceProviderAccessGate
    (source : ConfidentialSource) : Prop :=
  source.gateSatisfied

/-- Section 42. Regulation-defined information requires prescribed case and conditions. -/
def regulatoryProviderAccessGate
    (coveredInformation prescribedCaseAndConditions : Prop) : Prop :=
  coveredInformation → prescribedCaseAndConditions

/-- Section 43. Access necessity guidelines, standard profiles and procedure or means. -/
def ministerMayRegulateProviderAccess
    (subject : ProviderRegulationSubject) : Prop :=
  subject.authorized

/-- Section 44. Institutional researcher access subject to necessity, refusal and highest-authority authorization plus specific request documents. -/
def affiliatedResearchAccess
    (attachedToEligibleBody informationNecessary noRefusalUnder8Paragraph3 highestAuthorityAuthorized : Prop) : Prop :=
  attachedToEligibleBody ∧ informationNecessary ∧ noRefusalUnder8Paragraph3 ∧ highestAuthorityAuthorized

/-- Section 45. Proportionate privacy assessment and special outside-Québec factors. -/
def researchAssessmentCompliant
    (proportionateSensitivityPurposesQuantityDistributionAndMedium outsideQuebec sensitivityPurposeSafeguardsAndReceivingLawConsidered : Prop) : Prop :=
  proportionateSensitivityPurposesQuantityDistributionAndMedium ∧ (outsideQuebec → sensitivityPurposeSafeguardsAndReceivingLawConsidered)

/-- Section 46. Consult holding bodies before grant, giving ten days for observations. -/
def holderConsultationCompliant
    (allHoldingBodiesConsultedBeforeGrant : Prop) (daysAllowedForObservations : Nat) : Prop :=
  allHoldingBodiesConsultedBeforeGrant ∧ daysAllowedForObservations = 10

/-- Section 47. Four statutory assessments and written reasoned notice on refusal. -/
def researchAuthorizationCriteriaMet
    (unreasonableToRequireConsent publicInterestOutweighsPrivacyImpact suitableSecurityCompliesWith90And97 outsideQuebec assessmentFindsAdequateProtection : Prop) : Prop :=
  unreasonableToRequireConsent ∧ publicInterestOutweighsPrivacyImpact ∧ suitableSecurityCompliesWith90And97 ∧ (outsideQuebec → assessmentFindsAdequateProtection)

/-- Section 48. Written agreement with terms on access, purposes, pairing, distribution, contact, safeguards, retention, notification and transmittal. -/
def researchAgreementCompliant
    (facts : ResearchAgreement) : Prop :=
  facts.compliant

/-- Section 49. Third person's agreement obligations and adapted mandate or service provisions. -/
def researchContractingCompliant
    (thirdPersonRetained thirdPersonCompliesWithAllAgreementObligations mandataryOrServiceProvider sections77And78AppliedAsAdapted : Prop) : Prop :=
  thirdPersonRetained → thirdPersonCompliesWithAllAgreementObligations ∧ (mandataryOrServiceProvider → sections77And78AppliedAsAdapted)

/-- Section 50. Disclosure for authorized oversight or scientific validation with adapted agreement obligations. -/
def verificationDisclosureAllowed
    (researcherAuthorized highestAuthorityAuthorized recipientRequiresInformation forConductEthicsIntegrityOrScientificVerification : Prop) : Prop :=
  researcherAuthorized ∧ highestAuthorityAuthorized ∧ recipientRequiresInformation ∧ forConductEthicsIntegrityOrScientificVerification

/-- Section 50, second paragraph. -/
def verificationRecipientCompliant
    (receivedUnderSection50 section48ObligationsAppliedAsAdapted : Prop) : Prop :=
  receivedUnderSection50 → section48ObligationsAppliedAsAdapted

/-- Section 51. Disclosure for needed pairing at the Institute and purpose and destruction limits. -/
def statisticsInstitutePairingAllowed
    (affiliatedToPublicBodyUnderI13011 researcherAuthorized pairingCombinationOrComparisonNeededForProject : Prop) : Prop :=
  affiliatedToPublicBodyUnderI13011 ∧ researcherAuthorized ∧ pairingCombinationOrComparisonNeededForProject

/-- Section 52. Revocation without delay or formality under statutory grounds. -/
def researchAuthorizationMayBeRevoked
    (highestAuthority reasonablyBelievesNonComplianceOrProtectionCompromised : Prop) : Prop :=
  highestAuthority ∧ reasonablyBelievesNonComplianceOrProtectionCompromised

/-- Section 53. Annual reporting of requests to Minister and Commission by eligible institution head. -/
def annualResearchReportCompliant
    (eligibleBodyAuthority reportedAllRequests annuallyToMinisterAndCommission ministerSpecifiedFormAndContent : Prop) : Prop :=
  eligibleBodyAuthority ∧ reportedAllRequests ∧ annuallyToMinisterAndCommission ∧ ministerSpecifiedFormAndContent

/-- Section 54. Regulation of procedure and means for affiliated researcher access. -/
def ministerMayRegulateAffiliatedResearchAccess
    (concernsProcedureOrMeansUnderSubdivision : Prop) : Prop :=
  concernsProcedureOrMeansUnderSubdivision

/-- Section 55. Research access centre route, refusal gates and mandatory Institute request when indicated. -/
def accessCentreResearchRouteAvailable
    (otherResearcher necessaryForProject noRefusalUnder8Paragraph3Or4 accessCentreAuthorized designatedInformation affiliatedToI13011PublicBody : Prop) : Prop :=
  otherResearcher ∧ necessaryForProject ∧ noRefusalUnder8Paragraph3Or4 ∧ accessCentreAuthorized ∧ ¬ (designatedInformation ∧ affiliatedToI13011PublicBody)

/-- Section 55, second paragraph. -/
def statisticsInstituteRequestRequired
    (designatedInformation affiliatedToI13011PublicBody : Prop) : Prop :=
  designatedInformation ∧ affiliatedToI13011PublicBody

/-- Section 56. Government designation on Minister's recommendation from prescribed bodies. -/
def researchAccessCentreDesignationCompliant
    (governmentDesignated onMinisterRecommendation eligibleUnderG103Section2 : Prop) : Prop :=
  governmentDesignated ∧ onMinisterRecommendation ∧ eligibleUnderG103Section2

/-- Section 57. Written request and documents, adapted sections, agreement with access centre. -/
def accessCentreRequestCompliant
    (writtenRequestWith44Documents toAccessCentre sections45Through54AsAdapted applicableAgreementWithAccessCentre : Prop) : Prop :=
  writtenRequestWith44Documents ∧ toAccessCentre ∧ sections45Through54AsAdapted ∧ applicableAgreementWithAccessCentre

/-- Section 58. Coordination and control functions and project-only use or communication with destruction at completion. -/
def accessCentreUseCompliant
    (informationObtainedUnderAuthority usedOnlyForProjectAuthorizedByCentre projectCompleted destroyed : Prop) : Prop :=
  informationObtainedUnderAuthority → usedOnlyForProjectAuthorizedByCentre ∧ (projectCompleted → destroyed)

end QuebecLaw.HealthInformation.AccessRequestsAndResearch

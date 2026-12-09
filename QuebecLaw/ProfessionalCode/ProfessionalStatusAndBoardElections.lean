namespace QuebecLaw.ProfessionalCode.ProfessionalStatusAndBoardElections

/-- Section 55.5. List of potentially practice-related offences. -/
def chargeNoticeArrangement (practiceRelatedOffence orderWantsMemberChargeNotice : Prop) : Prop :=
  practiceRelatedOffence ∧ orderWantsMemberChargeNotice

/-- Section 56. The board may request a Division VII inquiry on information or grounds relating to fraud in procurement. -/
def procurementFraudInquiryMayBeRequested
    (informedOfProcurementFraud reasonToBelieveProcurementFraud : Prop) : Prop :=
  informedOfProcurementFraud ∨ reasonToBelieveProcurementFraud

/-- Section 56. The disciplinary council must revoke the permit or certificate on proof of procurement fraud. -/
def procurementFraudRevocationRequired (procurementFraudChargeEstablished : Prop) : Prop :=
  procurementFraudChargeEstablished

/-- Section 58. Specialist titles and certification. -/
def specialistDesignationAllowed (regulatedClassTitleOrAppearance selfDesignatedSpecialist appropriateCertificate specialistCertificate : Prop) : Prop :=
  (regulatedClassTitleOrAppearance → appropriateCertificate) ∧ (selfDesignatedSpecialist → specialistCertificate)

/-- Section 58.1. Use of Doctor or its abbreviation. -/
def doctorDesignationAllowed (exemptOrderMember beforeName recognizedOrEquivalentDoctorate reservedTitleAfterName afterName doctorateHeld doctorateDisciplineFollows : Prop) : Prop :=
  exemptOrderMember ∨ (beforeName ∧ recognizedOrEquivalentDoctorate ∧ reservedTitleAfterName) ∨ (afterName ∧ doctorateHeld ∧ doctorateDisciplineFollows)

/-- Section 59. Derivative derogatory-act classification. -/
def designationViolationDerogatory (violatedSpecialistTitleRule violatedDoctorTitleRule : Prop) : Prop :=
  violatedSpecialistTitleRule ∨ violatedDoctorTitleRule

/-- Section 59.1. Professional misconduct classification. -/
def sexualAbuseDerogatory (duringProfessionalServices exploitedProfessionalRelationship sexualRelationsOrImproperSexualGesturesOrRemarks : Prop) : Prop :=
  duringProfessionalServices ∧ exploitedProfessionalRelationship ∧ sexualRelationsOrImproperSexualGesturesOrRemarks

/-- Section 59.1.1. Corruption-related professional misconduct classification. -/
def corruptionConductDerogatory (coveredAct committed attempted counselled conspired : Prop) : Prop :=
  coveredAct ∧ (committed ∨ attempted ∨ counselled ∨ conspired)

/-- Section 59.1.2. Conversion therapy misconduct classification. -/
def conversionTherapyDerogatory (providedConversionTherapySubjectToAct : Prop) : Prop :=
  providedConversionTherapySubjectToAct

/-- Section 59.1.3. French language misconduct classification. -/
def frenchLanguageViolationDerogatory (contravenedFrenchLanguageCharterSection35point1 : Prop) : Prop :=
  contravenedFrenchLanguageCharterSection35point1

/-- Section 59.2. Professional honour, dignity and discipline. -/
def professionalConductComplies (derogatoryAct incompatibleOccupationOrFunction : Prop) : Prop :=
  ¬ (derogatoryAct ∨ incompatibleOccupationOrFunction)

/-- Section 59.3. Self-reporting deadline. -/
def selfReportingTimely (coveredDecisionOrProceeding notifiedSecretary : Prop) (daysSinceProfessionalInformed : Nat) : Prop :=
  coveredDecisionOrProceeding → notifiedSecretary ∧ daysSinceProfessionalInformed ≤ 10

/-- Section 60. Professional domicile notice deadline. -/
def domicileNoticeTimely (secretaryInformed : Prop) (elapsedDays : Nat) : Prop :=
  secretaryInformed ∧ elapsedDays ≤ 30

/-- Section 60.1. Conformity to representations and advertising. -/
def representationBinding (serviceOrProductConformsToStatementOrAdvertisement : Prop) : Prop :=
  serviceOrProductConformsToStatementOrAdvertisement

/-- Section 60.2. Misrepresentation prohibition. -/
def representationsComply (falseRepresentation misleadingRepresentation incompleteRepresentation : Prop) : Prop :=
  ¬ (falseRepresentation ∨ misleadingRepresentation ∨ incompleteRepresentation)

/-- Section 60.3. Specific false product or service claims. -/
def specifiedClaimsComply (falseAdvantage falsePecuniaryBenefit falseStandardsClaim falsePerformanceClaim : Prop) : Prop :=
  ¬ (falseAdvantage ∨ falsePecuniaryBenefit ∨ falseStandardsClaim ∨ falsePerformanceClaim)

/-- Section 60.4. Authorization and protective exception to professional secrecy. -/
def secrecyDisclosureAllowed (clientAuthorized expresslyAuthorizedOrOrderedByLaw protectivePurpose reasonableCause seriousRiskOfDeathOrSeriousBodilyInjury urgency authorizedRecipient necessaryInformation : Prop) : Prop :=
  clientAuthorized ∨ expresslyAuthorizedOrOrderedByLaw ∨ (protectivePurpose ∧ reasonableCause ∧ seriousRiskOfDeathOrSeriousBodilyInjury ∧ urgency ∧ authorizedRecipient ∧ necessaryInformation)

/-- Section 60.5. Client record access and copies. -/
def clientRecordAccessComplies (clientExamAndCopyRespected legallyAuthorizedRefusal : Prop) : Prop :=
  clientExamAndCopyRespected ∨ legallyAuthorizedRefusal

/-- Section 60.6. Correction, deletion and client comments. -/
def recordCorrectionRightsRespected (eligibleCorrectionRespected eligibleDeletionRespected writtenCommentsAccepted : Prop) : Prop :=
  eligibleCorrectionRespected ∧ eligibleDeletionRespected ∧ writtenCommentsAccepted

/-- Section 60.7. Professional liability security. -/
def professionalSecurityComplies (furnishedAndMaintainedSecurity compliedWithOrderRegulation : Prop) : Prop :=
  furnishedAndMaintainedSecurity ∨ compliedWithOrderRegulation

/-- Section 61. Board composition and domicile. -/
def boardAdministrationComplies (presidentAndAllDirectorsDomiciledInQuebec : Prop) (otherDirectors : Nat) : Prop :=
  presidentAndAllDirectorsDomiciledInQuebec ∧ 8 ≤ otherDirectors ∧ otherDirectors ≤ 15

/-- Section 62. Board powers and resolution default. -/
def boardResolutionComplies (withinOrderPowers reservedToGeneralMeeting resolutionPassed statutoryAlternative : Prop) : Prop :=
  withinOrderPowers ∧ ¬ reservedToGeneralMeeting ∧ (resolutionPassed ∨ statutoryAlternative)

/-- Section 62.0.1. Core board management duties. -/
def boardManagementDutiesComply (secretaryAndExecutiveDirectorAppointed soundManagementEnsured discretionOathRequired trainingProvided fairAdmissionProcesses : Prop) : Prop :=
  secretaryAndExecutiveDirectorAppointed ∧ soundManagementEnsured ∧ discretionOathRequired ∧ trainingProvided ∧ fairAdmissionProcesses

/-- Section 62.0.1.1. Required website information and guidance. -/
def orderWebsiteComplies (organization admission roll publicProtection governingLaws guidelinesConsidered : Prop) : Prop :=
  organization ∧ admission ∧ roll ∧ publicProtection ∧ governingLaws ∧ guidelinesConsidered

/-- Section 62.0.2. Published service statement. -/
def serviceStatementComplies (postedOnOrderWebsite serviceAndQualityObjectives timelines natureAndAccessibility : Prop) : Prop :=
  postedOnOrderWebsite ∧ serviceAndQualityObjectives ∧ timelines ∧ natureAndAccessibility

/-- Section 62.1. Technological election safeguards. -/
def electronicElectionConditions (ballotSecure ballotSecret ballotIntegrity : Prop) : Prop :=
  ballotSecure ∧ ballotSecret ∧ ballotIntegrity

/-- Section 62.2. Insurance claim and loss reporting. -/
def insurerNoticeReportingComplies (professionalLiabilityClaimFiledWithInsurerOrNoticeFiled informedOrderPerBoardConditions : Prop) : Prop :=
  professionalLiabilityClaimFiledWithInsurerOrNoticeFiled → informedOrderPerBoardConditions

/-- Section 63. Election terms and re-election limits. -/
def electionTermComplies (officeIsPresident regulationLimitsRespected : Prop) (termYears presidentTermsIncludingProposed : Nat) : Prop :=
  regulationLimitsRespected ∧ 2 ≤ termYears ∧ termYears ≤ 4 ∧ (officeIsPresident → presidentTermsIncludingProposed ≤ 3)

/-- Section 63.1. Election procedure regulation. -/
def technologicalElectionRegulated (usesTechnologicalMeans electionProcessPrescribedByRegulation : Prop) : Prop :=
  usesTechnologicalMeans → electionProcessPrescribedByRegulation

/-- Section 64. Presidential election routes and dual candidacy. -/
def presidentElectionComplies (secretGeneralVote jointDirectorVoteForElectedDirector simultaneousCandidacy : Prop) : Prop :=
  (secretGeneralVote ∨ jointDirectorVoteForElectedDirector) ∧ ¬ simultaneousCandidacy

/-- Section 65. Regional representation regulation. -/
def regionalRepresentationComplies (numberBoundariesAndSeatsSetByRegulation officialMapReference regionalDiversity : Prop) : Prop :=
  numberBoundariesAndSeatsSetByRegulation ∧ officialMapReference ∧ regionalDiversity

/-- Section 66.1. Candidate eligibility. -/
def candidateEligible (eligibleAtApplicableCutoff remainedEligible professionalDomicileInRegion noDisqualifyingRole candidateConductComplies : Prop) (cutoffDays : Nat) : Prop :=
  45 ≤ cutoffDays ∧ cutoffDays ≤ 60 ∧ eligibleAtApplicableCutoff ∧ remainedEligible ∧ professionalDomicileInRegion ∧ noDisqualifyingRole ∧ candidateConductComplies

/-- Section 67. Nomination deadline and content. -/
def nominationComplies (signedByCandidate deliveredToSecretary sufficientAuthorizedSignatures compliantContent : Prop) (requiredDays daysBeforeClose : Nat) : Prop :=
  signedByCandidate ∧ deliveredToSecretary ∧ sufficientAuthorizedSignatures ∧ compliantContent ∧ 30 ≤ requiredDays ∧ requiredDays ≤ 45 ∧ requiredDays ≤ daysBeforeClose

/-- Section 68. Regional nomination signatories. -/
def nominationSignerEligible (member professionalDomicileInRegion : Prop) : Prop :=
  member ∧ professionalDomicileInRegion

/-- Section 69. Mailing deadlines and required materials. -/
def ballotMailingComplies (closingDateAdvised directorBallotAndEnvelope presidentialGeneralVote presidentBallotAndEnvelope returnEnvelope otherPrescribedDocuments : Prop) (daysBeforeClose : Nat) : Prop :=
  15 ≤ daysBeforeClose ∧ closingDateAdvised ∧ directorBallotAndEnvelope ∧ (presidentialGeneralVote → presidentBallotAndEnvelope) ∧ returnEnvelope ∧ otherPrescribedDocuments

/-- Section 70. Uniform ballot forms and markings. -/
def ballotFormComplies (sameForm asNearlyAlikeAsPossible rightHandBlankBesideEachCandidate : Prop) : Prop :=
  sameForm ∧ asNearlyAlikeAsPossible ∧ rightHandBlankBesideEachCandidate

/-- Section 71. Voting eligibility. -/
def voterEligible (memberAtApplicableCutoff stillMember : Prop) (cutoffDays : Nat) : Prop :=
  memberAtApplicableCutoff ∧ stillMember ∧ 45 ≤ cutoffDays ∧ cutoffDays ≤ 60

/-- Section 72. Ballot return procedure. -/
def ballotReturnComplies (sentToSecretary usedPrescribedEnvelope : Prop) : Prop :=
  sentToSecretary ∧ usedPrescribedEnvelope

/-- Section 73. Unopened ballot custody. -/
def ballotCustodyComplies (receivedBeforeClose depositedUnopenedInSealedBox : Prop) : Prop :=
  receivedBeforeClose → depositedUnopenedInSealedBox

/-- Section 74. Count deadline and scrutineers. -/
def voteCountComplies (secretaryCounted designatedScrutineersPresent : Prop) (elapsedDays scrutineerCount minimumScrutineerCount : Nat) : Prop :=
  secretaryCounted ∧ designatedScrutineersPresent ∧ elapsedDays ≤ 10 ∧ 3 ≤ minimumScrutineerCount ∧ minimumScrutineerCount ≤ scrutineerCount

/-- Section 75. Elected director’s regional domicile rule. -/
def regionalDomicileRequired (electedDirector holdsPresidency : Prop) : Prop :=
  electedDirector ∧ ¬ holdsPresidency

end QuebecLaw.ProfessionalCode.ProfessionalStatusAndBoardElections

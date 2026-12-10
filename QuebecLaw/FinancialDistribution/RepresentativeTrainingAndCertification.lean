namespace QuebecLaw.FinancialDistribution.RepresentativeTrainingAndCertification

/-- Section 48.3. File content and five-year retention after successful completion or discontinuance. -/
def TraineeFileDutySatisfied
    (fileOpened tasksRecorded meetingSummariesAndProgressRecorded fileRetainedForFiveYearsAfterCompletionOrDiscontinuance : Prop) : Prop :=
  fileOpened ∧ tasksRecorded ∧ meetingSummariesAndProgressRecorded ∧ fileRetainedForFiveYearsAfterCompletionOrDiscontinuance

/-- Section 49. Ten-day submission and applicable management approval. -/
def ProbationRecommendationSubmissionSatisfied
    (recommendationAndRequiredReportReceived managementApprovalIfApplicable : Prop) (daysAfterEnd : Nat) : Prop :=
  recommendationAndRequiredReportReceived ∧ managementApprovalIfApplicable ∧ daysAfterEnd ≤ 10

/-- Section 49.1. Additional evaluation in group insurance probation report. -/
def GroupInsuranceCaseStudyReportSatisfied
    (coveredGroupInsuranceSector evaluatedCaseStudyIncluded : Prop) : Prop :=
  coveredGroupInsuranceSector → evaluatedCaseStudyIncluded

/-- Section 50. Notice within five days of discontinuance or interruption. -/
def ProbationInterruptionNoticeTimely
    (traineeDiscontinuedOrInterrupted authorityNotified : Prop) (daysElapsed : Nat) : Prop :=
  traineeDiscontinuedOrInterrupted → authorityNotified ∧ daysElapsed ≤ 5

/-- Section 51. Training period under qualifying agreement with minimum specified subjects. -/
def AgreedTrainingPeriodAvailable
    (trainingBodyAuthorityAgreement coversCompetenciesNumberAndDuration : Prop) : Prop :=
  trainingBodyAuthorityAgreement ∧ coversCompetenciesNumberAndDuration

/-- Section 52. Three eligibility conditions for discretionary attestation. -/
def TrainingAttestationEligibilitySatisfied
    (recognizedEnrollment acceptedByEligibleRegisteredTrainingHost formsComplete : Prop) : Prop :=
  recognizedEnrollment ∧ acceptedByEligibleRegisteredTrainingHost ∧ formsComplete

/-- Section 53. Completion or deemed satisfaction via qualifying authorization history. -/
def CanadianProbationConditionSatisfied
    (probationSuccessfullyCompleted qualifyingAuthorizationHistory : Prop) : Prop :=
  probationSuccessfullyCompleted ∨ qualifyingAuthorizationHistory

/-- Section 54. Agreement-based exemption for candidate from participating country. -/
def InternationalAgreementExemptionApplies
    (fromAgreementCountry seeksToPractiseInQuebec agreementTermsSatisfied : Prop) : Prop :=
  fromAgreementCountry ∧ seeksToPractiseInQuebec ∧ agreementTermsSatisfied

/-- Section 55. Ordinary, probation-expiry and exceptional filing routes. -/
def InitialCertificateApplicationTimingSatisfied
    (receivedBeforeExamExpiry examExpiredDuringProbation receivedWithinThirtyDaysAfterProbation exceptionalCircumstancesProven : Prop) : Prop :=
  receivedBeforeExamExpiry ∨ (examExpiredDuringProbation ∧ receivedWithinThirtyDaysAfterProbation) ∨ exceptionalCircumstancesProven

/-- Section 55.0.1. Substantiation plus requested honesty, integrity and solvency documents. -/
def CertificateApplicationEvidenceSatisfied
    (supportingInformationAndDocumentsSubmitted authorityRequestedFitnessEvidence requestedFitnessEvidenceSubmitted : Prop) : Prop :=
  supportingInformationAndDocumentsSubmitted ∧ (authorityRequestedFitnessEvidence → requestedFitnessEvidenceSubmitted)

/-- Section 55.1. Initial thirty days and conditional additional fifteen days, subject to termination. -/
def ProbationaryCertificatePostPeriodEffective
    (probationSuccessful representativeCertificateIssued timelyApplicationBeingProcessed : Prop) (daysAfterProbation : Nat) : Prop :=
  probationSuccessful ∧ ¬ representativeCertificateIssued ∧ (daysAfterProbation ≤ 30 ∨ (timelyApplicationBeingProcessed ∧ daysAfterProbation ≤ 45))

/-- Section 56. Six issuance conditions, including recognized self-regulator membership and payments. -/
def CertificateIssuanceConditionsSatisfied
    (noCoveredDisciplinarySanction noDisciplinaryPaymentDefault requiredRepaymentsMade noCoveredPenalFineDefault regulationFeesCurrent requiredSROMembershipAndPaymentsCurrent : Prop) : Prop :=
  noCoveredDisciplinarySanction ∧ noDisciplinaryPaymentDefault ∧ requiredRepaymentsMade ∧ noCoveredPenalFineDefault ∧ regulationFeesCurrent ∧ requiredSROMembershipAndPaymentsCurrent

/-- Section 56.1. Firm or independent-partnership employment route for covered immigration candidate. -/
def CoveredImmigrationCandidateEmploymentGate
    (coveredCandidate actsForFirm employedByIndependentPartnership : Prop) : Prop :=
  coveredCandidate → actsForFirm ∨ employedByIndependentPartnership

/-- Section 57. Returning applicant must remedy applicable training deficiency in same sector. -/
def SameSectorReturnDevelopmentRequirementsSatisfied
    (withinYearOfSurrenderOrNonrenewal sameSectorOrClass applicableDevelopmentDefaultRemedied : Prop) : Prop :=
  withinYearOfSurrenderOrNonrenewal ∧ sameSectorOrClass → applicableDevelopmentDefaultRemedied

/-- Section 60. Certificate particulars include holder, sectors, titles and applicable restrictions or conditions. -/
def RepresentativeCertificateInformationSatisfied
    (identity includedAuthorizedSectors includedAuthorizedTitles includedApplicableTerms : Prop) : Prop :=
  identity ∧ includedAuthorizedSectors ∧ includedAuthorizedTitles ∧ includedApplicableTerms

/-- Section 61. Annual renewal cadence. -/
def RepresentativeCertificateRenewalInterval
    (years : Nat) : Prop :=
  years = 1

/-- Section 62. Five-day default and thirty-day outside-activity notification windows. -/
def CertificateInformationChangeNoticeSatisfied
    (coveredInformationChanged outsideActivityChange authorityNotified : Prop) (daysAfterChange : Nat) : Prop :=
  coveredInformationChanged → authorityNotified ∧ ((outsideActivityChange ∧ daysAfterChange ≤ 30) ∨ (¬ outsideActivityChange ∧ daysAfterChange ≤ 5))

/-- Section 63. Authority renews when application and two conditions met. -/
def RepresentativeCertificateRenewalRequired
    (renewalApplicationSubmitted requirementsOf13Paragraphs5And6Met : Prop) : Prop :=
  renewalApplicationSubmitted ∧ requirementsOf13Paragraphs5And6Met

/-- Section 64. Pre-expiry and qualified post-expiry timing routes. -/
def RenewalApplicationTimingSatisfied
    (receivedBeforeExpiry receivedWithinThirtyDaysUnableToActSooner : Prop) : Prop :=
  receivedBeforeExpiry ∨ receivedWithinThirtyDaysUnableToActSooner

/-- Section 65. Admissibility requires form, timely receipt and applicable supporting items and payments. -/
def ApplicationAdmissibilitySatisfied
    (authorityForm timelyReceipt applicableDocumentsAndInformation applicableFeesAndContributions : Prop) : Prop :=
  authorityForm ∧ timelyReceipt ∧ applicableDocumentsAndInformation ∧ applicableFeesAndContributions

/-- Section 66. Thirty-day written notice to each affected client on agent/broker change. -/
def DamageInsuranceStatusChangeNoticeTimely
    (brokerAgentStatusChanged clientNotifiedInWritingByRepresentativeOrApplicableFirm : Prop) (daysAfterChange : Nat) : Prop :=
  brokerAgentStatusChanged → clientNotifiedInWritingByRepresentativeOrApplicableFirm ∧ daysAfterChange ≤ 30

/-- Section 73. Identifies instrument replaced by regulation. -/
def PriorRepresentativeCertificateRegulationReplaced
    (priorInstrumentIsDecision990708_990706 : Prop) : Prop :=
  priorInstrumentIsDecision990708_990706

end QuebecLaw.FinancialDistribution.RepresentativeTrainingAndCertification

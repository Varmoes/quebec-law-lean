namespace QuebecLaw.PenalProcedure.Evidence

/-- Section 49. Custody transfer after bailiff executes witness warrant. -/
def witnessCustodyTransfer
    (bailiffArrestedUnderWitnessWarrant article48Case promptlyTransferredToPeaceOfficer : Prop) : Prop :=
  bailiffArrestedUnderWitnessWarrant ∧ ¬ article48Case → promptlyTransferredToPeaceOfficer

/-- Section 50. Prompt appearance and 24-hour rule with unavailable-judge exception. -/
def promptWitnessAppearance
    (hoursAfterArrest : Nat)
    (judgeAvailableWithinTwentyFourHours : Bool)
    (promptlyBroughtBeforeProperJudge broughtBeforeDistrictJudgeAsSoonAsPossible : Prop) : Prop :=
  if judgeAvailableWithinTwentyFourHours then promptlyBroughtBeforeProperJudge ∧ hoursAfterArrest ≤ 24 else broughtBeforeDistrictJudgeAsSoonAsPossible

/-- Section 51. Release decision based on attendance necessity. -/
def witnessReleaseRequired
    (judgeSatisfiedDetentionNotNeededToEnsureAttendance : Prop) : Prop :=
  judgeSatisfiedDetentionNotNeededToEnsureAttendance

/-- Section 52. Notice of Superior Court review application. -/
def reviewNotice
    (clearDaysNotice : Nat)
    (servedAllConcernedPartiesAndWitness : Prop) : Prop :=
  1 ≤ clearDaysNotice ∧ servedAllConcernedPartiesAndWitness

/-- Section 53. Release gate on late examination. -/
def witnessReleaseIfHearingLate
    (daysAfterApplicableArrestOrOrder : Nat)
    (unjustifiedDelay hearingNotStarted detentionForOtherGround : Prop) : Prop :=
  (8 < daysAfterApplicableArrestOrOrder ∨ unjustifiedDelay) ∧ hearingNotStarted ∧ ¬ detentionForOtherGround

/-- Section 54. Appointment gate for taking deposition by commissioner. -/
def commissionerAppointment
    (partyApplied essentialTestimony unableToAttendForHealth : Prop)
    (outsideQuebecDespiteAttendanceEfforts : Prop) : Prop :=
  partyApplied ∧ essentialTestimony ∧ (unableToAttendForHealth ∨ outsideQuebecDespiteAttendanceEfforts)

/-- Section 55. Proper judge and leave while trial is underway. -/
def commissionerApplicationVenue
    (beforeTrial competentJudgeInFilingDistrict duringTrial : Prop)
    (trialJudgeGivesLeave : Prop) : Prop :=
  (beforeTrial ∧ competentJudgeInFilingDistrict) ∨ (duringTrial ∧ trialJudgeGivesLeave)

/-- Section 56. Protection for participation in deposition order. -/
def commissionerOrder
    (enablesPartiesToAttendOrBeRepresented : Prop) : Prop :=
  enablesPartiesToAttendOrBeRepresented

/-- Section 57. Gate for incorporated civil commission procedure. -/
def adaptedCivilCommissionRules
    (incompatibleWithThisDivisionOrCourtRules : Prop) : Prop :=
  ¬ incompatibleWithThisDivisionOrCourtRules

/-- Section 58. Evidence supporting admissibility of commissioner deposition. -/
def commissionDepositionAdmissibility
    (affidavitOrOralEvidence witnessOutsideQuebecOrHealthPreventsAttendance complianceAndCommissionerSignature : Prop)
    (orderParticipationProvisionsCompliedWith reasonableNoticeToOpponent opportunityForOpponentToCrossExamine : Prop) : Prop :=
  affidavitOrOralEvidence ∧ witnessOutsideQuebecOrHealthPreventsAttendance ∧ complianceAndCommissionerSignature ∧ orderParticipationProvisionsCompliedWith ∧ reasonableNoticeToOpponent ∧ opportunityForOpponentToCrossExamine

/-- Section 59. Re-examination after commissioner deposition. -/
def witnessReexamination
    (trialJudgeGrantsLeave witnessNowAbleToTestifyAtHearing : Prop) : Prop :=
  trialJudgeGrantsLeave ∧ witnessNowAbleToTestifyAtHearing

/-- Section 60. Applicability of defences, justifications and excuses. -/
def adaptedDefences
    (recognizedPenalOrAdaptedCriminalDefence contraryStatutoryRule : Prop) : Prop :=
  recognizedPenalOrAdaptedCriminalDefence ∧ ¬ contraryStatutoryRule

/-- Section 61. Default adapted criminal evidence rules. -/
def adaptedCriminalEvidence
    (criminalEvidenceRule adaptedForPenalMatter applicableStatutoryException : Prop) : Prop :=
  criminalEvidenceRule ∧ adaptedForPenalMatter ∧ ¬ applicableStatutoryException

/-- Section 62. Substitution for sworn testimony by qualifying offence statement or report. -/
def documentInLieuOfTestimony
    (prescribedForm qualifyingIssuerOrAuthor personalAscertainmentAttested : Prop)
    (isOriginal copyCertifiedByAuthorizedPerson : Prop) : Prop :=
  prescribedForm ∧ qualifyingIssuerOrAuthor ∧ personalAscertainmentAttested ∧ (isOriginal ∨ copyCertifiedByAuthorizedPerson)

/-- Section 62.1. Issued unserved statement may serve as report. -/
def statementAsReport
    (issuedStatement servedOnDefendant : Prop) : Prop :=
  issuedStatement ∧ ¬ servedOnDefendant

/-- Section 63. Conditions for award of costs after requested appearance. -/
def summonedWitnessCosts
    (defendantConvicted judgeFindsDocumentSufficient judgeFindsNoSubstantialTestimonyAdded : Prop) : Prop :=
  defendantConvicted ∧ judgeFindsDocumentSufficient ∧ judgeFindsNoSubstantialTestimonyAdded

/-- Section 64. Allocation of burden on statutory exceptions and related grounds. -/
def defendantEstablishesException
    (assertsStatutoryExceptionExemptionExcuseOrJustification defendantEstablishesIt : Prop) : Prop :=
  assertsStatutoryExceptionExemptionExcuseOrJustification → defendantEstablishesIt

/-- Section 65. Demand, ten-day notice and waiver. -/
def ownershipOrLeaseProofRequired
    (daysOfNotice : Nat)
    (prosecutorAllegesOwnershipOrLease defendantRequiresProof prosecutorWaivedNotice : Prop) : Prop :=
  prosecutorAllegesOwnershipOrLease ∧ defendantRequiresProof ∧ (10 ≤ daysOfNotice ∨ prosecutorWaivedNotice)

/-- Section 66. Proof of issue and contents of authorization. -/
def proofOfAuthorization
    (authorizationProducedBeforeJudge attestationSignedByIssuingAuthority : Prop) : Prop :=
  authorizationProducedBeforeJudge ∨ attestationSignedByIssuingAuthority

/-- Section 66.1. Proof methods for document sending by covered sender. -/
def attestationOfSending
    (certifiedCustodianExtractShowsSending signedWritingBySender : Prop) : Prop :=
  certifiedCustodianExtractShowsSending ∨ signedWritingBySender

/-- Section 67. Rebuttable register proof in two forms. -/
def registerExtractProof
    (qualifyingPublicRegister contraryEvidence certificateSignedByCustodian : Prop)
    (extractFromPublicWebsiteRegister : Prop) : Prop :=
  qualifyingPublicRegister ∧ ¬ contraryEvidence ∧ (certificateSignedByCustodian ∨ extractFromPublicWebsiteRegister)

/-- Section 68. Certified copy carries original probative value. -/
def certifiedCopyProofValue
    (certifiedByPersonLegallyAuthorizedToIssueCopy : Prop) : Prop :=
  certifiedByPersonLegallyAuthorizedToIssueCopy

/-- Section 69. Primary proof routes for listed dispositions. -/
def proofOfDisposition
    (certificateSignedByDecidingJudgeOrRecordingClerk copyCertifiedByCourtClerk : Prop) : Prop :=
  certificateSignedByDecidingJudgeOrRecordingClerk ∨ copyCertifiedByCourtClerk

/-- Section 70. Proof exception for challenged authorization. -/
def authorizationProofRequired
    (coveredRepresentativeOtherThanProsecutingAttorney defendantContests judgeDeemsNecessary : Prop) : Prop :=
  coveredRepresentativeOtherThanProsecutingAttorney ∧ defendantContests ∧ judgeDeemsNecessary

/-- Section 70.1. Modes of prosecutor signature on statement of offence. -/
def signatureMethods
    (authorizedProsecutorialSignatory automaticDeviceOrPermittedFacsimile electronicPrescribedByRegulation : Prop) : Prop :=
  authorizedProsecutorialSignatory ∧ (automaticDeviceOrPermittedFacsimile ∨ electronicPrescribedByRegulation)

/-- Section 71. Proof gate for disputed capacity or signatures. -/
def qualityOrSignatureProofRequired
    (personWithinListedCategories defendantContests judgeDeemsNecessary : Prop) : Prop :=
  personWithinListedCategories ∧ defendantContests ∧ judgeDeemsNecessary

/-- Section 72. Legal conditions for name and address demand. -/
def identityDemandGate
    (reasonableGroundsOffenceCommitted identityUnknown statementOfOffencePurpose : Prop) : Prop :=
  reasonableGroundsOffenceCommitted ∧ identityUnknown ∧ statementOfOffencePurpose

/-- Section 73. Right to refuse before being told alleged offence. -/
def mayRefuseIdentityRequest
    (informedOfAllegedOffence : Prop) : Prop :=
  ¬ informedOfAllegedOffence

/-- Section 74. Legal conditions for arrest without warrant after identity demand. -/
def identityArrestLegalGate
    (informedOfAllegedOffence lawfulDemand missingNameAddressOrAccuracyConfirmation : Prop) : Prop :=
  informedOfAllegedOffence ∧ lawfulDemand ∧ missingNameAddressOrAccuracyConfirmation

end QuebecLaw.PenalProcedure.Evidence

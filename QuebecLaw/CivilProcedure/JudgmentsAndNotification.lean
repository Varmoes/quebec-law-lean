namespace QuebecLaw.CivilProcedure

def article321DecidingJudgmentFormMet (written reasoned : Bool) : Bool :=
  written && reasoned

/-- A judgment deciding the dispute or ruling on the case terminates the application
and ends the judge's seisin. It is final when appeal is unavailable. -/
def article321JudgmentFinal (cannotOrCanNoLongerBeAppealed : Bool) : Bool :=
  cannotOrCanNoLongerBeAppealed

inductive ReviewableCivilJudgmentKind where
  | supportCustodyIntegrityOrCapacity
  | nonContentious (conclusiveInCharacter : Bool)
  | other
  deriving Repr, DecidableEq

def article322MaySeekReview (applicantOrInterestedPersonPresentsNewFactsSufficientToVary : Bool) :
    ReviewableCivilJudgmentKind → Bool
  | .supportCustodyIntegrityOrCapacity | .nonContentious false =>
      applicantOrInterestedPersonPresentsNewFactsSufficientToVary
  | _ => false

def article322NonContentiousDecisionHasResJudicataAuthority
    (nonContentiousDecisionConclusive : Bool) : Bool :=
  nonContentiousDecisionConclusive

def article323PartiesMustHaveOpportunityToAddressUndebatedRule
    (caseTakenUnderAdvisement materialLegalRuleOrPrincipleWasNotDebated : Bool) : Bool :=
  caseTakenUnderAdvisement && materialLegalRuleOrPrincipleWasNotDebated

def article323ReopeningDecisionRequirementsMet (givesReasons indicatesHowTrialWillBeConducted
    clerkSendsWithoutDelayToChiefAndPartiesLawyers : Bool) : Bool :=
  givesReasons && indicatesHowTrialWillBeConducted && clerkSendsWithoutDelayToChiefAndPartiesLawyers

inductive FirstInstanceJudgmentDeadlineCategory where
  | ordinaryContentiousMerits
  | smallClaims
  | childCustodyOrSupportOrNonContentious
  | abuseOfJudicialApplication
  | defaultOfDefendant
  | expropriation
  | incidentalProceeding
  | qualifyingPretrialExaminationObjection
  deriving Repr, DecidableEq

inductive JudgmentDeadlineAnchor where
  | takenUnderAdvisement
  | caseReadyForJudgment
  | courtSeizedOfObjection
  deriving Repr, DecidableEq

structure JudgmentDeadline where
  months : Nat
  anchor : JudgmentDeadlineAnchor
  deriving Repr, DecidableEq

/-- The applicable statutory category is supplied after assessing overlapping case types. -/
def article324JudgmentDeadline : FirstInstanceJudgmentDeadlineCategory → JudgmentDeadline
  | .ordinaryContentiousMerits => ⟨6, .takenUnderAdvisement⟩
  | .smallClaims => ⟨4, .takenUnderAdvisement⟩
  | .childCustodyOrSupportOrNonContentious | .abuseOfJudicialApplication | .incidentalProceeding =>
      ⟨2, .takenUnderAdvisement⟩
  | .defaultOfDefendant => ⟨1, .caseReadyForJudgment⟩
  | .expropriation => ⟨1, .takenUnderAdvisement⟩
  | .qualifyingPretrialExaminationObjection => ⟨1, .courtSeizedOfObjection⟩

def article324DeathAloneCanDelayJudgmentUnderAdvisement : Bool := false

/-- Once the time expires, the chief justice or judge may extend it or remove the judge. -/
def article324ChiefMayActOnExpiredAdvisement (advisementPeriodExpired : Bool) : Bool :=
  advisementPeriodExpired

/-- Inputs represent complete months and days actually under advisement. -/
def article325IncludeInClerksReport (judgmentDeadlineInMonths elapsedMonths elapsedDays : Nat) :
    Bool :=
  match judgmentDeadlineInMonths with
  | 6 => decide (5 ≤ elapsedMonths)
  | 4 => decide (3 ≤ elapsedMonths)
  | 2 => decide (45 ≤ elapsedDays)
  | 1 => decide (20 ≤ elapsedDays)
  | _ => false

inductive JudgeCaseUnavailabilityReason where
  | removedFromCase
  | died
  | leftOffice
  | unableToAct
  | other
  deriving Repr, DecidableEq

def article326ChiefMayReassignOrSetNewTrial (reason : JudgeCaseUnavailabilityReason) : Bool :=
  reason != .other

/-- An outgoing judge must finish the reserved cases within three months when the chief requests it. -/
def article326DepartingJudgeMustCompleteReservedCases
    (leavesOffice chiefRequestedCompletion : Bool) : Bool :=
  leavesOffice && chiefRequestedCompletion

def article326NewlyAppointedJudgeMustContinuePendingCases
    (leavesForAppointmentToOtherCourt chiefOfThatCourtAgrees : Bool) : Bool :=
  leavesForAppointmentToOtherCourt && chiefOfThatCourtAgrees

inductive JudgeReassignmentAuthority where
  | chiefJusticeOrJudge
  | seniorAssociateOrAssociateAtChiefsRequest
  | other
  deriving Repr, DecidableEq

def article326MayExerciseChiefsResponsibilities (actor : JudgeReassignmentAuthority) : Bool :=
  actor != .other

def article326ChiefDecisionMeetsModeledRequirements
    (considersCircumstancesAndPartiesInterests rulesOnCostsAlreadyIncurred : Bool) : Bool :=
  considersCircumstancesAndPartiesInterests && rulesOnCostsAlreadyIncurred

def article327AssignedJudgeMayRelySolelyOnRecordingOrTranscript (partiesConsent : Bool) : Bool :=
  partiesConsent

def article327MayRecallWitnessOrRequireFurtherEvidence (recordingOrTranscriptInsufficient : Bool) :
    Bool :=
  recordingOrTranscriptInsufficient

def article327MinisterBearsCosts
    (transcriptionOrWitnessRecallNecessary judgeOrderedOtherwise : Bool) : Bool :=
  transcriptionOrWitnessRecallNecessary && !judgeOrderedOtherwise

structure ExecutableCivilJudgmentFacts where
  judgmentCapableOfExecution : Bool
  awardsDamages : Bool
  damagesLiquidated : Bool
  findsPersonsSolidarilyLiableForInjury : Bool
  evidencePermitsIndividualShares : Bool
  sharesDeterminedAsBetweenThemOnly : Bool
  deriving Repr

def ExecutableCivilJudgmentFacts.article328RequirementsMet
    (facts : ExecutableCivilJudgmentFacts) : Bool :=
  facts.judgmentCapableOfExecution && (!facts.awardsDamages || facts.damagesLiquidated) &&
    (!(facts.findsPersonsSolidarilyLiableForInjury && facts.evidencePermitsIndividualShares) ||
      facts.sharesDeterminedAsBetweenThemOnly)

def article329BodilyInjuryReservationRequirementsMet
    (subjectOfPotentialClaimSpecified claimTimeLimitSpecified : Bool) : Bool :=
  subjectOfPotentialClaimSpecified && claimTimeLimitSpecified

/-- Enforceability survives appeal insofar as it concerns the reservation or its time limit. -/
def article329EnforceableDespiteAppealToThisExtent (appealConcernsReservationOrItsTimeLimit :
    Bool) : Bool :=
  appealConcernsReservationOrItsTimeLimit

inductive CivilAuthorizationExpiryRule where
  | ordinary (applicableCourtOrStatutoryPeriodMonths : Option Nat)
  | careBodyPartAlienationOrInstitutionalConfinement (courtSpecifiedPeriodMonths : Option Nat)
  deriving Repr, DecidableEq

/-- Explicit periods are represented in whole months in this model. -/
def article330AuthorizationPeriodMonths : CivilAuthorizationExpiryRule → Nat
  | .ordinary specified => specified.getD 6
  | .careBodyPartAlienationOrInstitutionalConfinement specified => specified.getD 3

def article330AuthorizationExpires (periodElapsed actedWithinPeriod : Bool) : Bool :=
  periodElapsed && !actedWithinPeriod

structure NonContentiousSaleJudgmentFacts where
  saleMethodAndTermsDetermined : Bool
  personToConductSaleDesignated : Bool
  remunerationAndSaleReportFilingDetailsSpecified : Bool
  reservePriceSetForCommerciallyReasonableSale : Bool
  deriving Repr

def NonContentiousSaleJudgmentFacts.article331RequirementsMet
    (facts : NonContentiousSaleJudgmentFacts) : Bool :=
  facts.saleMethodAndTermsDetermined && facts.personToConductSaleDesignated &&
    facts.remunerationAndSaleReportFilingDetailsSpecified &&
    facts.reservePriceSetForCommerciallyReasonableSale

def article332RealRightsDescriptionMeetsRequirements
    (publicationApplicable descriptionPermitsPublication : Bool) : Bool :=
  !publicationApplicable || descriptionPermitsPublication

def article332ExpertLiquidationAndSupportingDocumentsRequired
    (restitutionOfFruitsAndRevenuesOrdered expertLiquidationNecessary : Bool) : Bool :=
  restitutionOfFruitsAndRevenuesOrdered && expertLiquidationNecessary

def article333RenunciationEffective (filedWithCourtOffice partyActedOrMandataryHadSpecialMandate :
    Bool) : Bool :=
  filedWithCourtOffice && partyActedOrMandataryHadSpecialMandate

def article333PriorProceduralStateRestored
    (validRenunciation total otherPartiesAccepted : Bool) : Bool :=
  validRenunciation && total && otherPartiesAccepted

def article334AuthenticJudgment (dated signedByRenderer : Bool) : Bool :=
  dated && signedByRenderer

def article334HearingJudgmentMinutesRequirementsMet
    (decisionAndMainReasonsEntered minutesAttestedByRenderer : Bool) : Bool :=
  decisionAndMainReasonsEntered && minutesAttestedByRenderer

def article334TranscriptRequirementsMet
    (partyRequested signedByRendererOrAuthorizedSubstitute operativePartUnchanged : Bool) :
    Bool :=
  partyRequested && signedByRendererOrAuthorizedSubstitute && operativePartUnchanged

def article334OriginalPrevailsAndRegistersMayBeCorrected
    (originalJudgmentDiffersFromRegisterEntries : Bool) : Bool :=
  originalJudgmentDiffersFromRegisterEntries

def article335EntryNoticeRequired
    (judgmentEntered renderedAtHearingInPresenceOfParties : Bool) : Bool :=
  judgmentEntered && !renderedAtHearingInPresenceOfParties

def article335TechnologicalNotificationPermitted (necessaryContactInformationProvided : Bool) :
    Bool :=
  necessaryContactInformationProvided

def article335ClerkMayIssueCertifiedCopies (requested feePaid : Bool) : Bool :=
  requested && feePaid

inductive ProtectiveCivilJudgmentForCurator where
  | tutorshipToAbsenteeMinorOrAdult
  | designationOfSuppletiveTutor (minorPropertyValueInCents : Nat)
  | protectionMandate
  | adultAssistance
  | temporaryRepresentationOfIncapableAdult
  | other
  deriving Repr, DecidableEq

def article336NotifyPublicCuratorWithoutDelay : ProtectiveCivilJudgmentForCurator → Bool
  | .designationOfSuppletiveTutor value => decide (4000000 < value)
  | .other => false
  | _ => true

def article336NotifyConcernedPersonAndApplicableRepresentative
    (nonContentiousApplicationConcernsIntegrityStatusOrCapacity : Bool) : Bool :=
  nonContentiousApplicationConcernsIntegrityStatusOrCapacity

def article336NotifyRegistrarOfCivilStatus (judgmentConcernsPersonsStatus : Bool) : Bool :=
  judgmentConcernsPersonsStatus

def article336NotifyAdoptionPartiesOrRepresentatives (judgmentRelatesToAdoption : Bool) : Bool :=
  judgmentRelatesToAdoption

def article336FamilyPublicationRulesApplyToAdoptionNotice
    (courtDeparts childOrAdopterDomiciledOutsideQuebec
      notifyingBothYouthProtectionDirectorAndHealthMinister : Bool) : Bool :=
  !(courtDeparts || childOrAdopterDomiciledOutsideQuebec ||
    notifyingBothYouthProtectionDirectorAndHealthMinister)

inductive ParentalAuthorityCertificateRule where
  | requiredWithJudgment
  | maySendOnRequest
  | noRuleEstablished
  deriving Repr, DecidableEq

def article336ParentalAuthorityCertificate (placementOrAdoptionJudgment
    noticeToPersonEntrustedWithParentalAuthority declaresJudicialEligibility
    entitledPersonRequestsCertificate : Bool) : ParentalAuthorityCertificateRule :=
  if placementOrAdoptionJudgment && noticeToPersonEntrustedWithParentalAuthority then
    .requiredWithJudgment
  else if declaresJudicialEligibility && entitledPersonRequestsCertificate then .maySendOnRequest
  else .noRuleEstablished

def article336NotifyAdministrativeTribunalWithoutDelay
    (expropriationNoticeCancellationOrRightToExpropriateContested : Bool) : Bool :=
  expropriationNoticeCancellationOrRightToExpropriateContested

def article337SubstituteMaySignTranscript (judgmentRenderedAtHearing
    judgeDiedBecameUnableOrLeftOfficeBeforeSignature chiefOrDesignatedJudgeSigns : Bool) : Bool :=
  judgmentRenderedAtHearing && judgeDiedBecameUnableOrLeftOfficeBeforeSignature &&
    chiefOrDesignatedJudgeSigns

end QuebecLaw.CivilProcedure

namespace QuebecLaw.CivilProcedure

def article530ReviewPresentationMeetsRequirements (beforeSuperiorCourt
    presentationDateStatedInAttachedNotice : Bool) (daysAfterService : Nat) : Bool :=
  beforeSuperiorCourt && presentationDateStatedInAttachedNotice && decide (15 ≤ daysAfterService)

/-- Judicial review proceeds by preference. The application alone does not suspend the proceeding or execution. -/
def article530ReviewStaysUnderlyingMatter (courtOrdersStay : Bool) : Bool :=
  courtOrdersStay

def article530RequestedExhibitsMustBeSentWithoutDelay (courtOrdersNecessaryExhibits : Bool) :
    Bool :=
  courtOrdersNecessaryExhibits

def article530ReviewJudgmentMustBeServed (rulesInApplicantsFavour ordersActOrAbstention : Bool) :
    Bool :=
  rulesInApplicantsFavour && ordersActOrAbstention

def article531AppellateJudgeMayStay (noticeOfAppealFiled executionNotAlreadyStayedByAppeal : Bool) :
    Bool :=
  noticeOfAppealFiled && executionNotAlreadyStayedByAppeal

def article532CourtMayConferOfficeOnAnother (defendantRemovedFromOffice applicationMade
    factsProvingOtherPersonsRightSetOutInReviewApplication : Bool) : Bool :=
  defendantRemovedFromOffice && applicationMade && factsProvingOtherPersonsRightSetOutInReviewApplication

def article532PunitiveDamagesMayBeAwarded (judicialReviewJudgmentInOfficeContext : Bool) : Bool :=
  judicialReviewJudgmentInOfficeContext

inductive OfficeRemovalReviewEffect where
  | ordinaryRuleUndeterminedHere
  | immediatelyEffectiveDespiteAppeal
  | municipalElectionStatuteGovernsProvisionalExecution
  deriving Repr, DecidableEq

def article533ExecutionRule (reviewBasedOnPossibleIndictableOffence
    municipalCouncilSeatSubjectToApplicableTitle : Bool) : OfficeRemovalReviewEffect :=
  if municipalCouncilSeatSubjectToApplicableTitle then .municipalElectionStatuteGovernsProvisionalExecution
  else if reviewBasedOnPossibleIndictableOffence then .immediatelyEffectiveDespiteAppeal
  else .ordinaryRuleUndeterminedHere

/-- Applies under article 533's general indictable-offence rule. -/
def article533OfficeDeemedVacant (reviewJudgmentFinal earlierVacancyForOtherReason : Bool) : Bool :=
  reviewJudgmentFinal || earlierVacancyForOtherReason

def article533DefendantEntitledToOfficeBenefitsPendingFinality : Bool := false

def article534NewHolderMayExerciseOffice (courtConferredOffice requiredOathTaken
    requiredSuretyshipProvided : Bool) : Bool :=
  courtConferredOffice && requiredOathTaken && requiredSuretyshipProvided

def article534CourtMayDirectBailiffToRecoverOfficeProperty
    (newHolderEntitledToDemandProperty defendantRefusesHandover : Bool) : Bool :=
  newHolderEntitledToDemandProperty && defendantRefusesHandover

def article535CoveredMunicipalElectionChallengePermittedUnderChapter
    (lackOfQualificationAlleged : Bool) : Bool :=
  lackOfQualificationAlleged

def article535_1SpecialCourtOfQuebecRulesApply (bookTwoProceedingUnderArticle35
    ancillaryToQualifyingApplication : Bool) (disputeValueOrClaimExclusiveOfInterestInCents : Nat) :
    Bool :=
  bookTwoProceedingUnderArticle35 &&
    (ancillaryToQualifyingApplication || decide (disputeValueOrClaimExclusiveOfInterestInCents < 10000000))

def article535_2CaseProtocolRequired : Bool := false

def article535_3OriginatingApplicationPageLimitMet (pages : Nat)
    (subsequentSupplementAuthorizedForSeriousGrounds : Bool) : Bool :=
  decide (pages ≤ 5) || subsequentSupplementAuthorizedForSeriousGrounds

/-- Day count runs from service of the summons. -/
def article535_4PlaintiffCompletionTimelyAndComplete (elapsedDays : Nat)
    (supportingExhibitsDisclosed requiredNoticeOfPlannedEvidenceFiled : Bool) : Bool :=
  decide (elapsedDays ≤ 20) && supportingExhibitsDisclosed && requiredNoticeOfPlannedEvidenceFiled

def article535_5PreliminaryDisclosureTimelyAndComplete (daysSinceSummonsService : Nat)
    (writtenDisclosureToOtherParty disclosureFiledWithCourtOffice : Bool) : Bool :=
  decide (daysSinceSummonsService ≤ 45) && writtenDisclosureToOtherParty &&
    disclosureFiledWithCourtOffice

def article535_5ResponseTimely (daysSinceDisclosure : Nat) : Bool :=
  decide (daysSinceDisclosure ≤ 10)

inductive PreliminaryMotionRecordDisposition where
  | denyDismissalBasedOnDeclinatoryOrDismissalException
  | decideStayResultingFromPreliminaryExceptionOrIncidentalApplication
  deriving Repr, DecidableEq

def article535_5MayDisposeOnRecord (_action : PreliminaryMotionRecordDisposition)
    (writtenRepresentationsPeriodExpired : Bool) : Bool :=
  writtenRepresentationsPeriodExpired

def article535_5LateMatterMustBePresentedPromptly (couldNotDiscloseBeforeDeadline : Bool) :
    Bool :=
  couldNotDiscloseBeforeDeadline

def article535_6DefendantFilingAndDisclosureTimely (daysSinceSummonsService : Nat)
    (argumentOutlineAndNoticeOfPlannedEvidenceFiled supportingExhibitsDisclosed : Bool) : Bool :=
  decide (daysSinceSummonsService ≤ 95) && argumentOutlineAndNoticeOfPlannedEvidenceFiled &&
    supportingExhibitsDisclosed

def article535_6DefencePageLimitMet (pages : Nat)
    (includesCrossApplication supplementaryPagesAuthorizedForSeriousGrounds : Bool) : Bool :=
  decide (pages ≤ if includesCrossApplication then 7 else 2) ||
    supplementaryPagesAuthorizedForSeriousGrounds

inductive IntervenorFilingDeadline where
  | ninetyFiveDaysAfterSummonsService
  | fortyFiveDayLateNotificationRule
  deriving Repr, DecidableEq

/-- The special branch depends on notification of the originating application or intervention declaration. -/
def article535_7FilingDeadline (daysFromSummonsServiceToApplicableNotification : Nat) :
    IntervenorFilingDeadline :=
  if 50 < daysFromSummonsServiceToApplicableNotification then .fortyFiveDayLateNotificationRule
  else .ninetyFiveDaysAfterSummonsService

def article535_8ConferenceRequired (partyUnrepresented outstandingPreliminaryMatter
    courtMustAuthorizeExaminationExpertOpinionOrPageCount : Bool) : Bool :=
  partyUnrepresented || outstandingPreliminaryMatter || courtMustAuthorizeExaminationExpertOpinionOrPageCount

def article535_8ConferenceDeadlineMet (daysSinceSummonsService : Nat) : Bool :=
  decide (daysSinceSummonsService ≤ 110)

inductive SpecialCaseManagementConferenceMode where
  | remote
  | inPerson
  deriving Repr, DecidableEq

def article535_8ConferenceMode (courtRequiresInPerson : Bool) : SpecialCaseManagementConferenceMode :=
  if courtRequiresInPerson then .inPerson else .remote

def article535_8AttendanceRequired (courtRequiresPartyAttendance : Bool) : Bool :=
  courtRequiresPartyAttendance

def article535_9WrittenExaminationPageLimitMet (pages : Nat) : Bool :=
  decide (pages ≤ 3)

/-- Checks the default statutory entitlement, without deciding any contrary court order. -/
def article535_9EntitledToOneOralPretrialExamination (amountOrValueInCents : Nat) : Bool :=
  decide (5000000 ≤ amountOrValueInCents)

def article535_10OriginOrIntegrityPresumedAdmitted (evidenceFiled partyObjects : Bool) : Bool :=
  evidenceFiled && !partyObjects

def article535_11CourtMayOrderParticularsOrStrikeImmaterialAllegations
    (exceptionalSeriousGroundsWarrant : Bool) : Bool :=
  exceptionalSeriousGroundsWarrant

def article535_12SettlementConferenceWindowMet (daysFromSummonsService : Nat) : Bool :=
  decide (130 ≤ daysFromSummonsService ∧ daysFromSummonsService ≤ 160)

def article535_12MayReplaceWithPretrialConference (courtConsidersReplacementNecessary partiesConsent
    priorSettlementConferenceInProceeding prescribedCertificateOrPreCourtProtocolEvidenceFiled :
      Bool) : Bool :=
  courtConsidersReplacementNecessary ||
    (partiesConsent && (priorSettlementConferenceInProceeding || prescribedCertificateOrPreCourtProtocolEvidenceFiled))

def article535_12ConvertToPretrialConference (settlementConferenceHeld settlementReached : Bool) :
    Bool :=
  settlementConferenceHeld && !settlementReached

def article535_13SettingDownDue (courtOrderedSettingDown sixMonthsElapsedAfterSummonsService :
    Bool) : Bool :=
  courtOrderedSettingDown || sixMonthsElapsedAfterSummonsService

def article535_14WitnessAffidavitMayReplaceTestimony (notifiedOtherPartiesBeforehand
    subsequentSupplementAuthorizedForSeriousGrounds : Bool) (pages : Nat) : Bool :=
  notifiedOtherPartiesBeforehand && (decide (pages ≤ 5) || subsequentSupplementAuthorizedForSeriousGrounds)

def article535_15JointExpertOpinionRequired (amountOrValueInCents : Nat)
    (courtAuthorizesNonJointOpinion : Bool) : Bool :=
  decide (amountOrValueInCents < 5000000) && !courtAuthorizesNonJointOpinion

inductive SmallClaimsApplicationBasis where
  | recovery (claimExclusiveOfInterestInCents : Nat)
  | contractResolutionResiliationOrCancellation (contractValue claimedAmountInCents : Nat)
  | revendicationAncillaryToQualifyingApplication
  deriving Repr, DecidableEq

def article536QualifiesUnderMonetaryRule (limitInCents : Nat) : SmallClaimsApplicationBasis → Bool
  | .recovery claim => decide (claim ≤ limitInCents)
  | .contractResolutionResiliationOrCancellation value amount =>
      decide (value ≤ limitInCents ∧ amount ≤ limitInCents)
  | .revendicationAncillaryToQualifyingApplication => true

def article536EligiblePlaintiffCapacity (ownNameAndAccountOrQualifyingRepresentativeCapacity :
    Bool) (maximumEmployeesForEntityInPreviousTwelveMonths : Option Nat) : Bool :=
  ownNameAndAccountOrQualifyingRepresentativeCapacity &&
    match maximumEmployeesForEntityInPreviousTwelveMonths with
    | none => true
    | some maximum => decide (maximum ≤ 10)

inductive SmallClaimsExcludedApplication where
  | dwellingLease
  | support
  | defamation
  | claimAssignedForPayment
  | other
  deriving Repr, DecidableEq

def article537Excluded (application : SmallClaimsExcludedApplication) : Bool :=
  application != .other

def article538VoluntaryReductionWithinLimit (reducedAmount limitInCents : Nat) : Bool :=
  decide (reducedAmount ≤ limitInCents)

def article538ImpermissibleClaimDivision (splitOverLimitClaimIntoWithinLimitClaims
    instalmentCreditOrSuccessivePerformanceExceptionApplies : Bool) : Bool :=
  splitOverLimitClaimIntoWithinLimitClaims && !instalmentCreditOrSuccessivePerformanceExceptionApplies

def article539CreditorsMayJoin (sameLegalBasisOrSamePointsOfLawAndFact : Bool)
    (claimAmounts : List Nat) (limitInCents : Nat) : Bool :=
  sameLegalBasisOrSamePointsOfLawAndFact && decide (2 ≤ claimAmounts.length) &&
    claimAmounts.all fun claim => decide (claim ≤ limitInCents)

/-- Input is the assessed cumulative Québec CPI adjustment since the last increase, in cents. -/
def article539_1IncreaseEffectiveFollowingCalendarYear (indexedIncreaseInCents : Nat) :
    Option Nat :=
  if 100000 ≤ indexedIncreaseInCents then some 100000 else none

structure SmallClaimsIncreaseTimeline where
  increaseInCents : Nat
  effectiveCalendarYear : Nat
  effectiveMonth : Nat
  effectiveDay : Nat
  publicationDeadlineMonth : Nat
  publicationDeadlineDay : Nat
  deriving Repr, DecidableEq

def article539_1Timeline (thresholdReachedCalendarYear indexedIncreaseInCents : Nat) :
    Option SmallClaimsIncreaseTimeline :=
  (article539_1IncreaseEffectiveFollowingCalendarYear indexedIncreaseInCents).map fun amount =>
    ⟨amount, thresholdReachedCalendarYear + 1, 9, 1, 8, 1⟩

def article539_1ExistingProceedingKeepsPriorRules (filedBeforeSeptemberFirstOfIncreaseYear : Bool) :
    Bool :=
  filedBeforeSeptemberFirstOfIncreaseYear

inductive SmallClaimsIncidentalDecisionRoute where
  | awaitRepresentationDeadline
  | onRecord
  | hearParties
  deriving Repr, DecidableEq

/-- The application must be written. Clerk informs the other party of the ten-day written-representation period. -/
def article539_2DecisionRoute (tenDaysSinceClerksNoticeExpired courtConsidersHearingNecessary :
    Bool) : SmallClaimsIncidentalDecisionRoute :=
  if !tenDaysSinceClerksNoticeExpired then .awaitRepresentationDeadline
  else if courtConsidersHearingNecessary then .hearParties else .onRecord

inductive SmallClaimsConciliationRoute where
  | homologateAgreement
  | judgeMayContinueTrial
  | managementMeasuresButJudgeCannotTryOrDecideIncidentalApplications
  deriving Repr, DecidableEq

/-- Following an unsuccessful settlement conference, the judge may convert it
to case management with party consent. -/
def article540ConciliationConsequence (agreementReached conciliationDuringHearing : Bool) :
    SmallClaimsConciliationRoute :=
  if agreementReached then .homologateAgreement
  else if conciliationDuringHearing then .judgeMayContinueTrial
  else .managementMeasuresButJudgeCannotTryOrDecideIncidentalApplications

/-- The court may also take case-management measures on its own initiative and
ask a bailiff to ascertain the condition of premises or things. -/
def article540CourtMayImposeJointEvidence (neededToAssessDisputeFacts : Bool) : Bool :=
  neededToAssessDisputeFacts

inductive SmallClaimsLegalRuleChallengeRoute where
  | transferToCompetentCourt
  | proceedUnderTitleOnePointOne
  deriving Repr, DecidableEq

def article541AvailableRoutes (operabilityConstitutionalityOrValidityOfLegalRuleChallenged :
    Bool) : List SmallClaimsLegalRuleChallengeRoute :=
  if operabilityConstitutionalityOrValidityOfLegalRuleChallenged then
    [.transferToCompetentCourt, .proceedUnderTitleOnePointOne]
  else []

def article542IndividualMandateMeetsRequirements
    (spouseRelativeAffineOrFriend nonRemunerated signedDocumentIdentifiesMandataryAndReasons :
      Bool) : Bool :=
  spouseRelativeAffineOrFriend && nonRemunerated && signedDocumentIdentifiesMandataryAndReasons

def article542EntityRepresentativeEligible
    (officerOrEmployeeInEntitysSoleService isLawyer : Bool) : Bool :=
  officerOrEmployeeInEntitysSoleService && !isLawyer

def article542LawyerOrCollectionAgentMayActAsMandatary
    (recoveringProfessionalFeesOwedToTheirPartnership : Bool) : Bool :=
  recoveringProfessionalFeesOwedToTheirPartnership

def article542CourtMayAuthorizeLawyerRepresentation (complexPointOfLaw chiefJudgeConsents :
    Bool) : Bool :=
  complexPointOfLaw && chiefJudgeConsents

/-- Both natural and legal persons may consult a lawyer, including to prepare their case. -/
def article542MinisterBearsLawyerCostsUnderTariff (exceptionalRepresentationAuthorized
    partyQualifiesAsPlaintiffUnderTitle : Bool) : Bool :=
  exceptionalRepresentationAuthorized && partyQualifiesAsPlaintiffUnderTitle

inductive SmallClaimsClerkHelpKind where
  | proceduralInformation
  | helpPreparingPleadingOrForm
  | legalAdvice
  deriving Repr, DecidableEq

def article543ClerkHelpPermitted (helpNeeded : Bool) : SmallClaimsClerkHelpKind → Bool
  | .proceduralInformation => true
  | .helpPreparingPleadingOrForm => helpNeeded
  | .legalAdvice => false

structure SmallClaimsApplicationContents where
  factsNatureAmountInterestReliefAndExhibitListIncluded : Bool
  swornEquivalentAttestationOfFactsAndDebtDueIncluded : Bool
  partiesAndApplicableMandataryNameAndAddressIncluded : Bool
  applicantInterestInMediationStated : Bool
  entityApplicant : Bool
  requiredEntityEmployeeAttestationIncluded : Bool
  deriving Repr

def SmallClaimsApplicationContents.article544RequirementsMet (facts : SmallClaimsApplicationContents) :
    Bool :=
  facts.factsNatureAmountInterestReliefAndExhibitListIncluded &&
    facts.swornEquivalentAttestationOfFactsAndDebtDueIncluded &&
    facts.partiesAndApplicableMandataryNameAndAddressIncluded &&
    facts.applicantInterestInMediationStated &&
    (!facts.entityApplicant || facts.requiredEntityEmployeeAttestationIncluded)

def article544MayFileAtNearestOffice (officeNearestApplicantsDomicileResidenceOrEstablishment :
    Bool) : Bool :=
  officeNearestApplicantsDomicileResidenceOrEstablishment

def article544ClerkMustForward (filingOfficeDifferentFromDesignatedTerritoriallyCompetentOffice :
    Bool) : Bool :=
  filingOfficeDifferentFromDesignatedTerritoriallyCompetentOffice

inductive SmallClaimsApplicationClerkOutcome where
  | openRecordAndFileApplication
  | notifyInadmissibilityAndReviewOption
  deriving Repr, DecidableEq

def article545ClerkOutcome (applicationAdmissible : Bool) : SmallClaimsApplicationClerkOutcome :=
  if applicationAdmissible then .openRecordAndFileApplication else .notifyInadmissibilityAndReviewOption

/-- A review of the clerk's inadmissibility determination is decided on the face of the record. -/
def article545ReviewApplicationTimely (daysAfterInadmissibilityNotice : Nat) : Bool :=
  decide (daysAfterInadmissibilityNotice ≤ 15)

def article545ExhibitFilingTimely (daysAfterApplicationFiled : Nat) : Bool :=
  decide (daysAfterApplicationFiled ≤ 10)

def article545OriginalMayBeProducedAtTrial (originalNotFiledWithinTenDays : Bool) : Bool :=
  originalNotFiledWithinTenDays

def article546NoticeMeetsRequirements (applicationOptionsNoticeAndExhibitListNotified
    noticeMatchesMinisterialModel warnsOfPossibleDefaultJudgmentAfterTwentyDays : Bool) : Bool :=
  applicationOptionsNoticeAndExhibitListNotified && noticeMatchesMinisterialModel &&
    warnsOfPossibleDefaultJudgmentAfterTwentyDays

def article546DefaultJudgmentMayBeRenderedWithoutFurtherNotice
    (properNoticeGiven twentyDayPeriodExpired defendantFailedToIndicateOption : Bool) : Bool :=
  properNoticeGiven && twentyDayPeriodExpired && defendantFailedToIndicateOption

end QuebecLaw.CivilProcedure

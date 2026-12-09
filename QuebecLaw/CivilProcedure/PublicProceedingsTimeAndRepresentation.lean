import Std.Time

namespace QuebecLaw.CivilProcedure

inductive Article78ReparationGround where
  | evidenceDisclosureOrExclusion
  | timeElapsedSinceAccusation
  | coveredByPublishedMinisterialOrder
  | other
  deriving Repr, DecidableEq

def article78NoticeRequired
    (criminalOrPenalReparationCoveredByArticle76SecondParagraph : Bool)
    (ground : Article78ReparationGround) : Bool :=
  criminalOrPenalReparationCoveredByArticle76SecondParagraph && ground == .other

inductive Article78NoticePeriod where
  | ordinary
  | waivedByAttorneyGeneral
  | shortenedByCourtToPreventIrreparablePrejudice (shortenedPeriodMet : Bool)
  deriving Repr, DecidableEq

/-- A waiver or shortening concerns the period for service. Valid service
and the need to prevent irreparable prejudice are assessed separately. -/
def article78MustOrderServiceAndPostpone
    (noticeRequired noticeServed : Bool) (daysBeforeTrialOnReparation : Nat)
    (period : Article78NoticePeriod) : Bool :=
  noticeRequired && !(noticeServed &&
    match period with
    | .ordinary => decide (10 ≤ daysBeforeTrialOnReparation)
    | .waivedByAttorneyGeneral => true
    | .shortenedByCourtToPreventIrreparablePrejudice met => met)

inductive Article79PublicInterestStep where
  | courtOrdersInvitationToIntervene
  | attorneyGeneralIntervenesWithoutNoticeFormalityOrProofOfInterest
  | attorneyGeneralAppealsWhetherOrNotPreviouslyParty
  deriving Repr, DecidableEq

def article79PublicInterestStepAvailable (proceedingOrJudgmentInvolvesPublicInterestIssue : Bool)
    (_step : Article79PublicInterestStep) : Bool :=
  proceedingOrJudgmentInvolvesPublicInterestIssue

def article80ForcedExecutionBarApplies (judgmentAgainstQuebecAttorneyGeneral
    specialForcedExecutionRulesInRealActionApply : Bool) : Bool :=
  judgmentAgainstQuebecAttorneyGeneral && !specialForcedExecutionRulesInRealActionApply

inductive Article80JudgmentFunding where
  | availableAppropriations
  | consolidatedRevenueFund
  deriving Repr, DecidableEq

def article80MinisterOfFinancePaymentSource
    (receivedFinalMonetaryJudgmentAgainstQuebecAttorneyGeneral availableAppropriations : Bool) :
    Option Article80JudgmentFunding :=
  if receivedFinalMonetaryJudgmentAgainstQuebecAttorneyGeneral then
    some (if availableAppropriations then .availableAppropriations else .consolidatedRevenueFund)
  else none

inductive Article81ProtectedTarget where
  | government
  | governmentMinister
  | personActingUnderGovernmentOrMinisterAuthorityOrInstructions
  | other
  deriving Repr, DecidableEq

inductive Article81CourtMeasure where
  | provisionalMeasure
  | sanction
  | judicialReview
  deriving Repr, DecidableEq

inductive Article81InitialBarEffect where
  | outsideStatutoryBar
  | courtBarred
  | courtMayMakeJurisdictionalException
  deriving Repr, DecidableEq

def article81InitialBarEffect (target : Article81ProtectedTarget) (_measure : Article81CourtMeasure)
    (matterRelatesToStatutoryFunctionOrAuthority lackOrExcessOfJurisdictionShown : Bool) :
    Article81InitialBarEffect :=
  if target == .other || !matterRelatesToStatutoryFunctionOrAuthority then .outsideStatutoryBar
  else if lackOrExcessOfJurisdictionShown then .courtMayMakeJurisdictionalException
  else .courtBarred

namespace CourtCalendar

def ordinarilyClosed (date : Std.Time.PlainDate) (interpretationActHoliday : Bool) : Bool :=
  interpretationActHoliday || date.weekday == .saturday ||
    (date.month == 12 && date.day == 26) || (date.month == 1 && date.day == 2)

/-- Whether the named endpoints are within the recess is a separate legal input. -/
def withinFirstInstanceRecess (date : Std.Time.PlainDate) (namedEndpointsIncluded : Bool) :
    Bool :=
  let month := date.month.toNat
  let day := date.day.toNat
  let inside := month == 7 || month == 8 ||
    (month == 12 && decide (20 < day)) || (month == 1 && decide (day < 7))
  let endpoint := (month == 6 && day == 30) || (month == 9 && day == 1) ||
    (month == 12 && day == 20) || (month == 1 && day == 7)
  inside || (namedEndpointsIncluded && endpoint)

end CourtCalendar

def article82UrgentApplicationMayBeHeardOnClosedDay
    (saturdayOrHoliday urgent heardByDesignatedOnCallJudge : Bool) : Bool :=
  saturdayOrHoliday && urgent && heardByDesignatedOnCallJudge

inductive Article82RecessCase where
  | integrityStatusOrCapacity
  | family
  | labourOrLease
  | expropriation
  | defaultOrIncidentalProceeding
  | provisionalOrControlMeasure
  | nonContentious
  | incidentalToExecution
  | other
  deriving Repr, DecidableEq

def article82FirstInstanceCourtMustHearDuringRecess (withinRecess : Bool)
    (caseKind : Article82RecessCase) : Bool :=
  withinRecess && caseKind != .other

/-- Assumes a recess merits trial to which advance confirmation applies. -/
def article82MaySetRecessMeritsTrialDate
    (availabilityOfPartiesLawyersAndAnyWitnessesWithoutMajorInconvenienceConfirmed : Bool) :
    Bool :=
  availabilityOfPartiesLawyersAndAnyWitnessesWithoutMajorInconvenienceConfirmed

inductive Article82PriorityApplication where
  | habeasCorpus
  | personalIntegrity
  | urgentUnderLawOrChiefJusticeOrJudge
  | other
  deriving Repr, DecidableEq

/-- Lower numerical rank is heard first. -/
def article82PriorityRank : Article82PriorityApplication → Nat
  | .habeasCorpus => 1
  | .personalIntegrity => 2
  | .urgentUnderLawOrChiefJusticeOrJudge => 3
  | .other => 4

inductive Article83TimeLimit where
  | wholeDays (days : Nat)
  | calendarMonths (months : Nat)
  deriving Repr, DecidableEq

/-- The day of the trigger is excluded in the day computation. Month
addition clips a missing calendar number to the last day of the month. -/
def article83NominalLastDay (triggerDate : Std.Time.PlainDate) :
    Article83TimeLimit → Std.Time.PlainDate
  | .wholeDays days => triggerDate.addDays (Std.Time.Day.Offset.ofNat days)
  | .calendarMonths months => triggerDate.addMonthsClip (Std.Time.Month.Offset.ofNat months)

private def firstWorkingDate (isWorking : Std.Time.PlainDate → Bool) :
    Std.Time.PlainDate → Nat → Option Std.Time.PlainDate
  | _, 0 => none
  | date, remaining + 1 =>
    if isWorking date then some date
    else firstWorkingDate isWorking (date.addDays 1) remaining

/-- The last day expires at midnight at the end of that date. If the nominal
date is Saturday or a holiday, the search starts the next day. A missing
result means the supplied search interval located no following working day. -/
def article83LastDay (triggerDate : Std.Time.PlainDate) (limit : Article83TimeLimit)
    (interpretationActHoliday additionalWorkingDayConditionsMet : Std.Time.PlainDate → Bool)
    (followingDaysToSearch : Nat) : Option Std.Time.PlainDate :=
  let nominal := article83NominalLastDay triggerDate limit
  let closed date := CourtCalendar.ordinarilyClosed date (interpretationActHoliday date)
  if closed nominal then
    firstWorkingDate (fun date => !closed date && additionalWorkingDayConditionsMet date)
      (nominal.addDays 1) followingDaysToSearch
  else some nominal

def article84CourtMayExtendTimeLimit (codeClassifiesTimeLimitStrict
    courtConvincedImpossibleInFactToActSooner courtConsidersExtensionNecessary : Bool) :
    Bool :=
  if codeClassifiesTimeLimitStrict then courtConvincedImpossibleInFactToActSooner
  else courtConsidersExtensionNecessary

def article84CourtMayShortenTimeLimit
    (codeClassifiesTimeLimitStrict urgent courtConsidersShorteningNecessary : Bool) : Bool :=
  !codeClassifiesTimeLimitStrict && urgent && courtConsidersShorteningNecessary

def article84CourtMayRelieveDefaultConsequences (courtExtendedTimeLimit : Bool) : Bool :=
  courtExtendedTimeLimit

def article85SufficientInterestRequired (personBringingJudicialApplication : Bool) : Bool :=
  personBringingJudicialApplication

def article85PublicInterestFactorsMet
    (genuineInterest seriousIssueCourtCanValidlyResolve noOtherEffectiveWayToBringIssue :
      Bool) : Bool :=
  genuineInterest && seriousIssueCourtCanValidlyResolve && noOtherEffectiveWayToBringIssue

inductive Article86Professional where
  | lawyer
  | notary
  | other
  deriving Repr, DecidableEq

def article86MayRepresentInCourt (applicationMayBeDealtWithByNonContentiousProcedure : Bool) :
    Article86Professional → Bool
  | .lawyer => true
  | .notary => applicationMayBeDealtWithByNonContentiousProcedure
  | .other => false

inductive Article87PartyCategory where
  | representativeOfPersonUnableToActForSeriousReasons
  | classRepresentativeOrApplicant
  | legalPerson
  | partnershipAssociationOrGroupWithoutPersonality (allActOrMandateOneOfThemselves : Bool)
  | publicCuratorGuardianOrSequestrator
  | collectiveInterestsRepresentativeActingInThatCapacity
  | onerousAcquirerOfAccountsOrCollectionAgent
  | other
  deriving Repr, DecidableEq

def article87ProfessionalRepresentationRequired : Article87PartyCategory → Bool
  | .partnershipAssociationOrGroupWithoutPersonality allActOrMandateOne => !allActOrMandateOne
  | .other => false
  | .representativeOfPersonUnableToActForSeriousReasons | .classRepresentativeOrApplicant |
    .legalPerson | .publicCuratorGuardianOrSequestrator |
    .collectiveInterestsRepresentativeActingInThatCapacity |
    .onerousAcquirerOfAccountsOrCollectionAgent => true

/-- For a party subject to article 87, a notary suffices in a non-contentious proceeding. -/
def article87ProfessionalRequirementMet (nonContentiousProceeding : Bool)
    (professional : Article86Professional) : Bool :=
  article86MayRepresentInCourt nonContentiousProceeding professional

inductive Article88NonLawyerMandataryRoute where
  | qualifyingSmallClaimsRecovery
  | distributionOfExecutionMoneyForLegalPersonOrGroup
  | other
  deriving Repr, DecidableEq

def article88NonLawyerMandataryPermitted (route : Article88NonLawyerMandataryRoute)
    (applicableCodeRequirementsMet : Bool) : Bool :=
  applicableCodeRequirementsMet && route != .other

inductive Article89OwnNameAndCapacityRole where
  | tutorOrOtherRepresentativeOfPersonWhoCannotFullyExerciseRights
  | administratorActingInPropertyAdministration
  | mandataryFulfillingProtectionMandate
  | other
  deriving Repr, DecidableEq

def article89ActsInOwnNameAndCapacity (role : Article89OwnNameAndCapacityRole) : Bool :=
  role != .other

end QuebecLaw.CivilProcedure

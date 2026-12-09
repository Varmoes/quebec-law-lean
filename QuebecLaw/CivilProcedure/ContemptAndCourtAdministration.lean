namespace QuebecLaw.CivilProcedure

inductive PersonalAbuseLiabilityBasis where
  | legalPersonDirectorOrOfficer (participatedInDecision : Bool)
  | administratorOfPropertyOfOthers (responsibleForAbuse : Bool)

def article56PersonalDamagesAvailable (abuseOfProcedureEstablished : Bool)
    (basis : PersonalAbuseLiabilityBasis) : Bool :=
  abuseOfProcedureEstablished &&
    match basis with
    | .legalPersonDirectorOrOfficer participated => participated
    | .administratorOfPropertyOfOthers responsible => responsible

def article57CourtMayPunish (contemptEstablished _committedInPresence : Bool) : Bool :=
  contemptEstablished

def article57SuperiorCourtRoute (againstCourtOfAppeal outsideCourtsPresence : Bool) : Bool :=
  againstCourtOfAppeal && outsideCourtsPresence

def article57SettlementCannotBarContempt (actEndedUnderlyingDispute : Bool) : Bool :=
  actEndedUnderlyingDispute

inductive ContemptGround where
  | disobedienceOfOrder
  | disobedienceOfInjunction (namedInInjunction disobeyedKnowingly : Bool)
  | interferenceWithAdministrationOfJustice
  | underminingAuthorityOrDignityOfCourt

def article58ContemptGroundAvailable : ContemptGround → Bool
  | .disobedienceOfInjunction named knowingly => named || knowingly
  | .disobedienceOfOrder | .interferenceWithAdministrationOfJustice
    | .underminingAuthorityOrDignityOfCourt => true

def article59SummonsRequirements
    (madeByCourtOrder specifiesAppearanceDayAndTime permitsHearingProofAndDefence : Bool) : Bool :=
  madeByCourtOrder && specifiesAppearanceDayAndTime && permitsHearingProofAndDefence

inductive ContemptAppearanceOrderOrigin where
  | courtInitiative
  | applicationPresentedToCourt

def article60ApplicationNoticeRequired (_origin : ContemptAppearanceOrderOrigin) : Bool :=
  false

def article60OrderNotificationValid
    (personallyServed circumstancesPreventPersonalService
      alternativeAuthorizedAndUsed : Bool) : Bool :=
  personallyServed || (circumstancesPreventPersonalService && alternativeAuthorizedAndUsed)

def article60ImmediateProcedureAvailable
    (contemptInCourtsPresence mustBeRuledOnWithoutDelay firstCalledUponToJustify : Bool) : Bool :=
  contemptInCourtsPresence && mustBeRuledOnWithoutDelay && firstCalledUponToJustify

def article61JudgeEligible (contemptAllegedlyBeforeSameJudge decisionRequiredWithoutDelay : Bool) :
    Bool :=
  !contemptAllegedlyBeforeSameJudge || decisionRequiredWithoutDelay

def article61AccusedMayBeCompelledToTestify : Bool := false

def article61FindingRequirements (provedBeyondReasonableDoubt findingsStateSupportingFacts : Bool) :
    Bool :=
  provedBeyondReasonableDoubt && findingsStateSupportingFacts

def article61SanctionMayBeInLaterJudgment : Bool := true

def article61AppealClockStart (sanctionJudgmentDay noticeOfSanctionJudgmentDay : Nat)
    (sanctionJudgmentRenderedAtHearing : Bool) : Nat :=
  if sanctionJudgmentRenderedAtHearing then sanctionJudgmentDay else noticeOfSanctionJudgmentDay

inductive ContemptRespondent where
  | naturalPerson
  | legalPerson
  | partnership
  | association
  | otherGroupWithoutJuridicalPersonality

def article62PunitiveCapDollars : ContemptRespondent → Nat
  | .naturalPerson => 10000
  | .legalPerson | .partnership | .association | .otherGroupWithoutJuridicalPersonality => 100000

def article62PunitiveAmountWithinCap (person : ContemptRespondent) (amountDollars : Nat) : Bool :=
  decide (amountDollars ≤ article62PunitiveCapDollars person)

def article62CommunityWorkRequirements
    (performedByPersonOrOfficers courtSetNatureTermsAndDuration : Bool) : Bool :=
  performedByPersonOrOfficers && courtSetNatureTermsAndDuration

/-- The one-year cap applies to the legally computed term, including ordered
renewals. The underlying punitive sanction is a separate prerequisite. -/
def article62AdditionalImprisonmentAvailable
    (refusesToComplyWithOrderOrInjunction underlyingSanctionImposed
      courtSpecifiedTerm termWithinOneYear : Bool) : Bool :=
  refusesToComplyWithOrderOrInjunction && underlyingSanctionImposed &&
    courtSpecifiedTerm && termWithinOneYear

def article62PeriodicReviewRequired (imprisonedForNoncompliance : Bool) : Bool :=
  imprisonedForNoncompliance

inductive CourtRegulationElectorate where
  | court
  | quebecDistrictForNeededSpecialRules
  | montrealDistrictForNeededSpecialRules

def article63RegulationAdoptable (_electorate : CourtRegulationElectorate)
    (regulatesPracticeOrProceduralCompliance consistentWithCode : Bool)
    (judgesInFavour totalEligibleJudges : Nat) : Bool :=
  regulatesPracticeOrProceduralCompliance && consistentWithCode &&
    decide (judgesInFavour ≤ totalEligibleJudges ∧ totalEligibleJudges < 2 * judgesInFavour)

def article63DirectiveAuthorized
    (byChiefJusticeOrJudge expedient consultedConcernedJudges purelyAdministrative : Bool) : Bool :=
  byChiefJusticeOrJudge && expedient && consultedConcernedJudges && purelyAdministrative

structure DraftCourtRegulationSteps where
  chiefEstablishedConsultationForConcernedJudges : Bool
  sentToMinisterForFinancialObservations : Bool
  ministerObservationsTakenIntoConsideration : Bool
  publishedInOfficialGazette : Bool
  noticeInvitesCommentsAndStatesDestination : Bool
  urgencyRequiresShorterPeriod : Bool
  reasonsGivenInPublicationNotice : Bool

def article64DraftProcessValid (steps : DraftCourtRegulationSteps) (publicationLeadDays : Nat) :
    Bool :=
  steps.chiefEstablishedConsultationForConcernedJudges &&
    steps.sentToMinisterForFinancialObservations &&
    steps.ministerObservationsTakenIntoConsideration && steps.publishedInOfficialGazette &&
    steps.noticeInvitesCommentsAndStatesDestination &&
    (decide (45 ≤ publicationLeadDays) ||
      (steps.urgencyRequiresShorterPeriod && steps.reasonsGivenInPublicationNotice))

def article65RegulationEffectiveDay (gazettePublicationDay : Nat)
    (specifiedEffectiveDay : Option Nat) : Nat :=
  let defaultDay := gazettePublicationDay + 15
  max defaultDay (specifiedEffectiveDay.getD defaultDay)

def article65PublicAccessibilityRequirements (easilyAccessible postedOnCourtWebsite : Bool) :
    Bool :=
  easilyAccessible && postedOnCourtWebsite

inductive CourtOfficeFunction where
  | clericalServices
  | manageCourtInformationAndDocuments
  | custodyOfRegistersRecordsOrdersAndJudgments
  | managePrescribedFeesAndCosts
  | preserveCourtRecords

def article66CourtOfficeFunctionRecognized (_function : CourtOfficeFunction) : Bool := true

def article66ConductRequirements
    (compliesWithCode courtRegulations chiefDirectives deputyMinisterDirectives
      applicableTechnologicalEnvironment : Bool) : Bool :=
  compliesWithCode && courtRegulations && chiefDirectives && deputyMinisterDirectives &&
    applicableTechnologicalEnvironment

def article67DeputyAppointmentAuthorized (selectedByClerk ministerOrDesigneeConsents : Bool) :
    Bool :=
  selectedByClerk && ministerOrDesigneeConsents

def article67StaffDelegationAuthorized
    (designatedFromCourtStaff jurisdictionalPowerRequired discretionaryPowerRequired : Bool) :
    Bool :=
  designatedFromCourtStaff && !jurisdictionalPowerRequired && !discretionaryPowerRequired

def article67SpecialClerkAppointmentAuthorized (ministerialOrder chiefConsents : Bool) : Bool :=
  ministerialOrder && chiefConsents

def article67SpecialClerkMayExerciseCourtClerkPower (isCourtClerkPower : Bool) : Bool :=
  isCourtClerkPower

inductive CourtOfAppealAuthorityActor where
  | court
  | judge
  | clerk

def article68AppealAuthority (_actor : CourtOfAppealAuthorityActor)
    (codeConfersPowerOnActor : Bool) : Bool :=
  codeConfersPowerOnActor

def article68FirstInstanceAuthority
    (appointedAsJudgeToCourt powerConferredOnCourt : Bool) : Bool :=
  appointedAsJudgeToCourt && powerConferredOnCourt

def article68CourtAtHearingMayExerciseJudgesPower
    (courtHoldingHearing powerConferredByLawOnJudge : Bool) : Bool :=
  courtHoldingHearing && powerConferredByLawOnJudge

def article68AlternateChiefMeasureAuthority
    (codeAuthorizesChiefMeasure circumstancesWarrant actorHasAssignedOrDesignatedAuthority : Bool) :
    Bool :=
  codeAuthorizesChiefMeasure && circumstancesWarrant && actorHasAssignedOrDesignatedAuthority

def article69ChambersDecisionAvailable (immediateInterventionRequired noEvidenceRequired : Bool) :
    Bool :=
  immediateInterventionRequired || noEvidenceRequired

def article69ChambersManagementAvailable (meetingPartiesForCaseManagement : Bool) : Bool :=
  meetingPartiesForCaseManagement

def article69MinutesRequired (chambersMeetingForStatutorilyAuthorizedExercise : Bool) : Bool :=
  chambersMeetingForStatutorilyAuthorizedExercise

def article69ReferralAvailable (matterSubmittedInChambers : Bool) : Bool :=
  matterSubmittedInChambers

def article70ClerkHasJudicialPower (jurisdictionExpresslyAssignedByLaw : Bool) : Bool :=
  jurisdictionExpresslyAssignedByLaw

def article70ClerkMayRefer (matterSubmitted interestsOfJusticeRequireReferral : Bool) : Bool :=
  matterSubmitted && interestsOfJusticeRequireReferral

end QuebecLaw.CivilProcedure

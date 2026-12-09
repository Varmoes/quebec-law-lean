namespace QuebecLaw.ProfessionalCode.HistoricalTechnologistRefresherTraining

/-- Both publisher editions mark the regulation implicitly replaced. Verify
the historical regulation's applicability independently of section metadata. -/
def HistoricalScope (archivedRuleApplies : Prop) : Prop := archivedRuleApplies

/-- Section 1. The competence finding is required alongside one statutory trigger. -/
def trainingMayBeImposed (historical competenceBelowPublicProtectionRequirements
    enrolledMoreThanFiveYearsAfterEligibility returnedAfterMoreThanFiveYearsAbsent
    returnedAfterMoreThanFiveYearsStruckOff qualifyingRecommendation priorTrainingNoncompliant :
    Prop) : Prop :=
  historical ∧ competenceBelowPublicProtectionRequirements ∧
    (enrolledMoreThanFiveYearsAfterEligibility ∨ returnedAfterMoreThanFiveYearsAbsent ∨
      returnedAfterMoreThanFiveYearsStruckOff ∨ qualifyingRecommendation ∨ priorTrainingNoncompliant)

/-- Section 2. The caller computes the calendar deadline six months from liability. -/
def impositionTimely (historical : Prop) (impositionDay sixMonthDeadline : Nat) : Prop :=
  historical ∧ impositionDay ≤ sixMonthDeadline

/-- Sections 3–4. Activity examples and independent duration caps. -/
inductive ListedTrainingActivity where
  | practicalTraining | studies | courses | research
  deriving DecidableEq

def durationWithinCaps (historical : Prop) (hours consecutiveMonths : Nat) : Prop :=
  historical ∧ hours ≤ 1000 ∧ consecutiveMonths ≤ 12

/-- Sections 5–6. Board determination and tutor appointments when necessary. -/
def trainingDecisionContentComplies (historical objectivesSpecified durationSpecified
    proceduresSpecified : Prop) : Prop :=
  historical ∧ objectivesSpecified ∧ durationSpecified ∧ proceduresSpecified

def trainingArrangementComplies (historical timeAndPlaceDetermined tutorNecessary
    oneOrMoreQualifiedTutorsDesignated : Prop) : Prop :=
  historical ∧ timeAndPlaceDetermined ∧ (tutorNecessary → oneOrMoreQualifiedTutorsDesignated)

/-- Sections 7–11. Ordinal dates are used for day-based requirements. -/
def withinFifteenDaysAfter (startDay eventDay : Nat) : Prop :=
  startDay ≤ eventDay ∧ eventDay ≤ startDay + 15

def tutorReportComplies (historical reasonsAndConformityIncluded sentToBoard : Prop)
    (taskEndDay reportDay : Nat) : Prop :=
  historical ∧ reasonsAndConformityIncluded ∧ sentToBoard ∧
    withinFifteenDaysAfter taskEndDay reportDay

def additionalReportMayBeRequired (historical requiredByBoard addressedToTutorOrTrainee datesSpecified :
    Prop) : Prop :=
  historical ∧ requiredByBoard ∧ addressedToTutorOrTrainee ∧ datesSpecified

def traineeReportCopyComplies (historical tutorSentBoardReport sentTraineeCopySimultaneously : Prop) :
    Prop :=
  historical ∧ (tutorSentBoardReport → sentTraineeCopySimultaneously)

def boardReviewComplies (historical everyRequiredReportStudied conformityDecided : Prop) : Prop :=
  historical ∧ everyRequiredReportStudied ∧ conformityDecided

def decisionNoticeComplies (historical secretaryInformedTrainee section15FormalitiesMet : Prop)
    (decisionDay noticeDay : Nat) : Prop :=
  historical ∧ secretaryInformedTrainee ∧ section15FormalitiesMet ∧
    withinFifteenDaysAfter decisionDay noticeDay

/-- Sections 12–16. Practice restrictions and procedural safeguards. -/
def practiceMayBeRestricted (historical boardDeterminesNecessaryForPublicProtection
    restrictionWithinTrainingPeriod : Prop) : Prop :=
  historical ∧ boardDeterminesNecessaryForPublicProtection ∧ restrictionWithinTrainingPeriod

def employerNoticeRequired (historical boardLimitedPractice employerExists : Prop) : Prop :=
  historical ∧ boardLimitedPractice ∧ employerExists

def priorHearingOpportunityComplies (historical opportunityGiven priorWrittenNotice : Prop)
    (noticeDay hearingDay : Nat) : Prop :=
  historical ∧ opportunityGiven ∧ priorWrittenNotice ∧ noticeDay + 15 ≤ hearingDay

def reasonedDecisionTransmissionComplies (historical writtenReasons serviceUnderCode registeredMail :
    Prop) : Prop :=
  historical ∧ writtenReasons ∧ (serviceUnderCode ∨ registeredMail)

def decisionEffectDateCorrect (historical : Prop) (dispatchOrServiceDay effectiveDay : Nat) : Prop :=
  historical ∧ effectiveDay = dispatchOrServiceDay + 30

/-- Sections 17–18. The reduction is discretionary. Compliant decisions bind. -/
def boardMayReduceRequirements (historical duringTraining traineeReasonedRequest sharedWithTutor :
    Prop) : Prop :=
  historical ∧ duringTraining ∧ traineeReasonedRequest ∧ sharedWithTutor

def decisionComplianceRequired (historical boardDecisionUnderRegulation : Prop) : Prop :=
  historical ∧ boardDecisionUnderRegulation

end QuebecLaw.ProfessionalCode.HistoricalTechnologistRefresherTraining

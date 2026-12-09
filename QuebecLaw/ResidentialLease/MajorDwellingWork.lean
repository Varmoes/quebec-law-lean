namespace QuebecLaw.ResidentialLease

/-- Preconditions for non-urgent major work under art. 1922. -/
def article1922MayStartNonUrgentMajorWork (priorNoticeGiven temporaryVacancyRequired
    offeredIndemnityForReasonableExpenses : Bool) : Bool :=
  priorNoticeGiven && (!temporaryVacancyRequired || offeredIndemnityForReasonableExpenses)

structure MajorWorkNoticeFacts where
  statesNatureStartAndEstimatedDuration : Bool
  statesApplicableVacancyPeriod : Bool
  statesApplicableIndemnityAmount : Bool
  statesConditionsSubstantiallyReducingEnjoyment : Bool
  deriving Repr

/-- A conditional disclosure is satisfied when it is inapplicable or properly stated. -/
def MajorWorkNoticeFacts.checkArticle1923Content (facts : MajorWorkNoticeFacts) : Bool :=
  facts.statesNatureStartAndEstimatedDuration && facts.statesApplicableVacancyPeriod &&
    facts.statesApplicableIndemnityAmount && facts.statesConditionsSubstantiallyReducingEnjoyment

inductive Article1923NoticePeriod where
  | tenDaysBeforeWorkStarts
  | threeMonthsForVacancyOverOneWeek
  deriving Repr, DecidableEq

/-- The exact reference date in the longer period is left for source interpretation. -/
def article1923NoticePeriod (vacancyDays : Nat) : Article1923NoticePeriod :=
  if vacancyDays > 7 then .threeMonthsForVacancyOverOneWeek else .tenDaysBeforeWorkStarts

theorem article1923_longNotice_iff (vacancyDays : Nat) :
    article1923NoticePeriod vacancyDays = .threeMonthsForVacancyOverOneWeek ↔
      7 < vacancyDays := by
  simp [article1923NoticePeriod]

/-- The reimbursable excess of reasonable expenses over the indemnity already offered or paid. -/
def article1924ExcessExpensesInCents (reasonableExpenses indemnityInCents : Nat) : Nat :=
  reasonableExpenses - indemnityInCents

inductive TemporaryVacancyResponse where
  | accepts
  | refuses
  | noTimelyResponse
  deriving Repr, DecidableEq

inductive Article1925VacancyEffect where
  | accepted
  | refused
  | awaitingResponse
  | deemedRefusal
  deriving Repr, DecidableEq

/-- The lessee's response period runs for ten days from receipt of the notice. -/
def article1925Effect (response : TemporaryVacancyResponse) (responsePeriodExpired : Bool) :
    Article1925VacancyEffect :=
  match response with
  | .accepts => .accepted
  | .refuses => .refused
  | .noTimelyResponse => if responsePeriodExpired then .deemedRefusal else .awaitingResponse

/-- The lessor may seek a ruling within ten days from an express or deemed refusal. -/
def Article1925VacancyEffect.lessorMayApply (effect : Article1925VacancyEffect)
    (withinTenDaysOfRefusal : Bool) : Bool :=
  match effect with
  | .refused | .deemedRefusal => withinTenDaysOfRefusal
  | .accepted | .awaitingResponse => false

end QuebecLaw.ResidentialLease

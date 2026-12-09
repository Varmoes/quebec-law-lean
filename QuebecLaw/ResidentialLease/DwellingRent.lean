namespace QuebecLaw.ResidentialLease

private def remainingInstalmentsComply (regularAmount : Nat) : List Nat → Bool
  | [] => true
  | [last] => decide (last ≤ regularAmount)
  | amount :: amounts =>
    decide (amount = regularAmount) && remainingInstalmentsComply regularAmount amounts

/-- The first instalment sets the regular amount when there are multiple instalments. -/
def article1903InstalmentsComply : List Nat → Bool
  | [] => false
  | first :: remaining => remainingInstalmentsComply first remaining

/-- Pay on the first day of the payment period unless the parties agreed otherwise. -/
def article1903DueDayComplies (firstDay agreedAlternativeApplies : Bool) : Bool :=
  firstDay || agreedAlternativeApplies

def article1903RentTermsComply (agreedRentStatedInLease firstDay agreedAlternativeApplies : Bool)
    (instalments : List Nat) : Bool :=
  agreedRentStatedInLease && article1903InstalmentsComply instalments &&
    article1903DueDayComplies firstDay agreedAlternativeApplies

structure RentDemands where
  monthlyRentInCents : Nat
  firstPeriodRentInCents : Nat
  requiredInstalmentInCents : Nat
  requiredAdvanceInCents : Nat
  requiresMoneyOtherThanRent : Bool
  requiresPostdatedInstrument : Bool
  requiresAdvanceForLaterPaymentPeriod : Bool
  deriving Repr

/-- Checks one required instalment together with the aggregate advance required. -/
def RentDemands.complyWithArticle1904 (facts : RentDemands) : Bool :=
  decide (facts.requiredInstalmentInCents ≤ facts.monthlyRentInCents) &&
    decide (facts.requiredAdvanceInCents ≤ min facts.firstPeriodRentInCents
      facts.monthlyRentInCents) &&
    !facts.requiresMoneyOtherThanRent && !facts.requiresPostdatedInstrument &&
    !facts.requiresAdvanceForLaterPaymentPeriod

theorem RentDemands.complyWithArticle1904_iff (facts : RentDemands) :
    facts.complyWithArticle1904 = true ↔
      facts.requiredInstalmentInCents ≤ facts.monthlyRentInCents ∧
      facts.requiredAdvanceInCents ≤ min facts.firstPeriodRentInCents facts.monthlyRentInCents ∧
      facts.requiresMoneyOtherThanRent = false ∧ facts.requiresPostdatedInstrument = false ∧
      facts.requiresAdvanceForLaterPaymentPeriod = false := by
  simp [complyWithArticle1904, and_assoc]

/-- The clause makes all rent due on failure to pay an instalment. -/
def article1905ClauseWithoutEffect (acceleratesAllRentOnMissedInstalment : Bool) : Bool :=
  acceleratesAllRentOnMissedInstalment

inductive RentAdjustmentLeaseTerm where
  | fixedAtMostTwelveMonths
  | overTwelveMonths
  | other
  deriving Repr, DecidableEq

/--
Whether art. 1906 makes the adjustment clause ineffective. Timing and frequency
within a twelve-month period are classified inputs.
-/
def article1906AdjustmentClauseWithoutEffect (term : RentAdjustmentLeaseTerm)
    (adjustsDuringTerm adjustsDuringFirstTwelveMonths adjustsMoreThanOnceInTwelveMonthPeriod :
      Bool) : Bool :=
  match term with
  | .fixedAtMostTwelveMonths => adjustsDuringTerm
  | .overTwelveMonths => adjustsDuringFirstTwelveMonths ||
    adjustsMoreThanOnceInTwelveMonthPeriod
  | .other => false

/-- Art. 1907 permits the lessee to seek authorization to perform the lessor's obligations. -/
def article1907MayApplyToPerform (lessorFailedToPerform : Bool) : Bool :=
  lessorFailedToPerform

structure RentDepositForNonperformance where
  lessorFailedToPerform : Bool
  noticeDaysInAdvance : Nat
  noticeStatesGrounds : Bool
  courtFoundGroundsSerious : Bool
  courtAuthorizedAndSetAmountAndConditions : Bool
  deriving Repr

def RentDepositForNonperformance.checkArticle1907 (facts : RentDepositForNonperformance) : Bool :=
  facts.lessorFailedToPerform && decide (10 ≤ facts.noticeDaysInAdvance) &&
    facts.noticeStatesGrounds && facts.courtFoundGroundsSerious &&
    facts.courtAuthorizedAndSetAmountAndConditions

inductive PayeeChangeEvent where
  | immovableAlienation
  | registrationOfHypothecAgainstRent
  | assignmentOfClaim
  deriving Repr, DecidableEq

inductive RentDepositGround where
  | missingPersonalNoticeAfterChange (event : PayeeChangeEvent)
  | seriousUncertaintyAboutPayeeIdentity
  | lessorCannotBeFound
  | lessorRefusesRent
  deriving Repr, DecidableEq

/-- A classified ground under article 1908 still requires court authorization. -/
def article1908MayDeposit (ground : Option RentDepositGround) (courtAuthorized : Bool) : Bool :=
  ground.isSome && courtAuthorized

inductive RentDepositIssue where
  | uncertainOrMissingPayee (payeeIdentifiedOrFound : Bool)
  | lessorNonperformance (lessorPerformed : Bool)
  deriving Repr, DecidableEq

def RentDepositIssue.article1909ReleaseRequired (issue : RentDepositIssue) : Bool :=
  match issue with
  | .uncertainOrMissingPayee resolved | .lessorNonperformance resolved => resolved

def RentDepositIssue.article1909CourtMayPermitContinuation (issue : RentDepositIssue) : Bool :=
  !issue.article1909ReleaseRequired

/-- A separate discretion to remit the deposit to a lessee to perform the lessor's duties. -/
def article1909MayAuthorizeRemittanceToLessee (enablesPerformanceOfLessorObligations : Bool) :
    Bool :=
  enablesPerformanceOfLessorObligations

end QuebecLaw.ResidentialLease

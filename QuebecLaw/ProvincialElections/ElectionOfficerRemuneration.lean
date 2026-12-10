namespace QuebecLaw.ProvincialElections.ElectionOfficerRemuneration

/-- Section 1. The tariff applies to a member of election staff in a listed function. -/
def tariffApplies (verifiedHistoricalVersion officerUnderSection136 listedFunction : Prop) :
    Prop :=
  verifiedHistoricalVersion ∧ officerUnderSection136 ∧ listedFunction

/-- Section 2(1). The returning officer rate uses the maximum public-service
    classification benchmark before applying the statutory augmentation. -/
def returningOfficerBaseRate (applies returningOfficerOrSubstitute : Prop)
    (benchmarkCents baseRateCents : Nat) : Prop :=
  applies ∧ returningOfficerOrSubstitute ∧ baseRateCents = benchmarkCents

/-- Section 3. An officer with several listed functions receives the highest listed amount. -/
def highestListedRemuneration (applies : Prop) (listedAmountsCents : List Nat)
    (paidCents : Nat) : Prop :=
  applies ∧ 2 ≤ listedAmountsCents.length ∧ paidCents ∈ listedAmountsCents ∧
    ∀ amount ∈ listedAmountsCents, amount ≤ paidCents

/-- Section 4. Attendance at authorized training qualifies only if the officer
    appears on the required duty days. -/
def trainingRemuneration (applies authorizedTraining attendedTraining attendedRequiredDutyDays :
    Prop) : Prop :=
  applies ∧ authorizedTraining ∧ attendedTraining ∧ attendedRequiredDutyDays

/-- Section 5. Authorized advance or polling-day ballot-box return. -/
def boxReturnRemuneration (applies authorizedReturn advanceOrPollingDayBox : Prop) : Prop :=
  applies ∧ authorizedReturn ∧ advanceOrPollingDayBox

/-- Section 6. Authorized counting of advance ballots or mail ballots of the listed electors. -/
def countRemuneration (applies authorizedCount advancePolling
    mailBallotsFromOutsideQuebecOrInmates : Prop) : Prop :=
  applies ∧ authorizedCount ∧ (advancePolling ∨ mailBallotsFromOutsideQuebecOrInmates)

inductive TravelExpense where
  | directedTravel
  | mileage
  | commute
  | meal

/-- Section 7. Required duty travel and prescribed vouchers are inputs.
    The directive supplies eligible expenses and rates. -/
def reimbursableTravel (applies requiredDutyTravel vouchersVerified
    returningOrAssistantReturningOfficer expenseEligibleUnderDirective : Prop)
    (expense : TravelExpense) : Prop :=
  applies ∧ requiredDutyTravel ∧ vouchersVerified ∧ expenseEligibleUnderDirective ∧
    match expense with
    | .directedTravel => returningOrAssistantReturningOfficer
    | .mileage => True
    | .commute | .meal => False

/-- Section 8. Additional expenses may reach $2 million during the election period. -/
def permittedTariffIncrease (applies electionPeriod chiefElectoralOfficerIncrease : Prop)
    (additionalExpenseDollars : Nat) : Prop :=
  applies ∧ electionPeriod ∧ chiefElectoralOfficerIncrease ∧ additionalExpenseDollars ≤ 2000000

end QuebecLaw.ProvincialElections.ElectionOfficerRemuneration

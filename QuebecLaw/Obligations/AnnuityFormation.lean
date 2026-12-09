import QuebecLaw.Obligations.SpecialSalesExchangeAndDation

namespace QuebecLaw.Obligations

inductive AnnuityCapitalPayment where
  | allAtOnce
  | instalments
  deriving Repr, DecidableEq

inductive AnnuityCapital where
  | immovableProperty
  | movableProperty
  | money (payment : AnnuityCapitalPayment)
  deriving Repr, DecidableEq

inductive AnnuityContractBasis where
  | gratuitous
  | capitalAlienatedForDebtorsBenefit (capital : AnnuityCapital)
  deriving Repr, DecidableEq

/-- The periodic undertaking is to the annuitant for a classified duration. -/
def article2367IsAnnuityContract (debtorUndertakesPeriodicPaymentsForCertainTime : Bool)
    (basis : Option AnnuityContractBasis) : Bool :=
  debtorUndertakesPeriodicPaymentsForCertainTime && basis.isSome

/-- Alienation for rent under art. 2368 is principally governed by sale rules. -/
def article2368SaleRulesPrincipallyApply (transfersImmovableOwnershipToDebtor
    annuityUndertakenInReturn : Bool) : Bool :=
  article1802IsAlienationForRent transfersImmovableOwnershipToDebtor annuityUndertakenInReturn

def article2369AnnuitantMayDifferFromCapitalSupplier : Bool := true

/-- The gift-form exemption is specific to an annuity for someone other than the capital supplier. -/
def article2369ExemptFromGiftForms (annuitantOtherThanCapitalSupplier : Bool) : Bool :=
  annuitantOtherThanCapitalSupplier

inductive AnnuityConstitutionSource where
  | contract
  | will
  | judgment
  | law
  deriving Repr, DecidableEq

/-- Each recognized source is governed by the chapter with the adaptations required. -/
def article2370ChapterRulesApply (_source : AnnuityConstitutionSource) : Bool := true

inductive AnnuityDurationBasis where
  | oneOrMoreLifetimes
  | otherwiseDetermined
  deriving Repr, DecidableEq

inductive AnnuityKind where
  | life
  | fixedTerm
  deriving Repr, DecidableEq

def article2371AnnuityKind (durationBasis : AnnuityDurationBasis) : AnnuityKind :=
  match durationBasis with
  | .oneOrMoreLifetimes => .life
  | .otherwiseDetermined => .fixedTerm

inductive Article2372MeasuringLife where
  | constitutor
  | annuitant
  | thirdPerson (hasRightToEnjoyment : Bool)
  deriving Repr, DecidableEq

def Article2372MeasuringLife.permitted (life : Article2372MeasuringLife) : Bool :=
  match life with
  | .constitutor | .annuitant => true
  | .thirdPerson hasRightToEnjoyment => !hasRightToEnjoyment

inductive Article2372ContinuationBeneficiary where
  | determinatePerson
  | annuitantsHeirs
  deriving Repr, DecidableEq

def article2372MayContinueBeyondMeasuringLife (continuationStipulated : Bool)
    (beneficiary : Option Article2372ContinuationBeneficiary) : Bool :=
  continuationStipulated && beneficiary.isSome

inductive Article2373MeasuringLifeAtPaymentStart where
  | alreadyDead
  | alive (ascertainedDaysFromPaymentStartToDeath : Option Nat)
  | notYetExisting (conceivedAtStart bornAliveAndViable : Bool)
  deriving Repr, DecidableEq

/-- Tests the grounds for ineffectiveness under art. 2373 given established timing and birth facts. -/
def Article2373MeasuringLifeAtPaymentStart.rendersAnnuityWithoutEffect
    (life : Article2373MeasuringLifeAtPaymentStart) : Bool :=
  match life with
  | .alreadyDead => true
  | .alive (some days) => decide (days ≤ 30)
  | .alive none => false
  | .notYetExisting conceived viable => !(conceived && viable)

def article2374SuccessiveFirstLifeRequirementMet (firstExistsAtPaymentStart
    firstConceivedAtPaymentStart firstBornAliveAndViable : Bool) : Bool :=
  firstExistsAtPaymentStart || (firstConceivedAtPaymentStart && firstBornAliveAndViable)

def article2374SuccessiveAnnuityTerminates (allMeasuringLivesDeadOrNotBornAliveAndViable
    hundredYearsSinceConstitutionElapsed : Bool) : Bool :=
  allMeasuringLivesDeadOrNotBornAliveAndViable || hundredYearsSinceConstitutionElapsed

inductive Article2375LoanPresumption where
  | lenderBenefitsForLendersLifetime
  deriving Repr, DecidableEq

def article2375PresumedLifeAnnuity (nonReturnableLoan : Bool) :
    Option Article2375LoanPresumption :=
  if nonReturnableLoan then some .lenderBenefitsForLendersLifetime else none

/-- The mandatory cap runs from constitution even for a life or successive annuity. -/
def article2376HundredYearCapBarsContinuedPayment (hundredYearsSinceConstitutionElapsed : Bool) :
    Bool :=
  hundredYearsSinceConstitutionElapsed

/-- Applies the same universal cap to durations assessed in whole years from constitution. -/
def article2376DurationInWholeYears (otherwiseApplicableYearsFromConstitution : Nat) : Nat :=
  min otherwiseApplicableYearsFromConstitution 100

theorem article2376_duration_le_hundred_years (years : Nat) :
    article2376DurationInWholeYears years ≤ 100 :=
  Nat.min_le_right _ _

/-- The effective amount protected by the unseizability and inalienability stipulation. -/
def article2377ProtectedAmount (stipulationExists receivedGratuitouslyByAnnuitant : Bool)
    (annuityAmount amountNecessaryForSupport : Nat) : Nat :=
  if stipulationExists && receivedGratuitouslyByAnnuitant then
    min annuityAmount amountNecessaryForSupport
  else 0

theorem article2377_protection_le_support (stipulated gratuitous : Bool) (amount support : Nat) :
    article2377ProtectedAmount stipulated gratuitous amount support ≤ support := by
  unfold article2377ProtectedAmount
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

end QuebecLaw.Obligations

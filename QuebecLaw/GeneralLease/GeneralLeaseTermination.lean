import QuebecLaw.GeneralLease.GeneralLeaseFormation

namespace QuebecLaw.GeneralLease

inductive LeaseEndingFacts where
  | fixedTerm (termExpired : Bool)
  | indeterminateTerm (resiliatedByParty : Bool)
  deriving Repr, DecidableEq

/-- The ordinary rules in art. 1877, subject to any applicable renewal or special rule. -/
def LeaseEndingFacts.endsUnderArticle1877 (facts : LeaseEndingFacts) : Bool :=
  match facts with
  | .fixedTerm expired => expired
  | .indeterminateTerm resiliated => resiliated

inductive FixedLeaseRenewalMethod where
  | express
  | tacit
  deriving Repr, DecidableEq

/-- Article 1878 permits tacit renewal only for an immovable. -/
def article1878PermitsRenewalMethod (property : LeasedPropertyKind)
    (method : FixedLeaseRenewalMethod) : Bool :=
  match method, property with
  | .express, _ | .tacit, .immovable => true
  | .tacit, .movable => false

inductive TacitRenewalDuration where
  | initialTerm
  | oneYear
  deriving Repr, DecidableEq

structure Article1879Renewal where
  duration : TacitRenewalDuration
  sameConditions : Bool
  eligibleForFurtherRenewal : Bool
  deriving Repr, DecidableEq

/-- Assumes that the original lease has expired and the continued occupancy is uninterrupted. -/
def article1879TacitRenewal (property : LeasedPropertyKind) (continuedOccupancyDays : Nat)
    (lessorOpposed initialTermShorterThanOneYear : Bool) : Option Article1879Renewal :=
  if article1878PermitsRenewalMethod property .tacit &&
      decide (10 < continuedOccupancyDays) && !lessorOpposed then
    some {
      duration := if initialTermShorterThanOneYear then .initialTerm else .oneYear
      sameConditions := true
      eligibleForFurtherRenewal := true }
  else
    none

theorem article1879_tacitRenewal_exists_iff (property : LeasedPropertyKind) (days : Nat)
    (opposed shorter : Bool) :
    (article1879TacitRenewal property days opposed shorter).isSome = true ↔
      property = .immovable ∧ 10 < days ∧ opposed = false := by
  cases property <;> cases opposed <;> simp [article1879TacitRenewal, article1878PermitsRenewalMethod]

/-- The art. 1880 cap for a term expressed in whole years. -/
def article1880CapTermInYears (requestedTerm : Nat) : Nat :=
  min requestedTerm 100

theorem article1880_cappedTerm_le (term : Nat) : article1880CapTermInYears term ≤ 100 := by
  exact Nat.min_le_right _ _

/-- Third-party security for performance of the initial lease does not carry over under art. 1881. -/
def article1881OriginalThirdPartySecurityExtendsToRenewal : Bool := false

inductive IndeterminateLeaseNoticePeriod where
  | rentPaymentPeriod
  | threeMonths
  | tenDays
  deriving Repr, DecidableEq

/-- The period for notice to the other party when resiliating an indeterminate lease. -/
def article1882NoticePeriod (property : LeasedPropertyKind)
    (rentPaymentPeriodExceedsThreeMonths : Bool) : IndeterminateLeaseNoticePeriod :=
  match property with
  | .movable => .tenDays
  | .immovable => if rentPaymentPeriodExceedsThreeMonths then .threeMonths else .rentPaymentPeriod

structure Article1883CureFacts where
  proceedingForNonpaymentOfRent : Bool
  paymentCompletedBeforeJudgment : Bool
  allRentDuePaid : Bool
  costsPaid : Bool
  interestAtStatutoryOrLowerAgreedRatePaid : Bool
  deriving Repr

/--
Whether art. 1883 supplies the payment cure for a nonpayment resiliation
proceeding. The applicable interest under the Tax Administration Act or a
lower rate agreed with the lessor is supplied as a classified fact.
-/
def Article1883CureFacts.avoidsResiliationForNonpayment (facts : Article1883CureFacts) : Bool :=
  facts.proceedingForNonpaymentOfRent && facts.paymentCompletedBeforeJudgment &&
    facts.allRentDuePaid && facts.costsPaid && facts.interestAtStatutoryOrLowerAgreedRatePaid

theorem Article1883CureFacts.avoidsResiliationForNonpayment_iff
    (facts : Article1883CureFacts) :
    facts.avoidsResiliationForNonpayment = true ↔
      facts.proceedingForNonpaymentOfRent = true ∧ facts.paymentCompletedBeforeJudgment = true ∧
      facts.allRentDuePaid = true ∧ facts.costsPaid = true ∧
      facts.interestAtStatutoryOrLowerAgreedRatePaid = true := by
  simp [avoidsResiliationForNonpayment, and_assoc]

inductive PartyToLease where
  | lessor
  | lessee
  deriving Repr, DecidableEq

/-- The death of either party alone does not resiliate the lease under art. 1884. -/
def article1884DeathAloneResiliatesLease (_deceased : PartyToLease) : Bool := false

end QuebecLaw.GeneralLease

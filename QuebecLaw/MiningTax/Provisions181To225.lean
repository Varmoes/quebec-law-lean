import Std.Internal.Rat

namespace QuebecLaw.MiningTax.Provisions181To225
open Std.Internal (Rat mkRat)

/-- Confirm the provision version and its application to the fiscal period. -/
structure Context where
  sectionApplies : String → Prop

private def maxAmount (first second : Rat) : Rat :=
  if first ≤ second then second else first

private def minAmount (first second : Rat) : Rat :=
  if first ≤ second then first else second

/-- Section 46.0.1. Use preceding fiscal-year duties and the day count from that same year.
    Prior duties are already adjusted for the transitional rate if required. -/
def firstProvisionalAccount (c : Context) (priorDuties : Rat) (priorFiscalDays : Nat)
    (result : Rat) : Prop :=
  c.sectionApplies "46.0.1" ∧ 0 < priorFiscalDays ∧ result * mkRat priorFiscalDays 1 = priorDuties * 365

/-- Section 46.0.2. The previous first account may need transitional rate recomputation. -/
def secondProvisionalAccount (c : Context) (adjustedPriorFirst result : Rat) : Prop :=
  c.sectionApplies "46.0.2" ∧ result = adjustedPriorFirst

def transitionalRateRecalculationNeeded (c : Context) (startDate endDate : Nat)
    (applicableRatesDiffer : Prop) : Prop :=
  (c.sectionApplies "46.0.1" ∨ c.sectionApplies "46.0.2") ∧
    startDate < 20140101 ∧ 20100330 < endDate ∧ applicableRatesDiffer

def shortPriorYearFirstAccount (c : Context) (priorDays : Nat)
    (ordinary lastQualifyingYear result : Rat) : Prop :=
  c.sectionApplies "46.0.3" ∧ priorDays < 183 ∧ result = maxAmount ordinary lastQualifyingYear

def amalgamationFirstYearAccounts (c : Context) (firstFiscalYearAfterAmalgamation : Prop)
    (predecessorsCurrentFirst predecessorsPriorFirst : List Rat) (first second : Rat) : Prop :=
  c.sectionApplies "46.0.4" ∧ firstFiscalYearAfterAmalgamation ∧
    first = predecessorsCurrentFirst.foldl (· + ·) 0 ∧
    second = predecessorsPriorFirst.foldl (· + ·) 0

def amalgamationSecondYearShortPriorYear (c : Context) (secondYearAfterAmalgamation : Prop)
    (priorDays : Nat) (ordinary priorFirst result : Rat) : Prop :=
  c.sectionApplies "46.0.5" ∧ secondYearAfterAmalgamation ∧ priorDays < 183 ∧
    result = maxAmount ordinary priorFirst

def shortPredecessorYearRule (c : Context) (coveredAmalgamation : Prop)
    (predecessorLastYearDays : Nat) (ordinary predecessorPriorFirst result : Rat) : Prop :=
  c.sectionApplies "46.0.6" ∧ coveredAmalgamation ∧ predecessorLastYearDays < 183 ∧
    result = maxAmount ordinary predecessorPriorFirst

def windingUpDistributionYearAccounts (c : Context) (qualifyingDistribution : Prop)
    (parentFirst parentSecond subsidiaryFirst subsidiarySecond first second : Rat) : Prop :=
  c.sectionApplies "46.0.7" ∧ qualifyingDistribution ∧
    first = parentFirst + subsidiaryFirst ∧ second = parentSecond + subsidiarySecond

def windingUpNextYearAccounts (c : Context) (qualifyingDistribution : Prop) (fullMonths : Nat)
    (parentFirst parentSecond subsidiaryDistributionYearFirst first second : Rat) : Prop :=
  c.sectionApplies "46.0.7" ∧ qualifyingDistribution ∧ fullMonths ≤ 12 ∧
    first = parentFirst + subsidiaryDistributionYearFirst * mkRat fullMonths 1 / 12 ∧
    second = parentSecond + subsidiaryDistributionYearFirst

def laterDistributionExcludedFromDeemedPayment (c : Context)
    (qualifyingParentAndDeemedPayment : Prop) (paymentDue distribution : Nat) : Prop :=
  c.sectionApplies "46.0.8" ∧ qualifyingParentAndDeemedPayment ∧ paymentDue < distribution

def alienationInvokesAdjustedDistributionRules (c : Context)
    (allOrSubstantiallyAllProperty nonArmLengthOperators section518Or529Applies : Prop) : Prop :=
  c.sectionApplies "46.0.9" ∧ allOrSubstantiallyAllProperty ∧ nonArmLengthOperators ∧
    section518Or529Applies

def lossCreditDeemedPaid (c : Context)
    (section32Entitlement lastDayOfTwoMonthPostYearPeriod : Prop)
    (ministerDeterminedCredit deemedPayment : Rat) : Prop :=
  c.sectionApplies "46.1" ∧ section32Entitlement ∧ lastDayOfTwoMonthPostYearPeriod ∧
    deemedPayment = ministerDeterminedCredit

def associatedEntitySolidarilyLiable (c : Context)
    (section356Applies dutiesReasonablyAttributable : Prop) : Prop :=
  c.sectionApplies "48.1" ∧ section356Applies ∧ dutiesReasonablyAttributable

def balanceInterestBase (c : Context) (duties paid base : Rat) : Prop :=
  c.sectionApplies "50" ∧ paid < duties ∧ base = duties - paid

def instalmentInterestEnd (c : Context) (paymentDay section50InterestStarts endDay : Nat) :
    Prop :=
  c.sectionApplies "51" ∧ endDay = min paymentDay section50InterestStarts

def lowestSection46Method (c : Context)
    (actualDutiesMethod firstAccountMethod mixedAccountsMethod selected : Rat) : Prop :=
  c.sectionApplies "52" ∧ selected =
    minAmount actualDutiesMethod (minAmount firstAccountMethod mixedAccountsMethod)

/-- Interest amounts are calculated separately from the applicable rate and daily balances. -/
def ordinaryInstalmentInterestCap (c : Context)
    (interestIfNoPayments dailyCapitalizedInterestOnPayments charged : Rat) : Prop :=
  c.sectionApplies "52.0.1" ∧ charged ≤ interestIfNoPayments - dailyCapitalizedInterestOnPayments

def additionalInstalmentInterestRate (c : Context)
    (section46PaymentRequired statutoryNinetyPercentConditionMet : Prop) (annualRate : Rat) :
    Prop :=
  c.sectionApplies "52.0.2" ∧ section46PaymentRequired ∧ statutoryNinetyPercentConditionMet ∧
    annualRate = 1 / 10

def additionalInstalmentInterestCap (c : Context)
    (interestIfNoPayments dailyCapitalizedInterestOnPayments charged : Rat) : Prop :=
  c.sectionApplies "52.0.3" ∧ charged ≤ interestIfNoPayments - dailyCapitalizedInterestOnPayments

def refundPermittedAtAssessment (c : Context) (returnFiled assessmentSent : Prop)
    (paid exigible : Rat) : Prop :=
  c.sectionApplies "58" ∧ returnFiled ∧ assessmentSent ∧ exigible < paid

def refundRequiredOnApplication (c : Context) (returnFiled appliedWithinFourYearsOfYearEnd : Prop)
    (paid exigible : Rat) : Prop :=
  c.sectionApplies "58" ∧ returnFiled ∧ appliedWithinFourYearsOfYearEnd ∧ exigible < paid

/-- Section 60. Dates use consecutive day indices. Only applicable candidate dates are supplied. -/
structure OverpaymentInterestDates where
  paidAfterAssessment : Option Nat
  paidOtherwise : Option Nat
  filingDeadline : Nat
  actualLateFiling : Option Nat
  writtenAmendmentApplicationReceived : Option Nat

def overpaymentInterestStart (c : Context) (dates : OverpaymentInterestDates) (start : Nat) :
    Prop :=
  let shifted := fun date => date.map (· + 46)
  let optionalDates :=
    [dates.paidAfterAssessment, shifted dates.paidOtherwise, shifted dates.actualLateFiling,
      shifted dates.writtenAmendmentApplicationReceived]
  c.sectionApplies "60" ∧
    start = (optionalDates.filterMap id).foldl max (dates.filingDeadline + 46)

def overpaymentInterestBase (c : Context) (refundedOrAllocated : Prop)
    (overpayment ministerDeterminedLossCredit base : Rat) : Prop :=
  c.sectionApplies "60" ∧ refundedOrAllocated ∧ base = overpayment - ministerDeterminedLossCredit

end QuebecLaw.MiningTax.Provisions181To225

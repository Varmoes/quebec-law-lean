import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions8706To8778

open Std.Internal (Rat)

structure Context where
  sectionApplies : String → Prop

inductive ForestProduct where
  | logs | railwayTies | spoolwood | other
  deriving DecidableEq

/-- Section 1176(e). Logs include flatted logs. -/
def forestProduct (c : Context) (product : ForestProduct) : Prop :=
  c.sectionApplies "1176" ∧ product ≠ .other

/-- Section 1177, with verified facts for the different sources of logging income. -/
def loggingOperation (c : Context)
    (cutQuebecTimberOrAcquiredDerivedProducts soldProductsInQuebec soldProductsOutsideQuebec
      soldQuebecForestLandOrLimitsOrCuttingRights processedProductsInCanadaByOrForTaxpayer : Prop) : Prop :=
  c.sectionApplies "1177" ∧
    ((cutQuebecTimberOrAcquiredDerivedProducts ∧
      (soldProductsInQuebec ∨ soldProductsOutsideQuebec ∨ processedProductsInCanadaByOrForTaxpayer)) ∨
      soldQuebecForestLandOrLimitsOrCuttingRights)

/-- Section 1178(a)(v). The three monetary inputs use a common unit. -/
def processingPropertyDeduction (c : Context) (qualifyingProcessingIncome : Prop)
    (originalCost processingIncome deduction : Rat) : Prop :=
  c.sectionApplies "1178" ∧ qualifyingProcessingIncome ∧ 0 ≤ processingIncome ∧
    let raw := originalCost * 8 / 100
    let lower := processingIncome * 35 / 100
    let upper := processingIncome * 65 / 100
    deduction = (if raw < lower then lower else if upper < raw then upper else raw)

/-- Section 1179, after excluding income and shares exempt under section 1180. -/
def loggingTax (c : Context) (qualifyingLoggingTaxpayer : Prop)
    (subjectLoggingIncome subjectPartnershipShare tax : Rat) : Prop :=
  c.sectionApplies "1179" ∧ qualifyingLoggingTaxpayer ∧
    tax = (subjectLoggingIncome + subjectPartnershipShare) / 10

/-- Section 1180. Use the length of the relevant statutory year or period. -/
def loggingExemptionThreshold (shorterThanTwelveMonths : Bool) (periodDays : Nat) : Rat :=
  if shorterThanTwelveMonths then 65000 * Std.Internal.mkRat (Int.ofNat periodDays) 365 else 65000

def loggingIncomeExempt (c : Context) (incomeComputedForApplicableBranch : Prop)
    (shorterThanTwelveMonths : Bool) (periodDays : Nat) (income : Rat) : Prop :=
  c.sectionApplies "1180" ∧ incomeComputedForApplicableBranch ∧
    income ≤ loggingExemptionThreshold shorterThanTwelveMonths periodDays

def sameTaxpayerLoggingOperationsCombined (c : Context)
    (sameTaxpayerCarriesOnOperationsOrReceivesTheirIncome : Prop) : Prop :=
  c.sectionApplies "1181" ∧ sameTaxpayerCarriesOnOperationsOrReceivesTheirIncome

def corporateLoggingOperationsCombined (c : Context) (multipleCorporationsCarryOnLogging : Prop)
    (affiliated associated commonGeneralManagement bulkOfProfitToSameShareholders : Prop) : Prop :=
  c.sectionApplies "1182" ∧ multipleCorporationsCarryOnLogging ∧
    (affiliated ∨ associated ∨ commonGeneralManagement ∨ bulkOfProfitToSameShareholders)

def loggingTaxDeductionFromPartOne (c : Context) (qualifyingTaxPaidOrOtherwisePayable : Prop)
    (loggingTaxAmount deduction : Rat) : Prop :=
  c.sectionApplies "1183" ∧ qualifyingTaxPaidOrOtherwisePayable ∧ deduction = loggingTaxAmount / 3

inductive ExcessDestination where
  | loggingTax | partOneTax
  deriving DecidableEq

def excessLoggingTaxReduction (c : Context)
    (taxOtherwisePayable effectiveQuebecAndFederalDeductions excess : Rat)
    (federalCreditWouldDecrease : Bool) (destination : ExcessDestination) : Prop :=
  c.sectionApplies "1184" ∧ effectiveQuebecAndFederalDeductions < taxOtherwisePayable ∧
    excess = taxOtherwisePayable - effectiveQuebecAndFederalDeductions ∧
    destination = if federalCreditWouldDecrease then .partOneTax else .loggingTax

/-- Section 1185. The included labels represent the prescribed statutory ranges. -/
inductive IncorporatedRule where
  | section1000To1024 | section1037To1079Point16 | paragraph1144a

def loggingIncorporatedRuleApplies (c : Context) (rule : IncorporatedRule)
    (inconsistentWithLoggingPart : Prop) : Prop :=
  c.sectionApplies "1185" ∧ ¬ inconsistentWithLoggingPart ∧
    (rule = .section1000To1024 ∨ rule = .section1037To1079Point16 ∨ rule = .paragraph1144a)

def loggingInstalmentDue (c : Context)
    (estimatedTaxVerified deathExceptionApplies : Prop) (estimatedTax firstPayment secondPayment : Rat)
    (firstPaidOn yearEnd secondPaidOn balanceDueDay : Nat) : Prop :=
  c.sectionApplies "1185.1" ∧ estimatedTaxVerified ∧ ¬ deathExceptionApplies ∧
    firstPayment = estimatedTax / 2 ∧ secondPayment = estimatedTax - firstPayment ∧
    firstPaidOn ≤ yearEnd ∧ secondPaidOn ≤ balanceDueDay

def loggingDeemedPaymentBase (c : Context) (requiredToMakePaymentUnder1185Point1 : Prop)
    (currentTax priorTax base : Rat) : Prop :=
  c.sectionApplies "1185.2" ∧ requiredToMakePaymentUnder1185Point1 ∧
    base = if currentTax ≤ priorTax then currentTax else priorTax

inductive Minister where
  | revenue | finance | other
  deriving DecidableEq

/-- Section 1226 names the Minister of Revenue. The separate delegation note requires verification. -/
def ministerNamedForAdministration (c : Context) (minister : Minister) : Prop :=
  c.sectionApplies "1226" ∧ minister = .revenue

end QuebecLaw.TaxationAct.Provisions8706To8778

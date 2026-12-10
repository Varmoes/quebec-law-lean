import Std.Internal.Rat

namespace QuebecLaw.MiningTax.Provisions001To045

open Std.Internal (Rat)

private def lowerAmount (a b : Rat) : Rat := if a ≤ b then a else b

private def higherAmount (a b : Rat) : Rat := if a ≤ b then b else a

/-- Applicability of the individual archived provision and fiscal period is a verified input. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Section 1. Legal merger and replacement limb of the amalgamation definition. -/
def mergerLimbSatisfied (applicableEdition predecessorsReplacedByOneLegalPerson : Prop)
    (predecessorCount : Nat) : Prop :=
  applicableEdition ∧ predecessorsReplacedByOneLegalPerson ∧ 2 ≤ predecessorCount

/-- Section 2. Ordinary fiscal year length and written approval for changes. -/
def fiscalYearComplies (applicableEdition yearChanged writtenMinisterialAuthorization : Prop)
    (weeks : Nat) : Prop :=
  applicableEdition ∧ weeks ≤ 53 ∧ (yearChanged → writtenMinisterialAuthorization)

/-- Section 2.1. Indeterminate cessation closes the fiscal year immediately before cessation. -/
def fiscalYearDeemedEndedBeforeCessation (applicableEdition
    allMiningActivitiesCeasedIndeterminately : Prop) : Prop :=
  applicableEdition ∧ allMiningActivitiesCeasedIndeterminately

/-- Sections 4.1–4.2. Imported association test and anti-fragmentation deeming rule. -/
def legalPersonOperatorAssociated (applicableEdition legalPersonOperator
    associatedUnderTaxationActAtSomeTimeInFiscalYear : Prop) : Prop :=
  applicableEdition ∧ legalPersonOperator ∧ associatedUnderTaxationActAtSomeTimeInFiscalYear

def separatelyExistingEntitiesDeemedAssociated (applicableEdition qualificationAsEligibleOperator
    reasonablyOneOfMainReasonsForSeparation : Prop) (entities : Nat) : Prop :=
  applicableEdition ∧ qualificationAsEligibleOperator ∧
    reasonablyOneOfMainReasonsForSeparation ∧ 2 ≤ entities

/-- Section 4.2.1. Apply only to the related-party transaction route outside sections 35.3–35.5. -/
def deemedRelatedExpense (expense fairMarketValue : Rat) : Rat := lowerAmount expense fairMarketValue

def deemedRelatedProceeds (consideration fairMarketValue : Rat) : Rat :=
  higherAmount consideration fairMarketValue

/-- Section 4.2.2. Cap an otherwise deductible expense at the verified reasonable portion. -/
def reasonableExpenseDeduction (otherwiseDeductible reasonablePortion : Rat) : Rat :=
  lowerAmount otherwiseDeductible reasonablePortion

/-- Section 4.2.3. An express or necessarily implied exception is needed to repeat a deduction. -/
def repeatedDeductionProhibited (applicableEdition sameAmountAlreadyDeducted
    expresslyOrNecessarilyAuthorized : Prop) : Prop :=
  applicableEdition ∧ sameAmountAlreadyDeducted ∧ ¬ expresslyOrNecessarilyAuthorized

/-- Section 4.3. Default nonnegative floor for formula results. -/
def defaultFormulaAmount (amount : Rat) : Rat := higherAmount 0 amount

/-- Sections 4.4–4.13. Currency selection and conversion timing. -/
inductive CurrencyYear where
  | canadianBeforeFirstFunctional | electedFunctional | canadianAfterLastFunctional
  deriving DecidableEq

def currencyYear (functionalCurrencyRulesApply afterLastFunctionalYear : Bool) : CurrencyYear :=
  if functionalCurrencyRulesApply then .electedFunctional
  else if afterLastFunctionalYear then .canadianAfterLastFunctional
  else .canadianBeforeFirstFunctional

inductive SpotRateDate where
  | amountArises | fiscalYearFirstDay | lastDayOfPriorCurrencyRegime | paymentDue
  deriving DecidableEq

def defaultCanadianConversionDate : SpotRateDate := .amountArises

def functionalCurrencyRulesApply (applicableEdition operatorIsLegalPerson
    taxationActSection21_4_19Applies : Prop) : Prop :=
  applicableEdition ∧ operatorIsLegalPerson ∧ taxationActSection21_4_19Applies

def functionalCurrencyConversionDate (statutoryCanadianDollarReferenceExceptFineOrPenalty : Bool) :
    SpotRateDate :=
  if statutoryCanadianDollarReferenceExceptFineOrPenalty then .fiscalYearFirstDay
  else .amountArises

def convertedAtRate (amount destinationCurrencyPerSourceUnit : Rat) : Rat :=
  amount * destinationCurrencyPerSourceUnit

def functionalTransitionUsesPriorYearEndRate (applicableEdition functionalYear
    eligibleCanadianCurrencyCapitalCostPoolOrOtherAmount : Prop) : Prop :=
  applicableEdition ∧ functionalYear ∧ eligibleCanadianCurrencyCapitalCostPoolOrOtherAmount

def functionalYearInstalmentConversionDate : SpotRateDate := .paymentDue

def reversionUsesFunctionalToCanadianConversion (applicableEdition reversionaryYear : Prop) :
    Prop :=
  applicableEdition ∧ reversionaryYear

def windingUpCurrencySpecialRulesApply (applicableEdition qualifyingTaxationActWindingUp
    differentParentAndSubsidiaryReportingCurrencies subsidiaryYearEndsAfterStart : Prop) : Prop :=
  applicableEdition ∧ qualifyingTaxationActWindingUp ∧
    differentParentAndSubsidiaryReportingCurrencies ∧ subsidiaryYearEndsAfterStart

def amalgamationCurrencySpecialRulesApply (applicableEdition amalgamation
    predecessorLastYearAndNewFirstYearCurrenciesDiffer : Prop) : Prop :=
  applicableEdition ∧ amalgamation ∧ predecessorLastYearAndNewFirstYearCurrenciesDiffer

def overrideCurrencyMustMatchTaxationAct (applicableEdition
    section21_4_33FirstOrSecondParagraphDeterminesTaxCurrency correspondingFiscalYear : Prop) :
    Prop :=
  applicableEdition ∧ section21_4_33FirstOrSecondParagraphDeterminesTaxCurrency ∧
    correspondingFiscalYear

/-- Section 5. Apply post-2013 rules to years starting January 1, 2014 or later. -/
def miningDuties (fiscalYearStartYYYYMMDD : Nat)
    (annualProfitTax minimumMiningTax priorRegimeDuties : Rat) : Rat :=
  if 20140101 ≤ fiscalYearStartYYYYMMDD then higherAmount annualProfitTax minimumMiningTax
  else priorRegimeDuties

inductive OutputValuationMethod where
  | marketAtOperatorUse | marketAtAlienation | acceptedAccounting | consideration
  deriving DecidableEq

/-- Section 6. Market value on use applies where the operator uses the output. -/
def selectedValuationMethod (usedByOperator : Bool)
    (otherEligibleMethod : OutputValuationMethod) : OutputValuationMethod :=
  if usedByOperator then .marketAtOperatorUse else otherEligibleMethod

/-- Section 6.1. A real first year is exempt, unlike a section 2.1 deemed first year. -/
def valuationChangeNeedsApproval (applicableEdition genuineFirstYear
    changedValuationMethod changedAccountingMethodWhileUsingAccountingRoute : Prop) : Prop :=
  applicableEdition ∧ ¬ genuineFirstYear ∧
    (changedValuationMethod ∨ changedAccountingMethodWhileUsingAccountingRoute)

/-- Section 6.2. If the prescribed process fails, maximum open-market value supplies the fallback.
    The qualifying same-year arm's-length transaction rule overrides the first paragraph. -/
def gemstoneValue (sameYearUnmixedArmLengthSale valuationRulesCompliedAndAgreed : Bool)
    (saleConsideration agreedValue maximumOpenMarketValue : Rat) : Rat :=
  if sameYearUnmixedArmLengthSale then saleConsideration
  else if valuationRulesCompliedAndAgreed then agreedValue
  else maximumOpenMarketValue

/-- Section 7. Minister may value output in case of doubt or non-market reported value. -/
def ministerialValuationAvailable (applicableEdition doubt valueNotAtMarket : Prop) : Prop :=
  applicableEdition ∧ (doubt ∨ valueNotAtMarket)

/-- Sections 8, 8.1. Preserve signed calculation separately from the nonnegative profit and loss. -/
def annualProfitRaw (aggregateA aggregateB : Rat) : Rat := aggregateA - aggregateB

def annualProfit (aggregateA aggregateB : Rat) : Rat :=
  defaultFormulaAmount (annualProfitRaw aggregateA aggregateB)

def annualLoss (aggregateA aggregateB : Rat) : Rat :=
  higherAmount 0 (-(annualProfitRaw aggregateA aggregateB))

/-- Section 8.0.0.1. The caller classifies the separate contribution and reduction components. -/
def cumulativeContributionAccount (contributions acquisitions obligationAssumption
    priorBalances recognizedAmounts transferReductions : Rat) : Rat :=
  defaultFormulaAmount
    ((contributions + acquisitions + obligationAssumption + priorBalances) -
      (recognizedAmounts + transferReductions))

/-- Section 8.0.1. Selected exclusions from deductions in the annual computation. -/
def selectedExpenseExclusionApplies (applicableEdition notDirectGrossOutputExpense
    coveredGovernmentAssistance financingCost royaltyOnOutput hedgingOrSpeculativeLoss : Prop) :
    Prop :=
  applicableEdition ∧ (notDirectGrossOutputExpense ∨ coveredGovernmentAssistance ∨
    financingCost ∨ royaltyOnOutput ∨ hedgingOrSpeculativeLoss)

/-- Section 8.0.2. Prevent overlap across the listed allowance and deduction routes. -/
def allowanceAlreadyCountedExclusionApplies (applicableEdition deductionIsListed
    amountCountedInListedAllowance : Prop) : Prop :=
  applicableEdition ∧ deductionIsListed ∧ amountCountedInListedAllowance

/-- Section 8.1.1. Both sets of A/B inputs are independently classified.
    The second base omits the items enumerated in the third paragraph. -/
def mineMouthOutputValue (aggregateA aggregateB reducedAggregateA reducedAggregateB : Rat) :
    Rat :=
  higherAmount (defaultFormulaAmount (aggregateA - aggregateB))
    (defaultFormulaAmount (reducedAggregateA - reducedAggregateB) / 10)

/-- Sections 9–10.2. Property classification and depreciation arithmetic. -/
def class1Property (applicableEdition roadBuildingOrEquipment actuallyUsedInMining : Prop)
    (acquisitionYYYYMMDD : Nat) : Prop :=
  applicableEdition ∧ roadBuildingOrEquipment ∧ actuallyUsedInMining ∧
    acquisitionYYYYMMDD < 19750401

def assistanceAdjustedCapitalCost (baseCost qualifyingRepayments assistanceReceivedOrReceivable :
    Rat) : Rat :=
  defaultFormulaAmount (baseCost + qualifyingRepayments - assistanceReceivedOrReceivable)

def shortYearDepreciationMaximum (ordinaryMaximum : Rat) (fiscalYearDays : Nat) : Rat :=
  ordinaryMaximum * (Int.ofNat fiscalYearDays : Rat) / 365

def mixedUsePropertyDateEligible (acquisitionYYYYMMDD : Nat) : Prop :=
  19940512 < acquisitionYYYYMMDD ∧ acquisitionYYYYMMDD < 20100331

def mixedUseCapitalCost (cost nonMiningUseShare : Rat) : Rat :=
  defaultFormulaAmount (cost - cost * nonMiningUseShare)

def class123DepreciationMaximum (ownsClassPropertyAtYearEnd : Bool)
    (yearCostPortion undepreciatedCapitalCost mineAttributionShare : Rat) : Rat :=
  if ownsClassPropertyAtYearEnd then
    defaultFormulaAmount (lowerAmount yearCostPortion undepreciatedCapitalCost * mineAttributionShare)
  else 0

inductive PropertyClass123 where
  | class1 | class2 | class3
  deriving DecidableEq

def capitalCostPortion (propertyClass : PropertyClass123) (eligibleCapitalCost : Rat) : Rat :=
  match propertyClass with
  | .class1 => eligibleCapitalCost * 15 / 100
  | .class2 => eligibleCapitalCost * 30 / 100
  | .class3 => eligibleCapitalCost

def class4DepreciationMaximum (ownsClassPropertyAtYearEnd maximumClass123Deducted : Bool)
    (undepreciatedCapitalCost mineAttributionShare : Rat) : Rat :=
  if ownsClassPropertyAtYearEnd && maximumClass123Deducted then
    defaultFormulaAmount (undepreciatedCapitalCost * 30 / 100 * mineAttributionShare)
  else 0

def class12Inclusion (reductionsFromSection9 additionsFromSection9 mineAttributionShare : Rat) :
    Rat :=
  defaultFormulaAmount (reductionsFromSection9 - additionsFromSection9) * mineAttributionShare

end QuebecLaw.MiningTax.Provisions001To045

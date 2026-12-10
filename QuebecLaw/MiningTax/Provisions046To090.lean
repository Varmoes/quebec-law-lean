import Std.Internal.Rat

namespace QuebecLaw.MiningTax.Provisions046To090

open Std.Internal (Rat mkRat)

private def positiveExcess (a b : Rat) : Rat :=
  if b < a then a - b else 0

private def lesser (a b : Rat) : Rat :=
  if a ≤ b then a else b

/-- I-0.4, s. 10.3. -/
def class34EarningsInclusion (verifiedEditionApplicability : Prop) (charges capital attributablePortion amount : Rat) : Prop :=
  verifiedEditionApplicability ∧ (0 ≤ attributablePortion ∧
    attributablePortion ≤ positiveExcess charges capital ∧ amount = attributablePortion)

/-- I-0.4, s. 10.4. -/
def class12FinalDeduction
    (verifiedEditionApplicability : Prop) (noLongerOwnsClass : Prop) (capital charges mineUse totalUse deduction : Rat) : Prop :=
  verifiedEditionApplicability ∧ (noLongerOwnsClass ∧
    0 < totalUse ∧ 0 ≤ mineUse ∧ mineUse ≤ totalUse ∧ deduction = positiveExcess capital charges * mineUse / totalUse)

/-- I-0.4, s. 10.5. -/
def class34FinalDeduction
    (verifiedEditionApplicability : Prop) (noLongerOwnsClass : Prop) (capital charges attributablePortion deduction : Rat) : Prop :=
  verifiedEditionApplicability ∧ (noLongerOwnsClass ∧
    0 ≤ attributablePortion ∧ attributablePortion ≤ positiveExcess capital charges ∧ deduction = attributablePortion)

/-- I-0.4, s. 10.6. -/
def downstreamPropertyClassDeemed
    (verifiedEditionApplicability : Prop) (usedFromFirstAccumulationSite ownedAtTransfer : Prop) (oldClass newLetteredClassIndex : Nat) : Prop :=
  verifiedEditionApplicability ∧ (usedFromFirstAccumulationSite ∧
    ownedAtTransfer ∧ 1 ≤ oldClass ∧ oldClass ≤ 4 ∧ newLetteredClassIndex = oldClass)

/-- I-0.4, s. 10.7. -/
def postTransferCapitalCostSplit
    (verifiedEditionApplicability : Prop) (oldPool shiftedPropertyCost allOldClassCost newPool remainingOldPool : Rat) : Prop :=
  verifiedEditionApplicability ∧ (0 < allOldClassCost ∧
    0 ≤ shiftedPropertyCost ∧ shiftedPropertyCost ≤ allOldClassCost ∧ newPool = oldPool * shiftedPropertyCost / allOldClassCost ∧ remainingOldPool = oldPool - newPool)

/-- I-0.4, s. 10.8. -/
def reclassifiedDepreciationDeeming
    (verifiedEditionApplicability : Prop) (totalTransferredCapitalCost transferredPool deemedDepreciation : Rat) : Prop :=
  verifiedEditionApplicability ∧ (deemedDepreciation = positiveExcess totalTransferredCapitalCost transferredPool)

/-- I-0.4, s. 10.9. -/
def letteredClassDepreciationCeiling
    (verifiedEditionApplicability : Prop) (stillOwnsAtYearEnd : Bool) (capitalCostPart pool attributableCeiling requested : Rat) : Prop :=
  verifiedEditionApplicability ∧ (0 ≤ requested ∧
    requested ≤ attributableCeiling ∧ attributableCeiling ≤ lesser capitalCostPart pool ∧ (if stillOwnsAtYearEnd then True else attributableCeiling = 0))

/-- I-0.4, s. 10.10. -/
def letteredClassCostPortion (verifiedEditionApplicability : Prop) (classIndex : Nat) (eligibleCapitalCost amount : Rat) : Prop :=
  verifiedEditionApplicability ∧ ((classIndex = 1 ∧
    amount = eligibleCapitalCost * 15 / 100) ∨ (classIndex = 2 ∧ amount = eligibleCapitalCost * 30 / 100) ∨ (classIndex = 3 ∧ amount = eligibleCapitalCost))

/-- I-0.4, s. 10.11. -/
def class4ADepreciationCeiling
    (verifiedEditionApplicability : Prop) (stillOwnsAtYearEnd : Bool) (maxOtherAllowancesTaken : Prop) (pool attributableCeiling requested : Rat) : Prop :=
  verifiedEditionApplicability ∧ (maxOtherAllowancesTaken ∧
    0 ≤ requested ∧ requested ≤ attributableCeiling ∧ attributableCeiling ≤ pool * 30 / 100 ∧ (if stillOwnsAtYearEnd then True else attributableCeiling = 0))

/-- I-0.4, s. 10.12. -/
def class12ARecapture (verifiedEditionApplicability : Prop) (charges capital mineUse totalUse inclusion : Rat) : Prop :=
  verifiedEditionApplicability ∧ (0 < totalUse ∧
    0 ≤ mineUse ∧ mineUse ≤ totalUse ∧ inclusion = positiveExcess charges capital * mineUse / totalUse)

/-- I-0.4, s. 10.13. -/
def class34ARecapture (verifiedEditionApplicability : Prop) (charges capital attributablePortion inclusion : Rat) : Prop :=
  verifiedEditionApplicability ∧ (0 ≤ attributablePortion ∧
    attributablePortion ≤ positiveExcess charges capital ∧ inclusion = attributablePortion)

/-- I-0.4, s. 10.14. -/
def class123ATransferRecaptureAdjustment
    (verifiedEditionApplicability : Prop) (includedAmount reclassifiedDepreciation laterDepreciation adjustment : Rat) : Prop :=
  verifiedEditionApplicability ∧ (0 < reclassifiedDepreciation + laterDepreciation ∧
    adjustment = includedAmount * reclassifiedDepreciation / (reclassifiedDepreciation + laterDepreciation))

/-- I-0.4, s. 10.15. -/
def class12AFinalDeduction
    (verifiedEditionApplicability : Prop) (noLongerOwnsClass : Prop) (capital charges mineUse totalUse amount : Rat) : Prop :=
  verifiedEditionApplicability ∧ (noLongerOwnsClass ∧
    0 < totalUse ∧ 0 ≤ mineUse ∧ mineUse ≤ totalUse ∧ amount = positiveExcess capital charges * mineUse / totalUse)

/-- I-0.4, s. 10.16. -/
def class34AFinalDeduction
    (verifiedEditionApplicability : Prop) (noLongerOwnsClass : Prop) (capital charges attributablePortion amount : Rat) : Prop :=
  verifiedEditionApplicability ∧ (noLongerOwnsClass ∧
    0 ≤ attributablePortion ∧ attributablePortion ≤ positiveExcess capital charges ∧ amount = attributablePortion)

/-- I-0.4, s. 10.17. -/
def earningsDepreciationMirrorsMineMouth (verifiedEditionApplicability : Prop) (mineMouthDepreciation earningsDeduction : Rat) : Prop :=
  verifiedEditionApplicability ∧ (earningsDeduction = mineMouthDepreciation)

/-- I-0.4, s. 10.18. -/
def ordinaryCessationAlienationValue
    (verifiedEditionApplicability : Prop) (allActivitiesCeasedIndefinitely qualifyingRelatedTransfer : Prop) (fairMarketValue cost proceeds : Rat) : Prop :=
  verifiedEditionApplicability ∧ (allActivitiesCeasedIndefinitely ∧
    ¬ qualifyingRelatedTransfer ∧ proceeds = lesser fairMarketValue cost)

/-- I-0.4, s. 10.19. -/
def partialCessationAlienationAndReacquisition
    (verifiedEditionApplicability : Prop) (statutoryUseCeases outsideSection1018 : Prop) (fairMarketValue cost proceeds reacquiredCost : Rat) : Prop :=
  verifiedEditionApplicability ∧ (statutoryUseCeases ∧
    outsideSection1018 ∧ proceeds = lesser fairMarketValue cost ∧ reacquiredCost = proceeds)

/-- I-0.4, s. 16. -/
def legacyExplorationAllowanceCeiling
    (verifiedEditionApplicability : Prop) (qualifiedPre2010Expenses : Prop) (cumulative requested : Rat) : Prop :=
  verifiedEditionApplicability ∧ (qualifiedPre2010Expenses ∧ 0 ≤ requested ∧ requested ≤ cumulative)

/-- I-0.4, s. 16.1. Apply the section 4.3 floor to the final A − B result. -/
def legacyExpensePool (verifiedEditionApplicability : Prop) (additions deductions pool : Rat) : Prop :=
  verifiedEditionApplicability ∧ (pool = positiveExcess additions deductions)

/-- I-0.4, s. 16.2. -/
def legacyExpenseDeclarationTimely (verifiedEditionApplicability : Prop) (declaredDeductible beforeApplicableReturnDeadline : Prop) : Prop :=
  verifiedEditionApplicability ∧ (declaredDeductible ∧ beforeApplicableReturnDeadline)

/-- I-0.4, s. 16.3. -/
def legacyExpenseExcluded
    (verifiedEditionApplicability : Prop) (capitalAlreadyCounted otherwiseDeductibleOverhead propertyAcquisitionOrListedCosts : Prop) : Prop :=
  verifiedEditionApplicability ∧ (capitalAlreadyCounted ∨ otherwiseDeductibleOverhead ∨ propertyAcquisitionOrListedCosts)

/-- I-0.4, s. 16.4. -/
def individualShareExpenseDeemedNotIncurred
    (verifiedEditionApplicability : Prop) (qualifyingShareAgreement renunciationWithinConsideration legalPersonUndertakingFulfilled : Prop) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingShareAgreement ∧ renunciationWithinConsideration ∧ ¬ legalPersonUndertakingFulfilled)

/-- I-0.4, s. 16.5. -/
def partnershipShareExpenseDeemedNotIncurred
    (verifiedEditionApplicability : Prop) (qualifyingWrittenShareAgreement renouncedAmountAttributed corporateUndertakingFulfilled : Prop) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingWrittenShareAgreement ∧ renouncedAmountAttributed ∧ ¬ corporateUndertakingFulfilled)

/-- I-0.4, s. 16.6. -/
def partnerAttributedExpenseDeemedNotIncurred
    (verifiedEditionApplicability : Prop) (operatorIsPartnership qualifyingExpenseAttributed corporateUndertakingFulfilled : Prop) : Prop :=
  verifiedEditionApplicability ∧ (operatorIsPartnership ∧ qualifyingExpenseAttributed ∧ ¬ corporateUndertakingFulfilled)

/-- I-0.4, s. 16.7. -/
def eligibleOperatorExplorationAllowanceCeiling
    (verifiedEditionApplicability : Prop) (eligibleOperator : Prop) (cumulative allowance : Rat) : Prop :=
  verifiedEditionApplicability ∧ (eligibleOperator ∧ 0 ≤ allowance ∧ allowance ≤ cumulative)

/-- I-0.4, s. 16.8. -/
def nonEligibleOperatorOrdinaryExplorationCeiling
    (verifiedEditionApplicability : Prop) (nonEligible laterFiscalYear : Prop) (cumulative adjustedProfit allowance : Rat) : Prop :=
  verifiedEditionApplicability ∧ (nonEligible ∧
    laterFiscalYear ∧ 0 ≤ allowance ∧ allowance ≤ lesser cumulative (adjustedProfit * 10 / 100))

/-- I-0.4, s. 16.9. Apply the section 4.3 floor to the final A − B result. -/
def postCutoffExplorationPool (verifiedEditionApplicability : Prop) (additions deductions pool : Rat) : Prop :=
  verifiedEditionApplicability ∧ (pool = positiveExcess additions deductions)

/-- I-0.4, s. 16.10. -/
def preProductionAllowanceCeiling
    (verifiedEditionApplicability : Prop) (eligibleExpensesAndFiscalYear : Prop) (cumulative allowance : Rat) : Prop :=
  verifiedEditionApplicability ∧ (eligibleExpensesAndFiscalYear ∧ 0 ≤ allowance ∧ allowance ≤ cumulative)

/-- I-0.4, s. 16.11. Apply the section 4.3 floor to the final A − B result. -/
def preProductionDevelopmentPool
    (verifiedEditionApplicability : Prop) (qualifiedExpenses assistanceRepaid deductions assistanceReceivedOrDue pool : Rat) : Prop :=
  verifiedEditionApplicability ∧ (pool = positiveExcess (qualifiedExpenses + assistanceRepaid) (deductions + assistanceReceivedOrDue))

/-- I-0.4, s. 16.12. -/
def postProductionAllowableAmount
    (verifiedEditionApplicability : Prop) (daysInFiscalYear : Nat) (cumulative adjustedResult deduction : Rat) : Prop :=
  verifiedEditionApplicability ∧ (0 < daysInFiscalYear ∧
    deduction = lesser (cumulative * 30 / 100 * mkRat (Int.ofNat (min daysInFiscalYear 365)) 365) adjustedResult)

/-- I-0.4, s. 16.13. Apply the section 4.3 floor to the final A − B result. -/
def postProductionDevelopmentPool
    (verifiedEditionApplicability : Prop) (qualifiedExpenses assistanceRepaid deductions assistanceReceivedOrDue pool : Rat) : Prop :=
  verifiedEditionApplicability ∧ (pool = positiveExcess (qualifiedExpenses + assistanceRepaid) (deductions + assistanceReceivedOrDue))

/-- I-0.4, s. 16.13.0.1. -/
def criticalMineralAllowanceCeiling
    (verifiedEditionApplicability : Prop) (eligibleOperator coveredFiscalYear : Prop) (cumulative remainingLimit requested : Rat) : Prop :=
  verifiedEditionApplicability ∧ (eligibleOperator ∧ coveredFiscalYear ∧ 0 ≤ requested ∧ requested ≤ lesser cumulative remainingLimit)

/-- I-0.4, s. 16.13.0.2. Apply the section 4.3 floor to the final A − B result. -/
def criticalMineralDevelopmentPool
    (verifiedEditionApplicability : Prop) (eligibleOperator : Prop) (qualifiedExpenses assistanceRepaid deductions assistanceReceivedOrDue pool : Rat) : Prop :=
  verifiedEditionApplicability ∧ (eligibleOperator ∧
    pool = positiveExcess (qualifiedExpenses + assistanceRepaid) (deductions + assistanceReceivedOrDue))

/-- I-0.4, s. 16.13.0.3. -/
def criticalMineralDevelopmentExpenseQualifies
    (verifiedEditionApplicability : Prop) (eligibleOperator armLength withinStatutoryDevelopmentWindow mainlyListedMineral listedExpenseCategory excludedExpense : Prop) : Prop :=
  verifiedEditionApplicability ∧ (eligibleOperator ∧
    armLength ∧ withinStatutoryDevelopmentWindow ∧ mainlyListedMineral ∧ listedExpenseCategory ∧ ¬ excludedExpense)

/-- I-0.4, s. 16.13.0.4. -/
def criticalMineralRemainingLimit (verifiedEditionApplicability : Prop) (priorDeductions unrepaidQualifyingAid remaining : Rat) : Prop :=
  verifiedEditionApplicability ∧ (remaining = positiveExcess 31250000 (priorDeductions + unrepaidQualifyingAid))

/-- I-0.4, s. 16.13.1. -/
def communityConsultationAllowanceCeiling
    (verifiedEditionApplicability : Prop) (fiscalYearEndsAfterCutoff : Prop) (cumulative requested : Rat) : Prop :=
  verifiedEditionApplicability ∧ (fiscalYearEndsAfterCutoff ∧ 0 ≤ requested ∧ requested ≤ cumulative)

/-- I-0.4, s. 16.13.2. Apply the section 4.3 floor to the final A − B result. -/
def communityConsultationExpensePool
    (verifiedEditionApplicability : Prop) (qualifiedExpenses assistanceRepaid priorAllowances assistanceReceivedOrDue pool : Rat) : Prop :=
  verifiedEditionApplicability ∧ (pool = positiveExcess ((qualifiedExpenses + assistanceRepaid) / 2)
      (priorAllowances + assistanceReceivedOrDue / 2))

/-- I-0.4, s. 16.13.3. -/
def environmentalStudiesAllowanceCeiling
    (verifiedEditionApplicability : Prop) (fiscalYearEndsAfterCutoff : Prop) (cumulative requested : Rat) : Prop :=
  verifiedEditionApplicability ∧ (fiscalYearEndsAfterCutoff ∧ 0 ≤ requested ∧ requested ≤ cumulative)

/-- I-0.4, s. 16.13.4. Apply the section 4.3 floor to the final A − B result. -/
def environmentalStudiesExpensePool
    (verifiedEditionApplicability : Prop) (qualifiedExpenses assistanceRepaid priorAllowances assistanceReceivedOrDue pool : Rat) : Prop :=
  verifiedEditionApplicability ∧ (pool = positiveExcess ((qualifiedExpenses + assistanceRepaid) / 2)
      (priorAllowances + assistanceReceivedOrDue / 2))

/-- I-0.4, s. 16.13.5. -/
def sustainableCertificationAllowanceCeiling
    (verifiedEditionApplicability : Prop) (fiscalYearEndsAfterCutoff : Prop) (cumulative requested : Rat) : Prop :=
  verifiedEditionApplicability ∧ (fiscalYearEndsAfterCutoff ∧ 0 ≤ requested ∧ requested ≤ cumulative)

end QuebecLaw.MiningTax.Provisions046To090

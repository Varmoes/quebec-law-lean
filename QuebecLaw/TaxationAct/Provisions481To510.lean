namespace QuebecLaw.TaxationAct.Provisions481To510

structure Context where
  sectionApplies : String → Prop

/-- Section 77. The amount owed would be income from an office or employment. -/
def debtCollectionExpenseDeductible (c : Context)
    (paidInYear judicialOrExtrajudicialExpense qualifyingCollectionOrEstablishmentOfRight : Prop) : Prop :=
  c.sectionApplies "77" ∧ paidInYear ∧ judicialOrExtrajudicialExpense ∧
    qualifyingCollectionOrEstablishmentOfRight

/-- Section 77.1(a). Monetary inputs are nonnegative amounts in the same unit. -/
def unvestedSecurityDeduction (c : Context)
    (deemedEmployeeDisposition trustDisposedToIssuer vestingConditionsFailed : Prop)
    (issuerPayment paidToIssuer deemedBenefit priorBenefitDeduction deduction : Nat) : Prop :=
  c.sectionApplies "77.1" ∧ deemedEmployeeDisposition ∧ trustDisposedToIssuer ∧
    vestingConditionsFailed ∧ issuerPayment ≤ paidToIssuer ∧ deduction = deemedBenefit - priorBenefitDeduction

/-- Section 78. The third paragraph's home-workspace rules must be checked where relevant. -/
def officeExpenseDeductible (c : Context)
    (qualifyingRentSalaryOrSupplies contractRequiresExpense employerConfirmationFiled : Prop)
    (paidPersonallyInYear noReimbursementOrEntitlement paidOnBehalfInYear includedInIncome : Prop) : Prop :=
  c.sectionApplies "78" ∧ qualifyingRentSalaryOrSupplies ∧ contractRequiresExpense ∧
    employerConfirmationFiled ∧
    ((paidPersonallyInYear ∧ noReimbursementOrEntitlement) ∨ (paidOnBehalfInYear ∧ includedInIncome))

/-- Section 78.1. The deduction reaches the included amount, capped by repayment and receipts. -/
def absencePaymentDeduction (c : Context)
    (qualifyingRepaymentInYear requiredByArrangement noDutiesPerformedThroughout : Prop)
    (repaid receivedForPeriod includedForPeriod deduction : Nat) : Prop :=
  c.sectionApplies "78.1" ∧ qualifyingRepaymentInYear ∧ requiredByArrangement ∧
    noDutiesPerformedThroughout ∧ deduction = min repaid (min receivedForPeriod includedForPeriod)

/-- Section 78.1.1. The two repayment windows have independent factual inputs. -/
def disabilityTopUpDeduction (c : Context)
    (insurerPaymentTriggeredQualifyingRepayment inTaxationYear excludedEarlyYearRepayment
      within60DaysAfterYear insurerAmountReceivedInYear : Prop)
    (includedUnder43 reimbursement deduction : Nat) : Prop :=
  c.sectionApplies "78.1.1" ∧ insurerPaymentTriggeredQualifyingRepayment ∧
    ((inTaxationYear ∧ ¬ excludedEarlyYearRepayment) ∨
      (within60DaysAfterYear ∧ insurerAmountReceivedInYear)) ∧
    deduction = min includedUnder43 reimbursement

def salaryDeferralDeductionPermitted (c : Context)
    (allBenefitRightsExtinguished noFurtherRightToPayment : Prop) : Prop :=
  c.sectionApplies "78.2" ∧ (allBenefitRightsExtinguished ∨ noFurtherRightToPayment)

def salaryDeferralDeduction (c : Context)
    (includedBenefits pastReceipts futureReceivables priorDeductions deduction : Nat) : Prop :=
  c.sectionApplies "78.3" ∧ deduction = includedBenefits - (pastReceipts + futureReceivables + priorDeductions)

def musicianDeduction (c : Context) (employedAsMusician requiredToProvideInstrument : Prop)
    (qualifyingUndeductedCosts prescribedCapitalAmount employmentIncome deduction : Nat) : Prop :=
  c.sectionApplies "78.4" ∧ employedAsMusician ∧ requiredToProvideInstrument ∧
    deduction = min employmentIncome (qualifyingUndeductedCosts + prescribedCapitalAmount)

def multiEmployerInsuranceDeduction (c : Context)
    (section43Point2Amount section43Point3Amount deduction : Nat) : Prop :=
  c.sectionApplies "78.6" ∧ section43Point3Amount < section43Point2Amount ∧
    deduction = section43Point2Amount - section43Point3Amount

/-- Section 79. All qualifying teaching employments share a CAD 250 cap. -/
def teacherExchangeDeduction (c : Context) (paidToDesignatedFundInYear : Prop)
    (qualifyingPaymentsCents deductionCents : Nat) : Prop :=
  c.sectionApplies "79" ∧ paidToDesignatedFundInYear ∧ deductionCents = min qualifyingPaymentsCents 25000

def businessOrPropertyIncome (c : Context) (noOverride : Prop) (sourceProfit income : Int) : Prop :=
  c.sectionApplies "80" ∧ noOverride ∧ income = sourceProfit

def businessOrPropertyLoss (c : Context) (partRulesAppliedWithNecessaryModifications : Prop)
    (computedLoss reportedLoss : Nat) : Prop :=
  c.sectionApplies "81" ∧ partRulesAppliedWithNecessaryModifications ∧ reportedLoss = computedLoss

def excludesDispositionCapitalResult (c : Context)
    (propertySource dispositionCapitalGainOrLoss : Prop) : Prop :=
  c.sectionApplies "82" ∧ propertySource ∧ dispositionCapitalGainOrLoss

def ordinaryInventoryAtLowerValue (c : Context) (businessNotAdventureOrConcern : Prop)
    (acquisitionCost yearEndFairMarketValue inventoryValue : Nat) : Prop :=
  c.sectionApplies "83" ∧ businessNotAdventureOrConcern ∧
    inventoryValue = min acquisitionCost yearEndFairMarketValue

def adventureInventoryAtCost (c : Context) (businessIsAdventureOrConcern : Prop)
    (acquisitionCost inventoryValue : Nat) : Prop :=
  c.sectionApplies "83.0.1" ∧ businessIsAdventureOrConcern ∧ inventoryValue = acquisitionCost

def formerSection83InventoryCost (c : Context)
    (lastSection83Valuation section83Point0Point3DoesNotOverride : Prop)
    (previousValue acquisitionCost deemedCost : Nat) : Prop :=
  c.sectionApplies "83.0.2" ∧ lastSection83Valuation ∧ section83Point0Point3DoesNotOverride ∧
    previousValue < acquisitionCost ∧ deemedCost = previousValue

def inventoryAtLossRestriction (c : Context) (qualifyingAdventureInventoryAtPreEventYearEnd : Prop)
    (acquisitionCost fairMarketValue inventoryValue subsequentDeemedCost : Nat) : Prop :=
  c.sectionApplies "83.0.3" ∧ qualifyingAdventureInventoryAtPreEventYearEnd ∧
    inventoryValue = min acquisitionCost fairMarketValue ∧ subsequentDeemedCost = inventoryValue

def nonResidentInventoryExit (c : Context)
    (nonResident stoppedUsingCanadianBusinessInventory actualDispositionAtTime : Prop)
    (fairMarketValue deemedProceeds : Nat) : Prop :=
  c.sectionApplies "83.0.4" ∧ nonResident ∧ stoppedUsingCanadianBusinessInventory ∧
    ¬ actualDispositionAtTime ∧ deemedProceeds = fairMarketValue

end QuebecLaw.TaxationAct.Provisions481To510

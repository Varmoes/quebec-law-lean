namespace QuebecLaw.MunicipalTaxation.Provisions561To600

/-- F-2.1, s. 253.0.1: Recover amount from debtor when Minister refuses qualifying credit payment. -/
def MunicipalAgriculturalCreditRecoveryFromDebtorAvailable (qualifyingPaymentDemandIncludesCredit ministerRefusedCreditPayment : Prop) : Prop :=
  qualifyingPaymentDemandIncludesCredit ∧ ministerRefusedCreditPayment

/-- F-2.1, s. 253.0.2: Refund apportioned between the Minister and debtor by their overpayments. -/
def MunicipalAgriculturalRefundIsApportioned (municipalRefundRequired creditGrantedUnder253Point0Point1 : Prop) : Prop :=
  municipalRefundRequired ∧ creditGrantedUnder253Point0Point1

/-- F-2.1, s. 253.1: Succession acquisition and request gates for tax credit. -/
def MunicipalSuccessionVacantLandCreditAcquisitionGate (acquiredImmovableOrUndividedShareBySuccession requestedCredit : Prop) : Prop :=
  acquiredImmovableOrUndividedShareBySuccession ∧ requestedCredit

/-- F-2.1, s. 253.2: Application by six months after fiscal year ends. -/
def MunicipalSuccessionCreditApplicationDeadlineSatisfied (applicationFiledWithMunicipality : Prop) (monthsAfterFiscalYearEnd : Nat) : Prop :=
  applicationFiledWithMunicipality ∧ monthsAfterFiscalYearEnd ≤ 6

/-- F-2.1, s. 253.3: Multiplies taxable value by serviced rate less twice basic rate, retaining the rate scale. -/
def servicedVacantLandCreditScaled (taxableValue servicedRate basicRate : Int) : Int :=
  taxableValue * (servicedRate - 2 * basicRate)

/-- F-2.1, s. 253.4: Multiplies taxable value by unserviced rate less basic rate, retaining rate scale. -/
def unservicedVacantLandCreditScaled (taxableValue unservicedRate basicRate : Int) : Int :=
  taxableValue * (unservicedRate - basicRate)

/-- F-2.1, s. 253.5: Section 245 applies with modifications to credit-related supplement or refund. -/
def MunicipalSuccessionCreditSection245Applies (supplementOrOverpaymentResultsFromCoveredCredit : Prop) : Prop :=
  supplementOrOverpaymentResultsFromCoveredCredit

/-- F-2.1, s. 253.27: Municipality may average variation arising on roll commencement under division. -/
def MunicipalRollTaxableValueAveragingPowerAvailable (variationCausedByRollCommencement : Prop) : Prop :=
  variationCausedByRollCommencement

/-- F-2.1, s. 253.28: Eligible change in taxable value across roll commencement. -/
def MunicipalRollAveragingPositiveValueVariationGate (currentTaxableValue previousDayTaxableValue : Nat) : Prop :=
  currentTaxableValue ≠ previousDayTaxableValue

/-- F-2.1, s. 253.29: Split assessment unit ineligible when stated transition applies. -/
def MunicipalRollAveragingSplitUnitIneligible (onCurrentRollAtCommencement resultedFromDivisionOfPriorDayRollUnit : Prop) : Prop :=
  onCurrentRollAtCommencement ∧ resultedFromDivisionOfPriorDayRollUnit

/-- F-2.1, s. 253.30: Ordinary first- and second-year adjusted value, in thirds of input valuation unit. -/
def ordinaryAveragedValueInThirds (priorValue currentValue : Int) (secondFiscalYear : Bool) : Int :=
  if secondFiscalYear then priorValue + 2 * currentValue else 2 * priorValue + currentValue

/-- F-2.1, s. 253.31: Relevant retroactive roll alteration triggers adjustment. -/
def MunicipalRollAveragingMustAccountForRetroactiveAlteration (alterationMadeAfterRelevantDate takesEffectOnRelevantDate : Prop) : Prop :=
  alterationMadeAfterRelevantDate ∧ takesEffectOnRelevantDate

/-- F-2.1, s. 253.33: Specified special valuation rules generally included in averaging. -/
def MunicipalRollAveragingSpecialValuePositiveGate (taxableValueEstablishedUnder211Or231Point1OrPoint2OrPoint4 : Prop) : Prop :=
  taxableValueEstablishedUnder211Or231Point1OrPoint2OrPoint4

/-- F-2.1, s. 253.34: Applies averaging to tax-exempt unit linked to listed payments. -/
def MunicipalRollAveragingTaxExemptUnitPositiveGate (taxExemptUnit qualifyingAmountPayable : Prop) : Prop :=
  taxExemptUnit ∧ qualifyingAmountPayable

/-- F-2.1, s. 253.35: Division's averaging rules override inconsistent general or special rules. -/
def MunicipalRollAveragingRulesPrevailOverInconsistentRule (inconsistentLawOrRegulation : Prop) : Prop :=
  inconsistentLawOrRegulation

/-- F-2.1, s. 253.36: Municipality may provide abatement by by-law to limit covered increases. -/
def MunicipalPropertyTaxIncreaseAbatementBylawAvailable (localMunicipalBylaw limitsCoveredPropertyTaxIncrease : Prop) : Prop :=
  localMunicipalBylaw ∧ limitsCoveredPropertyTaxIncrease

/-- F-2.1, s. 253.37: Abatement threshold cannot be below five percentage points plus expenditure increase. -/
def MunicipalAbatementBylawThresholdFloorSatisfied (thresholdBasisPoints expenditureIncreaseBasisPoints : Int) : Prop :=
  500 + expenditureIncreaseBasisPoints ≤ thresholdBasisPoints

/-- F-2.1, s. 253.38: Difference between qualifying current tax and statutory maximum in common units. -/
def municipalFirstYearTaxAbatementAmountScaled (currentTaxBeforeAbatement statutoryMaximumTax : Int) : Int :=
  currentTaxBeforeAbatement - statutoryMaximumTax

end QuebecLaw.MunicipalTaxation.Provisions561To600

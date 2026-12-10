namespace QuebecLaw.MunicipalTaxation.Provisions641To680

/-- F-2.1 s. 261.3.1. Annual ministerial fraction and government payments. -/
def nonTaxableStandardizationPercentageComplies
    (ministerFixedForYear accountsForGovernmentPayments : Prop) : Prop :=
  ministerFixedForYear ∧ accountsForGovernmentPayments

/-- F-2.1 s. 261.4. Uses the prior year's standardized projected rate.. -/
def priorFiscalYearRateForStandardizedValue (valuationFiscalYear rateFiscalYear : Nat) : Prop :=
  rateFiscalYear + 1 = valuationFiscalYear

/-- F-2.1 s. 261.5. Sum of standardized property value and 48% of eligible values. -/
def fiscalPotentialEqualsStatutorySum
    (fiscalPotential standardizedPropertyValue eligibleNonResidentialValue : Nat) : Prop :=
  100 * fiscalPotential = 100 * standardizedPropertyValue + 48 * eligibleNonResidentialValue

/-- F-2.1 s. 261.5.1. Six-place quotient with half-up rounding. -/
def aggregateTaxRateInMillionths
    (revenue totalValues : Nat) : Option Nat := if totalValues = 0 then none else some ((2000000 *
      revenue + totalValues) / (2 * totalValues))

/-- F-2.1 s. 261.5.2. Projected and effective routes. -/
def aggregateTaxRateDataRoute (projected : Bool) (projectedData effectiveData : Prop) : Prop :=
  if projected then projectedData else effectiveData

/-- F-2.1 s. 261.5.3. Revenue category gate. -/
def aggregateRateRevenueCategory
    (currentFiscalYear propertyTaxes qualifyingOtherTaxesCompensationOrTariff : Prop) : Prop :=
  currentFiscalYear ∧ (propertyTaxes ∨ qualifyingOtherTaxesCompensationOrTariff)

/-- F-2.1 s. 261.5.4. Credited revenue excluded unless exception. -/
def creditedRevenueIncludedDespiteCredit (statutoryCreditException : Prop) : Prop :=
  statutoryCreditException

/-- F-2.1 s. 261.5.5. Selected section 208 exclusion. -/
def section208RevenueExcludedFromRate (propertyTaxUnder208Para1 : Prop) : Prop :=
  propertyTaxUnder208Para1

/-- F-2.1 s. 261.5.6. Excludes qualifying retroactive effects. -/
def retroactiveAssessmentEffectExcluded
    (significantAlteration retroactiveToPriorFiscalYear qualifyingPriorTaxSupplementOrRefund
      affectsCurrentRevenue : Prop) : Prop :=
  significantAlteration ∧ retroactiveToPriorFiscalYear ∧ qualifyingPriorTaxSupplementOrRefund ∧
    affectsCurrentRevenue

/-- F-2.1 s. 261.5.6.1. No agglomeration rate from current revenue after aliquot-share financing trigger.. -/
def centralRevenueCannotGenerateAgglomerationRate
    (firstShareFinancedFiscalYearHasBegun currentFiscalYearRevenue : Prop) : Prop :=
  firstShareFinancedFiscalYearHasBegun ∧ currentFiscalYearRevenue

/-- F-2.1 s. 261.5.7. Revenue differential trigger. -/
def nonResidentialRateDifferentialExclusionApplies
    (nonResidentialSpecificRateAboveBasic qualifyingGeneralOrSpecialTax : Prop) : Prop :=
  nonResidentialSpecificRateAboveBasic ∧ qualifyingGeneralOrSpecialTax

/-- F-2.1 s. 261.5.8. Current rates for prior-year covered tax revenue within the applicable regime. -/
def currentRatesUsedForPriorTaxRevenue
    (currentRevenueFromPriorYearCoveredTax currentSpecificRateAboveBasic : Prop) : Prop :=
  currentRevenueFromPriorYearCoveredTax ∧ currentSpecificRateAboveBasic

/-- F-2.1 s. 261.5.9. Current year roll inputs subject to adjustments. -/
def ordinaryTaxableValueInputComplies (currentYearTaxableValueEntered : Prop) : Prop :=
  currentYearTaxableValueEntered

/-- F-2.1 s. 261.5.10. Uses adjusted values for eligible averaging cases. -/
def adjustedTaxableValueInputRequired (averagingMeasureApplies eligibleTaxableUnit : Prop) : Prop :=
  averagingMeasureApplies ∧ eligibleTaxableUnit

/-- F-2.1 s. 261.5.11. Budgeted revenues and values for projected rate.. -/
def projectedRateInputsComply
    (revenueFromAdoptedBudget valuesUsedForAdoptedGeneralPropertyTaxBudget : Prop) : Prop :=
  revenueFromAdoptedBudget ∧ valuesUsedForAdoptedGeneralPropertyTaxBudget

/-- F-2.1 s. 261.5.12. Statutory method discards decimal part and increases integer by one. -/
def effectiveRateStatutoryAverage (startTotal endTotal : Nat) : Nat := (startTotal + endTotal) / 2 + 1

/-- F-2.1 s. 261.5.13. Uses adjusted beginning and ending values when replacement applies.. -/
def effectiveRateAdjustedInputsRequired (taxableValueReplacedByAdjustedValue : Prop) : Prop :=
  taxableValueReplacedByAdjustedValue

/-- F-2.1 s. 261.5.14. Additional retroactive roll alterations included in average inputs.. -/
def retroactiveAssessmentAlterationIncluded
    (retroactiveToRelevantEndpointOrEarlier supplementOrRefundAffectsCurrentFinancialReport : Prop)
      : Prop :=
  retroactiveToRelevantEndpointOrEarlier ∧ supplementOrRefundAffectsCurrentFinancialReport

/-- F-2.1 s. 261.5.15. Scaling by the comparative factor. -/
def standardizedRateDivisorComplies
    (scaledDivisor baseValue comparativeFactorNumerator factorDenominator : Nat) : Prop :=
  0 < factorDenominator ∧ scaledDivisor * factorDenominator = baseValue * comparativeFactorNumerator

/-- F-2.1 s. 261.5.16. Ordinary grouping of taxable entries. -/
def ordinaryNonResidentialAssessmentValueEligible (taxableRollValue inSection24431Group : Prop) : Prop :=
  taxableRollValue ∧ inSection24431Group

/-- F-2.1 s. 261.5.17. Fixed 40% and 20% routes for the two named cases only. -/
def fixedNonResidentialWeightPercent
    (section24451FirstParagraphSubpara1 : Bool) : Nat := if section24451FirstParagraphSubpara1 then
      40 else 20

/-- F-2.1 s. 261.5.18. Adjusted-value rule with first-year-only special roll.. -/
def nonResidentialAdjustedValueRequired
    (rollYear : Nat) (averagingMeasureApplies eligibleTaxableUnit section72SecondParagraphYear :
      Prop) : Prop :=
  averagingMeasureApplies ∧ eligibleTaxableUnit ∧ (rollYear = 1 ∨ (rollYear = 2 ∧ ¬
    section72SecondParagraphYear))

/-- F-2.1 s. 261.5.19. Budget basis and averaging for projection.. -/
def projectedNonResidentialAssessmentInputsComply
    (valuesUsedForAdoptedGeneralPropertyTaxBudget applicableAveragingTakenIntoAccount : Prop) : Prop
      :=
  valuesUsedForAdoptedGeneralPropertyTaxBudget ∧ applicableAveragingTakenIntoAccount

/-- F-2.1 s. 262. Selected regulation authority. -/
def governmentMayRegulateSpecifiedSection255Increase (increasesPercentageIn255Para2_3_4 : Prop) : Prop :=
  increasesPercentageIn255Para2_3_4

/-- F-2.1 s. 263. Selected authority over roll form, content and preparation. -/
def ministerMayRegulateAssessmentRoll (concernsRollFormContentOrPreparation : Prop) : Prop :=
  concernsRollFormContentOrPreparation

/-- F-2.1 s. 263.0.1. Appropriateness standard. -/
def assessmentCostTechniqueComplies
    (usesCostApproach : Prop) (techniquesMostAppropriateToUnit : Prop) : Prop :=
  usesCostApproach → techniquesMostAppropriateToUnit

/-- F-2.1 s. 263.1. Permitted bases for variation in regulations under sections 262 and 263. -/
def authorizedRegulatoryVariationBasis
    (fiscalYearOfRoll municipalApplicationOfQualifyingMeasure : Prop) : Prop :=
  fiscalYearOfRoll ∨ municipalApplicationOfQualifyingMeasure

/-- F-2.1 s. 263.2. Tariff, payment method and cap. -/
def assessmentReviewFeeBylawComplies
    (responsibleMunicipalBody bylawRequiresFeeOnFiling prescribesTariff includesElectronicPayment
      capRespected : Prop) : Prop :=
  responsibleMunicipalBody ∧ bylawRequiresFeeOnFiling ∧ prescribesTariff ∧ includesElectronicPayment
    ∧ capRespected

/-- F-2.1 s. 264. Reciprocity of median and factor. -/
def comparativeFactorIsInverse
    (medianNumerator medianDenominator factorNumerator factorDenominator : Nat) : Prop :=
  0 < medianNumerator ∧ 0 < medianDenominator ∧ 0 < factorDenominator ∧ medianNumerator *
    factorNumerator = medianDenominator * factorDenominator

/-- F-2.1 s. 265. Territorial prosecutorial authority. -/
def municipalTaxationPenalProceedingsAvailable
    (offenceUnderAct offenceInMunicipalTerritory : Prop) : Prop :=
  offenceUnderAct ∧ offenceInMunicipalTerritory

end QuebecLaw.MunicipalTaxation.Provisions641To680

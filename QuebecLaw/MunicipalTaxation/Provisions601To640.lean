namespace QuebecLaw.MunicipalTaxation.Provisions601To640


/-- Section 253.39. Reapply section 253.38 after a relevant opening or prior closing value changes. -/
def firstYearReapplyGate
    (afterInitialApplication rollOrPriorRollAltered affectsRelevantOpeningOrClosingValue : Prop) : Prop :=
  afterInitialApplication ∧ rollOrPriorRollAltered ∧ affectsRelevantOpeningOrClosingValue

/-- Section 253.40. First-year replacement abatement amount with statutory zero floor and pre-scaled exact inputs. -/
def firstYearReplacementAmount
    (rate openingValue amendedValue taxMaximum replacement : Int) : Prop :=
  replacement = max 0 (rate * min openingValue amendedValue - taxMaximum)

/-- Section 253.41. Exact signed first-year proration relation. -/
def firstYearProratedAdjustment
    (newAmount priorAmount daysEffective fiscalYearDays adjusted : Int) : Prop :=
  0 < fiscalYearDays ∧ adjusted * fiscalYearDays = (newAmount - priorAmount) * daysEffective

/-- Section 253.42. Special rule for a disappearing unit combined whole with another whole unit, subject to qualifying existence. -/
def firstYearWholeMergerGate
    (unitCeases wholeUnitsCombined requiredFirstYearExistence : Prop) : Prop :=
  unitCeases ∧ wholeUnitsCombined ∧ requiredFirstYearExistence

/-- Section 253.43. Positive difference for second-year abatement using lesser of two January 1 values. -/
def secondYearAbatementDifference
    (rate firstOpeningValue secondOpeningValue secondTaxMaximum : Int) : Prop :=
  0 < rate * min firstOpeningValue secondOpeningValue - secondTaxMaximum

/-- Section 253.44. Reapply second-year abatement rules after an alteration affecting a statutory reference-date value. -/
def secondYearReapplyGate
    (afterInitialApplication relevantRollAltered affectsValueOnRelevantReferenceDate : Prop) : Prop :=
  afterInitialApplication ∧ relevantRollAltered ∧ affectsValueOnRelevantReferenceDate

/-- Section 253.45. Replace second-year abatement from midyear effective date if the amount changes. -/
def secondYearWithinYearReplacementGate
    (affectsTaxableValue alterEffectiveAfterJanuary1WithinSecondYear amountChanges : Prop) : Prop :=
  affectsTaxableValue ∧ alterEffectiveAfterJanuary1WithinSecondYear ∧ amountChanges

/-- Section 253.46. Exact signed second-year proration relation. -/
def secondYearProratedAdjustment
    (newAmount priorAmount daysEffective fiscalYearDays adjusted : Int) : Prop :=
  0 < fiscalYearDays ∧ adjusted * fiscalYearDays = (newAmount - priorAmount) * daysEffective

/-- Section 253.47. Special treatment of disappearing unit and whole-unit combination subject to reference-date existence. -/
def secondYearWholeMergerGate
    (unitCeases wholeUnitsCombined requiredSecondYearExistence : Prop) : Prop :=
  unitCeases ∧ wholeUnitsCombined ∧ requiredSecondYearExistence

/-- Section 253.48. Enumerates special valuation provisions within the abatement rules. -/
def specialTaxableValueUnitWithinAbatementRules
    (valueUnder211 valueUnder231_1 valueUnder231_2 valueUnder231_4 : Prop) : Prop :=
  valueUnder211 ∨ valueUnder231_1 ∨ valueUnder231_2 ∨ valueUnder231_4

/-- Section 253.49. Abatement extension to qualifying non-taxable unit subject to qualifying substitute payment. -/
def nonTaxableAbatementApplicationGate
    (nonTaxableUnit coveredSubstitutePayment : Prop) : Prop :=
  nonTaxableUnit ∧ coveredSubstitutePayment

/-- Section 253.50. Taxability increase alone does not trigger abatement unless section 253.49 case. -/
def newTaxabilityIncreaseExcluded
    (nonTaxableBecomesTaxable exceptionUnder253_49 : Prop) : Prop :=
  nonTaxableBecomesTaxable ∧ ¬ exceptionUnder253_49

/-- Section 253.51. First or qualified second year only and bar where section 253.27 resolution applies. -/
def surchargeYearGate
    (rollYear : Nat) (firstYearBylaw conflictingResolution : Prop) : Prop :=
  ¬ conflictingResolution ∧ (rollYear = 1 ∨ (rollYear = 2 ∧ firstYearBylaw))

/-- Section 253.52. Surcharge by-law identifies eligible tax and fixes a reduction threshold of at least ten percent. -/
def surchargeBylawScopeGate
    (specifiesEligibleTax : Prop) (reductionThresholdPercent : Nat) : Prop :=
  specifiesEligibleTax ∧ 10 ≤ reductionThresholdPercent

/-- Section 253.53. Five mandatory categories of rules for surcharge by-law. -/
def surchargeBylawRuleContents
    (comparison marketOnlyReduction wholeUnitCombination alteredValueTiming applicationMethod : Prop) : Prop :=
  comparison ∧ marketOnlyReduction ∧ wholeUnitCombination ∧ alteredValueTiming ∧ applicationMethod

/-- Section 253.54. Gate for local municipality’s three-rate option for eligible designated tax. -/
def threeRateAlternativeSelected
    (localMunicipality designatesTax withinEligibleYear : Prop) : Prop :=
  localMunicipality ∧ designatesTax ∧ withinEligibleYear

/-- Section 253.54.1. Non-residential rate requires absence of industrial rate; basic rate requires absence of forest and agricultural rates. -/
def specialDesignationCategoryGate
    (nonResidentialRate industrialRate forestRate agriculturalRate : Bool) : Prop :=
  if nonResidentialRate then industrialRate = false else forestRate = false ∧ agriculturalRate = false

/-- Section 253.55. When applicable, second year reuses first-year percentage levels. -/
def secondYearUsesFirstYearLevels
    (secondYearApplies : Prop) : Prop :=
  secondYearApplies

/-- Section 253.56. Comparison input detects an increase across adjacent roll reference dates. -/
def rawRollValueVariation
    (priorDayValue effectiveDayValue : Int) : Prop :=
  priorDayValue < effectiveDayValue

/-- Section 253.57. Median-level variations and newly appearing units other than specified whole combinations. -/
def medianClassGate
    (variationWithinMedian newOnRoll wholeCombinationException : Prop) : Prop :=
  variationWithinMedian ∨ (newOnRoll ∧ ¬ wholeCombinationException)

/-- Section 253.58. New combined unit enters common class of its whole constituent units. -/
def mergedUnitRetainsConstituentClass
    (newUnitFromWholeCombination constituentsAllSameClass : Prop) : Prop :=
  newUnitFromWholeCombination ∧ constituentsAllSameClass

/-- Section 253.59. Lower class pays higher rate and higher class pays lower rate than median. -/
def threeClassRateOrdering
    (lowerClassRate medianClassRate higherClassRate : Nat) : Prop :=
  higherClassRate < medianClassRate ∧ medianClassRate < lowerClassRate

/-- Section 253.60. Enumerated valuation units in three-rate framework. -/
def specialValuationThreeRateScope
    (valueUnder211 valueUnder231_1 valueUnder231_2 valueUnder231_4 : Prop) : Prop :=
  valueUnder211 ∨ valueUnder231_1 ∨ valueUnder231_2 ∨ valueUnder231_4

/-- Section 253.61. Three-rate framework extends to qualifying non-taxable cases. -/
def nonTaxableThreeRateScope
    (nonTaxable qualifiedRealEstateTaxPayment : Prop) : Prop :=
  nonTaxable ∧ qualifiedRealEstateTaxPayment

/-- Section 253.62. Exclusion when unit becomes non-taxable at roll commencement, subject to section 253.61. -/
def newNonTaxableUnitExcluded
    (becomesNonTaxableAtRollStart appliesUnder253_61 : Prop) : Prop :=
  becomesNonTaxableAtRollStart ∧ ¬ appliesUnder253_61

/-- Section 254. Location and section 255 coverage conditions on payment. -/
def governmentPaymentCoverage
    (immovableInMunicipality coveredBy255 : Prop) : Prop :=
  immovableInMunicipality ∧ coveredBy255

/-- Section 254.1. Separate statement and timely demand prerequisites. -/
def governmentPaymentFilingGate
    (statementRoute statementSentWithTaxTotal timelyDemandOnSuppliedForm : Prop) : Prop :=
  (statementRoute → statementSentWithTaxTotal) ∧ (¬ statementRoute → timelyDemandOnSuppliedForm)

/-- Section 255. Base route equates payment with municipal property taxes for qualifying owners subject to statutory exceptions. -/
def firstParagraphBaseAmount
    (coveredOwner statutoryExceptionApplies : Prop) (amount hypotheticalPropertyTax : Nat) : Prop :=
  coveredOwner ∧ ¬ statutoryExceptionApplies ∧ amount = hypotheticalPropertyTax

/-- Section 255.1. Mixed assessment unit requires apportioned calculation information on roll. -/
def mixedUnitRollInformationRequired
    (containsEligibleImmovable containsOtherImmovable : Prop) : Prop :=
  containsEligibleImmovable ∧ containsOtherImmovable

/-- Section 255.2. Treat eligible ownership part under section 255.1 subject to same-computation-group exception. -/
def coOwnershipAllocationGate
    (severalOwners notAllOwnersCoveredByProvision allOwnersCoveredBySameGroup : Prop) : Prop :=
  severalOwners ∧ notAllOwnersCoveredByProvision ∧ ¬ allOwnersCoveredBySameGroup

/-- Section 256. Regulatory power to list immovables in or excluded from section 255 categories. -/
def mayListImmovableCategoriesByRegulation
    (under262_2 includedOrExcluded255Category : Prop) : Prop :=
  under262_2 ∧ includedOrExcluded255Category

/-- Section 257. First paragraph section 255 payment substitutes for municipal property tax. -/
def firstParagraphPaymentInLieuOfPropertyTax
    (governmentPayment coveredByFirstParagraph255 : Prop) : Prop :=
  governmentPayment ∧ coveredByFirstParagraph255

/-- Section 258. Two excluded lessee or occupant routes for ordinary section 254–257 payment. -/
def ordinaryGovernmentPaymentExcluded
    (occupantOrLesseePaysUnder208 exemptUnder210 paymentUnder210SecondParagraph : Prop) : Prop :=
  occupantOrLesseePaysUnder208 ∨ (exemptUnder210 ∧ paymentUnder210SecondParagraph)

/-- Section 261. Below-threshold eligibility condition for regulated equalization measure. -/
def equalizationMeasureBelowThreshold
    (measure prescribedThreshold : Nat) : Prop :=
  measure < prescribedThreshold

/-- Section 261.1. Total across eight operative statutory components, with paragraph 6 repealed in both archives. -/
def standardizedMunicipalPropertyValue
    (taxable section208 section210 assistanceProgram section255First section261_3 ministerialPart capitalized222 total : Nat) : Prop :=
  total = taxable + section208 + section210 + assistanceProgram + section255First + section261_3 + ministerialPart + capitalized222

/-- Section 261.2. Exact value times roll factor relation. -/
def standardizedRollValueRelation
    (rollValue factorNumerator factorDenominator value : Nat) : Prop :=
  0 < factorDenominator ∧ value * factorDenominator = rollValue * factorNumerator

/-- Section 261.3. Proration by ratio of in-lieu payment to hypothetical property tax for last fully paid fiscal year. -/
def nonTaxableStandardizedPartRelation
    (fullPayment hypotheticalTax standardizedValue attributedPart : Nat) : Prop :=
  0 < hypotheticalTax ∧ attributedPart * hypotheticalTax = standardizedValue * fullPayment


end QuebecLaw.MunicipalTaxation.Provisions601To640

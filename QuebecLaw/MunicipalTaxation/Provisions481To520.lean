namespace QuebecLaw.MunicipalTaxation.Provisions481To520

/-- F-2.1, s. 244.51. -/
def localRailwayYardRateNumerator (nonResidentialRate basicRate : Nat) : Nat :=
  40 * nonResidentialRate + 60 * basicRate

/-- F-2.1, s. 244.52. -/
def longTermCareRateNumerator (nonResidentialRate basicRate : Nat) : Nat :=
  20 * nonResidentialRate + 80 * basicRate

/-- F-2.1, s. 244.53. -/
def nonResidentialClassWeightPerThousand (classIndex : Fin 12) : Nat :=
  #[1, 5, 10, 30, 60, 120, 220, 400, 600, 850, 1000, 1000][classIndex.val]!

/-- F-2.1, s. 244.54. -/
def industrialAreaClass (industrialArea nonResidentialArea : Nat) : Option Nat :=
  if nonResidentialArea = 0 ∨ nonResidentialArea < industrialArea then none else if 4 * industrialArea < nonResidentialArea then some 1 else if 4 * industrialArea < 3 * nonResidentialArea then some 2 else some 3

/-- F-2.1, s. 244.55. -/
def classTwoIndustrialRateNumerator (industrialRate nonResidentialRate : Nat) : Nat :=
  industrialRate + nonResidentialRate

/-- F-2.1, s. 244.56. -/
def mixedClassThreeIndustrialComponentNumerator
    (industrialRate nonResidentialWeightPerThousand : Nat) : Nat :=
  industrialRate * nonResidentialWeightPerThousand

/-- F-2.1, s. 244.57. -/
def nonResidentialServicedVacantCombinedRate (nonResidentialRate vacantRate basicRate : Int) : Int :=
  nonResidentialRate + (vacantRate - basicRate)

/-- F-2.1, s. 244.58. -/
def propertyTaxRateReferenceUsesApplicableCombination
    (outsideDivision contextAllows section253point59Override : Prop) : Prop :=
  outsideDivision ∧ contextAllows ∧ ¬ section253point59Override

/-- F-2.1, s. 244.59. -/
def nonResidentialAbatementBylawAvailable (specificRateFixed coveredUnitGroup : Prop) : Prop :=
  specificRateFixed ∧ coveredUnitGroup

/-- F-2.1, s. 244.60. -/
def abatementBylawMinimumContents
    (termsDefined calculationRulesFiled conditionsAndAdjustmentRulesPrescribed : Prop) : Prop :=
  termsDefined ∧ calculationRulesFiled ∧ conditionsAndAdjustmentRulesPrescribed

/-- F-2.1, s. 244.61. -/
def abatementVacancyDaysCanBePrescribed (vacancyThresholdInBylaw : Prop) : Prop :=
  vacancyThresholdInBylaw

/-- F-2.1, s. 244.62. -/
def occupancyChangeNoticeTimely
    (daysElapsed : Nat) (agreedAlternativeDeadline compliesWithAgreedAlternativeDeadline : Prop) : Prop :=
  (¬ agreedAlternativeDeadline ∧
    daysElapsed ≤ 30) ∨ (agreedAlternativeDeadline ∧ compliesWithAgreedAlternativeDeadline)

/-- F-2.1, s. 244.63. -/
def abatementCalculationDisclosureSatisfied
    (ruleInformationGiven unitDataCommunicated : Prop) : Prop :=
  ruleInformationGiven ∧ unitDataCommunicated

/-- F-2.1, s. 244.64. -/
def paymentInLieuTreatedAsTax (nonTaxableUnit qualifyingPaymentInLieuDue : Prop) : Prop :=
  nonTaxableUnit ∧ qualifyingPaymentInLieuDue

/-- F-2.1, s. 244.64.1. -/
def nonResidentialSubcategoryAuthority
    (localMunicipality purposeOfMultipleSpecificRates referenceSubcategoryIncluded divisionCompliant : Prop) : Prop :=
  localMunicipality ∧
    purposeOfMultipleSpecificRates ∧ referenceSubcategoryIncluded ∧ divisionCompliant

/-- F-2.1, s. 244.64.1.1. -/
def nonResidentialIntentResolutionTimely (beforeRollDeposit noLaterThanPriorSep15 : Prop) : Prop :=
  beforeRollDeposit ∧ noLaterThanPriorSep15

/-- F-2.1, s. 244.64.1.2. -/
def nonResidentialDivisionResolutionTimingSatisfied
    (adoptedBeforeDeposit amendedOrRepealedAfterDeposit : Prop) : Prop :=
  adoptedBeforeDeposit ∧ ¬ amendedOrRepealedAfterDeposit

/-- F-2.1, s. 244.64.2. -/
def nonResidentialCriterionPermitted
    (characteristicOfNonResidentialRollImmovable usesLocation usesValue : Prop) : Prop :=
  characteristicOfNonResidentialRollImmovable ∧ ¬ usesLocation ∧ ¬ usesValue

/-- F-2.1, s. 244.64.3. -/
def industrialUnitJoinsReferenceSubcategory
    (wouldBeIndustrialWithSpecificRate industrialRateActuallyExists : Prop) : Prop :=
  wouldBeIndustrialWithSpecificRate ∧ ¬ industrialRateActuallyExists

/-- F-2.1, s. 244.64.4. -/
def nonResidentialSubcategoryIdentificationRule
    (adaptedSection57point1point1Satisfied : Prop) : Prop :=
  adaptedSection57point1point1Satisfied

/-- F-2.1, s. 244.64.5. -/
def nonResidentialSubcategoryRateAvailable
    (resolutionInForce applicableFiscalYear determinedSubcategory : Prop) : Prop :=
  resolutionInForce ∧ applicableFiscalYear ∧ determinedSubcategory

/-- F-2.1, s. 244.64.6. -/
def nonReferenceSubcategoryRateInRange (rate referenceRate : Nat) : Prop :=
  666 * referenceRate ≤ 1000 * rate ∧ 1000 * rate ≤ 1333 * referenceRate

/-- F-2.1, s. 244.64.7. -/
def nonResidentialSubcategoryOrdinaryRateRule
    (incorporatedRuleApplies afterRequiredAdaptation : Prop) : Prop :=
  incorporatedRuleApplies ∧ afterRequiredAdaptation

/-- F-2.1, s. 244.64.8. -/
def nonResidentialCategoryReferenceExtends (statutoryReference establishedSubcategory : Prop) : Prop :=
  statutoryReference ∧ establishedSubcategory

/-- F-2.1, s. 244.64.8.1. -/
def residentialSubcategoryAuthority
    (localMunicipality purposeOfMultipleRates compliantDivision residualSubcategoryIncluded : Prop) : Prop :=
  localMunicipality ∧ purposeOfMultipleRates ∧ compliantDivision ∧ residualSubcategoryIncluded

/-- F-2.1, s. 244.64.8.2. -/
def residentialIntentResolutionTimely (beforeRollDeposit noLaterThanPriorSep15 : Prop) : Prop :=
  beforeRollDeposit ∧ noLaterThanPriorSep15

/-- F-2.1, s. 244.64.8.3. -/
def residentialDivisionResolutionTimingSatisfied
    (adoptedBeforeDeposit amendedOrRepealedAfterDeposit : Prop) : Prop :=
  adoptedBeforeDeposit ∧ ¬ amendedOrRepealedAfterDeposit

/-- F-2.1, s. 244.64.8.4. -/
def residentialSubcategoryCriterionPermitted
    (characteristicOfResidentialRollImmovable usesLocation usesValue : Prop) : Prop :=
  characteristicOfResidentialRollImmovable ∧ ¬ usesLocation ∧ ¬ usesValue

/-- F-2.1, s. 244.64.8.5. -/
def ordinaryResidualSubcategoryCapturesUnratedUnits
    (otherSubcategoryRateExists belongsOnlyToSubcategoriesWithoutSpecificRate : Prop) : Prop :=
  otherSubcategoryRateExists ∧ belongsOnlyToSubcategoriesWithoutSpecificRate

/-- F-2.1, s. 244.64.8.6. -/
def residentialSubcategoryNoticeSatisfied
    (subcategoryApplicable noticeHasCategoryAndRequiredInformation : Prop) : Prop :=
  subcategoryApplicable → noticeHasCategoryAndRequiredInformation

/-- F-2.1, s. 244.64.8.7. -/
def residentialSubcategoryRateAvailable
    (resolutionInForce applicableFiscalYear determinedSubcategory : Prop) : Prop :=
  resolutionInForce ∧ applicableFiscalYear ∧ determinedSubcategory

/-- F-2.1, s. 244.64.8.8. -/
def nonResidualResidentialRateInRange (rate basicRate : Nat) : Prop :=
  666 * basicRate ≤ 1000 * rate ∧ 1000 * rate ≤ 1333 * basicRate

/-- F-2.1, s. 244.64.8.9. -/
def residentialSubcategoryIncorporatedRateRule (listedProvision adaptedRuleApplicable : Prop) : Prop :=
  listedProvision ∧ adaptedRuleApplicable

/-- F-2.1, s. 244.64.8.10. -/
def residualCategoryReferenceExtends
    (statutoryResidualCategoryReference appropriateEstablishedSubcategory : Prop) : Prop :=
  statutoryResidualCategoryReference ∧ appropriateEstablishedSubcategory

/-- F-2.1, s. 244.64.9. -/
def secondHigherRateWithinCaps (firstRate secondRate basicRate applicableCoefficient : Nat) : Prop :=
  firstRate < secondRate ∧
    1000 * secondRate ≤ 1333 * firstRate ∧ secondRate ≤ basicRate * applicableCoefficient

/-- F-2.1, s. 244.64.10. -/
def sectorDivisionAuthority
    (localMunicipality generalPropertyTaxPurpose divisionCompliant : Prop) : Prop :=
  localMunicipality ∧ generalPropertyTaxPurpose ∧ divisionCompliant

/-- F-2.1, s. 244.64.10.1. -/
def sectorIntentResolutionTimely (beforeRollDeposit noLaterThanPriorSep15 : Prop) : Prop :=
  beforeRollDeposit ∧ noLaterThanPriorSep15

/-- F-2.1, s. 244.64.11. -/
def sectorResolutionTimingSatisfied
    (adoptedBeforeDeposit amendedOrRepealedAfterDeposit : Prop) : Prop :=
  adoptedBeforeDeposit ∧ ¬ amendedOrRepealedAfterDeposit

/-- F-2.1, s. 244.64.12. -/
def sectorRateWithinStandardizedBounds (rate standardizedRate : Nat) : Prop :=
  666 * standardizedRate ≤ 1000 * rate ∧ 1000 * rate ≤ 1333 * standardizedRate

/-- F-2.1, s. 244.64.13. -/
def standardizedSectorRateFraction (sectorRateAndValue : List (Nat × Nat)) : Option (Nat × Nat) :=
  let totalValue := (sectorRateAndValue.map Prod.snd).sum; if totalValue = 0 then none else some ((sectorRateAndValue.map (fun pair => pair.1 * pair.2)).sum, totalValue)

end QuebecLaw.MunicipalTaxation.Provisions481To520

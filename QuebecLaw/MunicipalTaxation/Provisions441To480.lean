namespace QuebecLaw.MunicipalTaxation.Provisions441To480

/-- F-2.1 s. 244.29. Multiple rates by assessment category and fiscal year, subject to division.. -/
def multipleGeneralPropertyRatesAllowed
    (localMunicipality ratesDifferByAssessmentCategory compliesWithDivision : Prop) : Prop :=
  localMunicipality ∧ ratesDifferByAssessmentCategory ∧ compliesWithDivision

inductive PropertyCategory where
  | nonResidential
  | industrial
  | servicedVacant
  | forest
  | agricultural
  | residual
  deriving DecidableEq

/-- F-2.1 s. 244.30. Six categories as a closed enumeration. -/
def statutoryPropertyCategory
    (category : PropertyCategory) : Prop := category ∈ [.nonResidential, .industrial,
      .servicedVacant, .forest, .agricultural, .residual]

/-- F-2.1 s. 244.31. Group inclusion and exclusion gate. -/
def nonResidentialGroupCoreEligibility
    (hasNonResidentialOrQualifyingTouristProperty statutoryExclusion : Prop) : Prop :=
  hasNonResidentialOrQualifyingTouristProperty ∧ ¬ statutoryExclusion

/-- Assign an ordinal to each statutory class using its exact threshold. -/
def classifyNonResidentialShare (part total : Nat) : Option Nat :=
  if total = 0 ∨ total < part then none
  else if 1000 * part < 5 * total then some 1
  else if 1000 * part < 10 * total then some 2
  else if 1000 * part < 20 * total then some 3
  else if 1000 * part < 40 * total then some 4
  else if 1000 * part < 80 * total then some 5
  else if 1000 * part < 150 * total then some 6
  else if 1000 * part < 300 * total then some 7
  else if 1000 * part < 500 * total then some 8
  else if 1000 * part < 700 * total then some 9
  else if 1000 * part < 950 * total then some 10
  else if part < total then some 11
  else some 12

/-- F-2.1 s. 244.32. Twelve percentage classes for ordinary valid shares. -/
def nonResidentialValueClassIndex
    (nonResidentialTaxableValue totalTaxableValue : Nat) : Option Nat := classifyNonResidentialShare
      nonResidentialTaxableValue totalTaxableValue

/-- F-2.1 s. 244.33. Tax category excludes specified industrial units where industrial-specific rate exists.. -/
def nonResidentialTaxCategoryIncludes
    (belongsToNonResidentialGroup industrialSpecificRateExists coveredBy24434Para1Subpara1 : Prop) :
      Prop :=
  belongsToNonResidentialGroup ∧ ¬ (industrialSpecificRateExists ∧ coveredBy24434Para1Subpara1)

/-- F-2.1 s. 244.34. Single- and multi-occupant routes. -/
def industrialPropertyCategoryIncludes
    (soleOccupancyMainlyIndustrial severalOccupantsWithMainlyIndustrialPremises : Prop) : Prop :=
  soleOccupancyMainlyIndustrial ∨ severalOccupantsWithMainlyIndustrialPremises

/-- F-2.1 s. 244.36. No building or strictly less than 10% building value. -/
def servicedVacantBuildingValueTest (buildingValue landValue : Nat) (noBuilding : Prop) : Prop :=
  noBuilding ∨ 10 * buildingValue < landValue

/-- F-2.1 s. 244.36.0.1. Registered forest land with linked agricultural exclusion. -/
def forestPropertyPartInCategory
    (qualifyingRegisteredForestArea nonTimberHarvestAndRegisteredAgriculturalOperation : Prop) :
      Prop :=
  qualifyingRegisteredForestArea ∧ ¬ nonTimberHarvestAndRegisteredAgriculturalOperation

/-- F-2.1 s. 244.36.1. Registered agricultural land, excluding forest category. -/
def agriculturalPropertyPartInCategory
    (registeredAgriculturalOperation forestCategoryLand : Prop) : Prop :=
  registeredAgriculturalOperation ∧ ¬ forestCategoryLand

/-- F-2.1 s. 244.37. Ordinary residual route with statutory exclusion. -/
def ordinaryResidualCategoryRoute
    (rateForOtherCategoryExists belongsToAnyOtherCategoryWithSpecificRate specialResidualExclusion :
      Prop) : Prop :=
  rateForOtherCategoryExists ∧ ¬ belongsToAnyOtherCategoryWithSpecificRate ∧ ¬ specialResidualExclusion

/-- F-2.1 s. 244.38. Basic rate governs residual category.. -/
def residualPropertyRate (basicRate : Nat) : Nat := basicRate

/-- F-2.1 s. 244.39. Minimum basic rate and coefficient ceiling. -/
def nonResidentialRateWithinLimits (rate basicRate coefficientHundredths : Nat) : Prop :=
  basicRate ≤ rate ∧ 100 * rate ≤ basicRate * coefficientHundredths

/-- F-2.1 s. 244.40. Default 4.1 and 4.4 coefficients in hundredths. -/
def ordinaryNonResidentialCoefficient
    (population : Nat) (includedInAgglomerationOver5000 : Bool) : Nat := if population < 5000 ∧
      !includedInAgglomerationOver5000 then 410 else 440

/-- F-2.1 s. 244.43. Industrial rate floors and ceilings. -/
def industrialRateWithinLimits
    (rate basicRate nonResidentialRateForFloor nonResidentialRateForCeiling coefficientHundredths :
      Nat) (nonResidentialSpecificRateExists : Prop) : Prop :=
  nonResidentialSpecificRateExists ∧ basicRate ≤ rate ∧ 666 * nonResidentialRateForFloor ≤ 1000 *
    rate ∧ 1000 * rate ≤ 1333 * nonResidentialRateForCeiling ∧ 100 * rate ≤ basicRate *
    coefficientHundredths

/-- F-2.1 s. 244.44. Default 4.5 and 5 coefficients in hundredths. -/
def ordinaryIndustrialCoefficient
    (population : Nat) (includedInAgglomerationOver5000 : Bool) : Nat := if population < 5000 ∧
      !includedInAgglomerationOver5000 then 450 else 500

/-- F-2.1 s. 244.49. Inclusive basic-rate floor and fourfold ceiling.. -/
def servicedVacantLandRateWithinLimits (rate basicRate : Nat) : Prop :=
  basicRate ≤ rate ∧ rate ≤ 4 * basicRate

/-- F-2.1 s. 244.49.0.1. Exact 66.6% floor and basic-rate ceiling.. -/
def agriculturalRateWithinLimits (rate basicRate : Nat) : Prop :=
  666 * basicRate ≤ 1000 * rate ∧ rate ≤ basicRate

/-- F-2.1 s. 244.49.0.5. Same percentage and ceiling as agricultural rate.. -/
def forestRateWithinLimits (rate basicRate : Nat) : Prop :=
  agriculturalRateWithinLimits rate basicRate

/-- F-2.1 s. 244.49.1. Hypothetical rate option in transition. -/
def hypotheticalAmalgamatedRateMayBeUsed
    (amalgamated charterMandatesOrAuthorizesDifferentRates ratesDifferInAuthorizedTransitionalYear :
      Prop) : Prop :=
  amalgamated ∧ charterMandatesOrAuthorizesDifferentRates ∧ ratesDifferInAuthorizedTransitionalYear

/-- F-2.1 s. 244.50. Ordinary fiscal-year rate application, subject to section exceptions. -/
def categoryFiscalRateApplies (yearAndCategoryMatch : Prop) : Prop :=
  yearAndCategoryMatch

end QuebecLaw.MunicipalTaxation.Provisions441To480

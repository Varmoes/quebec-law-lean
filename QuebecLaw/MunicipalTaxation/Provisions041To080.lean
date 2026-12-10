namespace QuebecLaw.MunicipalTaxation.Provisions041To080

/-- F-2.1 s. 29. Contract continuity after withdrawal with qualifying replacement. -/
def assessorContractMayContinueAfterWithdrawal
    (corporateOrPartnershipAssessor designatedPersonsRightWithdrawn
      qualifiedReplacementProperlyDesignated : Prop) : Prop :=
  corporateOrPartnershipAssessor ∧ designatedPersonsRightWithdrawn ∧ qualifiedReplacementProperlyDesignated

/-- F-2.1 s. 30. Oath before office and authorized organizational representative.. -/
def assessorOathComplies
    (beforeOffice beforeBodyClerk impartialityAndLegalitySworn organizationAssessor
      authorizedIndividualSwore : Prop) : Prop :=
  beforeOffice ∧ beforeBodyClerk ∧ impartialityAndLegalitySworn ∧ (organizationAssessor →
    authorizedIndividualSwore)

/-- F-2.1 s. 31. Entry scope subject to Division IV.. -/
def immovableEntryRequired (inMunicipalTerritory divisionIVException : Prop) : Prop :=
  inMunicipalTerritory ∧ ¬ divisionIVException

/-- F-2.1 s. 32. Three alternative building entry triggers. -/
def buildingEntryRequired
    (substantiallyCompleted substantiallyOccupiedForDestination
      twoYearsElapsedExcludingIrresistibleForce : Prop) : Prop :=
  substantiallyCompleted ∨ substantiallyOccupiedForDestination ∨ twoYearsElapsedExcludingIrresistibleForce

/-- F-2.1 s. 33. Immovables are listed by assessment unit.. -/
def immovableRollEntryFormComplies (enteredByAssessmentUnit : Prop) : Prop :=
  enteredByAssessmentUnit

/-- F-2.1 s. 34. Aggregation tests. -/
def assessmentUnitAggregationComplies
    (greatestEligibleAggregate effectiveCommonOwnership statutoryContiguity inUse singlePrimaryUse
      normallyTransfersOnlyAsWhole : Prop) : Prop :=
  greatestEligibleAggregate ∧ effectiveCommonOwnership ∧ statutoryContiguity ∧ (inUse →
    singlePrimaryUse) ∧ normallyTransfersOnlyAsWhole

/-- The person named on the roll for a unit under the ordinary s. 35 routes. -/
inductive AssessmentRollOwner where
  | parcelOwner
  | buildingOwner
  | immovableOwner
  deriving DecidableEq

/-- F-2.1 s. 35. Ordinary naming and public-body or no-land exceptions. -/
def assessmentUnitRollName (includesParcel publicBodyLandWithDistinctBuildingOwner : Bool) :
    AssessmentRollOwner :=
  if !includesParcel then .immovableOwner
  else if publicBodyLandWithDistinctBuildingOwner then .buildingOwner
  else .parcelOwner

/-- F-2.1 s. 36. Entry in succession name. -/
def unregisteredSuccessionRollEntryRequired (ownerDeceased transmissionNotRegistered : Prop) : Prop :=
  ownerDeceased ∧ transmissionNotRegistered

/-- F-2.1 s. 36.1. Maximum time between data accuracy verifications.. -/
def assessmentUnitDataVerificationTimely (elapsedYearsSinceVerification : Nat) : Prop :=
  elapsedYearsSinceVerification ≤ 9

/-- F-2.1 s. 37. Application prerequisites. -/
def railwayDivisionRequestComplies
    (railwayOperatorOwnedMunicipalImmovables filedBeforeMarch1PrecedingDeposit inLocalClerkOffice
      writtenUnitsAndReasons : Prop) : Prop :=
  railwayOperatorOwnedMunicipalImmovables ∧ filedBeforeMarch1PrecedingDeposit ∧ inLocalClerkOffice ∧
    writtenUnitsAndReasons

/-- F-2.1 s. 38. Separate units for distinct owners under registered deed. -/
def separatelyOwnedImmovablePartIsSeparateUnit
    (dividedImmovable distinctOwners registeredDeed : Prop) : Prop :=
  dividedImmovable ∧ distinctOwners ∧ registeredDeed

/-- F-2.1 s. 39. Registered surface right splits land below from surface right and area above. -/
def surfaceRightSplitRequired (surfaceRight registeredDeed : Prop) : Prop :=
  surfaceRight ∧ registeredDeed

/-- F-2.1 s. 40. Separate unit of former trailer and other immovables at its site.. -/
def trailerSiteSeparateUnit (formerlyTrailer nowImmovable distinctFromLandOwner : Prop) : Prop :=
  formerlyTrailer ∧ nowImmovable ∧ distinctFromLandOwner

/-- F-2.1 s. 41. Separate unit and owner entry under declaration. -/
def dividedCoownershipPartSeparateUnit
    (divisionUnderCivilCode1052 portionUnderDividedOwnership : Prop) : Prop :=
  divisionUnderCivilCode1052 ∧ portionUnderDividedOwnership

/-- F-2.1 s. 41.1. Wireless aggregate eligibility and public-body exclusion. -/
def wirelessStructureEligibleForAggregation
    (partOfSystem inMunicipalTerritory onAnotherOwnersImmovable publicBodyLand noOtherBuilding :
      Prop) : Prop :=
  partOfSystem ∧ inMunicipalTerritory ∧ onAnotherOwnersImmovable ∧ ¬ (publicBodyLand ∧ noOtherBuilding)

/-- F-2.1 s. 41.1.0.1. Pipeline aggregate scope, separate unit and public-body exclusion. -/
def pipelinePartEligibleForAggregation
    (componentMustBeEntered inMunicipalTerritory landHasDifferentOwner publicBodyLand
      noOtherBuilding : Prop) : Prop :=
  componentMustBeEntered ∧ inMunicipalTerritory ∧ landHasDifferentOwner ∧ ¬ (publicBodyLand ∧
    noOtherBuilding)

/-- F-2.1 s. 41.1.1. Separate building-site and remainder units. -/
def publicBodyParcelAssessmentSplitRequired
    (section34Unit publicBodyLand distinctBuildingOwner notUndividedCoownerOfLand partialSite :
      Prop) : Prop :=
  section34Unit ∧ publicBodyLand ∧ distinctBuildingOwner ∧ notUndividedCoownerOfLand ∧ partialSite

/-- F-2.1 s. 41.2. Mandatory split on different statutory names. -/
def rollNameConflictRequiresSeparateUnits
    (sections208_2_61GiveDifferentNamesForPartAndRemainder : Prop) : Prop :=
  sections208_2_61GiveDifferentNamesForPartAndRemainder

/-- F-2.1 s. 42. Actual value and overall proportionality. -/
def assessmentRollValueRuleComplies
    (eachUnitValueBasedOnActualValue overallProportionsTendToAgree : Prop) : Prop :=
  eachUnitValueBasedOnActualValue ∧ overallProportionsTendToAgree

/-- F-2.1 s. 43. Voluntary, reasonably informed market parties. -/
def freeMarketAssessmentSaleConditions
    (willingNeitherCompelled reasonablyInformedAboutConditionLikelyUseAndMarket : Prop) : Prop :=
  willingNeitherCompelled ∧ reasonablyInformedAboutConditionLikelyUseAndMarket

/-- F-2.1 s. 44. Hypothetical buyer/seller approach. -/
def hypotheticalOwnerPriceApplicable
    (unitUnlikelyToSellByAgreement justifiedSamePersonAsBuyerAndSeller section43Conditions : Prop) :
      Prop :=
  unitUnlikelyToSellByAgreement ∧ justifiedSamePersonAsBuyerAndSeller ∧ section43Conditions

/-- F-2.1 s. 45. Objective benefits or losses and impact on sale price.. -/
def assessmentPriceBenefitLossConsiderationComplies
    (objectiveLikelyBenefitsOrLossesConsideredForPrice : Prop) : Prop :=
  objectiveLikelyBenefitsOrLossesConsideredForPrice

/-- F-2.1 s. 45.1. Four housing exclusions from rights deeming. -/
def vendorDeemedToHoldLesseeRights
    (lowOrModestRental qualifyingPublicAgreement qualifyingOtherRentProgram housingBureauUnit :
      Prop) : Prop :=
  ¬ lowOrModestRental ∧ ¬ qualifyingPublicAgreement ∧ ¬ qualifyingOtherRentProgram ∧ ¬ housingBureauUnit

/-- F-2.1 s. 46. July 1 in the second fiscal year before the first roll year and distinct intervening-event condition rule. -/
def ordinaryAssessmentReferenceFiscalYear (firstRollFiscalYear : Nat) : Nat := firstRollFiscalYear - 2

/-- F-2.1 s. 46.1. Exception for population below 5,000 with a previously equilibrated roll.. -/
def assessorMustEquilibrateRoll
    (population : Nat) (inForceRollResultedFromEquilibration : Prop) : Prop :=
  5000 ≤ population ∨ ¬ inForceRollResultedFromEquilibration

/-- F-2.1 s. 47. Covered roadbeds outside excluded yards or buildings. -/
def specialRoadbedValuationApplies
    (railwayCompanyRoadbed qualifyingSharedInfrastructureRoadbed railwayRoadbedInYardOrBuilding :
      Prop) : Prop :=
  (railwayCompanyRoadbed ∨ qualifyingSharedInfrastructureRoadbed) ∧ ¬ railwayRoadbedInYardOrBuilding

/-- F-2.1 s. 48. Cross-multiplied valuation formula. -/
def roadbedValueSatisfiesFormula (value roadbedArea otherParcelAssessment municipalArea : Nat) : Prop :=
  0 < municipalArea ∧ value * municipalArea = roadbedArea * otherParcelAssessment

/-- F-2.1 s. 55. Taxable value and exemption entries. -/
def taxStatusRollEntryComplies
    (partlyTaxable exempt taxableValueEntered exemptionEntered : Prop) : Prop :=
  (partlyTaxable → taxableValueEntered) ∧ (exempt → exemptionEntered)

/-- F-2.1 s. 56. Identification of registered agricultural operations. -/
def registeredFarmUnitIdentificationComplies
    (qualifyingRegisteredAgriculturalOperation identified : Prop) : Prop :=
  qualifyingRegisteredAgriculturalOperation → identified

/-- F-2.1 s. 56.1. Identifies registered forest-area units.. -/
def registeredForestAreaUnitIdentificationComplies
    (forestAreaRegisteredUnder130 identified : Prop) : Prop :=
  forestAreaRegisteredUnder130 → identified

/-- F-2.1 s. 57.1.1. Exception allowing group or category entries for non-taxable units. -/
def nontaxableUnitCategoryEntryAllowed
    (coveredGroupOrCategory section208TaxOwed specifiedPaymentInLieuOwed : Prop) : Prop :=
  coveredGroupOrCategory ∧ (section208TaxOwed ∨ specifiedPaymentInLieuOwed)

/-- F-2.1 s. 57.2. Mandatory sector entry and external body cutoff. -/
def sectorRollEntryRequired
    (sectorResolutionAdopted municipalityAssesses authenticatedResolutionReceivedByCutoff : Prop) :
      Prop :=
  sectorResolutionAdopted ∧ (municipalityAssesses ∨ authenticatedResolutionReceivedByCutoff)

/-- F-2.1 s. 46. Use condition immediately after a qualifying intervening event. -/
def postEventConditionRequired (listedEventOccurredAfterOrdinaryReferenceDate : Prop) : Prop :=
  listedEventOccurredAfterOrdinaryReferenceDate

end QuebecLaw.MunicipalTaxation.Provisions041To080

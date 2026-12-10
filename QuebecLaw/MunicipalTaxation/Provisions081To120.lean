namespace QuebecLaw.MunicipalTaxation.Provisions081To120

/-- F-2.1, s. 57.3. -/
def unworkedAgriculturalLandIdentificationRequired
    (resolution suitableAndUnworked inQualifyingZone statutoryExclusion normallyTaxable section208TaxDue qualifyingPaymentInLieuDue : Prop) : Prop :=
  resolution ∧
    suitableAndUnworked ∧ inQualifyingZone ∧ ¬ statutoryExclusion ∧ (normallyTaxable ∨ section208TaxDue ∨ qualifyingPaymentInLieuDue)

/-- F-2.1, s. 58. -/
def assessmentLandArea
    (cadastre title : Option Nat) (cadastreDisagreesWithTitle : Bool) (differentOccupiedArea : Option Nat) : Option Nat :=
  differentOccupiedArea.orElse (fun _ => if cadastreDisagreesWithTitle then title else cadastre.orElse (fun _ => title))

/-- F-2.1, s. 61. -/
def partialAssessmentDetailSatisfied
    (ruleAppliesOnlyToPart statutoryNoDistinctionException valueFractionMarked distinctDetailsMarked partDelimited : Prop) : Prop :=
  (ruleAppliesOnlyToPart ∧
    ¬ statutoryNoDistinctionException) → valueFractionMarked ∧ distinctDetailsMarked ∧ partDelimited

/-- F-2.1, s. 62. -/
def assessmentRollRegulatoryDetailsSatisfied (allParagraph263OneDetailsIncluded : Prop) : Prop :=
  allParagraph263OneDetailsIncluded

/-- F-2.1, s. 63. -/
def publicInfrastructureOrdinaryRollExclusion
    (publiclyOwnedAdministeredOrManaged listedImmovable applicableException : Prop) : Prop :=
  publiclyOwnedAdministeredOrManaged ∧ listedImmovable ∧ ¬ applicableException

/-- F-2.1, s. 64. -/
def nonPublicOccupationEntryRequired
    (section63FirstParagraphAsset nonPublicOccupant fallsUnderItemsThreeOrFour publicRoadAndRailOverlapException : Prop) : Prop :=
  section63FirstParagraphAsset ∧
    nonPublicOccupant ∧ ¬ fallsUnderItemsThreeOrFour ∧ ¬ publicRoadAndRailOverlapException

/-- F-2.1, s. 64.1. -/
def regulatedPortMembersExcluded
    (publicBodyOwner regulatedWharfOrPortStructuralMember : Prop) : Prop :=
  publicBodyOwner ∧ regulatedWharfOrPortStructuralMember

/-- F-2.1, s. 64.2. -/
def stateDamExcluded (dam stateOwnsAdministersOrManages : Prop) : Prop :=
  dam ∧ stateOwnsAdministersOrManages

/-- F-2.1, s. 64.3. -/
def commercialWarehouseRobotExcluded
    (roboticDevice usedForCommercialWarehousing intendedForCommercialWarehousing : Prop) : Prop :=
  roboticDevice ∧ (usedForCommercialWarehousing ∨ intendedForCommercialWarehousing)

/-- F-2.1, s. 65. -/
def ordinaryIndustrialOrAgriculturalEquipmentExcluded
    (machineApparatusOrAccessory oilRefineryAsset usedOrIntendedForIndustrialProductionOrAgriculture : Prop) : Prop :=
  machineApparatusOrAccessory ∧
    ¬ oilRefineryAsset ∧ usedOrIntendedForIndustrialProductionOrAgriculture

/-- F-2.1, s. 65.1. -/
def oilRefineryAssetExcluded (withinBatteryLimits statutoryListedException : Prop) : Prop :=
  withinBatteryLimits ∧ ¬ statutoryListedException

/-- F-2.1, s. 66. -/
def gasDistributionImmovableExcluded
    (partOfDistributionToQuebecConsumers exceptionRequiresEntry : Prop) : Prop :=
  partOfDistributionToQuebecConsumers ∧ ¬ exceptionRequiresEntry

/-- F-2.1, s. 67. -/
def telecomEquipmentHousingExcluded
    (qualifyingTelecomSystem exclusivelyHousesEquipmentForActualSystemOperation switchingStation : Prop) : Prop :=
  qualifyingTelecomSystem ∧
    exclusivelyHousesEquipmentForActualSystemOperation ∧ ¬ switchingStation

/-- F-2.1, s. 68. -/
def electricalSystemWirelessStructureExcluded
    (wirelessStructure ownedBySystemOperator usedExclusivelyForSystemOperation : Prop) : Prop :=
  wirelessStructure ∧ ownedBySystemOperator ∧ usedExclusivelyForSystemOperation

/-- F-2.1, s. 70. -/
def ordinaryRollDepositSatisfied
    (signedByAuthorizedAssessorOrRepresentative atLocalClerkOffice withinAug15ThroughSep15 : Prop) : Prop :=
  signedByAuthorizedAssessorOrRepresentative ∧ atLocalClerkOffice ∧ withinAug15ThroughSep15

/-- F-2.1, s. 71. -/
def deferredRollDepositAuthorized
    (unableToDepositBeforeSep16 assessmentBodyFixesLaterDate noLaterThanNov1 : Prop) : Prop :=
  unableToDepositBeforeSep16 ∧ assessmentBodyFixesLaterDate ∧ noLaterThanNov1

/-- F-2.1, s. 71.1. -/
def definitiveRollAfterPreliminarySatisfied
    (preliminaryRoute signed deliveredToClerkByNov1 : Prop) : Prop :=
  preliminaryRoute → signed ∧ deliveredToClerkByNov1

/-- F-2.1, s. 72. -/
def priorRollFallbackRequired (newDepositCompliesWith70Or71Or71point1 : Prop) : Prop :=
  ¬ newDepositCompliesWith70Or71Or71point1

/-- F-2.1, s. 72.1. -/
def deemedThirdAssessmentRollYear
    (additionalYearUnder14Or14point1Or183 secondYearUnder72ParagraphTwo yearUnder72ParagraphThree : Prop) : Prop :=
  additionalYearUnder14Or14point1Or183 ∨ secondYearUnder72ParagraphTwo ∨ yearUnder72ParagraphThree

/-- F-2.1, s. 73. -/
def rollDepositNoticeSatisfied
    (daysAfterDeposit : Nat) (statesDepositAndPublicExamination : Prop) : Prop :=
  daysAfterDeposit ≤ 15 ∧ statesDepositAndPublicExamination

/-- F-2.1, s. 73.1. -/
def rollNameAndAddressWithdrawalRequired
    (holderRequested requestStatesSafetyRiskToCoveredPerson publicRollPresentation : Prop) : Prop :=
  holderRequested ∧ requestStatesSafetyRiskToCoveredPerson ∧ publicRollPresentation

/-- F-2.1, s. 74. -/
def rollReviewNoticeDetailsSatisfied (filingPeriod filingPlace filingMethod : Prop) : Prop :=
  filingPeriod ∧ filingPlace ∧ filingMethod

/-- F-2.1, s. 74.1. -/
def laterYearReviewNoticeRequired
    (secondOrThirdFiscalYear rollAppliesOnlyOneFiscalYear : Prop) : Prop :=
  secondOrThirdFiscalYear ∧ ¬ rollAppliesOnlyOneFiscalYear

/-- F-2.1, s. 75. -/
def assessmentNoticePublicationSatisfied
    (postedInClerkOffice publishedInNewspaperCirculatingLocally : Prop) : Prop :=
  postedInClerkOffice ∧ publishedInNewspaperCirculatingLocally

/-- F-2.1, s. 76. -/
def assessmentRollInForceDuringMadeForPeriod (withinFiscalPeriodMadeFor : Prop) : Prop :=
  withinFiscalPeriodMadeFor

end QuebecLaw.MunicipalTaxation.Provisions081To120

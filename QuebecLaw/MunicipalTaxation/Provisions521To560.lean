namespace QuebecLaw.MunicipalTaxation.Provisions521To560

/-- F-2.1, s. 244.64.14. -/
def StandardizedSectoralReference244_64_14
    (generalRateReference outsideThisSubdivision contraryContext : Prop) : Prop :=
  generalRateReference ∧ outsideThisSubdivision ∧ ¬ contraryContext

/-- F-2.1, s. 244.64.15. -/
def OrdinaryRateRuleApplies244_64_15
    (ruleInDivisionIII_4 ruleIsSection244_38 divisionIndicatesOtherwise : Prop) : Prop :=
  ruleInDivisionIII_4 ∧ ¬ ruleIsSection244_38 ∧ ¬ divisionIndicatesOtherwise

/-- F-2.1, s. 244.64.16. -/
def SectoralBasicRateRange244_64_16 (sectoralRate standardizedRate : Nat) : Prop :=
  666 * standardizedRate ≤ 1000 * sectoralRate ∧ 1000 * sectoralRate ≤ 1333 * standardizedRate

/-- F-2.1, s. 244.64.17. -/
def StandardizedBasicRate244_64_17
    (sectorRateAndValue : List (Nat × Nat)) (standardizedRateNumerator standardizedRateDenominator : Nat) : Prop :=
  0 < standardizedRateDenominator ∧
    0 < (sectorRateAndValue.map Prod.snd).sum ∧ standardizedRateNumerator * (sectorRateAndValue.map Prod.snd).sum = standardizedRateDenominator * (sectorRateAndValue.map (fun pair => pair.1 * pair.2)).sum

/-- F-2.1, s. 244.64.18. -/
def BasicRateReference244_64_18
    (nonresidualSectoralRateSet refersToBasicRate contraryContext statutorySectoralException : Prop) : Prop :=
  nonresidualSectoralRateSet ∧
    refersToBasicRate ∧ ¬ contraryContext ∧ ¬ statutorySectoralException

/-- F-2.1, s. 244.64.19. -/
def SectorCategoryReference244_64_19
    (outsideDivision refersToImmovableCategory contraryContext : Prop) : Prop :=
  outsideDivision ∧ refersToImmovableCategory ∧ ¬ contraryContext

/-- F-2.1, s. 244.64.20. -/
def SectorSubcategories244_64_20
    (nonresidentialOrResidualCategory proposedDivisionForSector : Prop) : Prop :=
  nonresidentialOrResidualCategory ∧ proposedDivisionForSector

/-- F-2.1, s. 244.64.21. -/
def ResidualSubcategoryOverride244_64_21
    (sectorResidualCategoryDivided referenceUnder244_64_8_8 : Prop) : Prop :=
  sectorResidualCategoryDivided ∧ referenceUnder244_64_8_8

/-- F-2.1, s. 244.64.22. -/
def BasicReferenceRuleExcluded244_64_22 (forSection244_64_8_9 : Prop) : Prop :=
  forSection244_64_8_9

/-- F-2.1, s. 244.64.23. -/
def SectorSubcategoryReference244_64_23
    (outsideDivision refersToImmovableSubcategory contraryContext : Prop) : Prop :=
  outsideDivision ∧ refersToImmovableSubcategory ∧ ¬ contraryContext

/-- F-2.1, s. 244.64.24. -/
def HigherSectoralRate244_64_24
    (eligibleNonresidentialOrIndustrialClass : Prop) (baseRate higherRate taxableValue threshold : Nat) : Prop :=
  eligibleNonresidentialOrIndustrialClass ∧ baseRate < higherRate ∧ threshold ≤ taxableValue

/-- F-2.1, s. 244.64.25. -/
def SectorUnservicedTax244_64_25
    (specificServicedVacantSectorRateSet proposedTaxInSameSector : Prop) : Prop :=
  specificServicedVacantSectorRateSet ∧ proposedTaxInSameSector

/-- F-2.1, s. 244.64.26. -/
def SectoralBasicReferenceDivisionIV_1_244_64_26 (basicRateReferenceInDivisionIV_1 : Prop) : Prop :=
  basicRateReferenceInDivisionIV_1

/-- F-2.1, s. 244.65. -/
def UnservicedVacantLandTax244_65
    (specificServicedVacantRateSet withinMunicipalUrbanizationPerimeter unservicedOnly unservicedAndQualifyingBuildProhibitionOnly : Prop) : Prop :=
  specificServicedVacantRateSet ∧
    withinMunicipalUrbanizationPerimeter ∧ (unservicedOnly ∨ unservicedAndQualifyingBuildProhibitionOnly)

/-- F-2.1, s. 244.66. -/
def UnservicedVacantLandTaxBasis244_66
    (usesTaxableValueOfUnit divIV_3QualificationMet : Prop) : Prop :=
  usesTaxableValueOfUnit ∧ divIV_3QualificationMet

/-- F-2.1, s. 244.67. -/
def UnservicedRateLimit244_67 (rate statutoryRateDifference : Nat) : Prop :=
  rate ≤ statutoryRateDifference

/-- F-2.1, s. 244.68. -/
def EmergencyTelephoneTaxBylaw244_68
    (passedByLocalMunicipality conformsToRegulation definesServiceAndClient statesAmountOrFormula statesStartDate : Prop) : Prop :=
  passedByLocalMunicipality ∧
    conformsToRegulation ∧ definesServiceAndClient ∧ statesAmountOrFormula ∧ statesStartDate

/-- F-2.1, s. 244.69. -/
def EmergencyTelephoneTaxEffective244_69
    (municipalBylawApprovedOrReplacementMinisterialRegulation ministerPublishedEffectiveNoticeInGazette : Prop) : Prop :=
  municipalBylawApprovedOrReplacementMinisterialRegulation ∧
    ministerPublishedEffectiveNoticeInGazette

/-- F-2.1, s. 244.70. -/
def TelephoneTaxAmendment244_70
    (governmentRegulationChangedAfterBylawInForce bylawAmendedToConform copySentWithinGovernmentPeriod : Prop) : Prop :=
  governmentRegulationChangedAfterBylawInForce ∧
    bylawAmendedToConform ∧ copySentWithinGovernmentPeriod

/-- F-2.1, s. 244.71. -/
def ProviderRemittance244_71
    (coveredTelephoneProvider collectedTax remitsNetOfAuthorizedCosts onPrescribedTerms : Prop) : Prop :=
  coveredTelephoneProvider ∧ collectedTax ∧ remitsNetOfAuthorizedCosts ∧ onPrescribedTerms

/-- F-2.1, s. 244.71.1. -/
def MinisterCollectsTelephoneTax244_71_1
    (taxDueFromTelephoneProvider collectionOnBehalfOfMunicipality : Prop) : Prop :=
  taxDueFromTelephoneProvider ∧ collectionOnBehalfOfMunicipality

/-- F-2.1, s. 244.72. -/
def TaxProceedsToDesignatedBody244_72
    (ministerRemitsNetOfAdministrativeCosts toSection244_73Body prescribedTerms : Prop) : Prop :=
  ministerRemitsNetOfAdministrativeCosts ∧ toSection244_73Body ∧ prescribedTerms

/-- F-2.1, s. 244.73. -/
def EligibleEmergencyTaxBody244_73
    (partIIICompaniesActNonprofit unanimousManagementDecisions equalRepresentationFromNamedBodies allowsMinisterialObserver : Prop) : Prop :=
  partIIICompaniesActNonprofit ∧
    unanimousManagementDecisions ∧ equalRepresentationFromNamedBodies ∧ allowsMinisterialObserver

/-- F-2.1, s. 244.74. -/
def EmergencyTaxAdministrationCap244_74
    (administrativeAndRelatedExpenseCents accountSumsCents : Nat) : Prop :=
  100 * administrativeAndRelatedExpenseCents ≤ 3 * accountSumsCents

/-- F-2.1, s. 244.75. -/
def UnworkedAgriculturalLandTax244_75
    (identifiedOnRollUnder57_3 unitIncludesWorkableUnworkedLand imposedByBylaw : Prop) : Prop :=
  identifiedOnRollUnder57_3 ∧ unitIncludesWorkableUnworkedLand ∧ imposedByBylaw

/-- F-2.1, s. 244.76. -/
def UnworkedAgriculturalLandTaxBase244_76
    (basedOnTaxableValueOfWorkableUnworkedLand divisionIV_3Satisfied : Prop) : Prop :=
  basedOnTaxableValueOfWorkableUnworkedLand ∧ divisionIV_3Satisfied

/-- F-2.1, s. 244.77. -/
def UnworkedAgriculturalLandRate244_77 (proposedRate applicableGeneralOrBasicRate : Nat) : Prop :=
  proposedRate ≤ 3 * applicableGeneralOrBasicRate

/-- F-2.1, s. 244.78. -/
def NoDivisionVEntitlement244_78 (taxImposedUnder244_75 : Prop) : Prop :=
  taxImposedUnder244_75

/-- F-2.1, s. 245. -/
def AlterationTaxAdjustment245
    (rollAlterationAffectsTax comparedRecomputedTaxWithTaxAlreadyPaid proratedForUnexpiredPeriod : Prop) : Prop :=
  rollAlterationAffectsTax ∧ comparedRecomputedTaxWithTaxAlreadyPaid ∧ proratedForUnexpiredPeriod

/-- F-2.1, s. 246. -/
def Section174Supplement246
    (rollAlteredUnder174 applicableMunicipalOrSchoolPaymentRule followTaxRateInterestAfterApplicableDeadline : Prop) : Prop :=
  rollAlteredUnder174 ∧
    applicableMunicipalOrSchoolPaymentRule ∧ followTaxRateInterestAfterApplicableDeadline

/-- F-2.1, s. 247. -/
def Section174Refund247
    (refundDueUnderSection246Circumstances includesApplicableInterest : Prop) (daysAfterAlteration : Nat) : Prop :=
  refundDueUnderSection246Circumstances ∧ includesApplicableInterest ∧ daysAfterAlteration ≤ 30

/-- F-2.1, s. 248. -/
def Section182SupplementInterest248
    (supplementUnder182 afterOriginalTaxBecameExigible tribunalExcludedDelayPeriod : Prop) : Prop :=
  supplementUnder182 ∧ afterOriginalTaxBecameExigible ∧ ¬ tribunalExcludedDelayPeriod

/-- F-2.1, s. 249. -/
def Section182Refund249
    (refundDueUnderSection248Circumstances includesApplicableInterest : Prop) (daysAfterAlteration : Nat) : Prop :=
  refundDueUnderSection248Circumstances ∧ includesApplicableInterest ∧ daysAfterAlteration ≤ 30

/-- F-2.1, s. 250. -/
def GolfCourseReassessmentPayment250
    (amountDueUnder213 compliesWithApplicableMunicipalOrSchoolDeadline : Prop) : Prop :=
  amountDueUnder213 ∧ compliesWithApplicableMunicipalOrSchoolDeadline

/-- F-2.1, s. 250.1. -/
def MunicipalTardinessPenalty250_1
    (penaltyOrderedByMunicipality : Prop) (penaltyCents outstandingPrincipalCents wholeMonthsLate : Nat) : Prop :=
  penaltyOrderedByMunicipality ∧
    1000 * penaltyCents ≤ 5 * outstandingPrincipalCents * wholeMonthsLate ∧ 100 * penaltyCents ≤ 5 * outstandingPrincipalCents

/-- F-2.1, s. 251. -/
def CollectionNotPrescribed251
    (amountCoveredByDivision withinThreeYearsFromExigibility : Prop) : Prop :=
  amountCoveredByDivision ∧ withinThreeYearsFromExigibility

/-- F-2.1, s. 252. -/
def TwoInstalmentOption252
    (municipalPropertyTaxAccount : Prop) (accountCents applicableThresholdCents : Nat) : Prop :=
  municipalPropertyTaxAccount ∧ applicableThresholdCents ≤ accountCents

/-- F-2.1, s. 252.1. -/
def PendingChallengeDoesNotExcusePayment252_1
    (taxBasedOnRollEntryOrRelatedAmount challengesEntryOrRoll : Prop) : Prop :=
  taxBasedOnRollEntryOrRelatedAmount ∧ challengesEntryOrRoll

/-- F-2.1, s. 253. -/
def TaxSupplementDemandDeadline253
    (coveredMunicipalOrSchoolTaxSupplement sentByDecember31FollowingMunicipalFiscalYear : Prop) : Prop :=
  coveredMunicipalOrSchoolTaxSupplement ∧ sentByDecember31FollowingMunicipalFiscalYear

end QuebecLaw.MunicipalTaxation.Provisions521To560

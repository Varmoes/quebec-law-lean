namespace QuebecLaw.CitiesAndTowns.Provisions946To980

/-- C-19, s. 487. -/
def MunicipalWorkTax487
    (costOfMunicipalWorksOrRelatedProfessionalFees valuationAreaOrFrontageBasis : Prop) : Prop :=
  costOfMunicipalWorksOrRelatedProfessionalFees ∧ valuationAreaOrFrontageBasis

/-- C-19, s. 487.1. -/
def SpecificSpecialTaxRates487_1
    (sameFiscalYear valueBasedSpecialTaxOnAllImmovables samePropertyCategoriesWithGeneralSpecificRates correspondingRateProportions : Prop) : Prop :=
  sameFiscalYear ∧
    valueBasedSpecialTaxOnAllImmovables ∧ samePropertyCategoriesWithGeneralSpecificRates ∧ correspondingRateProportions

/-- C-19, s. 487.2. -/
def AmalgamationSectorTax487_2
    (charterRequiresExclusiveSectorFunding allTaxableImmovablesInSector taxedAllOtherObligatedSectors continuedWhereStillObligated : Prop) : Prop :=
  charterRequiresExclusiveSectorFunding ∧
    allTaxableImmovablesInSector ∧ taxedAllOtherObligatedSectors ∧ continuedWhereStillObligated

/-- C-19, s. 487.4. -/
def CannotJustifyMergingTaxData487_4 (justificationIsSharedTaxCharacteristics : Prop) : Prop :=
  justificationIsSharedTaxCharacteristics

/-- C-19, s. 488. -/
def TransitAuthorityTax488
    (statutoryTransitAuthorityHasJurisdiction paysAmountsOwedToAuthority basedOnTaxablePropertyValuation : Prop) : Prop :=
  statutoryTransitAuthorityHasJurisdiction ∧
    paysAmountsOwedToAuthority ∧ basedOnTaxablePropertyValuation

/-- C-19, s. 488.0.1. -/
def RegistrationTax488_0_1
    (fundsSharedTransportation authorityHasJurisdiction eligibleVehicleAndRegisteredAddress municipalBylawStatesAmount saaqCollectionAgreement excludedLavalOrMontrealOrLongueuilAgglomeration : Prop) : Prop :=
  fundsSharedTransportation ∧
    authorityHasJurisdiction ∧ eligibleVehicleAndRegisteredAddress ∧ municipalBylawStatesAmount ∧ saaqCollectionAgreement ∧ ¬ excludedLavalOrMontrealOrLongueuilAgglomeration

/-- C-19, s. 488.1. -/
def GeneralFundTopUp488_1 (loanBylawInsufficient : Prop) : Prop :=
  loanBylawInsufficient

/-- C-19, s. 488.2. -/
def AdditionalLoan488_2 (loanBylawInsufficient excessExpenditureAlreadyIncurred : Prop) : Prop :=
  loanBylawInsufficient ∧ ¬ excessExpenditureAlreadyIncurred

/-- C-19, s. 489. -/
def EnvironmentalOrderTax489
    (compliesWithSection487 payableUnderQ2Section45_3_3Or61 claimedUnderQ2Section113 : Prop) : Prop :=
  compliesWithSection487 ∧ (payableUnderQ2Section45_3_3Or61 ∨ claimedUnderQ2Section113)

/-- C-19, s. 492. -/
def CivilLicenceTaxRecovery492 (licenceDutyOrTaxBylaw makesNonpaymentAnOffence : Prop) : Prop :=
  licenceDutyOrTaxBylaw ∧ makesNonpaymentAnOffence

/-- C-19, s. 494. -/
def AnnualTax494 (setByBylaw coveredAnimalOrVehicleKeptInTerritory : Prop) : Prop :=
  setByBylaw ∧ coveredAnimalOrVehicleKeptInTerritory

/-- C-19, s. 496. -/
def AnnualPayment496 (taxUnderSubdivision28 bylawTimeSubjectToF2_1 : Prop) : Prop :=
  taxUnderSubdivision28 ∧ bylawTimeSubjectToF2_1

/-- C-19, s. 497. -/
def OccupantSubrogation497 (nonownerOccupiesLand paidMunicipalTaxOnLand : Prop) : Prop :=
  nonownerOccupiesLand ∧ paidMunicipalTaxOnLand

/-- C-19, s. 498. -/
def ImmovableTaxRecovery498
    (taxOnImmovable ownerTenantOccupantPossessorOrSubsequentAcquirer : Prop) : Prop :=
  taxOnImmovable ∧ ownerTenantOccupantPossessorOrSubsequentAcquirer

/-- C-19, s. 499. -/
def JudicialSalePreservesUndueTax499
    (soldUnderJudicialAuthority taxOrSpecialAssessmentOnImmovable notYetDue : Prop) : Prop :=
  soldUnderJudicialAuthority ∧ taxOrSpecialAssessmentOnImmovable ∧ notYetDue

/-- C-19, s. 500.1. -/
def DirectMunicipalTax500_1
    (directTax inMunicipalTerritory forbiddenTaxCategory bylawStatesSubjectAmountOrRateAndCollection : Prop) : Prop :=
  directTax ∧
    inMunicipalTerritory ∧ ¬ forbiddenTaxCategory ∧ bylawStatesSubjectAmountOrRateAndCollection

/-- C-19, s. 500.2. -/
def ExemptPerson500_2 (belongsToListedExemptClass : Prop) : Prop :=
  belongsToListedExemptClass

/-- C-19, s. 500.3. -/
def OtherTaxPowerPreserved500_3 (grantedByAnotherLegalRule : Prop) : Prop :=
  grantedByAnotherLegalRule

/-- C-19, s. 500.4. -/
def AlternateRecovery500_4
    (amountOwingUnderSection500_1Bylaw remedyOtherwiseAvailable : Prop) : Prop :=
  amountOwingUnderSection500_1Bylaw ∧ remedyOtherwiseAvailable

/-- C-19, s. 500.5. -/
def TaxAdministrationAgreement500_5
    (taxUnder500_1 agreementForCollectionRecoveryOrBylawAdministrationAndEnforcement : Prop) : Prop :=
  taxUnder500_1 ∧ agreementForCollectionRecoveryOrBylawAdministrationAndEnforcement

/-- C-19, s. 500.5.1. -/
def VacancyRateCapPercent500_5_1
    (imposedAtLeastOneYear imposedAtLeastTwoConsecutiveYears : Bool) : Nat :=
  if imposedAtLeastTwoConsecutiveYears then 3 else if imposedAtLeastOneYear then 2 else 1

/-- C-19, s. 500.5.2. -/
def DwellingMeetsOccupancyThreshold500_5_2 (qualifyingDays : Nat) : Prop :=
  180 ≤ qualifyingDays

/-- C-19, s. 500.5.3. -/
def UnfitDwellingExclusion500_5_3
    (dwellingFailsStatutoryConditions failureCausedByBylawViolation : Prop) : Prop :=
  dwellingFailsStatutoryConditions ∧ ¬ failureCausedByBylawViolation

/-- C-19, s. 500.6. -/
def RegulatoryDuesFunding500_6
    (fundsRegulatoryRegime withinMunicipalJurisdiction concernsSharedTransportation planningActRestrictionSatisfied receiptsPaidIntoDedicatedFund : Prop) : Prop :=
  fundsRegulatoryRegime ∧
    (withinMunicipalJurisdiction ∨ concernsSharedTransportation) ∧ planningActRestrictionSatisfied ∧ receiptsPaidIntoDedicatedFund

/-- C-19, s. 500.7. -/
def DuesBylawNotice500_7 (authenticatedCopySentToMinister : Prop) (daysAfterAdoption : Nat) : Prop :=
  authenticatedCopySentToMinister ∧ daysAfterAdoption ≤ 15

/-- C-19, s. 500.8. -/
def EligibleDuesPayer500_8 (benefitsFromRegime carriesOnActivityRequiringRegulation : Prop) : Prop :=
  benefitsFromRegime ∨ carriesOnActivityRequiringRegulation

/-- C-19, s. 500.9. -/
def DuesAmountBasis500_9
    (forbiddenStatutoryBasis municipalResidencyBasis varyingCriterionJustifiedByRegimeObjectives : Prop) : Prop :=
  ¬ forbiddenStatutoryBasis ∧
    ¬ municipalResidencyBasis ∧ varyingCriterionJustifiedByRegimeObjectives

/-- C-19, s. 500.10. -/
def DuesAdministrationAgreement500_10
    (regulatoryDues agreementForCollectionRecoveryOrBylawAdministrationAndEnforcement : Prop) : Prop :=
  regulatoryDues ∧ agreementForCollectionRecoveryOrBylawAdministrationAndEnforcement

end QuebecLaw.CitiesAndTowns.Provisions946To980

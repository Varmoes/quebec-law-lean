import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions001To085

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Captures right-of-entry component of admission definition. -/
def admissionAsRightOfEntry (c : Context) (rightOfEntry contextIndicatesDifferentMeaning : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (rightOfEntry ∧ ¬ contextIndicatesDifferentMeaning)

/-- Section 1.1. Captures legal persons regardless of profit-making status. -/
def corporationIncludesAnyLegalPerson (c : Context) (legalPerson : Prop) : Prop :=
  c.sectionApplies "1.1" ∧
    (legalPerson)

/-- Section 1.2. Captures required special interpretation of spouse and marriage references. -/
def spouseInterpretationSource (c : Context) (spouseOrMarriageReference verifiedStatutoryInterpretation : Prop) : Prop :=
  c.sectionApplies "1.2" ∧
    (spouseOrMarriageReference ∧ verifiedStatutoryInterpretation)

/-- Section 2. Captures default nil result for negative statutory algebraic amount. -/
def algebraicFormulaNegativeDeemedNil (c : Context) (titleRequiresFormula statutoryOverride : Prop) (raw statutoryAmount : Rat) : Prop :=
  c.sectionApplies "2" ∧
    (titleRequiresFormula ∧ ¬ statutoryOverride ∧ raw < 0 ∧ statutoryAmount = 0)

/-- Section 3. Captures deemed non-arm’s-length relationship between related persons. -/
def relatedPersonsDeemedNonArmLength (c : Context) (relatedPersons : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (relatedPersons)

/-- Section 4. Captures deeming partnership member related to partnership. -/
def partnershipMembershipDeemedRelated (c : Context) (memberOfPartnership : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (memberOfPartnership)

/-- Section 5. Captures association by selected Taxation Act sections. -/
def associatedCorporationDependency (c : Context) (qualifyingAssociationUnderIncorporatedI3Rules : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (qualifyingAssociationUnderIncorporatedI3Rules)

/-- Section 6. Captures noncorporate direct and group control branches. -/
def noncorporatePersonAssociation (c : Context) (noncorporatePerson controlsCorporation memberOfMutuallyAssociatedControllingGroup : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (noncorporatePerson ∧ (controlsCorporation ∨ memberOfMutuallyAssociatedControllingGroup))

/-- Section 7. Captures strict majority of actual or hypothetical profits. -/
def partnershipProfitShareMajority (c : Context) (personAndAssociatesShare totalActualOrHypotheticalProfits : Rat) : Prop :=
  c.sectionApplies "7" ∧
    (totalActualOrHypotheticalProfits < personAndAssociatesShare * 2)

/-- Section 8. Captures strict majority of trust interest value. -/
def trustInterestsMajority (c : Context) (personAndAssociatesInterests totalInterests : Rat) : Prop :=
  c.sectionApplies "8" ∧
    (totalInterests < personAndAssociatesInterests * 2)

/-- Section 9. Captures association through a common third person. -/
def associationThroughCommonThirdPerson (c : Context) (eachAssociatedWithSameThirdPerson : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (eachAssociatedWithSameThirdPerson)

/-- Section 9.1. Captures qualifying deemed trust trigger. -/
def statutoryArrangementTrustGate (c : Context) (deemedTrustUnderI3Section710Or7101 : Prop) : Prop :=
  c.sectionApplies "9.1" ∧
    (deemedTrustUnderI3Section710Or7101)

/-- Section 10. Captures separate trust deeming for segregated insurer fund. -/
def segregatedFundSeparateTrust (c : Context) (insurerSegregatedFund : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (insurerSegregatedFund)

/-- Section 10.1. Captures deduction trigger excluding tax under the Title. -/
def segregatedFundDeductionGate (c : Context) (deductedFromInsurerSegregatedFund titleTaxAmount : Prop) : Prop :=
  c.sectionApplies "10.1" ∧
    (deductedFromInsurerSegregatedFund ∧ ¬ titleTaxAmount)

/-- Section 11. Captures the corporation residence branch. -/
def corporationDeemedQuebecResidence (c : Context) (corporationIncorporatedOrContinuedInQuebec continuedElsewhere : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (corporationIncorporatedOrContinuedInQuebec ∧ ¬ continuedElsewhere)

/-- Section 11.1. Captures the first-paragraph rule and both purpose exclusions. -/
def ordinaryPermanentEstablishmentResidence (c : Context) (residentInCanada permanentEstablishmentInQuebec consumerResidencePurpose divisionVChapterIVPurpose : Prop) : Prop :=
  c.sectionApplies "11.1" ∧
    (residentInCanada ∧ permanentEstablishmentInQuebec ∧ ¬ consumerResidencePurpose ∧ ¬ divisionVChapterIVPurpose)

/-- Section 11.1.1. Captures limited nonresidence deeming for Canadian establishment outside Québec. -/
def outsideQuebecCanadianEstablishment (c : Context) (quebecResident permanentEstablishmentInCanadaOutsideQuebec relatedActivities : Prop) : Prop :=
  c.sectionApplies "11.1.1" ∧
    (quebecResident ∧ permanentEstablishmentInCanadaOutsideQuebec ∧ relatedActivities)

/-- Section 11.2. Captures application of class-dependent establishment definitions. -/
def permanentEstablishmentIncorporatedDefinition (c : Context) (qualifyingPersonClass verifiedDefinitionTest : Prop) : Prop :=
  c.sectionApplies "11.2" ∧
    (qualifyingPersonClass ∧ verifiedDefinitionTest)

/-- Section 12. Captures limited Québec residence for relevant establishment activities. -/
def foreignPersonQuebecEstablishment (c : Context) (nonresidentOfCanada permanentEstablishmentInQuebec activitiesThroughThatEstablishment : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (nonresidentOfCanada ∧ permanentEstablishmentInQuebec ∧ activitiesThroughThatEstablishment)

/-- Section 12.1. Captures incorporated corporate deeming and section 12 priority. -/
def deemedResidenceUnderTaxationActGate (c : Context) (qualifyingI3Section1111Deeming section12Override : Prop) : Prop :=
  c.sectionApplies "12.1" ∧
    (qualifyingI3Section1111Deeming ∧ ¬ section12Override)

/-- Section 12.2. Captures inclusive 95% non-Québec value threshold and priority of section 12. -/
def investmentLimitedPartnershipNonResidence (c : Context) (investmentLimitedPartnership section12Override : Prop) (eligibleNonQuebecUnitsValue allUnitsValue : Rat) : Prop :=
  c.sectionApplies "12.2" ∧
    (investmentLimitedPartnership ∧ ¬ section12Override ∧ 0 < allUnitsValue ∧ allUnitsValue * 95 ≤ eligibleNonQuebecUnitsValue * 100)

/-- Section 13. Captures limited deemed non-Québec residence for foreign establishment activities. -/
def outsideCanadaEstablishmentActivities (c : Context) (quebecResident permanentEstablishmentOutsideCanada relatedActivities : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (quebecResident ∧ permanentEstablishmentOutsideCanada ∧ relatedActivities)

/-- Section 14. Captures limited non-Canada residence for section 351. -/
def outsideCanadaResidenceForSection351 (c : Context) (canadianResident permanentEstablishmentOutsideCanada relatedActivities : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (canadianResident ∧ permanentEstablishmentOutsideCanada ∧ relatedActivities)

/-- Section 14.1. Captures Québec nonresident’s federally deemed Canadian residence. -/
def nonQuebecPersonDeemedCanadian (c : Context) (quebecNonresident deemedResidentInCanadaUnderFederalRule : Prop) : Prop :=
  c.sectionApplies "14.1" ∧
    (quebecNonresident ∧ deemedResidentInCanadaUnderFederalRule)

/-- Section 15. Captures fair market value determined without included section 52-excluded tax. -/
def fairMarketValueExcludesSection52Tax (c : Context) (fairMarketValue unadjustedValue excludedSection52Tax : Rat) : Prop :=
  c.sectionApplies "15" ∧
    (fairMarketValue = unadjustedValue - excludedSection52Tax)

/-- Section 15.1. Captures special basic tax content temporal gate. -/
def basicTaxContentTransitionGate (c : Context) (timeDate : Nat) : Prop :=
  c.sectionApplies "15.1" ∧
    (20121231 < timeDate)

/-- Section 15.2. Captures simultaneous applications for prescribed municipality treatment. -/
def localAuthorityApplicationsSameTime (c : Context) (coveredLocalAuthority : Prop) (federalFilingDay quebecFilingDay : Nat) : Prop :=
  c.sectionApplies "15.2" ∧
    (coveredLocalAuthority ∧ quebecFilingDay = federalFilingDay)

/-- Section 16. Captures 9.975% ordinary rate and 0% for zero-rated supplies. -/
def taxOnQuebecSupply (c : Context) (taxableSupplyInQuebec : Prop) (zeroRated : Bool) (consideration tax : Rat) : Prop :=
  c.sectionApplies "16" ∧
    (taxableSupplyInQuebec ∧ tax = (if zeroRated then 0 else consideration * 9975 / 100000))

/-- Section 16.1. Captures changed-use trigger, exception and 9.975% tax. -/
def wineOrBeerUseTaxChange (c : Context) (zeroRatedSection177Product beginsUsingToMakeWineOrBeer registrantExceptionApplies : Prop) (consideration tax : Rat) : Prop :=
  c.sectionApplies "16.1" ∧
    (zeroRatedSection177Product ∧ beginsUsingToMakeWineOrBeer ∧ ¬ registrantExceptionApplies ∧ tax = consideration * 9975 / 100000)

/-- Section 17. Captures ordinary factual trigger for bringing property into Québec. -/
def corporealPropertyBroughtIntoQuebecGate (c : Context) (corporealPropertyBroughtIntoQuebec consumptionOrUseByPersonOrAtExpenseInQuebec : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (corporealPropertyBroughtIntoQuebec ∧ consumptionOrUseByPersonOrAtExpenseInQuebec)

/-- Section 17.0.1. Captures $500 deduction for listed automobiles, before any applicable section 2 deeming. -/
def listedAutomobileWholesaleAdjustment (c : Context) (qualifyingAutomobileListedInRequiredGuideEdition : Prop) (listedWholesalePrice rawEstimatedValue : Rat) : Prop :=
  c.sectionApplies "17.0.1" ∧
    (qualifyingAutomobileListedInRequiredGuideEdition ∧ rawEstimatedValue = listedWholesalePrice - 500)

/-- Section 17.0.2. Captures statutory gate to valuation adjustment for damage or unusual wear. -/
def damagedVehicleValuationGate (c : Context) (coveredSection17Subparagraph vehicleDamagedOrUnusuallyWornWhenSupplied broughtImmediatelyIntoQuebec compliantWrittenEstimateSuppliedImmediately : Prop) : Prop :=
  c.sectionApplies "17.0.2" ∧
    (coveredSection17Subparagraph ∧ vehicleDamagedOrUnusuallyWornWhenSupplied ∧ broughtImmediatelyIntoQuebec ∧ compliantWrittenEstimateSuppliedImmediately)

/-- Section 17.1. Captures the deduction of supplier credit from vehicle value given verified eligibility. -/
def eligibleTradeInReduction (c : Context) (verifiedEligibleQuebecImportAndTradeIn : Prop) (vehicleValue supplierCredit rawReducedBase : Rat) : Prop :=
  c.sectionApplies "17.1" ∧
    (verifiedEligibleQuebecImportAndTradeIn ∧ rawReducedBase = vehicleValue - supplierCredit)

/-- Section 17.4. Captures exception for designated foreign convention supplies, including the organizer’s registration limit. -/
def foreignConventionSuppliesException (c : Context) (corporealPropertyBroughtIntoQuebecForConventionSupplies broughtBySponsor broughtByOrganizer registeredUnderDivisionIOfChapterVIII : Prop) : Prop :=
  c.sectionApplies "17.4" ∧
    (corporealPropertyBroughtIntoQuebecForConventionSupplies ∧ (broughtBySponsor ∨ broughtByOrganizer ∧ ¬ registeredUnderDivisionIOfChapterVIII))

/-- Section 17.4.1. Captures default relief and both retained-tax exceptions. -/
def financialInstitutionImportRelief (c : Context) (selectedListedFinancialInstitution bringsCorporealPropertyFromCanadaOutsideQuebec baselineSection17Tax prescribedAmount acquiredOutsideEndeavour : Prop) : Prop :=
  c.sectionApplies "17.4.1" ∧
    (selectedListedFinancialInstitution ∧ bringsCorporealPropertyFromCanadaOutsideQuebec ∧ baselineSection17Tax ∧ ¬ prescribedAmount ∧ ¬ acquiredOutsideEndeavour)

/-- Section 17.5. Captures rebate conjunction of payment, eligibility and section 404. -/
def corporealPropertyRebateGate (c : Context) (section17TaxPaid section404Satisfied qualifyingSection175PropertyAndUse : Prop) : Prop :=
  c.sectionApplies "17.5" ∧
    (section17TaxPaid ∧ section404Satisfied ∧ qualifyingSection175PropertyAndUse)

/-- Section 17.6. Captures rebate prerequisites for second route. -/
def corporealPropertyRebateAlternative (c : Context) (section17TaxPaid section404Satisfied qualifyingSection176Circumstances : Prop) : Prop :=
  c.sectionApplies "17.6" ∧
    (section17TaxPaid ∧ section404Satisfied ∧ qualifyingSection176Circumstances)

/-- Section 17.7. Captures individual pleasure craft rebate prerequisites. -/
def pleasureCraftRebateGate (c : Context) (individual section17TaxPaid section404Satisfied qualifyingPleasureCraft : Prop) : Prop :=
  c.sectionApplies "17.7" ∧
    (individual ∧ section17TaxPaid ∧ section404Satisfied ∧ qualifyingPleasureCraft)

/-- Section 18. Captures one taxable-supply class for imported supply tax. -/
def ordinaryNonZeroRatedTaxableSupplyGate (c : Context) (qualifyingTaxableSupply zeroRatedSupply : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (qualifyingTaxableSupply ∧ ¬ zeroRatedSupply)

/-- Section 18.0.1. Captures the resident recipient class of out-of-Québec intangible or service supply. -/
def outsideQuebecIntangibleOrServiceGate (c : Context) (residentInQuebec taxableOutsideQuebecSupply incorporealMovableOrService : Prop) : Prop :=
  c.sectionApplies "18.0.1" ∧
    (residentInQuebec ∧ taxableOutsideQuebecSupply ∧ incorporealMovableOrService)

/-- Section 18.0.1.1. Captures outside-Québec recipient and special eligibility gate. -/
def outsideQuebecRecipientSpecialProvision (c : Context) (recipientOfOutsideQuebecTaxablePropertyOrService verifiedSpecialGate : Prop) : Prop :=
  c.sectionApplies "18.0.1.1" ∧
    (recipientOfOutsideQuebecTaxablePropertyOrService ∧ verifiedSpecialGate)

/-- Section 18.0.1.2. Captures alternative outside-Québec recipient gate. -/
def outsideQuebecRecipientAlternativeProvision (c : Context) (recipientOfOutsideQuebecTaxablePropertyOrService verifiedOtherSpecialGate : Prop) : Prop :=
  c.sectionApplies "18.0.1.2" ∧
    (recipientOfOutsideQuebecTaxablePropertyOrService ∧ verifiedOtherSpecialGate)

/-- Section 18.0.2. Captures tax type and consideration base for timing rule. -/
def importedSupplyTaxTimingContext (c : Context) (taxUnder18Or1801 determinedOnConsiderationOrPart : Prop) : Prop :=
  c.sectionApplies "18.0.2" ∧
    (taxUnder18Or1801 ∧ determinedOnConsiderationOrPart)

/-- Section 18.0.3. Captures financial institution branch subject to modified tax treatment. -/
def selectedFinancialInstitutionTaxGate (c : Context) (otherwiseSection18Tax selectedListedFinancialInstitution : Prop) : Prop :=
  c.sectionApplies "18.0.3" ∧
    (otherwiseSection18Tax ∧ selectedListedFinancialInstitution)

/-- Section 20.1. Captures deemed taxable supply of qualifying road vehicle. -/
def noncommercialVehicleSupplyDeemedTaxable (c : Context) (noncommercialSupply roadVehicle registrationRequiredUponRecipientApplication : Prop) : Prop :=
  c.sectionApplies "20.1" ∧
    (noncommercialSupply ∧ roadVehicle ∧ registrationRequiredUponRecipientApplication)

/-- Section 22.2. Captures incorporated lease interval meaning. -/
def leaseIntervalIncorporation (c : Context) (leaseLicenceOrSimilar verifiedLeaseIntervalUnderIncorporatedRule : Prop) : Prop :=
  c.sectionApplies "22.2" ∧
    (leaseLicenceOrSimilar ∧ verifiedLeaseIntervalUnderIncorporatedRule)

/-- Section 22.3. Captures deeming for floating and unattached mobile homes. -/
def homeDeemedCorporealMovable (c : Context) (floatingHome mobileHome affixedToLand : Prop) : Prop :=
  c.sectionApplies "22.3" ∧
    (floatingHome ∨ mobileHome ∧ ¬ affixedToLand)

/-- Section 22.4. Captures deemed place stated in agreement when delivery or performance has not occurred. -/
def constructiveDeliveryOrPerformance (c : Context) (supplyAgreement principalUndeliveredOrUnperformed : Prop) (agreedLocation deemedLocation : String) : Prop :=
  c.sectionApplies "22.4" ∧
    (supplyAgreement ∧ principalUndeliveredOrUnperformed ∧ deemedLocation = agreedLocation)

/-- Section 22.5. Captures ordinary location by mutual agreement at the relevant time. -/
def agreedOrdinaryLocation (c : Context) (locationTestReferencesOrdinaryLocation supplierAndRecipientAgreedForRelevantTime : Prop) (agreedLocation ordinaryLocation : String) : Prop :=
  c.sectionApplies "22.5" ∧
    (locationTestReferencesOrdinaryLocation ∧ supplierAndRecipientAgreedForRelevantTime ∧ ordinaryLocation = agreedLocation)

/-- Section 22.6. Captures priority of sections 23, 24.2 and 327.2–327.3. -/
def placeRulesSubjectToListedProvisions (c : Context) (anyListedOverrideApplies : Prop) : Prop :=
  c.sectionApplies "22.6" ∧
    (¬ anyListedOverrideApplies)

/-- Section 22.7. Captures deemed Québec place on delivery to recipient. -/
def corporealMovableSaleDeliveredInQuebec (c : Context) (corporealMovableSupplyBySale deliveredToRecipientInQuebec : Prop) : Prop :=
  c.sectionApplies "22.7" ∧
    (corporealMovableSupplyBySale ∧ deliveredToRecipientInQuebec)

/-- Section 22.8. Captures non-sale scope of Québec place test. -/
def corporealMovableNonSalePlaceGate (c : Context) (corporealMovableSupplyOutsideSale verifiedApplicableQuebecLocationTest : Prop) : Prop :=
  c.sectionApplies "22.8" ∧
    (corporealMovableSupplyOutsideSale ∧ verifiedApplicableQuebecLocationTest)

/-- Section 22.9. Captures first supplier shipment alternative for delivery in Québec. -/
def deemedQuebecDeliveryByShipment (c : Context) (supplierShipsToContractSpecifiedQuebecDestination : Prop) : Prop :=
  c.sectionApplies "22.9" ∧
    (supplierShipsToContractSpecifiedQuebecDestination)

/-- Section 22.9.1. Captures lease context for modified section 22.8 test. -/
def leaseIntervalSupplyContext (c : Context) (corporealMovableSupplyByLeaseLicenceOrSimilar : Prop) : Prop :=
  c.sectionApplies "22.9.1" ∧
    (corporealMovableSupplyByLeaseLicenceOrSimilar)

/-- Section 22.10. Captures Canadian rights meaning. -/
def canadianIntangibleRightsDefinition (c : Context) (partOfIncorporealPropertyUsableInCanada : Prop) : Prop :=
  c.sectionApplies "22.10" ∧
    (partOfIncorporealPropertyUsableInCanada)

/-- Section 22.10.1. Captures exclusion of ordinary intangible location tests when specified special rules apply. -/
def intangibleSpecialRulesPriority (c : Context) (section2221Through2227Applies : Prop) : Prop :=
  c.sectionApplies "22.10.1" ∧
    (section2221Through2227Applies)

/-- Section 22.11.1. Captures general intangible class and exclusive primary Québec rights test. -/
def intangibleSupplyPrimaryLocationGate (c : Context) (intangibleUnrelatedToImmovableOrTangible canadianRightsUsableOnlyPrimarilyInQuebec : Prop) : Prop :=
  c.sectionApplies "22.11.1" ∧
    (intangibleUnrelatedToImmovableOrTangible ∧ canadianRightsUsableOnlyPrimarilyInQuebec)

/-- Section 22.11.2. Captures $300-or-less branch with Québec supplier location and recipient or representative present. -/
def intangibleLowValueLocationBranch (c : Context) (qualifyingCanadianRights throughSpecifiedQuebecSupplierLocation recipientOrRepresentativePresent usableInQuebec : Prop) (consideration : Rat) : Prop :=
  c.sectionApplies "22.11.2" ∧
    (qualifyingCanadianRights ∧ throughSpecifiedQuebecSupplierLocation ∧ recipientOrRepresentativePresent ∧ usableInQuebec ∧ consideration ≤ 300)

/-- Section 22.11.3. Captures Québec place for intangible linked to Canadian immovable primarily in Québec. -/
def intangibleRelatedToQuebecImmovable (c : Context) (intangibleRelatesToImmovable canadianImmovablePortionPrimarilyQuebec : Prop) : Prop :=
  c.sectionApplies "22.11.3" ∧
    (intangibleRelatesToImmovable ∧ canadianImmovablePortionPrimarilyQuebec)

/-- Section 22.11.4. Captures Québec place for intangible linked to ordinarily Québec-based movable. -/
def intangibleRelatedToQuebecTangible (c : Context) (intangibleRelatesToTangible ordinarilyCanadianPropertyPrimarilyQuebec : Prop) : Prop :=
  c.sectionApplies "22.11.4" ∧
    (intangibleRelatesToTangible ∧ ordinarilyCanadianPropertyPrimarilyQuebec)

/-- Section 22.12. Captures Québec place for supply of Québec immovable. -/
def quebecImmovableSupply (c : Context) (immovableSupply immovableSituatedInQuebec : Prop) : Prop :=
  c.sectionApplies "22.12" ∧
    (immovableSupply ∧ immovableSituatedInQuebec)

/-- Section 22.14. Captures performance-in-Canada portion definition for applicable rules. -/
def canadianElementOfService (c : Context) (servicePortionPerformedInCanada : Prop) : Prop :=
  c.sectionApplies "22.14" ∧
    (servicePortionPerformedInCanada)

/-- Section 22.14.1. Captures exclusion of ordinary service place rules when specified special rules apply. -/
def serviceSpecialRulesPriority (c : Context) (section2218Through2227Applies : Prop) : Prop :=
  c.sectionApplies "22.14.1" ∧
    (section2218Through2227Applies)

/-- Section 22.15.0.1. Captures qualifying recipient address route. -/
def servicePlaceRecipientAddressGate (c : Context) (ordinarySupplierBusiness qualifyingRecipientQuebecAddress specialProvisionOverride : Prop) : Prop :=
  c.sectionApplies "22.15.0.1" ∧
    (ordinarySupplierBusiness ∧ qualifyingRecipientQuebecAddress ∧ ¬ specialProvisionOverride)

/-- Section 22.15.0.2. Captures performance-based service rule when no ordinary-course Canadian address obtained. -/
def servicePlacePrimaryCanadianPerformance (c : Context) (canadianElementPrimarilyInQuebec obtainsCanadianAddressInOrdinaryBusiness specialProvisionOverride : Prop) : Prop :=
  c.sectionApplies "22.15.0.2" ∧
    (canadianElementPrimarilyInQuebec ∧ ¬ obtainsCanadianAddressInOrdinaryBusiness ∧ ¬ specialProvisionOverride)

/-- Section 22.15.0.3. Captures Québec place for immovable-related service. -/
def serviceRelatedToQuebecImmovable (c : Context) (serviceRelatesToImmovable canadianImmovablePrimarilyInQuebec : Prop) : Prop :=
  c.sectionApplies "22.15.0.3" ∧
    (serviceRelatesToImmovable ∧ canadianImmovablePrimarilyInQuebec)

/-- Section 22.15.0.4. Captures the start, continuity and primary-location tests for a Québec movable-property service. -/
def serviceRelatedToMovableAtStart (c : Context) (serviceRelatesToCorporealMovable propertyInQuebecAtCanadianElementStart remainedInQuebecWhileCanadianElementPerformed situatedPrimarilyInQuebecAtStart : Prop) : Prop :=
  c.sectionApplies "22.15.0.4" ∧
    (serviceRelatesToCorporealMovable ∧ propertyInQuebecAtCanadianElementStart ∧ remainedInQuebecWhileCanadianElementPerformed ∧ situatedPrimarilyInQuebecAtStart)

/-- Section 22.15.0.5. Captures territorial starting point for alternative movable-property service rule. -/
def serviceRelatedToMovableOtherBranch (c : Context) (serviceRelatesToCorporealMovable propertyInQuebecOrOtherProvince verifiedOtherConditions : Prop) : Prop :=
  c.sectionApplies "22.15.0.5" ∧
    (serviceRelatesToCorporealMovable ∧ propertyInQuebecOrOtherProvince ∧ verifiedOtherConditions)

/-- Section 22.15.0.6. Captures Québec place for qualifying predominantly in-person service. -/
def inPersonServicePrimaryQuebec (c : Context) (advisoryConsultingOrProfessional substantiallyAllPerformedInPresence canadianElementPrimarilyInQuebec : Prop) : Prop :=
  c.sectionApplies "22.15.0.6" ∧
    (¬ advisoryConsultingOrProfessional ∧ substantiallyAllPerformedInPresence ∧ canadianElementPrimarilyInQuebec)

/-- Section 22.15.2. Captures Québec non-location deeming for listed federal multi-supply result. -/
def outsideQuebecMultiSupplyService (c : Context) (section323Applies telecommunicationService allSuppliesDeemedOutsideCanadaUnderFederalRule : Prop) : Prop :=
  c.sectionApplies "22.15.2" ∧
    (section323Applies ∧ ¬ telecommunicationService ∧ allSuppliesDeemedOutsideCanadaUnderFederalRule)

/-- Section 22.16. Captures incorporation of statutory continuous journey meaning. -/
def continuousJourneyDefinition (c : Context) (verifiedContinuousJourneyUnder193 : Prop) : Prop :=
  c.sectionApplies "22.16" ∧
    (verifiedContinuousJourneyUnder193)

end QuebecLaw.QuebecSalesTax.Provisions001To085

import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions1081To1220

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

private def smaller (a b : Rat) : Rat := if a < b then a else b

private def greater (a b : Rat) : Rat := if a < b then b else a

/-- T-0.1, s. 353.0.3. Identifies covered Canadian recipient and supply type. -/
def canadianIntangibleOrServiceRebateGate (law : Applicability)
    (residentCanada recipientIncorporealOrService coveredSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentCanada ∧ recipientIncorporealOrService ∧ coveredSupply)

/-- T-0.1, s. 353.0.4. Models one-year deadline, prescribed circumstances and listed-institution bar. -/
def intangibleServiceRebateDeadline (law : Applicability)
    (yearsAfterTaxDue : Rat)
    (excludedListedFinancialInstitution prescribedCircumstancesMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearsAfterTaxDue ≤ 1 ∧ ¬ excludedListedFinancialInstitution ∧ prescribedCircumstancesMet)

/-- T-0.1, s. 353.1. Personal qualification for nonresident rebate. -/
def nonresidentUnregisteredRebateGate (law : Applicability)
    (nonresidentQuebec notRegistrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonresidentQuebec ∧ notRegistrant)

/-- T-0.1, s. 353.2. Identifies prescribed assignment of rebate by recipient. -/
def assignmentOfRebate (law : Applicability)
    (recipientAssignedRebate prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (recipientAssignedRebate ∧ prescribedFormAndInformation)

/-- T-0.1, s. 357. One-year deadline from shipment or tax due, as applicable. -/
def exportOrNonresidentRebateDeadline (law : Applicability)
    (yearsFromApplicableTrigger : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearsFromApplicableTrigger ≤ 1)

/-- T-0.1, s. 357.1. Identifies nonresident lease, licence or similar arrangement gateway. -/
def nonresidentFacilityLeaseRebateGate (law : Applicability)
    (nonresidentQuebec unregistered receivesLeaseLicenceOrSimilar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonresidentQuebec ∧ unregistered ∧ receivesLeaseLicenceOrSimilar)

/-- T-0.1, s. 357.2. Identifies taxed convention supplies of sponsor. -/
def foreignConventionSponsorRebateGate (law : Applicability)
    (foreignConventionSponsor paidTaxOnQualifyingSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (foreignConventionSponsor ∧ paidTaxOnQualifyingSupply)

/-- T-0.1, s. 357.3. Identifies organizer paying or crediting sponsor's rebate. -/
def foreignConventionOrganizerCreditGate (law : Applicability)
    (registrant foreignConventionOrganizer paidOrCreditedSponsor : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ foreignConventionOrganizer ∧ paidOrCreditedSponsor)

/-- T-0.1, s. 357.4. Identifies unregistered organizer paying tax for convention facility. -/
def unregisteredForeignConventionOrganizer (law : Applicability)
    (foreignConventionOrganizer registered paidTaxOnFacility : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (foreignConventionOrganizer ∧ ¬ registered ∧ paidTaxOnFacility)

/-- T-0.1, s. 357.5. Identifies unregistered organizer in special rebate transaction. -/
def unregisteredOrganizerRebateGateway (law : Applicability)
    (foreignConventionOrganizer unregistered prescribedTransaction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (foreignConventionOrganizer ∧ unregistered ∧ prescribedTransaction)

/-- T-0.1, s. 357.5.0.1. Identifies qualifying convention rebate credit for net-tax adjustment. -/
def conventionRebateNetTaxGateway (law : Applicability)
    (registrant paysOrCreditsUnder3573Or3575 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ paysOrCreditsUnder3573Or3575)

/-- T-0.1, s. 357.5.1. Identifies nonresident supplier’s installed movable property transaction. -/
def installedMovablesRebateGateway (law : Applicability)
    (corporealMovable installedBasis supplierNonresident supplierUnregistered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporealMovable ∧ installedBasis ∧ supplierNonresident ∧ supplierUnregistered)

/-- T-0.1, s. 357.5.2. Identifies submission of eligible rebate to supplier. -/
def nonresidentInstalledPropertyApplication (law : Applicability)
    (applicantNonresident submitsToSupplier entitledUnder35751 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicantNonresident ∧ submitsToSupplier ∧ entitledUnder35751)

/-- T-0.1, s. 357.5.3. Supplier knowledge threshold for improper rebate exposure. -/
def supplierImproperRebateCreditGateway (law : Applicability)
    (supplierPaidOrCredited knewOrOughtToKnow : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supplierPaidOrCredited ∧ knewOrOughtToKnow)

/-- T-0.1, s. 357.6. Identifies crediting registrant within tax adjustment rule. -/
def supplierRebateAdjustmentGateway (law : Applicability)
    (registrant paidOrCreditedUnderListedSections : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ paidOrCreditedUnderListedSections)

/-- T-0.1, s. 358. Identifies eligible property or service under linked tax treatment. -/
def individualExpenseRebateGateway (law : Applicability)
    (propertyOrService deductibleOrOtherwiseQualifies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (propertyOrService ∧ deductibleOrOtherwiseQualifies)

/-- T-0.1, s. 359. Models partner-specific maximum rebate. -/
def partnershipMemberRebateCap (law : Applicability)
    (individualPartner : Prop)
    (rebate cap : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualPartner ∧ rebate ≤ cap)

/-- T-0.1, s. 360. Four-year deadline or permitted later date, with prescribed application filed with fiscal return. -/
def annualIndividualRebateApplication (law : Applicability)
    (yearsAfterYearEnd : Rat)
    (ministerAllowsLater prescribedApplication filedWithFiscalReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((yearsAfterYearEnd ≤ 4 ∨ ministerAllowsLater) ∧ prescribedApplication ∧ filedWithFiscalReturn)

/-- T-0.1, s. 360.1. Caps section 360 applications at one per year. -/
def oneIndividualRebateApplicationPerYear (law : Applicability)
    (applicationCount : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationCount ≤ 1)

/-- T-0.1, s. 360.5. Identifies multiple-unit cases included in expanded definition. -/
def expandedSingleUnitDefinitionGate (law : Applicability)
    (multipleUnitResidentialComplex meetsListedConfiguration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (multipleUnitResidentialComplex ∧ meetsListedConfiguration)

/-- T-0.1, s. 360.6. Models 20 years of continuous possession or option to purchase. -/
def longTermLeaseClassification (law : Applicability)
    (leaseLicenceOrSimilar purchaseOption : Prop)
    (continuousPossessionYears : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (leaseLicenceOrSimilar ∧ (20 ≤ continuousPossessionYears ∨ purchaseOption))

/-- T-0.1, s. 362. Identifies multiple buyers of a residential complex or cooperative share. -/
def multiplePurchasersHousingRebateGateway (law : Applicability)
    (individualCount : Nat)
    (complexOrCooperativeShare : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (2 ≤ individualCount ∧ complexOrCooperativeShare)

/-- T-0.1, s. 362.2. Identifies supply type and person for new housing rebate. -/
def newHomeBuilderRebateGateway (law : Applicability)
    (individual receivesFromBuilder singleUnitOrCoOwnership : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ receivesFromBuilder ∧ singleUnitOrCoOwnership)

/-- T-0.1, s. 362.3. Models both consideration bands and formulas. -/
def newHomePurchaseRebate (law : Applicability)
    (consideration taxPaid rebate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ ((consideration ≤ 200000 ∧ rebate = taxPaid/2) ∨ (200000 < consideration ∧ consideration < 300000 ∧ rebate = 9975 * (300000 - consideration)/100000))

/-- T-0.1, s. 362.4. Models two-year deadline after ownership transfer for new home rebate. -/
def newHomeRebateApplicationGate (law : Applicability)
    (individual applicationForCoveredHome : Prop)
    (yearsFromOwnershipTransfer : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ applicationForCoveredHome ∧ yearsFromOwnershipTransfer ≤ 2)

/-- T-0.1, s. 366. Identifies builder credit or payment transaction. -/
def builderPaymentOfPurchaseRebateGateway (law : Applicability)
    (builder taxableSale singleUnitOrCoOwned complexRecipientEligible : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builder ∧ taxableSale ∧ singleUnitOrCoOwned ∧ complexRecipientEligible)

/-- T-0.1, s. 367. Identifies application routed through builder. -/
def builderSubmittedPurchaseApplicationGate (law : Applicability)
    (individualRebateApplication submittedToBuilder : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRebateApplication ∧ submittedToBuilder)

/-- T-0.1, s. 368. Identifies federal new housing credit for related Québec rebate treatment. -/
def federalNewHousingCreditGateway (law : Applicability)
    (builderPaidFederalRebateUnder254Subsection2 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builderPaidFederalRebateUnder254Subsection2)

/-- T-0.1, s. 370. Identifies builder payment giving rise to potential recovery. -/
def improperBuilderRebateGateway (law : Applicability)
    (builderPaidOrCredited housingRebate statutoryLiabilityConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builderPaidOrCredited ∧ housingRebate ∧ statutoryLiabilityConditions)

/-- T-0.1, s. 370.0.1. Identifies builder sale and qualifying land lease gateway. -/
def leasedLandNewHomeRebateGateway (law : Applicability)
    (individual receivedFromBuilder singleUnitOrCoOwned longTermLandLease : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ receivedFromBuilder ∧ singleUnitOrCoOwned ∧ longTermLandLease)

/-- T-0.1, s. 370.0.2. Identifies rebate amount under leased land provisions. -/
def leasedLandRebateCalculationScope (law : Applicability)
    (eligibleSupplyUnder37001 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleSupplyUnder37001)

/-- T-0.1, s. 370.0.3. Requires application for leased-land residential rebate. -/
def leasedLandRebateApplication (law : Applicability)
    (applicationForCoveredComplex : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationForCoveredComplex)

/-- T-0.1, s. 370.1. Identifies eligible builder supply for rebate credit. -/
def leasedLandRebateBuilderGateway (law : Applicability)
    (builder singleUnitOrCoOwned suppliesComplexOrUnit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builder ∧ singleUnitOrCoOwned ∧ suppliesComplexOrUnit)

/-- T-0.1, s. 370.2. Identifies application provided to builder for rebate administration. -/
def builderSubmittedLeasedLandApplication (law : Applicability)
    (individualApplication submittedToBuilder : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualApplication ∧ submittedToBuilder)

/-- T-0.1, s. 370.3. Identifies federal credit for related Québec treatment. -/
def federalLeasedLandBuilderCreditGateway (law : Applicability)
    (builderPaidOrCreditedUnderFederal2541Subsection4 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builderPaidOrCreditedUnderFederal2541Subsection4)

/-- T-0.1, s. 370.4. Models knowledge gateway for improper credit. -/
def builderKnowledgeOnLeasedLandRebate (law : Applicability)
    (paidOrCreditedUnder3701 knewOrOughtToKnow : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidOrCreditedUnder3701 ∧ knewOrOughtToKnow)

/-- T-0.1, s. 370.5. Identifies qualifying recipient and source of housing share. -/
def cooperativeShareRebateGateway (law : Applicability)
    (individual receivesFromCooperative shareOfItsCapitalStock : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ receivesFromCooperative ∧ shareOfItsCapitalStock)

/-- T-0.1, s. 370.6. Models both cooperative purchase bands, including lower-band cap. -/
def cooperativeShareRebate (law : Applicability)
    (consideration rebate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ ((consideration ≤ 229950 ∧ rebate = smaller (consideration * 434/10000) 9975) ∨ (229950 < consideration ∧ consideration < 344925 ∧ rebate = 9975 * (344925 - consideration)/114975))

/-- T-0.1, s. 370.7. Two-year application deadline from transfer of the cooperative share. -/
def cooperativeShareRebateApplication (law : Applicability)
    (filesApplicationForCoveredShare : Prop)
    (yearsFromOwnershipTransfer : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (filesApplicationForCoveredShare ∧ yearsFromOwnershipTransfer ≤ 2)

/-- T-0.1, s. 370.9. Identifies individual construction or substantial renovation. -/
def selfConstructedHousingGateway (law : Applicability)
    (individual constructsOrSubstantiallyRenovates engagedOtherPerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ (constructsOrSubstantiallyRenovates ∨ engagedOtherPerson))

/-- T-0.1, s. 370.9.1. Identifies improvement for ongoing construction or renovation. -/
def selfConstructedImprovementGateway (law : Applicability)
    (acquiresImprovement stillConstructingOrRenovating : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiresImprovement ∧ stillConstructingOrRenovating)

/-- T-0.1, s. 370.10. Identifies ordinary rebate calculation outside the special rule. -/
def ordinarySelfConstructedHousingFormulaGate (law : Applicability)
    (qualifiesUnder3709 section370101Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiesUnder3709 ∧ ¬ section370101Applies)

/-- T-0.1, s. 370.10.1. Identifies special self-construction rebate branch. -/
def specialSelfConstructedHousingFormulaGate (law : Applicability)
    (qualifiesUnder3709 specialConstructionFacts : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiesUnder3709 ∧ specialConstructionFacts)

/-- T-0.1, s. 370.11. Identifies home subject to deemed construction and completion. -/
def deemedMobileOrFloatingHomeConstructionGate (law : Applicability)
    (individual coveredMobileOrFloatingHome statutoryAcquisition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ coveredMobileOrFloatingHome ∧ statutoryAcquisition)

/-- T-0.1, s. 370.12. Requires application for self-construction rebate. -/
def selfConstructedRebateApplication (law : Applicability)
    (eligibleComplex rebateApplicationFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleComplex ∧ rebateApplicationFiled)

/-- T-0.1, s. 370.13. Identifies reason-based alternative rebate gateway. -/
def selfConstructedAlternativeRebateGateway (law : Applicability)
    (notEntitledUnder3709 classifiedReason : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notEntitledUnder3709 ∧ classifiedReason)

/-- T-0.1, s. 378.1. Identifies landlord eligible in principle for exempt land supply rebate. -/
def landlordHousingLandRebate (law : Applicability)
    (ownerOrLessee excludedParticularPerson exemptLandSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ownerOrLessee ∧ ¬ excludedParticularPerson ∧ exemptLandSupply)

/-- T-0.1, s. 378.2. Identifies eligible exempt supply for statutory calculation. -/
def landlordRebateCalculationGateway (law : Applicability)
    (eligibleLandlord exemptLandSupplyUnder99 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleLandlord ∧ exemptLandSupplyUnder99)

/-- T-0.1, s. 378.3. Identifies recipient deemed supply that bars landlord’s section 378.1 rebate. -/
def deemedSupplyBlocksLandlordRebate (law : Applicability)
    (recipientWillHaveCoveredDeemedSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (recipientWillHaveCoveredDeemedSupply)

/-- T-0.1, s. 378.4. Anchors first-use classification after latest qualifying work. -/
def firstResidentialUseAfterWork (law : Applicability)
    (firstUseAfterConstructionOrLastSubstantialRenovation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstUseAfterConstructionOrLastSubstantialRenovation)

/-- T-0.1, s. 378.5. Includes licences and similar occupancy arrangements in lease references. -/
def rentalLeaseIncludesOtherArrangements (law : Applicability)
    (lease licence similarArrangement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lease ∨ licence ∨ similarArrangement)

/-- T-0.1, s. 378.6. Identifies rental rebate class outside cooperative housing. -/
def nonCooperativeRentalRebateGateway (law : Applicability)
    (cooperativeHousing qualifiedRentalCase applicationsConditionsMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ cooperativeHousing ∧ qualifiedRentalCase ∧ applicationsConditionsMet)

/-- T-0.1, s. 378.7. Sums separately calculated amounts for eligible units. -/
def rentalRebateUnitSum (law : Applicability)
    (amounts : List Rat)
    (rebate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (rebate = amounts.foldl (· + ·) 0)

/-- T-0.1, s. 378.8. Identifies separate noncooperative rebate branch. -/
def nonCooperativeAlternateRentalRebateGateway (law : Applicability)
    (cooperativeHousing statutoryRentalCase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ cooperativeHousing ∧ statutoryRentalCase)

/-- T-0.1, s. 378.9. Sums unit amounts for the alternate rental branch. -/
def alternateRentalRebateUnitSum (law : Applicability)
    (amounts : List Rat)
    (rebate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (rebate = amounts.foldl (· + ·) 0)

/-- T-0.1, s. 378.10. Identifies cooperative housing for rental rebate. -/
def cooperativeRentalRebateGateway (law : Applicability)
    (cooperativeHousing statutoryRentalCase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (cooperativeHousing ∧ statutoryRentalCase)

/-- T-0.1, s. 378.11. Applies rebate calculation to eligible cooperative unit. -/
def cooperativeRentalUnitCalculationGate (law : Applicability)
    (eligibleUnder37810 qualifyingResidentialUnit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleUnder37810 ∧ qualifyingResidentialUnit)

/-- T-0.1, s. 378.12. Identifies exempt land supply within rental rebate branch. -/
def exemptLandRentalRebateGateway (law : Applicability)
    (exemptLandSupplyUnderSpecifiedProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (exemptLandSupplyUnderSpecifiedProvision)

/-- T-0.1, s. 378.13. Models statutory formula and $50,000 minimum valuation input. -/
def exemptLandRentalRebateFormula (law : Applicability)
    (qualifiedTax marketLandOrSiteValue rebate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (rebate = (36/100 * qualifiedTax) * (56250 - greater 50000 marketLandOrSiteValue)/6250)

/-- T-0.1, s. 378.15.1. Identifies special amount determination for complex or addition. -/
def specialRentalRebateValueGateway (law : Applicability)
    (rebateForComplexInterestOrAddition statutorySpecialCase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (rebateForComplexInterestOrAddition ∧ statutorySpecialCase)

/-- T-0.1, s. 378.16. Two-year deadline for rental rebate application. -/
def rentalRebateApplicationDeadline (law : Applicability)
    (yearsFromApplicableTrigger : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearsFromApplicableTrigger ≤ 2)

/-- T-0.1, s. 378.17. Identifies substantially-all branch for multi-unit complex. -/
def substantiallyAllRentalUnitsGateway (law : Applicability)
    (multiUnitComplex substantiallyAllUnitsSatisfyCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (multiUnitComplex ∧ substantiallyAllUnitsSatisfyCondition)

/-- T-0.1, s. 378.18. Identifies tax subject to the statutory double-recovery bar. -/
def rentalRebateNoDoubleRecovery (law : Applicability)
    (taxOtherwiseIncludedInRecovery : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxOtherwiseIncludedInRecovery)

/-- T-0.1, s. 378.19. Identifies former entitlement for transition. -/
def transitionalRentalRebateGateway (law : Applicability)
    (formerlyEligibleUnder3786Or37814 qualifyingResidentialUnit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (formerlyEligibleUnder3786Or37814 ∧ qualifyingResidentialUnit)

/-- T-0.1, s. 379. Identifies nonregistrant's taxable immovable sale rebate gateway. -/
def nonRegistrantImmovableSaleRebate (law : Applicability)
    (notRegistrant taxableSaleOfImmovable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notRegistrant ∧ taxableSaleOfImmovable)

/-- T-0.1, s. 379.1. Identifies related public sector sale affected by restriction. -/
def relatedPublicSectorSaleRestriction (law : Applicability)
    (taxableSaleUnder379 publicSectorBody nonArmLengthBuyer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableSaleUnder379 ∧ publicSectorBody ∧ nonArmLengthBuyer)

/-- T-0.1, s. 380. Two-year deadline from consideration due or earlier payment. -/
def immovableSaleRebateApplication (law : Applicability)
    (saleUnder379 rebateApplicationFiled : Prop)
    (yearsSinceDueOrEarlierPayment : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (saleUnder379 ∧ rebateApplicationFiled ∧ yearsSinceDueOrEarlierPayment ≤ 2)

/-- T-0.1, s. 380.1. Identifies property received through debt settlement for special treatment. -/
def nonRegistrantDebtSettlementPropertyGateway (law : Applicability)
    (creditor receivesProperty inSatisfactionOfDebt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditor ∧ receivesProperty ∧ inSatisfactionOfDebt)

/-- T-0.1, s. 380.2. Identifies nonregistrant municipality class for rebate. -/
def municipalNonRegistrantRebateGateway (law : Applicability)
    (municipalityOrDesignated notRegistrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (municipalityOrDesignated ∧ notRegistrant)

/-- T-0.1, s. 380.3. Two-year deadline after consideration due or paid before due. -/
def municipalRebateApplicationDeadline (law : Applicability)
    (yearsSinceDueOrEarlierPayment : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearsSinceDueOrEarlierPayment ≤ 2)

/-- T-0.1, s. 380.4. Identifies debt settlement under municipal rebate rules. -/
def municipalDebtSettlementPropertyGateway (law : Applicability)
    (creditor receivesProperty satisfiesDebtorObligation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditor ∧ receivesProperty ∧ satisfiesDebtorObligation)

/-- T-0.1, s. 381. Identifies legal-aid corporation for rebate. -/
def legalAidCorporationRebateGateway (law : Applicability)
    (corporationAdministersLegalAid : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationAdministersLegalAid)

/-- T-0.1, s. 382. Identifies application rule for paid tax. -/
def legalAidRebateApplicationGateway (law : Applicability)
    (coveredLegalAidCorporation taxPaid qualifiesUnder382 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredLegalAidCorporation ∧ taxPaid ∧ qualifiesUnder382)

/-- T-0.1, s. 382.1. Identifies the dedicated accessibility-device requirement. -/
def qualifyingAccessibleVehicleGate (law : Applicability)
    (vehicle equippedWithDedicatedAssistanceDevice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (vehicle ∧ equippedWithDedicatedAssistanceDevice)

/-- T-0.1, s. 382.2. Four-year filing limit and rebate of tax attributable to the certified accessibility component. -/
def accessibleVehicleSupplyRebate (law : Applicability)
    (qualifyingAccessibleVehicle allTaxPaid certifiedAmountInWriting : Prop)
    (yearsFromFirstTaxPayable certifiedPurchasePriceComponent applicableTaxRate rebate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingAccessibleVehicle ∧ allTaxPaid ∧ certifiedAmountInWriting ∧ yearsFromFirstTaxPayable ≤ 4 ∧ rebate = certifiedPurchasePriceComponent * applicableTaxRate)

/-- T-0.1, s. 382.3. Identifies supplier who may credit or pay rebate. -/
def accessibleVehicleSupplierCredit (law : Applicability)
    (registrant madeTaxableSaleOfQualifyingAccessibleVehicle : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ madeTaxableSaleOfQualifyingAccessibleVehicle)

/-- T-0.1, s. 382.4. Identifies the application routed through supplier. -/
def accessibleVehicleRebateSubmittedToSupplier (law : Applicability)
    (applicationUnder3822 submittedToRegistrant asDescribedIn3823 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationUnder3822 ∧ submittedToRegistrant ∧ asDescribedIn3823)

/-- T-0.1, s. 382.5. Models knowledge gateway for recovery of improper credit. -/
def improperAccessibleVehicleCreditKnowledge (law : Applicability)
    (paidOrCreditedUnder3823 knewOrOughtToKnow : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidOrCreditedUnder3823 ∧ knewOrOughtToKnow)

/-- T-0.1, s. 382.6. Identifies import tax rebate gateway. -/
def accessibleVehicleImportRebateGate (law : Applicability)
    (qualifyingAccessibleVehicle recipient taxUnder17 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingAccessibleVehicle ∧ recipient ∧ taxUnder17)

/-- T-0.1, s. 382.7. Identifies covered taxable written vehicle lease. -/
def accessibleVehicleWrittenLeaseGateway (law : Applicability)
    (writtenParticularAgreement taxableLease qualifyingAccessibleVehicle : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (writtenParticularAgreement ∧ taxableLease ∧ qualifyingAccessibleVehicle)

/-- T-0.1, s. 382.7.1. Identifies separate accessible vehicle import rebate. -/
def vehicleImportedModificationRebateGateway (law : Applicability)
    (motorVehicle taxUnder17 meetsSpecialAccessibilityFacts : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (motorVehicle ∧ taxUnder17 ∧ meetsSpecialAccessibilityFacts)

/-- T-0.1, s. 383. Models one ancillary supply definition branch. -/
def ancillaryExemptCoordinationSupply (law : Applicability)
    (exemptSupply organizesOrCoordinatesFacilityOrHomeMedicalSupplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (exemptSupply ∧ organizesOrCoordinatesFacilityOrHomeMedicalSupplies)

/-- T-0.1, s. 383.1. Identifies applicant to Minister outside specific municipality class. -/
def municipalityDesignationApplicationGate (law : Applicability)
    (applicant excludedDefinitionClass filedApplicationWithMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicant ∧ ¬ excludedDefinitionClass ∧ filedApplicationWithMinister)

/-- T-0.1, s. 385. Requires non-profit status and forty percent government funding. -/
def qualifyingNonProfitFundingThreshold (law : Applicability)
    (nonProfit : Prop)
    (governmentFundingFraction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonProfit ∧ 40/100 ≤ governmentFundingFraction)

/-- T-0.1, s. 385.1. Identifies qualifying nonhospital facility class. -/
def qualifyingFacilityGateway (law : Applicability)
    (facilityOrPart hospitalCentre otherQualificationCriteriaMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (facilityOrPart ∧ ¬ hospitalCentre ∧ otherQualificationCriteriaMet)

/-- T-0.1, s. 386. Identifies alternative eligibility measurement dates. -/
def publicServiceRebateStatusDate (law : Applicability)
    (eligibleOnClaimPeriodEnd eligibleOnFiscalYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleOnClaimPeriodEnd ∨ eligibleOnFiscalYearEnd)

/-- T-0.1, s. 386.1.1. Selected-body rebate status may be measured at either end date. -/
def selectedPublicServiceRebateStatusDate (law : Applicability)
    (eligibleOnClaimPeriodEnd eligibleOnFiscalYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleOnClaimPeriodEnd ∨ eligibleOnFiscalYearEnd)

/-- T-0.1, s. 386.2. Identifies overlap between entity classes subject to special rebate rule. -/
def overlappingPublicServiceStatus (law : Applicability)
    (charityOrPublicInstitutionOrQualifyingNonProfit selectedPublicServiceBody : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (charityOrPublicInstitutionOrQualifyingNonProfit ∧ selectedPublicServiceBody)

/-- T-0.1, s. 386.3. Identifies amount excluded from section 386.1.1 formula B. -/
def formulaBExclusionGate (law : Applicability)
    (otherwiseIncludedInFormulaB statutoryExclusion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherwiseIncludedInFormulaB ∧ statutoryExclusion)

/-- T-0.1, s. 386.4. Identifies special exception case outside listed entity classes. -/
def specialPublicServiceRebateGateway (law : Applicability)
    (excludedNonProfitOrSelectedPublicServiceBody specialCase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ excludedNonProfitOrSelectedPublicServiceBody ∧ specialCase)

/-- T-0.1, s. 387. Requires filing after first eligible fiscal-year day and within four years of applicable trigger. -/
def publicServiceRebateApplicationDeadline (law : Applicability)
    (afterFirstEligibleFiscalYearDay : Prop)
    (yearsFromApplicableTrigger : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (afterFirstEligibleFiscalYearDay ∧ yearsFromApplicableTrigger ≤ 4)

/-- T-0.1, s. 387.1. Identifies late supplier conduct in timing rule. -/
def lateTaxCommunicationGateway (law : Applicability)
    (taxBecamePayableInClaimPeriod supplierMissedRelevantAction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxBecamePayableInClaimPeriod ∧ supplierMissedRelevantAction)

/-- T-0.1, s. 388. Ordinary cap of one rebate application per claim period. -/
def oneApplicationPerClaimPeriod (law : Applicability)
    (section396Or397Applies : Prop)
    (applications : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (section396Or397Applies ∨ applications ≤ 1)

/-- T-0.1, s. 388.0.1. Identifies prior unclaimed rebate for carry-forward treatment. -/
def previousUnclaimedPublicServiceRebateGate (law : Applicability)
    (rebateUnder386Or38611 notClaimedForParticularPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (rebateUnder386Or38611 ∧ notClaimedForParticularPeriod)

/-- T-0.1, s. 388.1. Compensation equals prescribed amount for prescribed municipality. -/
def prescribedMunicipalCompensation (law : Applicability)
    (prescribedMunicipality : Prop)
    (prescribedAmount actualAmount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedMunicipality ∧ actualAmount = prescribedAmount)

/-- T-0.1, s. 388.2. Models the historical Montréal annual eligibility window. -/
def montrealHistoricalCompensationYears (law : Applicability)
    (montreal : Prop)
    (year : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (montreal ∧ 1996 < year ∧ year < 2017)

end QuebecLaw.QuebecSalesTax.Provisions1081To1220

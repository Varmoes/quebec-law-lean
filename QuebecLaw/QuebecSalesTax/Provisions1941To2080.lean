import Std

namespace QuebecLaw.QuebecSalesTax.Provisions1941To2080

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 645. No Title I tax on qualifying pre-July 1992 telecommunications or rent attributable before transition. -/
def legacyTelecommunicationsExclusion (a : Applicability) (sentOrReceivedDate rentPeriodDate : Nat)  (legacyTaxApplies considerationIsRent : Prop) : Prop :=
  a.verified ∧ (legacyTaxApplies ∧ (sentOrReceivedDate < 19920701 ∨ (considerationIsRent ∧ rentPeriodDate < 19920701)))

/-- Section 646. Sections 647–650 and 654 apply only to qualifying continuous conduit supply. -/
def continuousSupplyScope (a : Applicability) (deliveredPerformedOrAvailableContinuously byWirePipelineOrConduit : Prop) : Prop :=
  a.verified ∧ (deliveredPerformedOrAvailableContinuously ∧ byWirePipelineOrConduit)

/-- Section 647. No transition tax on qualifying pre-July continuous supply if consideration due or paid before November 1992. -/
def preTransitionUntaxedContinuousSupply (a : Applicability) (deliveryDate dueOrPaidDate : Nat)  (legacyRetailTaxApplies continuousSupply : Prop) : Prop :=
  a.verified ∧ (continuousSupply ∧ ¬ legacyRetailTaxApplies ∧ deliveryDate < 19920701 ∧ dueOrPaidDate < 19921101)

/-- Section 648. Tax on eligible consideration due or paid before becoming due after October 31, 1992. -/
def lateContinuousSupplyConsideration (a : Applicability) (considerationDate : Nat)  (taxableQuebecSupply legacyRetailTaxApplies supplierRegistrant dueOrPaidBeforeDue : Prop) : Prop :=
  a.verified ∧ (taxableQuebecSupply ∧ ¬ legacyRetailTaxApplies ∧ supplierRegistrant ∧ dueOrPaidBeforeDue ∧ 19921031 < considerationDate)

/-- Section 649. Deem eligible early consideration due July 1 for continuous supplies delivered after June 30, 1992. -/
def earlyConsiderationForLaterSupply (a : Applicability) (paymentOrDueDate deliveryDate deemedDueDate : Nat)  (taxableQuebecSupply previouslyTaxableButFor546 : Prop) : Prop :=
  a.verified ∧ (taxableQuebecSupply ∧ previouslyTaxableButFor546 ∧ paymentOrDueDate < 19920701 ∧ 19920630 < deliveryDate ∧ deemedDueDate = 19920701)

/-- Section 650. No Title I tax on legacy-taxed supplies delivered before July 1, 1992. -/
def legacyTaxedSupplyExclusion (a : Applicability) (deliveryDate : Nat)  (legacyRetailTaxApplies : Prop) : Prop :=
  a.verified ∧ (legacyRetailTaxApplies ∧ deliveryDate < 19920701)

/-- Section 651. Compute signed transition reconciliation A minus B on issuance of reconciliation invoice. -/
def budgetPaymentReconciliation (a : Applicability) (postTransitionTax totalTax difference : Int)  (coveredBudgetArrangement : Prop) : Prop :=
  a.verified ∧ (coveredBudgetArrangement ∧ difference = postTransitionTax - totalTax)

/-- Section 652. Positive section 651 adjustment for registered supplier. -/
def positiveBudgetReconciliation (a : Applicability) (difference : Int)  (supplierRegistrant : Prop) : Prop :=
  a.verified ∧ (0 < difference ∧ supplierRegistrant)

/-- Section 653. Negative section 651 adjustment for registered supplier. -/
def negativeBudgetReconciliation (a : Applicability) (difference : Int)  (supplierRegistrant : Prop) : Prop :=
  a.verified ∧ (difference < 0 ∧ supplierRegistrant)

/-- Section 654. Undated delivery or service during covered invoice period apportioned evenly by day. -/
def invoicePeriodTransitionScope (a : Applicability) (days total dailyPart : Nat)  (issuedInvoiceForPeriod timingCannotReasonablyBeDetermined : Prop) : Prop :=
  a.verified ∧ (issuedInvoiceForPeriod ∧ timingCannotReasonablyBeDetermined ∧ 0 < days ∧ days * dailyPart = total)

/-- Section 655. Sections 640, 647 and 648 do not apply to a Division II supply. -/
def budgetArrangementDisplacesOrdinaryRules (a : Applicability) (divisionIIApplies : Prop) : Prop :=
  a.verified ∧ (divisionIIApplies)

/-- Section 656. No Title I tax on supplies under eligible pre-May 1992 funeral or sepulture agreement. -/
def prearrangedFuneralContractExclusion (a : Applicability) (agreementDate : Nat)  (coveredFuneralOrSepultureContract : Prop) : Prop :=
  a.verified ∧ (coveredFuneralOrSepultureContract ∧ agreementDate < 19920501)

/-- Section 657. Selected definition of qualifying inventory of building materials. -/
def qualifyingInventoryBuildingMaterials (a : Applicability) (legacyRetailTaxPaid inQuebecInventory heldForConstructionBusiness installedOrDeliveredToSite capitalProperty includedInOthersInventory : Prop) : Prop :=
  a.verified ∧ (legacyRetailTaxPaid ∧ inQuebecInventory ∧ heldForConstructionBusiness ∧ ¬ installedOrDeliveredToSite ∧ ¬ capitalProperty ∧ ¬ includedInOthersInventory)

/-- Section 658. Rebate legacy sales tax paid on covered opening inventory. -/
def historicalInventoryRebate (a : Applicability) (legacySalesTax rebate : Nat)  (registeredJuly1_1992 specifiedPropertyInOpeningInventory timelyApplication : Prop) : Prop :=
  a.verified ∧ (registeredJuly1_1992 ∧ specifiedPropertyInOpeningInventory ∧ timelyApplication ∧ rebate = legacySalesTax)

/-- Section 659. Qualifying used movable inventory deemed acquired for half prescribed inventory value. -/
def usedInventoryDeemedConsideration (a : Applicability) (inventoryValuation deemedConsideration : Nat)  (registeredJuly1_1992 qualifiedUsedGoodsInOpeningInventory : Prop) : Prop :=
  a.verified ∧ (registeredJuly1_1992 ∧ qualifiedUsedGoodsInOpeningInventory ∧ 2 * deemedConsideration = inventoryValuation)

/-- Section 660. Inventory reference time is opening of July 1, 1992, independently of permitted count date. -/
def historicalOpeningInventoryDate (a : Applicability) (referenceDate : Nat) : Prop :=
  a.verified ∧ (referenceDate = 19920701)

/-- Section 661. File inventory refund application before July 1, 1993 in prescribed form. -/
def inventoryRebateFiling (a : Applicability) (filingDate : Nat)  (formAndInformationPrescribed : Prop) : Prop :=
  a.verified ∧ (filingDate < 19930701 ∧ formAndInformationPrescribed)

/-- Section 662. Interest begins at later of September 1, 1992 and thirty-one days after application receipt. -/
def inventoryRefundInterestStart (a : Applicability) (september1SerialDay applicationSerialDay startSerialDay : Nat)  (section658Rebate : Prop) : Prop :=
  a.verified ∧ (section658Rebate ∧ startSerialDay = max september1SerialDay (applicationSerialDay + 31))

/-- Section 663. Estimated tax is prescribed amount expressed in prescribed manner for residential complex. -/
def estimatedResidentialTax (a : Applicability) (complexCovered estimatedTaxDeterminedInPrescribedManner : Prop) : Prop :=
  a.verified ∧ (complexCovered ∧ estimatedTaxDeterminedInPrescribedManner)

/-- Section 664. Builder lease deemed-supply route with specified possession and completion dates. -/
def builderLeaseRebate (a : Applicability) (firstPossession substantialCompletion : Nat)  (specifiedSingleUnitComplex builderDeemedTaxableSupply taxUnder16 : Prop) : Prop :=
  a.verified ∧ (specifiedSingleUnitComplex ∧ builderDeemedTaxableSupply ∧ taxUnder16 ∧ 19920630 < firstPossession ∧ firstPossession < 19960101 ∧ substantialCompletion < 19930101)

/-- Section 665. Qualifying taxable sale of specified single unit with historical deadlines. -/
def singleUnitSaleRebate (a : Applicability) (firstPossession substantialCompletion : Nat)  (taxableSaleByBuilderToIndividual taxUnder16 : Prop) : Prop :=
  a.verified ∧ (taxableSaleByBuilderToIndividual ∧ taxUnder16 ∧ 19920630 < firstPossession ∧ firstPossession < 19960101 ∧ substantialCompletion < 19930101)

/-- Section 666. 50% of estimated tax for first statutory single-unit completion band and possession before October 1992. -/
def ordinarySingleUnitRebateBand (a : Applicability) (percentCompleted estimatedTax rebate possessionDate : Nat)  (eligibleComplex : Prop) : Prop :=
  a.verified ∧ (eligibleComplex ∧ 25 ≤ percentCompleted ∧ percentCompleted ≤ 50 ∧ possessionDate < 19921001 ∧ 2 * rebate = estimatedTax)

/-- Section 667. Covered builder owns or possesses complex before transition without qualifying transfer. -/
def unsoldComplexBuilderGate (a : Applicability) (ownedOrPossessedImmediatelyBeforeJuly1_1992 transferredToNonBuilder excludedUnder227Or228 : Prop) : Prop :=
  a.verified ∧ (ownedOrPossessedImmediatelyBeforeJuly1_1992 ∧ ¬ transferredToNonBuilder ∧ ¬ excludedUnder227Or228)

/-- Section 668. 50% or 75% multi-unit rebate depending on July 1, 1992 completion band. -/
def multiUnitRebateBands (a : Applicability) (percentCompleted estimatedTax rebate : Nat)  (eligibleMultiUnitComplex : Prop) : Prop :=
  a.verified ∧ (eligibleMultiUnitComplex ∧ ((25 < percentCompleted ∧ percentCompleted ≤ 50 ∧ 2 * rebate = estimatedTax) ∨ (50 < percentCompleted ∧ 4 * rebate = 3 * estimatedTax)))

/-- Section 669. File prescribed rebate before July 1, 1996 with no rebate already paid to another beneficiary. -/
def legacyResidentialRebateFiling (a : Applicability) (filedDate : Nat)  (prescribedForm otherRecipientAlreadyPaid : Prop) : Prop :=
  a.verified ∧ (filedDate < 19960701 ∧ prescribedForm ∧ ¬ otherRecipientAlreadyPaid)

/-- Section 669.1. Where estimated tax derives from consideration, application must follow section 16 tax becoming payable. -/
def estimatedTaxBasedOnConsideration (a : Applicability) (estimatedTaxBasedOnConsideration applicationAfterTaxUnder16Payable : Prop) : Prop :=
  a.verified ∧ (estimatedTaxBasedOnConsideration → applicationAfterTaxUnder16Payable)

/-- Section 670. For this division deem sections 223–231.1 in force before July 1, 1992. -/
def historicDeemedCommencement (a : Applicability) (forCurrentDivision provisionAmong223To231_1 : Prop) : Prop :=
  a.verified ∧ (forCurrentDivision ∧ provisionAmong223To231_1)

/-- Section 670.1. Selected eligibility for non-cooperative purchaser under first federal route, written purchase agreement before May 3, 2006, both transfers after June 30, 2006, and statutory rebate and tax requirements. -/
def saleRebateEligibility2006 (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ ¬ cooperativeCorporation ∧ agreementDate < 20060503 ∧ 20060630 < ownershipTransfer ∧ 20060630 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.2. Single federal rebate basis, QST amount at 7.5% of verified federal rebate. -/
def saleRebateAmount2006 (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.3. Selected eligibility for non-cooperative purchaser under second federal route, written purchase agreement before May 3, 2006, both transfers after June 30, 2006, and statutory rebate and tax requirements. -/
def rentalSaleRebateEligibility2006 (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ ¬ cooperativeCorporation ∧ agreementDate < 20060503 ∧ 20060630 < ownershipTransfer ∧ 20060630 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.4. Adjusted purchaser rebate for specified rental supply uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def rentalSaleRebateAmount2006 (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.5. Selected eligibility for non-cooperative purchaser under third federal route, written purchase agreement before May 3, 2006, both transfers after June 30, 2006, and statutory rebate and tax requirements. -/
def otherSaleRebateEligibility2006 (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ ¬ cooperativeCorporation ∧ agreementDate < 20060503 ∧ 20060630 < ownershipTransfer ∧ 20060630 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.6. Separate federal rebate basis for later statutory purchaser category, QST amount at 7.5% of verified federal rebate. -/
def otherSaleRebateAmount2006 (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.7. Selected eligibility for cooperative housing corporation, written purchase agreement before May 3, 2006, both transfers after June 30, 2006, and statutory rebate and tax requirements. -/
def cooperativeSaleRebateEligibility2006 (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ cooperativeCorporation ∧ agreementDate < 20060503 ∧ 20060630 < ownershipTransfer ∧ 20060630 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.8. Cooperative amount for listed Québec rebate eligibility equals 7.5% of federal basis using the prescribed clause-B amount. -/
def cooperativeSaleAmount2006 (a : Applicability) (federalBasis provincialAmount : Nat)  (eligibleForListedQuebecRebate federalClauseBUsed : Prop) : Prop :=
  a.verified ∧ (eligibleForListedQuebecRebate ∧ federalClauseBUsed ∧ 40 * provincialAmount = 3 * federalBasis)

/-- Section 670.9. Selected eligibility for individual purchaser under specific federal route, written purchase agreement before May 3, 2006, both transfers after June 30, 2006, and statutory rebate and tax requirements. -/
def individualSaleRebateEligibility2006 (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale individualPurchaser federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ individualPurchaser ∧ agreementDate < 20060503 ∧ 20060630 < ownershipTransfer ∧ 20060630 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.10. Adjusted qualifying individual purchaser rebate uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def individualSaleRebateAmount2006 (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.11. Treat joint recipients of individual sale as a group, with ordinary applicant restriction. -/
def individualSaleGroup2006 (a : Applicability) (recipients : Nat)  (otherwiseSubjectToApplicantRestriction sameIndividualAsEarlierClaim : Prop) : Prop :=
  a.verified ∧ (2 ≤ recipients ∧ (otherwiseSubjectToApplicantRestriction → sameIndividualAsEarlierClaim))

/-- Section 670.12. Covered application due within two years of ownership transfer. -/
def saleFilingDeadline2006 (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.13. Selected recipient eligibility in single-unit or co-ownership lease and building sale, with written agreement before May 3, 2006 and possession after June 30, 2006. -/
def smallComplexRecipientAdjustedEligibility2006 (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale recipient builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ recipient ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20060630 < possessionDate)

/-- Section 670.14. Adjusted recipient rebate for small complex or co-ownership uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def smallComplexRecipientAdjustedAmount2006 (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.15. Selected builder eligibility in single-unit or co-ownership lease and building sale, with written agreement before May 3, 2006 and possession after June 30, 2006. -/
def smallComplexBuilderAdjustedEligibility2006 (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale builder builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builder ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20060630 < possessionDate)

/-- Section 670.16. Adjusted builder rebate for small complex or co-ownership uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def smallComplexBuilderAdjustedAmount2006 (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.17. Selected recipient eligibility in single-unit or co-ownership lease and building sale, with written agreement before May 3, 2006 and possession after June 30, 2006. -/
def smallComplexRecipientFlatEligibility2006 (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale recipient builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ recipient ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20060630 < possessionDate)

/-- Section 670.18. Recipient flat-rate rebate for small complex or co-ownership, QST amount at 7.5% of verified federal rebate. -/
def smallComplexRecipientFlatAmount2006 (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.19. Selected builder eligibility in single-unit or co-ownership lease and building sale, with written agreement before May 3, 2006 and possession after June 30, 2006. -/
def smallComplexBuilderFlatEligibility2006 (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale builder builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builder ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20060630 < possessionDate)

/-- Section 670.20. Builder flat-rate rebate for small complex or co-ownership, QST amount at 7.5% of verified federal rebate. -/
def smallComplexBuilderFlatAmount2006 (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.21. Treat joint recipients of small-complex lease and building sale as a group, with applicant restriction for adjusted recipient rebate. -/
def smallComplexGroup2006 (a : Applicability) (recipients : Nat)  (otherwiseSubjectToApplicantRestriction sameIndividualAsEarlierClaim : Prop) : Prop :=
  a.verified ∧ (2 ≤ recipients ∧ (otherwiseSubjectToApplicantRestriction → sameIndividualAsEarlierClaim))

/-- Section 670.22. Covered application due within two years of recipient possession or builder deemed payment month-end. -/
def smallComplexFilingDeadline2006 (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.23. Selected recipient rebate for larger complex or addition in direct agreement before May 3, 2006, with operative supply or possession after June 30, 2006. -/
def largeComplexRecipientEligibility2006 (a : Applicability) (agreementDate possessionDate : Nat)  (written largerComplexOrAddition exemptLandLeaseOrAssignment exemptBuildingSale builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ largerComplexOrAddition ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20060630 < possessionDate)

/-- Section 670.24. Larger complex recipient uses adjusted formula when eligible for listed Québec rebate and 7.5% federal basis otherwise. -/
def largeComplexRecipientAmount2006 (a : Applicability) (federalBasis offset denominator provincialAmount : Nat)  (eligibleForListedQuebecRebate : Prop) : Prop :=
  a.verified ∧ ((eligibleForListedQuebecRebate ∧ 0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalBasis * (denominator - offset)) ∨ (¬ eligibleForListedQuebecRebate ∧ 40 * provincialAmount = 3 * federalBasis))

/-- Section 670.25. Treat joint recipients of large-complex lease and building sale as a group, with applicant restriction for adjusted recipient rebate. -/
def largeComplexGroup2006 (a : Applicability) (recipients : Nat)  (otherwiseSubjectToApplicantRestriction sameIndividualAsEarlierClaim : Prop) : Prop :=
  a.verified ∧ (2 ≤ recipients ∧ (otherwiseSubjectToApplicantRestriction → sameIndividualAsEarlierClaim))

/-- Section 670.26. Covered application due within two years of recipient possession. -/
def largeComplexRecipientFilingDeadline2006 (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.27. Selected builder rebate for larger complex or addition in direct agreement before May 3, 2006, with operative supply or possession after June 30, 2006. -/
def largeComplexBuilderEligibility2006 (a : Applicability) (agreementDate deemedSupplyDate : Nat)  (written largerComplexOrAddition exemptLandLeaseOrAssignment exemptBuildingSale builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ largerComplexOrAddition ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20060630 < deemedSupplyDate)

/-- Section 670.28. Adjusted builder rebate for larger residential complex or addition uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def largeComplexBuilderAdjustedAmount2006 (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.29. Covered application due within two years of builder deemed payment month-end. -/
def largeComplexBuilderFilingDeadline2006 (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.30. Selected eligibility for non-cooperative purchaser under first federal route, written purchase agreement before May 3, 2006, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def saleRebateEligibility2008Earlier (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ ¬ cooperativeCorporation ∧ agreementDate < 20060503 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.31. Single federal rebate basis, QST amount at 7.5% of verified federal rebate. This additional amount is added to the amount under section 670.2. -/
def saleRebateAmount2008Earlier (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.32. Selected eligibility for non-cooperative purchaser under second federal route, written purchase agreement before May 3, 2006, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def rentalSaleRebateEligibility2008Earlier (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ ¬ cooperativeCorporation ∧ agreementDate < 20060503 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.33. Adjusted purchaser rebate for specified rental supply uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. This additional amount is added to the amount under section 670.4. -/
def rentalSaleRebateAmount2008Earlier (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.34. Selected eligibility for non-cooperative purchaser under third federal route, written purchase agreement before May 3, 2006, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def otherSaleRebateEligibility2008Earlier (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ ¬ cooperativeCorporation ∧ agreementDate < 20060503 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.35. Separate federal rebate basis for later statutory purchaser category, QST amount at 7.5% of verified federal rebate. This additional amount is added to the amount under section 670.6. -/
def otherSaleRebateAmount2008Earlier (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.36. Selected eligibility for cooperative housing corporation, written purchase agreement before May 3, 2006, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def cooperativeSaleRebateEligibility2008Earlier (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ cooperativeCorporation ∧ agreementDate < 20060503 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.37. Cooperative amount for listed Québec rebate eligibility equals 7.5% of federal basis using the prescribed clause-B amount. Additional to section 670.8. -/
def cooperativeSaleAmount2008Earlier (a : Applicability) (federalBasis provincialAmount : Nat)  (eligibleForListedQuebecRebate federalClauseBUsed : Prop) : Prop :=
  a.verified ∧ (eligibleForListedQuebecRebate ∧ federalClauseBUsed ∧ 40 * provincialAmount = 3 * federalBasis)

/-- Section 670.38. Selected eligibility for individual purchaser under specific federal route, written purchase agreement before May 3, 2006, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def individualSaleRebateEligibility2008Earlier (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale individualPurchaser federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ individualPurchaser ∧ agreementDate < 20060503 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.39. Adjusted qualifying individual purchaser rebate uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. This additional amount is added to the amount under section 670.10. -/
def individualSaleRebateAmount2008Earlier (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.40. Treat joint recipients of individual sale as a group, with ordinary applicant restriction. -/
def individualSaleGroup2008Earlier (a : Applicability) (recipients : Nat)  (otherwiseSubjectToApplicantRestriction sameIndividualAsEarlierClaim : Prop) : Prop :=
  a.verified ∧ (2 ≤ recipients ∧ (otherwiseSubjectToApplicantRestriction → sameIndividualAsEarlierClaim))

/-- Section 670.41. Covered application due within two years of ownership transfer. -/
def saleFilingDeadline2008Earlier (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.42. Selected recipient eligibility in single-unit or co-ownership lease and building sale, with written agreement before May 3, 2006 and possession after December 31, 2007. -/
def smallComplexRecipientAdjustedEligibility2008Earlier (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale recipient builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ recipient ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20071231 < possessionDate)

/-- Section 670.43. Adjusted recipient rebate for small complex or co-ownership uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. This additional amount is added to the amount under section 670.14. -/
def smallComplexRecipientAdjustedAmount2008Earlier (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.44. Selected builder eligibility in single-unit or co-ownership lease and building sale, with written agreement before May 3, 2006 and possession after December 31, 2007. -/
def smallComplexBuilderAdjustedEligibility2008Earlier (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale builder builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builder ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20071231 < possessionDate)

/-- Section 670.45. Adjusted builder rebate for small complex or co-ownership uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. This additional amount is added to the amount under section 670.16. -/
def smallComplexBuilderAdjustedAmount2008Earlier (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.46. Selected recipient eligibility in single-unit or co-ownership lease and building sale, with written agreement before May 3, 2006 and possession after December 31, 2007. -/
def smallComplexRecipientFlatEligibility2008Earlier (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale recipient builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ recipient ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20071231 < possessionDate)

/-- Section 670.47. Recipient flat-rate rebate for small complex or co-ownership, QST amount at 7.5% of verified federal rebate. This additional amount is added to the amount under section 670.18. -/
def smallComplexRecipientFlatAmount2008Earlier (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.48. Selected builder eligibility in single-unit or co-ownership lease and building sale, with written agreement before May 3, 2006 and possession after December 31, 2007. -/
def smallComplexBuilderFlatEligibility2008Earlier (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale builder builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builder ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20071231 < possessionDate)

/-- Section 670.49. Builder flat-rate rebate for small complex or co-ownership, QST amount at 7.5% of verified federal rebate. This additional amount is added to the amount under section 670.20. -/
def smallComplexBuilderFlatAmount2008Earlier (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.50. Treat joint recipients of small-complex lease and building sale as a group, with applicant restriction for adjusted recipient rebate. -/
def smallComplexGroup2008Earlier (a : Applicability) (recipients : Nat)  (otherwiseSubjectToApplicantRestriction sameIndividualAsEarlierClaim : Prop) : Prop :=
  a.verified ∧ (2 ≤ recipients ∧ (otherwiseSubjectToApplicantRestriction → sameIndividualAsEarlierClaim))

/-- Section 670.51. Covered application due within two years of recipient possession or builder deemed payment month-end. -/
def smallComplexFilingDeadline2008Earlier (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.52. Selected recipient rebate for larger complex or addition in direct agreement before May 3, 2006, with operative supply or possession after December 31, 2007. -/
def largeComplexRecipientEligibility2008Earlier (a : Applicability) (agreementDate possessionDate : Nat)  (written largerComplexOrAddition exemptLandLeaseOrAssignment exemptBuildingSale builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ largerComplexOrAddition ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20071231 < possessionDate)

/-- Section 670.53. Larger complex recipient uses adjusted formula when eligible for listed Québec rebate and 7.5% federal basis otherwise. Additional to section 670.24. -/
def largeComplexRecipientAmount2008Earlier (a : Applicability) (federalBasis offset denominator provincialAmount : Nat)  (eligibleForListedQuebecRebate : Prop) : Prop :=
  a.verified ∧ ((eligibleForListedQuebecRebate ∧ 0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalBasis * (denominator - offset)) ∨ (¬ eligibleForListedQuebecRebate ∧ 40 * provincialAmount = 3 * federalBasis))

/-- Section 670.54. Treat joint recipients of large-complex lease and building sale as a group, with applicant restriction for adjusted recipient rebate. -/
def largeComplexGroup2008Earlier (a : Applicability) (recipients : Nat)  (otherwiseSubjectToApplicantRestriction sameIndividualAsEarlierClaim : Prop) : Prop :=
  a.verified ∧ (2 ≤ recipients ∧ (otherwiseSubjectToApplicantRestriction → sameIndividualAsEarlierClaim))

/-- Section 670.55. Covered application due within two years of recipient possession. -/
def largeComplexRecipientFilingDeadline2008Earlier (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.56. Selected builder rebate for larger complex or addition in direct agreement before May 3, 2006, with operative supply or possession after December 31, 2007. -/
def largeComplexBuilderEligibility2008Earlier (a : Applicability) (agreementDate deemedSupplyDate : Nat)  (written largerComplexOrAddition exemptLandLeaseOrAssignment exemptBuildingSale builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ largerComplexOrAddition ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ agreementDate < 20060503 ∧ 20071231 < deemedSupplyDate)

/-- Section 670.57. Adjusted builder rebate for larger residential complex or addition uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. This additional amount is added to the amount under section 670.28. -/
def largeComplexBuilderAdjustedAmount2008Earlier (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.58. Covered application due within two years of builder deemed payment month-end. -/
def largeComplexBuilderFilingDeadline2008Earlier (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.59. Selected eligibility for non-cooperative purchaser under first federal route, written purchase agreement after May 2, 2006 and before October 31, 2007, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def saleRebateEligibility2008Later (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ ¬ cooperativeCorporation ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.60. Single federal rebate basis, QST amount at 7.5% of verified federal rebate. -/
def saleRebateAmount2008Later (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.61. Selected eligibility for non-cooperative purchaser under second federal route, written purchase agreement after May 2, 2006 and before October 31, 2007, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def rentalSaleRebateEligibility2008Later (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ ¬ cooperativeCorporation ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.62. Adjusted purchaser rebate for specified rental supply uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def rentalSaleRebateAmount2008Later (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.63. Selected eligibility for non-cooperative purchaser under third federal route, written purchase agreement after May 2, 2006 and before October 31, 2007, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def otherSaleRebateEligibility2008Later (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ ¬ cooperativeCorporation ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.64. Separate federal rebate basis for later statutory purchaser category, QST amount at 7.5% of verified federal rebate. -/
def otherSaleRebateAmount2008Later (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.65. Selected eligibility for cooperative housing corporation, written purchase agreement after May 2, 2006 and before October 31, 2007, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def cooperativeSaleRebateEligibility2008Later (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale cooperativeCorporation federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ cooperativeCorporation ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.66. Cooperative amount for listed Québec rebate eligibility equals 7.5% of federal basis using the prescribed clause-B amount. -/
def cooperativeSaleAmount2008Later (a : Applicability) (federalBasis provincialAmount : Nat)  (eligibleForListedQuebecRebate federalClauseBUsed : Prop) : Prop :=
  a.verified ∧ (eligibleForListedQuebecRebate ∧ federalClauseBUsed ∧ 40 * provincialAmount = 3 * federalBasis)

/-- Section 670.67. Selected eligibility for individual purchaser under specific federal route, written purchase agreement after May 2, 2006 and before October 31, 2007, both transfers after December 31, 2007, and statutory rebate and tax requirements. -/
def individualSaleRebateEligibility2008Later (a : Applicability) (agreementDate ownershipTransfer possessionTransfer : Nat)  (written taxableResidentialSale individualPurchaser federalRebateEntitled fullSection16TaxPaid : Prop) : Prop :=
  a.verified ∧ (written ∧ taxableResidentialSale ∧ individualPurchaser ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < ownershipTransfer ∧ 20071231 < possessionTransfer ∧ federalRebateEntitled ∧ fullSection16TaxPaid)

/-- Section 670.68. Adjusted qualifying individual purchaser rebate uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def individualSaleRebateAmount2008Later (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.69. Treat joint recipients of individual sale as a group, with ordinary applicant restriction. -/
def individualSaleGroup2008Later (a : Applicability) (recipients : Nat)  (otherwiseSubjectToApplicantRestriction sameIndividualAsEarlierClaim : Prop) : Prop :=
  a.verified ∧ (2 ≤ recipients ∧ (otherwiseSubjectToApplicantRestriction → sameIndividualAsEarlierClaim))

/-- Section 670.70. Covered application due within two years of ownership transfer. -/
def saleFilingDeadline2008Later (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.71. Selected recipient eligibility in single-unit or co-ownership lease and building sale, with written agreement after May 2, 2006 and before October 31, 2007 and possession after December 31, 2007. -/
def smallComplexRecipientAdjustedEligibility2008Later (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale recipient builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ recipient ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < possessionDate)

/-- Section 670.72. Adjusted recipient rebate for small complex or co-ownership uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def smallComplexRecipientAdjustedAmount2008Later (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.73. Selected builder eligibility in single-unit or co-ownership lease and building sale, with written agreement after May 2, 2006 and before October 31, 2007 and possession after December 31, 2007. -/
def smallComplexBuilderAdjustedEligibility2008Later (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale builder builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builder ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < possessionDate)

/-- Section 670.74. Adjusted builder rebate for small complex or co-ownership uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def smallComplexBuilderAdjustedAmount2008Later (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.75. Selected recipient eligibility in single-unit or co-ownership lease and building sale, with written agreement after May 2, 2006 and before October 31, 2007 and possession after December 31, 2007. -/
def smallComplexRecipientFlatEligibility2008Later (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale recipient builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ recipient ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < possessionDate)

/-- Section 670.76. Recipient flat-rate rebate for small complex or co-ownership, QST amount at 7.5% of verified federal rebate. -/
def smallComplexRecipientFlatAmount2008Later (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.77. Selected builder eligibility in single-unit or co-ownership lease and building sale, with written agreement after May 2, 2006 and before October 31, 2007 and possession after December 31, 2007. -/
def smallComplexBuilderFlatEligibility2008Later (a : Applicability) (agreementDate possessionDate : Nat)  (written singleUnitOrCoownership exemptLandLeaseOrAssignment exemptBuildingSale builder builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ singleUnitOrCoownership ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builder ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < possessionDate)

/-- Section 670.78. Builder flat-rate rebate for small complex or co-ownership, QST amount at 7.5% of verified federal rebate. -/
def smallComplexBuilderFlatAmount2008Later (a : Applicability) (federalRebate provincialAmount : Nat) : Prop :=
  a.verified ∧ (40 * provincialAmount = 3 * federalRebate)

/-- Section 670.79. Treat joint recipients of small-complex lease and building sale as a group, with applicant restriction for adjusted recipient rebate. -/
def smallComplexGroup2008Later (a : Applicability) (recipients : Nat)  (otherwiseSubjectToApplicantRestriction sameIndividualAsEarlierClaim : Prop) : Prop :=
  a.verified ∧ (2 ≤ recipients ∧ (otherwiseSubjectToApplicantRestriction → sameIndividualAsEarlierClaim))

/-- Section 670.80. Covered application due within two years of recipient possession or builder deemed payment month-end. -/
def smallComplexFilingDeadline2008Later (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.81. Selected recipient rebate for larger complex or addition in direct agreement after May 2, 2006 and before October 31, 2007, with operative supply or possession after December 31, 2007. -/
def largeComplexRecipientEligibility2008Later (a : Applicability) (agreementDate possessionDate : Nat)  (written largerComplexOrAddition exemptLandLeaseOrAssignment exemptBuildingSale builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ largerComplexOrAddition ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < possessionDate)

/-- Section 670.82. Larger complex recipient uses adjusted formula when eligible for listed Québec rebate and 7.5% federal basis otherwise. -/
def largeComplexRecipientAmount2008Later (a : Applicability) (federalBasis offset denominator provincialAmount : Nat)  (eligibleForListedQuebecRebate : Prop) : Prop :=
  a.verified ∧ ((eligibleForListedQuebecRebate ∧ 0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalBasis * (denominator - offset)) ∨ (¬ eligibleForListedQuebecRebate ∧ 40 * provincialAmount = 3 * federalBasis))

/-- Section 670.83. Treat joint recipients of large-complex lease and building sale as a group, with applicant restriction for adjusted recipient rebate. -/
def largeComplexGroup2008Later (a : Applicability) (recipients : Nat)  (otherwiseSubjectToApplicantRestriction sameIndividualAsEarlierClaim : Prop) : Prop :=
  a.verified ∧ (2 ≤ recipients ∧ (otherwiseSubjectToApplicantRestriction → sameIndividualAsEarlierClaim))

/-- Section 670.84. Covered application due within two years of recipient possession. -/
def largeComplexRecipientFilingDeadline2008Later (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 670.85. Selected builder rebate for larger complex or addition in direct agreement after May 2, 2006 and before October 31, 2007, with operative supply or possession after December 31, 2007. -/
def largeComplexBuilderEligibility2008Later (a : Applicability) (agreementDate deemedSupplyDate : Nat)  (written largerComplexOrAddition exemptLandLeaseOrAssignment exemptBuildingSale builderDeemedSupply federalRebateEntitled : Prop) : Prop :=
  a.verified ∧ (written ∧ largerComplexOrAddition ∧ exemptLandLeaseOrAssignment ∧ exemptBuildingSale ∧ builderDeemedSupply ∧ federalRebateEntitled ∧ 20060502 < agreementDate ∧ agreementDate < 20071031 ∧ 20071231 < deemedSupplyDate)

/-- Section 670.86. Adjusted builder rebate for larger residential complex or addition uses A × 7.5% × (1 − B/C), with independently verified inputs in common units. -/
def largeComplexBuilderAdjustedAmount2008Later (a : Applicability) (federalRebate offset denominator provincialAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ offset ≤ denominator ∧ 40 * denominator * provincialAmount = 3 * federalRebate * (denominator - offset))

/-- Section 670.87. Covered application due within two years of builder deemed payment month-end. -/
def largeComplexBuilderFilingDeadline2008Later (a : Applicability) (filedDate verifiedTwoYearDeadline : Nat)  (appliedForCoveredRebate : Prop) : Prop :=
  a.verified ∧ (appliedForCoveredRebate ∧ filedDate ≤ verifiedTwoYearDeadline)

/-- Section 671. Recipient obtains tax rebate from supplier during statutory 1991–1992 window. -/
def historicTaxRebateEntitlement (a : Applicability) (dateKey taxPaid rebate : Nat)  (supplyUnder673 : Prop) : Prop :=
  a.verified ∧ (supplyUnder673 ∧ 19911025 ≤ dateKey ∧ dateKey ≤ 19920401 ∧ rebate = taxPaid)

/-- Section 672. Supplier rebates tax paid and keeps evidence. -/
def supplierPaysAndRecordsHistoricRebate (a : Applicability) (madeSupplyUnder671 fullPaidTaxRebated keptEvidence : Prop) : Prop :=
  a.verified ∧ (madeSupplyUnder671 → fullPaidTaxRebated ∧ keptEvidence)

/-- Section 673. Qualifying supply under listed former tax enactments. -/
def historicRebateQualifyingSupply (a : Applicability) (paidSpecifiedLegacyTax qualifiesForStatutoryRebate : Prop) : Prop :=
  a.verified ∧ (paidSpecifiedLegacyTax ∧ qualifiesForStatutoryRebate)

/-- Section 674. Covered tax deemed collected under a fiscal law for specified former revenue provisions. -/
def legacyAmountDeemedCollectedUnderFiscalLaw (a : Applicability) (dateKey : Nat)  (taxCollectedOnSection671Supply forEnumeratedLegacyProvision : Prop) : Prop :=
  a.verified ∧ (19911025 ≤ dateKey ∧ taxCollectedOnSection671Supply ∧ forEnumeratedLegacyProvision)

/-- Section 674.1. Excess paid rebate for qualifying supply within May–September 1992 window. -/
def historicExcessTaxRebate (a : Applicability) (dateKey paid required rebate : Nat)  (supplyUnder6743 : Prop) : Prop :=
  a.verified ∧ (supplyUnder6743 ∧ 19920515 ≤ dateKey ∧ dateKey ≤ 19920901 ∧ rebate = paid - required)

/-- Section 674.2. Supplier rebates excess over tax due and retains evidence. -/
def supplierPaysAndRecordsExcessRebate (a : Applicability) (paid required rebated : Nat)  (madeSupplyUnder6741 keepsEvidence : Prop) : Prop :=
  a.verified ∧ (madeSupplyUnder6741 → rebated = paid - required ∧ keepsEvidence)

/-- Section 674.3. Scope of supplies under historical excess payment rebate. -/
def historicExcessRebateSupply (a : Applicability) (paidTaxUnderListedAct paidInExcessStatutoryAmount otherConditions : Prop) : Prop :=
  a.verified ∧ (paidTaxUnderListedAct ∧ paidInExcessStatutoryAmount ∧ otherConditions)

/-- Section 674.4. Tax on covered excess-payment supply deemed collected under fiscal law for listed legacy rules. -/
def legacyExcessAmountDeemedCollectedUnderFiscalLaw (a : Applicability) (dateKey : Nat)  (taxCollectedOnSection6741Supply forEnumeratedLegacyProvision : Prop) : Prop :=
  a.verified ∧ (19920515 ≤ dateKey ∧ taxCollectedOnSection6741Supply ∧ forEnumeratedLegacyProvision)

/-- Section 674.4.1. Supplier refunds tax on consideration later refunded or credited for qualifying earlier service. -/
def historicalServiceTaxRefund (a : Applicability) (supplyDate refundDate ratePercent : Nat)  (taxableService section16TaxPaid considerationRefundedOrCredited excludedSupply : Prop) : Prop :=
  a.verified ∧ (taxableService ∧ section16TaxPaid ∧ supplyDate < 19940513 ∧ 19940512 < refundDate ∧ (ratePercent = 8 ∨ ratePercent = 4) ∧ considerationRefundedOrCredited ∧ ¬ excludedSupply)

/-- Section 674.4.2. Allow supplier deduction to extent refunded tax previously included. -/
def supplierNetTaxRefundAdjustment (a : Applicability) (refundedUnder67441 includedInCurrentOrEarlierNetTax : Prop) : Prop :=
  a.verified ∧ (refundedUnder67441 ∧ includedInCurrentOrEarlierNetTax)

/-- Section 674.5. Reduced portion deemed not payable for rebate under sections 400–402.2. -/
def reducedConsiderationRebate (a : Applicability) (remittedUnder628Or640 considerationReduced noInputRefundOrRebateOtherThanThisSection : Prop) : Prop :=
  a.verified ∧ (remittedUnder628Or640 ∧ considerationReduced ∧ noInputRefundOrRebateOtherThanThisSection)

/-- Section 674.6. Apply Title I Chapter IX with necessary adaptations. -/
def applyGeneralRebateChapter (a : Applicability) (underChapterDivisionsIToIII necessaryModificationsVerified : Prop) : Prop :=
  a.verified ∧ (underChapterDivisionsIToIII ∧ necessaryModificationsVerified)

/-- Section 675. Legacy certificate holder deemed registered under specified Title I division. -/
def deemedLegacyRegistrant (a : Applicability) (heldRetailSalesCertificateOnJune30_1992 : Prop) : Prop :=
  a.verified ∧ (heldRetailSalesCertificateOnJune30_1992)

/-- Section 676. Qualified small supplier with federal registration must apply for Québec registration. -/
def historicSmallSupplierRegistration (a : Applicability) (smallSupplier federalRegistrantJune30_1992 deemedUnder675 appliedForRegistration : Prop) : Prop :=
  a.verified ∧ (smallSupplier ∧ federalRegistrantJune30_1992 ∧ ¬ deemedUnder675 → appliedForRegistration)

/-- Section 677. Regulatory power to specify covered corporeal movable property. Repealed heads excluded. -/
def regulateSpecifiedMovableProperty (a : Applicability) (governmentRegulation identifiesMovablePropertyForSection1 : Prop) : Prop :=
  a.verified ∧ (governmentRegulation ∧ identifiesMovablePropertyForSection1)

/-- Section 678. Act binds Québec government and specified entities. -/
def actBindsQuebecGovernment (a : Applicability) (governmentDepartmentAgencyOrMandatary : Prop) : Prop :=
  a.verified ∧ (governmentDepartmentAgencyOrMandatary)

/-- Section 681. Minister may agree in writing with registrant to facilitate collection or prevent duplicate payments. -/
def writtenCollectionAgreement (a : Applicability) (registrationCertificateHolder writtenAgreement purposeCollectionOrPreventDuplication : Prop) : Prop :=
  a.verified ∧ (registrationCertificateHolder ∧ writtenAgreement ∧ purposeCollectionOrPreventDuplication)

/-- Section 682. Titles do not cross-apply absent express provision. -/
def separateTitles (a : Applicability) (appliesAcrossTitles expressCrossTitleApplication : Prop) : Prop :=
  a.verified ∧ (appliesAcrossTitles → expressCrossTitleApplication)

/-- Section 683. Transfer entire rebate right unconditionally in signed writing to supplier, otherwise than security, with notice. -/
def transferWholeRebate (a : Applicability) (prescribedSupply entitledToRebate transferredToSupplier writtenSigned unconditional entireRight notSecurity notifiedMinister : Prop) : Prop :=
  a.verified ∧ (prescribedSupply ∧ entitledToRebate ∧ transferredToSupplier ∧ writtenSigned ∧ unconditional ∧ entireRight ∧ notSecurity ∧ notifiedMinister)

/-- Section 684. Revenue Minister administers Act, with verified special functions exercised by Finance Minister. -/
def ministerialAdministration (a : Applicability) (ministerOfRevenue specifiedFinanceMinisterFunction : Prop) : Prop :=
  a.verified ∧ (ministerOfRevenue ∨ specifiedFinanceMinisterFunction)

/-- Section 685. Selected ordinary Title I transition for movable goods and services. -/
def movablePropertyTransitionScope (a : Applicability) (movablePropertyOrService nonPassengerAndNonFreight paidOrDueEntirelyAfterJune30_1992 transitionalOverride : Prop) : Prop :=
  a.verified ∧ (movablePropertyOrService ∧ nonPassengerAndNonFreight ∧ paidOrDueEntirelyAfterJune30_1992 ∧ ¬ transitionalOverride)

/-- Section 686. Title I Chapter IX applies to covered transactions after September 30, 1991. -/
def earlyRebateChapterApplies (a : Applicability) (transactionDate : Nat)  (affectedChapterIXTransaction : Prop) : Prop :=
  a.verified ∧ (19910930 < transactionDate ∧ affectedChapterIXTransaction)

/-- Section 687. Relevant 1992–93 implementation sums from Consolidated Revenue Fund to extent set by Government. -/
def reformAppropriation1992_93 (a : Applicability) (implementationOrFederalGstAdministration fiscalYear1992_93 determinedByGovernment : Prop) : Prop :=
  a.verified ∧ (implementationOrFederalGstAdministration ∧ fiscalYear1992_93 ∧ determinedByGovernment)

end QuebecLaw.QuebecSalesTax.Provisions1941To2080

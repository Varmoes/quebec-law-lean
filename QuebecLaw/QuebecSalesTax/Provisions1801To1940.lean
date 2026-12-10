import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions1801To1940

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 541.51. Captures first-paragraph reporting and payment trigger for outside-Québec retail purchase. -/
def outsideQuebecTireRetailPurchase (c : Context) (carriesBusinessOrOrdinarilyResidesInQuebec outsideQuebecRetailPurchase newTireOrVehicleWithNewTiresInQuebec prescribedReportAndPaymentImmediately : Prop) : Prop :=
  c.sectionApplies "541.51" ∧
    (carriesBusinessOrOrdinarilyResidesInQuebec ∧ outsideQuebecRetailPurchase ∧ newTireOrVehicleWithNewTiresInQuebec ∧ prescribedReportAndPaymentImmediately)

/-- Section 541.52. Captures equivalent duty reduction before any applicable final floor. -/
def otherJurisdictionDutyReduction (c : Context) (coveredUnder54150Or54151 paidEquivalentDutyInEligibleJurisdiction rebateObtainedOrEntitled : Prop) (quebecDuty equivalentDuty rawReducedDuty : Rat) : Prop :=
  c.sectionApplies "541.52" ∧
    (coveredUnder54150Or54151 ∧ paidEquivalentDutyInEligibleJurisdiction ∧ ¬ rebateObtainedOrEntitled ∧ rawReducedDuty = quebecDuty - equivalentDuty)

/-- Section 541.53. Captures changed-use reporting and payment gate. -/
def tireChangedUseDutyGate (c : Context) (newTireInitiallyForSaleLeaseOrInstallation usedForOtherPurposeInQuebec : Prop) : Prop :=
  c.sectionApplies "541.53" ∧
    (newTireInitiallyForSaleLeaseOrInstallation ∧ usedForOtherPurposeInQuebec)

/-- Section 541.54. Captures immediate direct reporting and payment when retailer was unpaid. -/
def unpaidRetailerDutyDirectPayment (c : Context) (owedSection54149Duty paidToRetailer prescribedReportAndPaymentImmediately : Prop) : Prop :=
  c.sectionApplies "541.54" ∧
    (owedSection54149Duty ∧ ¬ paidToRetailer ∧ prescribedReportAndPaymentImmediately)

/-- Section 541.55. Captures first delivery and outside-use exception. -/
def outsideQuebecDirectDeliveryExemption (c : Context) (newTireOrEquippedVehicle retailerDeliversOutsideQuebec forUseOutsideQuebec : Prop) : Prop :=
  c.sectionApplies "541.55" ∧
    (newTireOrEquippedVehicle ∧ retailerDeliversOutsideQuebec ∧ forUseOutsideQuebec)

/-- Section 541.56. Captures retail duty collection role. -/
def retailCollectionAsMinisterMandatary (c : Context) (coveredRetailer coveredDuty collectedAsMinisterMandatary : Prop) : Prop :=
  c.sectionApplies "541.56" ∧
    (coveredRetailer ∧ coveredDuty ∧ collectedAsMinisterMandatary)

/-- Section 541.57. Captures simultaneous return and payment for reporting period even absent transactions. -/
def tireDutyReturnAndRemittance (c : Context) (retailerMustFileReportForPeriod rendersAccountAndRemitsSameTime : Prop) : Prop :=
  c.sectionApplies "541.57" ∧
    (retailerMustFileReportForPeriod ∧ rendersAccountAndRemitsSameTime)

/-- Section 541.58. Captures cross-reference for amounts charged or collected as duty. -/
def erroneouslyCollectedAmountCrossReference (c : Context) (chargedOrCollectedAmountAsDuty appliesAdapted447And449 : Prop) : Prop :=
  c.sectionApplies "541.58" ∧
    (chargedOrCollectedAmountAsDuty ∧ appliesAdapted447And449)

/-- Section 541.59. Captures certificate requirement for retailer obliged to collect. -/
def retailerRegistrationCertificateDuty (c : Context) (requiresRetailCollection holdsEffectiveTitleOneRegistrationCertificate : Prop) : Prop :=
  c.sectionApplies "541.59" ∧
    (requiresRetailCollection ∧ holdsEffectiveTitleOneRegistrationCertificate)

/-- Section 541.65. Captures appointment and contact particulars for covered retailers. -/
def outsideRetailerAgentDesignation (c : Context) (retailer residentInQuebec placeOfBusinessInQuebec designatedQuebecResidentAgent furnishedNameAndAddress : Prop) : Prop :=
  c.sectionApplies "541.65" ∧
    (retailer ∧ (¬ residentInQuebec ∨ ¬ placeOfBusinessInQuebec) ∧ designatedQuebecResidentAgent ∧ furnishedNameAndAddress)

/-- Section 541.66. Captures statutory recipient for tire duty proceeds. -/
def recyclingSocietyPaymentGate (c : Context) (verifiedTireDutyProceeds paidToSocieteQuebecoiseDeRecuperationEtDeRecyclage : Prop) : Prop :=
  c.sectionApplies "541.66" ∧
    (verifiedTireDutyProceeds ∧ paidToSocieteQuebecoiseDeRecuperationEtDeRecyclage)

/-- Section 541.68. Captures $200 to $5,000 fine for listed contravention. -/
def tireDutyContraventionFine (c : Context) (listedContravention : Prop) (fineDollars : Nat) : Prop :=
  c.sectionApplies "541.68" ∧
    (listedContravention ∧ 200 ≤ fineDollars ∧ fineDollars ≤ 5000)

/-- Section 541.69. Captures at least $200 fine per offence day. -/
def mandataryOngoingOffenceFine (c : Context) (coveredMandataryFailure : Prop) (offenceDays fineDollars : Nat) : Prop :=
  c.sectionApplies "541.69" ∧
    (coveredMandataryFailure ∧ offenceDays * 200 ≤ fineDollars)

/-- Section 618. Captures Title I application to transitional Title VI. -/
def titleOneAppliesToTransition (c : Context) (applyingTransitionTitle titleOneApplies : Prop) : Prop :=
  c.sectionApplies "618" ∧
    (applyingTransitionTitle ∧ titleOneApplies)

/-- Section 619. Captures no tax where ownership or possession transferred before July 1992. -/
def immovableTransferBeforeJuly1992Exemption (c : Context) (taxableSaleOfImmovable underSupplyAgreement : Prop) (firstTransferOfOwnershipOrPossession : Nat) : Prop :=
  c.sectionApplies "619" ∧
    (taxableSaleOfImmovable ∧ underSupplyAgreement ∧ firstTransferOfOwnershipOrPossession < 19920701)

/-- Section 620. Captures dated contract and post-June possession gate for no-tax transition. -/
def oldWrittenSingleUnitSaleGate (c : Context) (writtenSupplierIndividualDeal taxableQuebecSaleOfSingleUnitResidentialComplex neitherTransferBeforeJuly1992 : Prop) (agreementDate possessionTransferDate : Nat) : Prop :=
  c.sectionApplies "620" ∧
    (writtenSupplierIndividualDeal ∧ taxableQuebecSaleOfSingleUnitResidentialComplex ∧ neitherTransferBeforeJuly1992 ∧ agreementDate < 19900830 ∧ 19920630 < possessionTransferDate)

/-- Section 621. Captures transitional no-tax gate for Québec co-owned residential unit. -/
def oldWrittenCoOwnedUnitSaleGate (c : Context) (writtenSupplierAgreement taxableQuebecSaleOfCoOwnedUnit neitherTransferBeforeJuly1992 : Prop) (agreementDate possessionTransferDate : Nat) : Prop :=
  c.sectionApplies "621" ∧
    (writtenSupplierAgreement ∧ taxableQuebecSaleOfCoOwnedUnit ∧ neitherTransferBeforeJuly1992 ∧ agreementDate < 19900830 ∧ 19920630 < possessionTransferDate)

/-- Section 622. Captures no-tax scenario for co-owned complex with later ownership or registry event. -/
def oldWrittenCoOwnedComplexSaleGate (c : Context) (writtenSupplierAgreement taxableQuebecSaleOfCoOwnedComplex neitherTransferBeforeJuly1992 : Prop) (agreementDate transferOrRegistryEventDate : Nat) : Prop :=
  c.sectionApplies "622" ∧
    (writtenSupplierAgreement ∧ taxableQuebecSaleOfCoOwnedComplex ∧ neitherTransferBeforeJuly1992 ∧ agreementDate < 19900830 ∧ 19920630 < transferOrRegistryEventDate)

/-- Section 622.1. Captures written limited partnership memorandum content. -/
def offeringMemorandumContent (c : Context) (writtenOfferOfLimitedPartnershipInterests disclosesSignificantFacts statesPrice statesOwnershipTransferDate : Prop) : Prop :=
  c.sectionApplies "622.1" ∧
    (writtenOfferOfLimitedPartnershipInterests ∧ disclosesSignificantFacts ∧ statesPrice ∧ statesOwnershipTransferDate)

/-- Section 622.2. Captures dated memorandum and exclusively proposed activity conditions. -/
def limitedPartnershipOldMemorandumGate (c : Context) (offeringMemorandumToProspectiveSubscribers verifiedExclusiveActivities : Prop) (issueDate : Nat) : Prop :=
  c.sectionApplies "622.2" ∧
    (offeringMemorandumToProspectiveSubscribers ∧ verifiedExclusiveActivities ∧ issueDate < 19900830)

/-- Section 623. Captures covered construction contract and property categories. -/
def constructionContractTransitionGate (c : Context) (taxableSupplyUnderContractToConstructRenovateAlterOrRepair immovableOrShipOrOtherMarineVessel : Prop) : Prop :=
  c.sectionApplies "623" ∧
    (taxableSupplyUnderContractToConstructRenovateAlterOrRepair ∧ immovableOrShipOrOtherMarineVessel)

/-- Section 624. Captures movable sale transition to extent former sales tax applied. -/
def noTitleOneTaxToExtentFormerSalesTax (c : Context) (movableSale formerChapterIISalesTaxApplies : Prop) (agreementDate : Nat) : Prop :=
  c.sectionApplies "624" ∧
    (movableSale ∧ formerChapterIISalesTaxApplies ∧ agreementDate < 19920701)

/-- Section 625. Captures deemed July 1 due date for covered post-June prepayments or amounts due. -/
def oldTaxLeasingPostJuneRentDate (c : Context) (verifiedOldSalesTaxLeaseInQuebec paidOrDueBeforeJuly1992 relatesToPeriodAfterJune1992 : Prop) (agreementDate deemedDueDate : Nat) : Prop :=
  c.sectionApplies "625" ∧
    (verifiedOldSalesTaxLeaseInQuebec ∧ paidOrDueBeforeJuly1992 ∧ relatesToPeriodAfterJune1992 ∧ agreementDate < 19920701 ∧ deemedDueDate = 19920701)

/-- Section 626. Captures no Title I tax on covered pre-July rent. -/
def oldTaxLeasingPreJulyRentExemption (c : Context) (verifiedOldSalesTaxLeaseInQuebec paymentAttributableToPeriodBeforeJuly1992 : Prop) (agreementDate : Nat) : Prop :=
  c.sectionApplies "626" ∧
    (verifiedOldSalesTaxLeaseInQuebec ∧ paymentAttributableToPeriodBeforeJuly1992 ∧ agreementDate < 19920701)

/-- Section 627. Captures old-tax exclusion and applicable supply category. -/
def leaseNotSubjectToFormerSalesTaxGate (c : Context) (taxablePropertySupply formerSalesTaxApplies verifiedLeaseContext : Prop) : Prop :=
  c.sectionApplies "627" ∧
    (taxablePropertySupply ∧ ¬ formerSalesTaxApplies ∧ verifiedLeaseContext)

/-- Section 628. Captures statutory licence and nonconsumer conditions. -/
def nonconsumerIncorporealLicenceGate (c : Context) (taxableQuebecLicenceOfIncorporealMovable recipientIsConsumer : Prop) : Prop :=
  c.sectionApplies "628" ∧
    (taxableQuebecLicenceOfIncorporealMovable ∧ ¬ recipientIsConsumer)

/-- Section 629. Captures taxable supply outside former retail sales tax in special transition. -/
def formerRetailTaxInapplicabilityGate (c : Context) (taxablePropertySupply formerSalesTaxApplies verifiedSection629Scope : Prop) : Prop :=
  c.sectionApplies "629" ∧
    (taxablePropertySupply ∧ ¬ formerSalesTaxApplies ∧ verifiedSection629Scope)

/-- Section 630. Captures exception to application of sections 627–629. -/
def excludedIncorporealUsePayments (c : Context) (paymentForUseOrRightToUseIncorporeal verifiedExclusionCondition : Prop) : Prop :=
  c.sectionApplies "630" ∧
    (paymentForUseOrRightToUseIncorporeal ∧ verifiedExclusionCondition)

/-- Section 631. Captures old written lease prerequisite. -/
def historicWrittenCorporealLeaseGate (c : Context) (writtenAgreement leaseOfCorporealMovable : Prop) (agreementDate : Nat) : Prop :=
  c.sectionApplies "631" ∧
    (writtenAgreement ∧ leaseOfCorporealMovable ∧ agreementDate < 19900830)

/-- Section 632. Captures no tax on payments made before July 1992 for covered subscription. -/
def magazinePreJulyPaymentExemption (c : Context) (taxableMagazineSubscription : Prop) (paymentDate : Nat) : Prop :=
  c.sectionApplies "632" ∧
    (taxableMagazineSubscription ∧ paymentDate < 19920701)

/-- Section 633. Captures historic purchase and former tax payment conditions. -/
def oldTaxPaidMovablePurchaseGate (c : Context) (purchasedMovable paidFormerChapterIIRetailTax : Prop) (purchaseDate : Nat) : Prop :=
  c.sectionApplies "633" ∧
    (purchasedMovable ∧ paidFormerChapterIIRetailTax ∧ purchaseDate < 19920701)

/-- Section 634. Captures pre-July purchase outside former sales tax. -/
def oldTaxNotApplicableMovablePurchaseGate (c : Context) (purchasedMovable formerChapterIIRetailTaxApplies : Prop) (purchaseDate : Nat) : Prop :=
  c.sectionApplies "634" ∧
    (purchasedMovable ∧ ¬ formerChapterIIRetailTaxApplies ∧ purchaseDate < 19920701)

/-- Section 635. Captures July 1992 return window for earlier purchases. -/
def preTransitionMovableReturnWindow (c : Context) (purchasedMovable returnedIt : Prop) (purchaseDate returnDate : Nat) : Prop :=
  c.sectionApplies "635" ∧
    (purchasedMovable ∧ returnedIt ∧ purchaseDate < 19920701 ∧ 19920630 < returnDate ∧ returnDate < 19920801)

/-- Section 635.1. Captures May 1994 equal-consideration exchange gate for no refund or new tax. -/
def equalExchange1994 (c : Context) (qualifyingOriginalMovableTaxedAt8Or4Percent exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration replacementConsideration : Rat) : Prop :=
  c.sectionApplies "635.1" ∧
    (qualifyingOriginalMovableTaxedAt8Or4Percent ∧ exchangedWithSupplier ∧ receiptDate < 19940513 ∧ 19940512 < returnDate ∧ replacementConsideration = oldConsideration)

/-- Section 635.2. Captures original tax and date gates for partial-credit exchange refund. -/
def partialCreditExchange1994 (c : Context) (qualifyingOriginalMovableTaxedAt8Or4Percent exchangedWithSupplier partialConsiderationRefundOrCredit : Prop) (receiptDate returnDate : Nat) : Prop :=
  c.sectionApplies "635.2" ∧
    (qualifyingOriginalMovableTaxedAt8Or4Percent ∧ exchangedWithSupplier ∧ partialConsiderationRefundOrCredit ∧ receiptDate < 19940513 ∧ 19940512 < returnDate)

/-- Section 635.3. Captures May 1994 higher-price exchange with tax only on excess. -/
def higherValueExchange1994 (c : Context) (qualifyingOriginalMovableTaxedAt8Or4Percent exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration newConsideration taxableExcess : Rat) : Prop :=
  c.sectionApplies "635.3" ∧
    (qualifyingOriginalMovableTaxedAt8Or4Percent ∧ exchangedWithSupplier ∧ receiptDate < 19940513 ∧ 19940512 < returnDate ∧ oldConsideration < newConsideration ∧ taxableExcess = newConsideration - oldConsideration)

/-- Section 635.4. Captures tax refund on consideration returned without exchange. -/
def returnWithoutExchange1994 (c : Context) (qualifyingOriginalMovableTaxedAt8Or4Percent returnedWithoutExchange considerationRefundedOrCredited : Prop) (receiptDate returnDate : Nat) : Prop :=
  c.sectionApplies "635.4" ∧
    (qualifyingOriginalMovableTaxedAt8Or4Percent ∧ returnedWithoutExchange ∧ considerationRefundedOrCredited ∧ receiptDate < 19940513 ∧ 19940512 < returnDate)

/-- Section 635.5. Captures supplier-side deduction condition in period of refund. -/
def refundNetTaxAdjustmentScope (c : Context) (supplierRefundedUnder6352Or6354 previouslyIncludedInSupplierNetTax : Prop) : Prop :=
  c.sectionApplies "635.5" ∧
    (supplierRefundedUnder6352Or6354 ∧ previouslyIncludedInSupplierNetTax)

/-- Section 635.6. Captures no section 16 tax for equal or lower replacement price in transition. -/
def equalOrLowerNontaxableExchange1995 (c : Context) (originalMovableSupplyNontaxable exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration newConsideration : Rat) : Prop :=
  c.sectionApplies "635.6" ∧
    (originalMovableSupplyNontaxable ∧ exchangedWithSupplier ∧ receiptDate < 19950801 ∧ 19950731 < returnDate ∧ newConsideration ≤ oldConsideration)

/-- Section 635.7. Captures tax on excess for higher-priced replacement of nontaxable original. -/
def higherNontaxableExchange1995 (c : Context) (originalMovableSupplyNontaxable exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration newConsideration taxableExcess : Rat) : Prop :=
  c.sectionApplies "635.7" ∧
    (originalMovableSupplyNontaxable ∧ exchangedWithSupplier ∧ receiptDate < 19950801 ∧ 19950731 < returnDate ∧ oldConsideration < newConsideration ∧ taxableExcess = newConsideration - oldConsideration)

/-- Section 635.8. Captures equal-price 1998 exchange after transition from 6.5% for no new tax or refund. -/
def equalExchange1998 (c : Context) (originalMovableTaxedAt6Point5Percent exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration newConsideration : Rat) : Prop :=
  c.sectionApplies "635.8" ∧
    (originalMovableTaxedAt6Point5Percent ∧ exchangedWithSupplier ∧ receiptDate < 19980101 ∧ 19980101 ≤ returnDate ∧ newConsideration = oldConsideration)

/-- Section 635.9. Captures tax on excess for higher-priced 1998 exchange after transition from 6.5%. -/
def higherExchange1998 (c : Context) (originalMovableTaxedAt6Point5Percent exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration newConsideration taxableExcess : Rat) : Prop :=
  c.sectionApplies "635.9" ∧
    (originalMovableTaxedAt6Point5Percent ∧ exchangedWithSupplier ∧ receiptDate < 19980101 ∧ 19980101 ≤ returnDate ∧ oldConsideration < newConsideration ∧ taxableExcess = newConsideration - oldConsideration)

/-- Section 635.10. Captures equal-price 2011 exchange after transition from 7.5% for no new tax or refund. -/
def equalExchange2011 (c : Context) (originalMovableTaxedAt7Point5Percent exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration newConsideration : Rat) : Prop :=
  c.sectionApplies "635.10" ∧
    (originalMovableTaxedAt7Point5Percent ∧ exchangedWithSupplier ∧ receiptDate < 20110101 ∧ 20110101 ≤ returnDate ∧ newConsideration = oldConsideration)

/-- Section 635.11. Captures tax on excess for higher-priced 2011 exchange after transition from 7.5%. -/
def higherExchange2011 (c : Context) (originalMovableTaxedAt7Point5Percent exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration newConsideration taxableExcess : Rat) : Prop :=
  c.sectionApplies "635.11" ∧
    (originalMovableTaxedAt7Point5Percent ∧ exchangedWithSupplier ∧ receiptDate < 20110101 ∧ 20110101 ≤ returnDate ∧ oldConsideration < newConsideration ∧ taxableExcess = newConsideration - oldConsideration)

/-- Section 635.12. Captures equal-price 2012 exchange after transition from 8.5% for no new tax or refund. -/
def equalExchange2012 (c : Context) (originalMovableTaxedAt8Point5Percent exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration newConsideration : Rat) : Prop :=
  c.sectionApplies "635.12" ∧
    (originalMovableTaxedAt8Point5Percent ∧ exchangedWithSupplier ∧ receiptDate < 20120101 ∧ 20120101 ≤ returnDate ∧ newConsideration = oldConsideration)

/-- Section 635.13. Captures tax on excess for higher-priced 2012 exchange after transition from 8.5%. -/
def higherExchange2012 (c : Context) (originalMovableTaxedAt8Point5Percent exchangedWithSupplier : Prop) (receiptDate returnDate : Nat) (oldConsideration newConsideration taxableExcess : Rat) : Prop :=
  c.sectionApplies "635.13" ∧
    (originalMovableTaxedAt8Point5Percent ∧ exchangedWithSupplier ∧ receiptDate < 20120101 ∧ 20120101 ≤ returnDate ∧ oldConsideration < newConsideration ∧ taxableExcess = newConsideration - oldConsideration)

/-- Section 636. Captures deeming into Title II, Chapter V for qualifying specific tax collections. -/
def formerSpecificTaxCollectionTransition (c : Context) (collectedSpecificTaxUnderFormerRetailSalesTaxChapterII1 alcoholicBeverageSale : Prop) (saleDate : Nat) : Prop :=
  c.sectionApplies "636" ∧
    (collectedSpecificTaxUnderFormerRetailSalesTaxChapterII1 ∧ alcoholicBeverageSale ∧ 19920630 < saleDate)

/-- Section 637. Captures no tax on substantially pre-July service with timely payment or due date. -/
def mostlyPreJulyServiceExemption (c : Context) (formerChapterIIRetailTaxApplies allOrSubstantiallyAllPerformedBeforeJuly1992 : Prop) (paidOrDueDate : Nat) : Prop :=
  c.sectionApplies "637" ∧
    (¬ formerChapterIIRetailTaxApplies ∧ allOrSubstantiallyAllPerformedBeforeJuly1992 ∧ paidOrDueDate < 19921101)

/-- Section 638. Captures partial exemption to extent paid for pre-July performance. -/
def partiallyPreJulyServiceExemption (c : Context) (formerChapterIIRetailTaxApplies allOrSubstantiallyAllPerformedBeforeJuly1992 portionPaidForPreJulyPerformance : Prop) (paidOrDueDate : Nat) : Prop :=
  c.sectionApplies "638" ∧
    (¬ formerChapterIIRetailTaxApplies ∧ ¬ allOrSubstantiallyAllPerformedBeforeJuly1992 ∧ portionPaidForPreJulyPerformance ∧ paidOrDueDate < 19921101)

/-- Section 639. Captures taxable nontransport service category and priority gate. -/
def nontransportServiceTransitionGate (c : Context) (taxableService transportationService formerTaxApplies section647Override : Prop) : Prop :=
  c.sectionApplies "639" ∧
    (taxableService ∧ ¬ transportationService ∧ ¬ formerTaxApplies ∧ ¬ section647Override)

/-- Section 640. Captures taxable nontransport service and priority rules. -/
def otherNontransportServiceTransitionGate (c : Context) (taxableService transportationService verifiedFormerTaxCondition sections637Or647Override : Prop) : Prop :=
  c.sectionApplies "640" ∧
    (taxableService ∧ ¬ transportationService ∧ verifiedFormerTaxCondition ∧ ¬ sections637Or647Override)

/-- Section 641. Captures deemed services categories in transitional title. -/
def membershipAndAdmissionDeemedServices (c : Context) (membershipSupply coveredAdmissionSupply : Prop) : Prop :=
  c.sectionApplies "641" ∧
    (membershipSupply ∨ coveredAdmissionSupply)

/-- Section 642. Captures 25% threshold and deemed due date for excess payment. -/
def lifetimeMembershipExcessPaymentDeeming (c : Context) (qualifyingLifetimeMembership : Prop) (paidDuringMayJune consideration : Rat) (deemedDueDate : Nat) : Prop :=
  c.sectionApplies "642" ∧
    (qualifyingLifetimeMembership ∧ consideration < paidDuringMayJune * 4 ∧ deemedDueDate = 19920701)

/-- Section 643. Captures sections 637–639 and 641 displacement trigger. -/
def specifiedSupplyDisplacesTransitionRules (c : Context) (sections651Through654Apply : Prop) : Prop :=
  c.sectionApplies "643" ∧
    (sections651Through654Apply)

/-- Section 643.1. Captures no tax for pre-July legal work and qualifying due event. -/
def preJulyLegalServiceDelayedDueExemption (c : Context) (legalService considerationForPreJuly1992Performance notDueUntilCourtOrderOrServiceCompletionOrTermination : Prop) : Prop :=
  c.sectionApplies "643.1" ∧
    (legalService ∧ considerationForPreJuly1992Performance ∧ notDueUntilCourtOrderOrServiceCompletionOrTermination)

/-- Section 643.2. Captures class and pre-July work exemption context. -/
def preJulyEstateAndFiduciaryServicesExemption (c : Context) (estateRepresentativeTrusteeReceiverOrLiquidator serviceConsiderationForPreJuly1992Performance qualifyingDelayedDueEvent : Prop) : Prop :=
  c.sectionApplies "643.2" ∧
    (estateRepresentativeTrusteeReceiverOrLiquidator ∧ serviceConsiderationForPreJuly1992Performance ∧ qualifyingDelayedDueEvent)

/-- Section 643.3. Captures deemed wholly pre-July performance. -/
def substantiallyPreJulyServiceDeemedEntirelyPreJuly (c : Context) (applying6431Or6432 substantiallyAllPerformedBeforeJuly1992 : Prop) : Prop :=
  c.sectionApplies "643.3" ∧
    (applying6431Or6432 ∧ substantiallyAllPerformedBeforeJuly1992)

/-- Section 644. Captures transitional exemption for covered pre-July broadcast. -/
def broadcastAdvertisingNoTitleOneTax (c : Context) (advertisement coveredByFormerBroadcastAdvertisingTax : Prop) (broadcastDate : Nat) : Prop :=
  c.sectionApplies "644" ∧
    (advertisement ∧ coveredByFormerBroadcastAdvertisingTax ∧ broadcastDate < 19920701)

end QuebecLaw.QuebecSalesTax.Provisions1801To1940

/-! Partial P-40.1 model of debt settlement and prohibited practices. -/
namespace QuebecLaw.ConsumerProtection.SpecializedContracts

inductive DebtService where
  | section21412AB | section21412CWithoutAB | otherWithoutAB

structure DebtReceiptFacts where
  agreementInPrincipleWrittenAndCopyTimely : Prop
  consumerAccepted : Prop
  summaryProvided : Prop
  sumIsFeeOrUnder21415 : Prop
  creditorPaidUnderAgreement : Prop
  creditReportImproved : Prop

def DebtService.receiptAllowed (service : DebtService) (facts : DebtReceiptFacts) : Prop :=
  match service with
  | .section21412AB =>
    facts.agreementInPrincipleWrittenAndCopyTimely ∧ facts.consumerAccepted ∧
      facts.summaryProvided ∧ (facts.sumIsFeeOrUnder21415 → facts.creditorPaidUnderAgreement)
  | .section21412CWithoutAB => facts.creditReportImproved
  | .otherWithoutAB => True

def trustAmountProtected (heldInTrustAccount : Prop) : Prop := heldInTrustAccount

inductive TrustPurpose where
  | creditorPayment (dueUnderSettlement : Prop)
  | merchantFees (dueUnderContract : Prop)
  | restitution (contractEnded amountDue : Prop)
  | interest | other

def TrustPurpose.allowed : TrustPurpose → Prop
  | .creditorPayment due | .merchantFees due => due
  | .restitution ended due => ended ∧ due
  | .interest => True
  | .other => False

inductive SettlementRule where
  | section21414 | section21415 | section21416Paragraph1O | section21416Paragraph2
  | section21417Through21422 | section21426 | otherSubdivisionRule | section195

def ifRuleApplies (includesAB includesD : Prop) : SettlementRule → Prop
  | .section195 => ¬ includesD
  | .otherSubdivisionRule => includesAB
  | _ => True

inductive BenefitClaim where
  | specificAdvantage | monetaryBenefit | rightsRecoursesOrObligations | other

def BenefitClaim.covered : BenefitClaim → Prop
  | .other => False
  | _ => True

inductive ProductClaim where
  | partsComponentsIngredients | dimensionsWeightSizeVolume | standard
  | categoryTypeModelYear | newRefurbishedOrDegreeUsed | priorHistoryOrUse | performance | other

def ProductClaim.covered : ProductClaim → Prop
  | .other => False
  | _ => True

inductive OfferClaim where
  | circumstances | disparagement | priorSupply | manufacturingMethod | neededForReplacementOrRepair
  | geographicOrigin | availableQuantity | other

def OfferClaim.covered : OfferClaim → Prop
  | .other => False
  | _ => True

structure PriceAdvertisement where
  bundlePriceAtLeastAsProminent : Prop
  costClaimUsed : Prop
  costClaimEqualsPaidNetOfReimbursements : Prop
  instalmentAmountAdvertised : Prop
  fullPriceOrRetailValueDisclosedAndMoreProminent : Prop
  chargedAtMostAdvertised : Prop
  advertisedIncludesRequiredAmountsExceptOptionalSalesTaxTreatment : Prop
  advertisedTotalMoreProminentThanComponents : Prop

def PriceAdvertisement.compliant (facts : PriceAdvertisement) : Prop :=
  facts.bundlePriceAtLeastAsProminent ∧
    (facts.costClaimUsed → facts.costClaimEqualsPaidNetOfReimbursements) ∧
    (facts.instalmentAmountAdvertised → facts.fullPriceOrRetailValueDisclosedAndMoreProminent) ∧
    facts.chargedAtMostAdvertised ∧ facts.advertisedIncludesRequiredAmountsExceptOptionalSalesTaxTreatment ∧
    facts.advertisedTotalMoreProminentThanComponents

def priceActuallyPaidNetOfReimbursements (paid reimbursements : Nat) : Nat :=
  paid - reimbursements

inductive PriceClaim where
  | reduction | regularOrReferencePrice | advantageousPrice | other

def PriceClaim.covered : PriceClaim → Prop
  | .other => False
  | _ => True

/-- Section 214.26. Payment gates by service, written agreement, timely copy, acceptance, summary and creditor payment for fees. Credit-report-only service has distinct improvement gate. -/
def debtSettlementReceiptAllowed
    (service : DebtService) (facts : DebtReceiptFacts) : Prop :=
  service.receiptAllowed facts

/-- Section 214.27. Trust transfer and holding. Trust-account funds are protected from assignment or seizure. -/
def trustHandlingCompliant
    (consumerMoneyReceived transferredInTrust depositedAndHeldUntilAuthorizedWithdrawal : Prop) : Prop :=
  consumerMoneyReceived → transferredInTrust ∧ depositedAndHeldUntilAuthorizedWithdrawal

/-- Section 214.28. Consumer-specific withdrawal and statutory purposes with separate interest treatment. -/
def trustWithdrawalAllowed
    (heldForThatConsumer : Prop) (purpose : TrustPurpose) : Prop :=
  heldForThatConsumer ∧ purpose.allowed

/-- Section 214.29. President may appoint a provisional administrator under adapted section 260.16. -/
def provisionalAdministratorMayBeAppointed
    (presidentActs circumstancesUnder26016AsAdapted : Prop) : Prop :=
  presidentActs ∧ circumstancesUnder26016AsAdapted

/-- Section 214.30. Enumerated surviving rules for contracts without (a)/(b) services and section 195 exception for (d) services. -/
def debtSettlementRuleApplies
    (includesAB includesD : Prop) (rule : SettlementRule) : Prop :=
  ifRuleApplies includesAB includesD rule

/-- Section 215. General sections 219–251.2 and distinct immovable list. -/
def practiceInTitleScope
    (immovableSaleLeaseOrConstruction : Prop) (generalList immovableList : Prop) : Prop :=
  ((¬ immovableSaleLeaseOrConstruction ∧ generalList) ∨ (immovableSaleLeaseOrConstruction ∧ immovableList))

/-- Section 216. Affirmation, behaviour or omission can be representation. -/
def qualifiesAsRepresentation
    (affirmation behaviour omission : Prop) : Prop :=
  affirmation ∨ behaviour ∨ omission

/-- Section 217. Contract formation independent of the offence predicate. -/
def contractFormationIrrelevantToPractice
    (prohibitedPracticeEstablished _contractFormed : Prop) : Prop :=
  prohibitedPracticeEstablished

/-- Section 218. General impression and literal meaning where relevant. -/
def representationEvaluationCompliant
    (generalImpressionConsidered literalMeaningRelevant literalMeaningConsidered : Prop) : Prop :=
  generalImpressionConsidered ∧ (literalMeaningRelevant → literalMeaningConsidered)

/-- Section 219. False or misleading representations by merchant, manufacturer or advertiser. -/
def falseOrMisleadingRepresentationProhibited
    (merchantManufacturerOrAdvertiser representationToConsumer falseOrMisleading : Prop) : Prop :=
  merchantManufacturerOrAdvertiser ∧ representationToConsumer ∧ falseOrMisleading

/-- Section 220. False benefit, savings or rights representations. -/
def falseBenefitClaimProhibited
    (regulatedActor falseClaim : Prop) (claim : BenefitClaim) : Prop :=
  regulatedActor ∧ falseClaim ∧ claim.covered

/-- Section 221. False claims on parts, dimensions, standards, categories, condition, history or performance. -/
def falseProductClaimProhibited
    (regulatedActor falseClaim : Prop) (claim : ProductClaim) : Prop :=
  regulatedActor ∧ falseClaim ∧ claim.covered

/-- Section 222. False circumstances, disparagement, supply, production, necessity, origin or quantity claims. -/
def falseOfferClaimProhibited
    (regulatedActor falseClaim : Prop) (claim : OfferClaim) : Prop :=
  regulatedActor ∧ falseClaim ∧ claim.covered

/-- Section 223. Legible price on goods or wrapping subject to regulation. -/
def displayedSalePriceCompliant
    (offeredInStore regulationRequiresLabel wrapped clearlyLegiblyOnGoods clearlyLegiblyOnWrapping : Prop) : Prop :=
  offeredInStore ∧ regulationRequiresLabel → ((wrapped → clearlyLegiblyOnWrapping) ∧ (¬ wrapped → clearlyLegiblyOnGoods))

/-- Section 223.0.1. Nearby point-of-payment tax indication for food outside restaurant services. -/
def foodTaxNoticeCompliant
    (foodForHumanConsumption offeredForSale restaurantServices noticeNearPrice indicatesQstOrGstAddedAtPayment : Prop) : Prop :=
  foodForHumanConsumption ∧ offeredForSale ∧ ¬ restaurantServices → noticeNearPrice ∧ indicatesQstOrGstAddedAtPayment

/-- Section 223.1. Clear, legible and understandable advertisements under prescribed presentation. -/
def advertisingInformationCompliant
    (regulatedActor adAboutGoodsOrServices clear legible understandable prescribedPresentation : Prop) : Prop :=
  regulatedActor ∧ adAboutGoodsOrServices → clear ∧ legible ∧ understandable ∧ prescribedPresentation

/-- Section 224. Bundle prominence, truthful cost price, headline total or retail value, and no overcharge with limited sales-tax exclusions. -/
def advertisedPriceCompliant
    (facts : PriceAdvertisement) : Prop :=
  facts.compliant

/-- Section 225. False reduction, reference price or advantageous-price claim. -/
def falsePriceClaimProhibited
    (regulatedActor falseClaim : Prop) (claim : PriceClaim) : Prop :=
  regulatedActor ∧ falseClaim ∧ claim.covered

/-- Section 225.1. Predetermined tips must meet regulatory requirements. -/
def predeterminedTipOfferCompliant
    (merchantProposesPredeterminedTip meetsRegulatoryRequirements : Prop) : Prop :=
  merchantProposesPredeterminedTip → meetsRegulatoryRequirements

/-- Section 226. Refusal of own warranty because evidence did not arrive or was not validated is prohibited. -/
def warrantyRefusalProhibited
    (merchantOrManufacturer grantedWarranty refusedBecauseNotReceivedOrValidated : Prop) : Prop :=
  merchantOrManufacturer ∧ grantedWarranty ∧ refusedBecauseNotReceivedOrValidated

/-- Section 227. False claims concerning warranty existence, scope or duration. -/
def falseWarrantyClaimProhibited
    (regulatedActor falseClaim concernsWarrantyExistenceScopeOrDuration : Prop) : Prop :=
  regulatedActor ∧ falseClaim ∧ concernsWarrantyExistenceScopeOrDuration

/-- Section 227.0.1. Manufacturer disclosure required by s. 38.7, dated from 2026-10-05. -/
def manufacturerWarrantyDisclosureCompliant
    (date : Nat) (manufacturerSubjectTo38Point7 disclosedAsPrescribed : Prop) : Prop :=
  20261005 ≤ date ∧ manufacturerSubjectTo38Point7 → disclosedAsPrescribed

/-- Section 227.0.2. Merchant disclosure required by s. 38.8, dated from 2026-10-05. -/
def merchantWarrantyDisclosureCompliant
    (date : Nat) (merchantSubjectTo38Point8 disclosedAsPrescribed : Prop) : Prop :=
  20261005 ≤ date ∧ merchantSubjectTo38Point8 → disclosedAsPrescribed

/-- Section 227.0.3. Prohibits techniques impeding maintenance, repair or covered automotive data access subject to regulation. -/
def repairImpedimentProhibited
    (merchantOrManufacturer harderToMaintainOrRepair qualifyingAutomotiveDataImpediment regulationsPermit : Prop) : Prop :=
  merchantOrManufacturer ∧ (harderToMaintainOrRepair ∨ qualifyingAutomotiveDataImpediment) ∧ ¬ regulationsPermit

/-- Section 227.0.4. Trading in goods with planned obsolescence, including manufacturer deeming. -/
def plannedObsolescenceTradingProhibited
    (techniqueAimedAtShorteningOperatingLife manufacturer offersToConsumer contractedWithConsumer : Prop) : Prop :=
  techniqueAimedAtShorteningOperatingLife ∧ (manufacturer ∨ offersToConsumer ∨ contractedWithConsumer)

/-- Section 227.1. Prohibits misrepresentation of statutory duties by any person. -/
def misrepresentationAboutDutiesProhibited
    (falseOrMisleading concernsDutyExistenceChargeAmountOrRate requiredUnderFederalOrProvincialStatute : Prop) : Prop :=
  falseOrMisleading ∧ concernsDutyExistenceChargeAmountOrRate ∧ requiredUnderFederalOrProvincialStatute

/-- Section 228. Prohibits omission of important facts in representation. -/
def materialOmissionProhibited
    (regulatedActor representationToConsumer omittedImportantFact : Prop) : Prop :=
  regulatedActor ∧ representationToConsumer ∧ omittedImportantFact

end QuebecLaw.ConsumerProtection.SpecializedContracts

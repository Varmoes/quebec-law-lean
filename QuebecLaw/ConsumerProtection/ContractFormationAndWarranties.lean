/-! Partial Consumer Protection Act model for written formation and warranties. -/
namespace QuebecLaw.ConsumerProtection.ContractFormationAndWarranties

inductive WritingRequirement where
  | section58 | section80 | section1504FirstParagraph | section158 | section18714
  | section190 | section199 | section208 | section2142 | section21416 | other

def WritingRequirement.listed : WritingRequirement → Prop
  | .other => False
  | _ => True

inductive ContractMedium where
  | paper | technological

def relatedDocumentsLanguageCompliant
    (inFrench contractInOtherLanguageValidlySigned documentsInThatLanguage : Prop) : Prop :=
  inFrench ∨ (contractInOtherLanguageValidlySigned ∧ documentsInThatLanguage)

def frenchPreparationCostCompliant (amountRequired : Nat) : Prop := amountRequired = 0

def consumerFavourableInterpretationRequired (bilingualVersionsDisagree : Prop) : Prop :=
  bilingualVersionsDisagree

inductive WarrantyContractKind where
  | saleOfGoods | leaseOfGoods | services | other

def WarrantyContractKind.divisionApplies : WarrantyContractKind → Prop
  | .other => False
  | _ => True

inductive WorkingOrderGood where
  | range | refrigerator | freezer | dishwasher | washingMachine | dryer | television
  | desktop | laptop | tablet | cellularTelephone | videoGameConsole | airConditioner
  | heatPump | other

def WorkingOrderGood.qualifies (good : WorkingOrderGood) (designatedByRegulation : Prop) : Prop :=
  match good with
  | .other => designatedByRegulation
  | _ => True

/-- The dates of sections 38.1–38.5 in both archived editions are 2026-10-05.
Date is encoded as YYYYMMDD. Transaction-specific transitions remain external. -/
def workingOrderRulesCommenced (date : Nat) : Prop := 20261005 ≤ date

inductive WarrantyItem where
  | parts | labour | other

def WarrantyItem.coveredComponent : WarrantyItem → Prop
  | .parts | .labour => True
  | .other => False

/-- Section 19. Prohibition of clauses subjecting any part of the contract to a law other than a Québec or Canada Act. -/
def choiceOfLawStipulationProhibited
    (stipulationGovernsAnyPart choosesLawOtherThanQuebecOrCanadaAct : Prop) : Prop :=
  stipulationGovernsAnyPart ∧ choosesLawOtherThanQuebecOrCanadaAct

/-- Section 19.1. Immediate, explicit and prominent notice for a prohibited stipulation inapplicable in Québec. -/
def inapplicableStipulationNoticeCompliant
    (inapplicableInQuebecByProhibition immediatelyPreceded explicit prominentlyPresented : Prop) : Prop :=
  inapplicableInQuebecByProhibition → immediatelyPreceded ∧ explicit ∧ prominentlyPresented

/-- Section 22.1. Notarial form is a necessary condition to assert election of domicile against consumer. -/
def electionOfDomicileMayBindConsumer
    (notarialAct : Prop) : Prop :=
  notarialAct

/-- Section 23. Written requirements under the enumerated provisions and exclusion for notarial instruments. -/
def writtenContractsChapterApplies
    (source : WritingRequirement) (requiredUnderCitedProvision notarialInstrument : Prop) : Prop :=
  source.listed ∧ requiredUnderCitedProvision ∧ ¬ notarialInstrument

/-- Section 24. Precontract offer, promise or agreement requires confirmation in Title-compliant contract to bind the consumer. -/
def priorCommitmentMayBindConsumer
    (contractRequiredInWriting priorOfferPromiseOrAgreement confirmedInTitleCompliantContract : Prop) : Prop :=
  contractRequiredInWriting ∧ priorOfferPromiseOrAgreement → confirmedInTitleCompliantContract

/-- Section 25. Clarity, legibility, duplicates, paper default and exceptions for distance or authorized technology. -/
def contractFormCompliant
    (clear legible : Prop) (copies : Nat) (distanceContract : Prop) (medium : ContractMedium) (expressTechnologicalConsent : Prop) : Prop :=
  clear ∧ legible ∧ 2 ≤ copies ∧ (medium = .paper ∨ (medium = .technological ∧ (distanceContract ∨ expressTechnologicalConsent)))

/-- Section 26. French delivery and subsequent express choice, with related-document language, no charge and favorable reading modeled separately. -/
def nonFrenchContractPermitted
    (frenchVersionDeliveredUnder27 partiesExpresslyChoseOtherLanguageAfterDelivery : Prop) : Prop :=
  frenchVersionDeliveredUnder27 ∧ partiesExpresslyChoseOtherLanguageAfterDelivery

/-- Section 27. Merchant presentation and review before signing, subject to section 29. -/
def merchantPresentationCompliant
    (openCreditCardException completedContract merchantSigned merchantDelivered opportunityToUnderstandBeforeConsumerSigned : Prop) : Prop :=
  ¬ openCreditCardException → completedContract ∧ merchantSigned ∧ merchantDelivered ∧ opportunityToUnderstandBeforeConsumerSigned

/-- Section 28. Signature placement after all terms and direct presentation for technological contracts. -/
def signingPresentationCompliant
    (openCreditCardException : Prop) (medium : ContractMedium) (endOfEachCopyAfterAllTerms allTermsPresentedWithoutExternalAccess : Prop) : Prop :=
  ¬ openCreditCardException → ((medium = .paper → endOfEachCopyAfterAllTerms) ∧ (medium = .technological → allTermsPresentedWithoutExternalAccess))

/-- Section 29. Card issue and consumer use substitute for the signatures under the credit-card exception. -/
def creditCardSignaturesSatisfied
    (qualifyingOpenCreditCardContract cardIssued cardUsedByConsumer : Prop) : Prop :=
  qualifyingOpenCreditCardContract ∧ cardIssued ∧ cardUsedByConsumer

/-- Section 30. Formation upon signatures, including when satisfied by substitute rules. -/
def contractConcluded
    (merchantSignatureSatisfied consumerSignatureSatisfied : Prop) : Prop :=
  merchantSignatureSatisfied ∧ consumerSignatureSatisfied

/-- Section 31. Representative signature binds merchant. -/
def representativeSignatureBindsMerchant
    (merchantRepresentativeSigned : Prop) : Prop :=
  merchantRepresentativeSigned

/-- Section 32. Immediate duplicate and all other signed documents, with express consent and safeguards for technology. -/
def duplicateDeliveryCompliant
    (deliveredUponSignature duplicateAndOtherSignedDocumentsProvided : Prop) (medium : ContractMedium) (expressConsent sentToSuppliedAddress easyToRetainAndPrint : Prop) : Prop :=
  deliveredUponSignature ∧ duplicateAndOtherSignedDocumentsProvided ∧ (medium = .paper ∨ (medium = .technological ∧ expressConsent ∧ sentToSuppliedAddress ∧ easyToRetainAndPrint))

/-- Section 33. Possession of duplicate is required before consumer performance can be required. -/
def consumerPerformanceMayBeRequired
    (consumerPossessesDuplicate : Prop) : Prop :=
  consumerPossessesDuplicate

/-- Section 34. Sales or leases of goods and service contracts are covered. -/
def warrantiesDivisionApplies
    (kind : WarrantyContractKind) : Prop :=
  kind.divisionApplies

/-- Section 35. Statutory warranty allows better warranties. -/
def moreAdvantageousWarrantyPermitted
    (merchantOrManufacturer moreAdvantageousToConsumer : Prop) : Prop :=
  merchantOrManufacturer ∧ moreAdvantageousToConsumer

/-- Section 36. Release or declaration of third-party rights, with release or assumption for secured debt. -/
def transferFreeOfThirdPartyRightsCompliant
    (merchantTransfersOwnership goodsFreeOfOrDeclaredThirdPartyRights allSecurityDischargedOrSecuredDebtAssumed : Prop) : Prop :=
  merchantTransfersOwnership → goodsFreeOfOrDeclaredThirdPartyRights ∧ allSecurityDischargedOrSecuredDebtAssumed

/-- Section 37. Goods fit for ordinary purposes. -/
def ordinaryFitnessSatisfied
    (fitForOrdinaryPurpose : Prop) : Prop :=
  fitForOrdinaryPurpose

/-- Section 38. Reasonable durability in normal use given price, terms and use conditions. -/
def reasonableDurabilitySatisfied
    (durableInNormalUseReasonableGivenPriceTermsAndUse : Prop) : Prop :=
  durableInNormalUseReasonableGivenPriceTermsAndUse

/-- Section 38.1. Enumerated new goods and goods added by regulation in sales or long-term leases. -/
def workingOrderWarrantyApplies
    (date : Nat) (newGood saleOrLongTermLease : Prop) (good : WorkingOrderGood) (additionalGoodDesignated : Prop) : Prop :=
  workingOrderRulesCommenced date ∧ newGood ∧ saleOrLongTermLease ∧ good.qualifies additionalGoodDesignated

/-- Section 38.2. Parts and labour within good-working-order warranty. -/
def partsAndLabourCovered
    (warrantyApplies : Prop) (item : WarrantyItem) : Prop :=
  warrantyApplies ∧ item.coveredComponent

/-- Section 38.3. Excludes routine maintenance, abusive-use damage and accessories lacking designation. -/
def workingOrderExclusionApplies
    (warrantyApplies normalMaintenanceOrResultingReplacement consumerAbuse accessoryNotDesignated : Prop) : Prop :=
  warrantyApplies ∧ (normalMaintenanceOrResultingReplacement ∨ consumerAbuse ∨ accessoryNotDesignated)

/-- Section 38.4. Warranty takes effect upon delivery. -/
def workingOrderWarrantyStarted
    (warrantyApplies : Prop) (date deliveryDate : Nat) : Prop :=
  warrantyApplies ∧ deliveryDate ≤ date

/-- Section 38.5. Transport reimbursement and repair at the expense of merchant or manufacturer, directly or via third party. -/
def workingOrderRepairCompliant
    (coveredRepair reasonableTransportOrShippingPaid repairedByMerchantOrManufacturerAtOwnCost thirdPartyRepairPermittedAndPaid : Prop) : Prop :=
  coveredRepair → reasonableTransportOrShippingPaid ∧ (repairedByMerchantOrManufacturerAtOwnCost ∨ thirdPartyRepairPermittedAndPaid)

end QuebecLaw.ConsumerProtection.ContractFormationAndWarranties

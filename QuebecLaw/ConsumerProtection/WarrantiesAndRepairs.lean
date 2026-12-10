namespace QuebecLaw.ConsumerProtection.WarrantiesAndRepairs

/-- Evidence of the event date and that the provision applies to the particular contract.
Dates use the YYYYMMDD encoding. -/
structure CommencementContext where
  eventDateYYYYMMDD : Nat
  applicableToContract : Prop

def goodWorkingOrderRulesApply (context : CommencementContext) : Prop :=
  20261005 ≤ context.eventDateYYYYMMDD ∧ context.applicableToContract

def repairAvailabilityRulesApply (context : CommencementContext) : Prop :=
  20251005 ≤ context.eventDateYYYYMMDD ∧ context.applicableToContract

/-- Section 38.6. Warranty performance owed to a subsequent consumer purchaser. -/
def subsequentPurchaserWarranty (context : CommencementContext)
    (goodsCarrySection38Point1Warranty subsequentConsumerPurchaser : Prop) : Prop :=
  goodWorkingOrderRulesApply context ∧ (goodsCarrySection38Point1Warranty ∧ subsequentConsumerPurchaser)

/-- Section 38.7. Manufacturer’s regulated warranty disclosure. -/
def manufacturerWarrantyDisclosure (context : CommencementContext)
    (goodsCarrySection38Point1Warranty manufacturerDisclosedPrescribedInformationInPrescribedManner : Prop) : Prop :=
  goodWorkingOrderRulesApply context ∧ (goodsCarrySection38Point1Warranty → manufacturerDisclosedPrescribedInformationInPrescribedManner)

/-- Section 38.8. Prominent warranty duration display and location. -/
def merchantAdvertisedWarrantyDuration (context : CommencementContext)
    (longTermLease : Bool)
    (prominentDurationDisclosure nearRetailValue nearAdvertisedPrice : Prop) : Prop :=
  goodWorkingOrderRulesApply context ∧ (prominentDurationDisclosure ∧ (if longTermLease then nearRetailValue else nearAdvertisedPrice))

/-- Section 38.9. Post-contract delivery of prescribed warranty information. -/
def merchantPostContractWarrantyDisclosure (context : CommencementContext)
    (coveredSaleOrLongTermLeaseConcluded merchantSentPrescribedWarrantyInformation : Prop) : Prop :=
  goodWorkingOrderRulesApply context ∧ (coveredSaleOrLongTermLeaseConcluded → merchantSentPrescribedWarrantyInformation)

/-- Section 39. Reasonable availability of repair resources. -/
def repairAvailability (context : CommencementContext)
    (goodsRequireMaintenance validWithdrawalFromAvailabilityDuty partsServicesAndInformationAvailableForReasonableTime : Prop) : Prop :=
  repairAvailabilityRulesApply context ∧ (goodsRequireMaintenance ∧ ¬ validWithdrawalFromAvailabilityDuty → partsServicesAndInformationAvailableForReasonableTime)

/-- Section 39.1. Manufacturer’s disclosure of guaranteed repair resources. -/
def manufacturerRepairDisclosure (context : CommencementContext)
    (manufacturerGuaranteesAvailabilityUnder39 disclosedRepairInformationAsPrescribed : Prop) : Prop :=
  repairAvailabilityRulesApply context ∧ (manufacturerGuaranteesAvailabilityUnder39 → disclosedRepairInformationAsPrescribed)

/-- Section 39.2. Merchant’s pre-contract disclosure of repair availability. -/
def merchantRepairDisclosure (context : CommencementContext)
    (merchantOrManufacturerGuaranteesAvailabilityUnder39 merchantDisclosedAsPrescribedBeforeContract : Prop) : Prop :=
  repairAvailabilityRulesApply context ∧ (merchantOrManufacturerGuaranteesAvailabilityUnder39 → merchantDisclosedAsPrescribedBeforeContract)

/-- Section 39.3. Reasonable price and free digital repair information. -/
def repairPriceAndFreeInformation (context : CommencementContext)
    (requiredAvailability reasonablePrice technologyAccessibleNonAutomobileRepairInformation : Prop)
    (freeOfCharge : Prop) : Prop :=
  repairAvailabilityRulesApply context ∧ (requiredAvailability → reasonablePrice ∧ (technologyAccessibleNonAutomobileRepairInformation → freeOfCharge))

/-- Section 39.4. Legible vehicle data for the listed persons and purposes. -/
def automobileDataAccess (context : CommencementContext)
    (eligibleRecipient forDiagnosticMaintenanceOrRepair manufacturerProvidesLegibleDataAccess : Prop) : Prop :=
  repairAvailabilityRulesApply context ∧ (eligibleRecipient ∧ forDiagnosticMaintenanceOrRepair → manufacturerProvidesLegibleDataAccess)

/-- Section 39.5. Written repair proposal within ten days. -/
def repairProposalResponse (context : CommencementContext)
    (daysAfterRequest : Nat)
    (coveredAvailabilityFailure consumerRequestsNeededRepair responseInWriting : Prop)
    (statesProposedRepairTime : Prop) : Prop :=
  repairAvailabilityRulesApply context ∧ (coveredAvailabilityFailure ∧ consumerRequestsNeededRepair → responseInWriting ∧ statesProposedRepairTime ∧ daysAfterRequest ≤ 10)

/-- Section 39.6. Replacement or refund and return of goods if no conforming response. -/
def replacementOrRefund (context : CommencementContext)
    (noConformingResponseUnder39Point5 equivalentNewOrReconditionedReplacementOrRefund consumerReturnsGoods : Prop) : Prop :=
  repairAvailabilityRulesApply context ∧ (noConformingResponseUnder39Point5 → equivalentNewOrReconditionedReplacementOrRefund ∧ consumerReturnsGoods)

/-- Section 39.7. Missed repair deadline or third-party repair after refusal. -/
def repairProposalConsequences (context : CommencementContext)
    (conformingProposalAcceptedAndDeadlineMissed adaptedSection39Point6Applies conformingProposalDeclinedAndThirdPartyRepair : Prop)
    (merchantOrManufacturerBearsReasonableCost : Prop) : Prop :=
  repairAvailabilityRulesApply context ∧ ((conformingProposalAcceptedAndDeadlineMissed → adaptedSection39Point6Applies) ∧ (conformingProposalDeclinedAndThirdPartyRepair → merchantOrManufacturerBearsReasonableCost))

/-- Section 40. Conformity with contract description. -/
def contractualConformity
    (goodsOrServicesProvided conformsToContractDescription : Prop) : Prop :=
  goodsOrServicesProvided → conformsToContractDescription

/-- Section 41. Conformity with binding advertising or statement. -/
def advertisementConformity
    (relevantMerchantOrManufacturerStatementOrAdvertisement suppliedGoodsOrServicesConform : Prop) : Prop :=
  relevantMerchantOrManufacturerStatementOrAdvertisement → suppliedGoodsOrServicesConform

/-- Section 42. Merchant or manufacturer bound by representative statements. -/
def representativeStatementBinding
    (representativeMadeStatementAboutGoodsOrServices : Prop) : Prop :=
  representativeMadeStatementAboutGoodsOrServices

/-- Section 43. Binding warranty stated outside contract. -/
def warrantyBindingOutsideContract
    (merchantOrManufacturerPromisedWarrantyInStatementOrAdvertisement writtenWarrantyByMerchantOrManufacturer : Prop) : Prop :=
  merchantOrManufacturerPromisedWarrantyInStatementOrAdvertisement ∨ writtenWarrantyByMerchantOrManufacturer

/-- Section 44. Formal conditions for exclusions. -/
def conventionalWarrantyExclusion
    (clearlyListed separateAndSuccessiveClauses : Prop) : Prop :=
  clearlyListed ∧ separateAndSuccessiveClauses

/-- Section 45. Required contents of written warranty. -/
def writtenWarrantyContents
    (clearWriting nameAndAddress description : Prop)
    (transferability defectOrPerformanceObligations claimMethodAndAuthorizedPerformer : Prop)
    (duration : Prop) : Prop :=
  clearWriting ∧ nameAndAddress ∧ description ∧ transferability ∧ defectOrPerformanceObligations ∧ claimMethodAndAuthorizedPerformer ∧ duration

/-- Section 46. Precision of duration in covered documents and advertisements. -/
def preciseWarrantyDuration
    (warrantyDurationPreciselyStated : Prop) : Prop :=
  warrantyDurationPreciselyStated

/-- Section 47. Uncertified merchant must assume warranty at own expense in absence of written warning. -/
def uncertifiedMerchantWarrantyDuty
    (manufacturerWarrantyRequiresAuthorizedMerchant merchantNotAuthorized warnedConsumerInWritingBeforeSupply : Prop) : Prop :=
  manufacturerWarrantyRequiresAuthorizedMerchant ∧ merchantNotAuthorized ∧ ¬ warnedConsumerInWritingBeforeSupply

/-- Section 48. Exception to bar on conventional warranty charges. -/
def warrantyChargeAllowed
    (writtenWarrantyStipulatesCharge amountPreciselyDetermined : Prop) : Prop :=
  writtenWarrantyStipulatesCharge ∧ amountPreciselyDetermined

/-- Section 49. Merchant or manufacturer bears covered shipping by default. -/
def shippingCostsResponsibility
    (actualTransportOrShippingCostToPerformWarranty writtenWarrantyStipulatesOtherwise : Prop) : Prop :=
  actualTransportOrShippingCostToPerformWarranty ∧ ¬ writtenWarrantyStipulatesOtherwise

/-- Section 50. Extension by duration of possession for warranty execution or recall. -/
def warrantyTimeExtension
    (newDurationUnits originalDurationUnits qualifyingPossessionTimeUnits : Nat) : Prop :=
  newDurationUnits = originalDurationUnits + qualifyingPossessionTimeUnits

/-- Section 51. Third-party appointment preserves obligation. -/
def thirdPartyWarrantyPerformance
    (designatedThirdParty warrantyObligationRemains : Prop) : Prop :=
  designatedThirdParty → warrantyObligationRemains

/-- Section 52. Exceptions to the restriction on brand conditions. -/
def brandConditionException
    (brandProductSuppliedFree goodsNeedBrandProductToFunctionProperly separatePaidWarrantyContract : Prop) : Prop :=
  brandProductSuppliedFree ∨ goodsNeedBrandProductToFunctionProperly ∨ separatePaidWarrantyContract

/-- Section 52.1. Prohibition on demanding proof of prior owner or lessee compliance. -/
def previousOwnerComplianceProofBar
    (merchantOrManufacturerRequiresProofOfPriorOwnerOrLesseeCompliance : Prop) : Prop :=
  merchantOrManufacturerRequiresProofOfPriorOwnerOrLesseeCompliance

/-- Section 53. Direct claim for latent defect or missing safety instructions. -/
def directLatentDefectRecourse
    (coveredConsumerContractOrSubsequentPurchaserClaimAgainstManufacturer latentDefect discoverableByOrdinaryExamination : Prop)
    (missingSafetyInstructionsForUnapparentDanger : Prop) : Prop :=
  coveredConsumerContractOrSubsequentPurchaserClaimAgainstManufacturer ∧ ((latentDefect ∧ ¬ discoverableByOrdinaryExamination) ∨ missingSafetyInstructionsForUnapparentDanger)

end QuebecLaw.ConsumerProtection.WarrantiesAndRepairs

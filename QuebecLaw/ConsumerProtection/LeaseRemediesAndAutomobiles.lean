namespace QuebecLaw.ConsumerProtection.LeaseRemediesAndAutomobiles

inductive UsedAutomobileClass where
  | a | b | c | d
  deriving DecidableEq

/-- Section 160. Choose the first class meeting both limits. -/
def usedAutomobileClass (monthsSinceModelMarketRelease kilometres : Nat) : UsedAutomobileClass :=
  if monthsSinceModelMarketRelease ≤ 48 ∧ kilometres ≤ 80000 then .a
  else if monthsSinceModelMarketRelease ≤ 60 ∧ kilometres ≤ 100000 then .b
  else if monthsSinceModelMarketRelease ≤ 84 ∧ kilometres ≤ 120000 then .c
  else .d

/-- Section 159. Warranty duration in months and maximum kilometres. -/
def usedAutomobileWarrantyLimits : UsedAutomobileClass → Option (Nat × Nat)
  | .a => some (6, 10000)
  | .b => some (3, 5000)
  | .c => some (1, 1700)
  | .d => none

/-- Section 150.32. Models the permission requirement when at least half the aggregate was paid at default. -/
def canRepossessUnderSpecifiedSections
    (coveredRepossession consumerInDefault judicialPermission : Prop) (paidAtDefault
    totalInstalmentsPlusPaymentOnAccount : Nat) : Prop :=
  coveredRepossession ∧ consumerInDefault ∧ (totalInstalmentsPlusPaymentOnAccount ≤ 2 *
    paidAtDefault → judicialPermission)

/-- Section 151. Models covered repair and service-cost duties. -/
def warrantyRepairCostsAssumed
    (reasonableTowingAndBreakdownCostsAssumed repairCostAssumed merchantOrManufacturerRepairs
    consumerPermittedThirdPartyRepair : Prop) : Prop :=
  reasonableTowingAndBreakdownCostsAssumed ∧ repairCostAssumed ∧ (merchantOrManufacturerRepairs
    ∨ consumerPermittedThirdPartyRepair)

/-- Section 152. Models the subsequent consumer's rights against the merchant or manufacturer. -/
def warrantyEnforceableBySubsequentConsumer
    (applicableWarranty consumerSubsequentPurchaser : Prop) : Prop :=
  applicableWarranty ∧ consumerSubsequentPurchaser

/-- Section 153. Models both covered cost categories. -/
def statutoryWarrantyScopeComplies
    (coversParts coversLabour : Prop) : Prop :=
  coversParts ∧ coversLabour

/-- Section 154. Models the scope gate for adapting sections 151(b), 152 and 153. -/
def motorcycleAdaptationApplies
    (motorcycleAdaptedForPublicHighways : Prop) : Prop :=
  motorcycleAdaptedForPublicHighways

/-- Section 155. Models affixing a label and external readability. -/
def usedAutomobileLabelComplies
    (offeredForSaleOrLongTermLease labelAffixed fullyReadableFromOutside : Prop) : Prop :=
  offeredForSaleOrLongTermLease → labelAffixed ∧ fullyReadableFromOutside

/-- Section 156. Models the section 53.1 declaration as a mandatory disclosure trigger. -/
def seriouslyDefectiveStatusDisclosureComplies
    (declaredSeriouslyDefective disclosedOnLabel : Prop) : Prop :=
  declaredSeriouslyDefective → disclosedOnLabel

/-- Section 157. Models distinct delivery methods for an unwritten long-term lease and other contracts. -/
def labelDeliveryComplies
    (unwrittenLongTermLease deliveredAtFormation appendedToContract : Prop) : Prop :=
  (unwrittenLongTermLease → deliveredAtFormation) ∧ (¬ unwrittenLongTermLease →
    appendedToContract)

/-- Section 158. Models writing and all listed categories of particulars. -/
def usedAutomobileSaleWritingComplies
    (inWriting permitNumber placeAndDate partiesNamesAndAddresses automobilePrice listedDuties
    totalAmount warrantySpecifications : Prop) : Prop :=
  inWriting ∧ permitNumber ∧ placeAndDate ∧ partiesNamesAndAddresses ∧ automobilePrice ∧
    listedDuties ∧ totalAmount ∧ warrantySpecifications

/-- Section 159. Models expiry at the earlier class-specific time or distance. -/
def usedAutomobileWarrantyApplies
    (vehicleClass : UsedAutomobileClass) (monthsSinceDelivery kilometresSinceDelivery : Nat) :
    Prop :=
  match usedAutomobileWarrantyLimits vehicleClass with
  | none => False
  | some (monthLimit, distanceLimit) =>
      monthsSinceDelivery < monthLimit ∧ kilometresSinceDelivery < distanceLimit

/-- Section 160. Models priority and thresholds for the four successive classes. -/
def usedAutomobileClassMatches
    (monthsSinceModelMarketRelease kilometres : Nat) (classified : UsedAutomobileClass) : Prop
    :=
  usedAutomobileClass monthsSinceModelMarketRelease kilometres = classified

/-- Section 161. Models the four warranty exclusions. -/
def excludedFromGoodWorkingOrderWarranty
    (normalMaintenanceAndResultingParts upholsteryOrDecorativeItem damageFromPostDeliveryAbuse
    prescribedAccessory : Prop) : Prop :=
  normalMaintenanceAndResultingParts ∨ upholsteryOrDecorativeItem ∨ damageFromPostDeliveryAbuse
    ∨ prescribedAccessory

/-- Section 162. Models when the merchant is bound to the estimate and the listed defect is excluded. -/
def estimateBindsAndDefectExcluded
    (classA_BOrC offeredForSaleOrLongTermLease defectAndRepairEstimateDisclosedOnLabel : Prop) :
    Prop :=
  classA_BOrC ∧ offeredForSaleOrLongTermLease ∧ defectAndRepairEstimateDisclosedOnLabel

/-- Section 163. Models commencement on delivery. -/
def usedAutomobileWarrantyHasBegun
    (delivered : Prop) : Prop :=
  delivered

/-- Section 164. Models the age-based periods for qualifying used motorcycles. -/
def usedMotorcycleWarrantyMonths
    (monthsSinceModelMarketRelease : Nat) (warrantyMonths : Option Nat) : Prop :=
  warrantyMonths = (if monthsSinceModelMarketRelease ≤ 24 then some 2 else if
    monthsSinceModelMarketRelease ≤ 36 then some 1 else none)

/-- Section 165. Models application of merchant duties to a qualifying paid intermediary. -/
def intermediarySubjectToMerchantObligations
    (paidIntermediary betweenConsumers coveredUsedVehicleSale : Prop) : Prop :=
  paidIntermediary ∧ betweenConsumers ∧ coveredUsedVehicleSale

/-- Section 166. Models the exception for the exercise of a new-vehicle lease acquisition right. -/
def usedVehicleDivisionExcluded
    (newAutomobileSubjectToLease exercisedPurchaseOption exercisedStatutoryAcquisitionRight :
    Prop) : Prop :=
  newAutomobileSubjectToLease ∧ (exercisedPurchaseOption ∨ exercisedStatutoryAcquisitionRight)

/-- Section 167. Models qualifying remunerated repair work for the subdivision. -/
def automobileRepairSubdivisionDefinitionsMet
    (repairsForRemuneration workOnAutomobile prescribedExclusion : Prop) : Prop :=
  repairsForRemuneration ∧ workOnAutomobile ∧ ¬ prescribedExclusion

/-- Section 168. Models the written estimate obligation and its two exceptions. -/
def requiredRepairEstimateProvided
    (freeRepair consumerWhollyWroteAndSignedWaiver writtenEstimateBeforeRepair : Prop) : Prop :=
  freeRepair ∨ consumerWhollyWroteAndSignedWaiver ∨ writtenEstimateBeforeRepair

/-- Section 169. Models required costs for an estimate involving necessary disassembly. -/
def disassemblyEstimateCostComplies
    (disassemblyNeeded reassemblyCostIncluded requiredReplacementPartsAndLabourIncluded : Prop)
    : Prop :=
  disassemblyNeeded → reassemblyCostIncluded ∧ requiredReplacementPartsAndLabourIncluded

/-- Section 170. Models five categories required in a repair estimate. -/
def repairEstimateContentComplies
    (partyDetails vehicleDetails natureAndTotalPrice partAndCondition dateAndDuration : Prop) :
    Prop :=
  partyDetails ∧ vehicleDetails ∧ natureAndTotalPrice ∧ partAndCondition ∧ dateAndDuration

/-- Section 171. Models when the accepted estimate prohibits additional charges. -/
def cannotChargeExtraForEstimatedRepair
    (consumerAcceptedEstimate chargeForRepairInEstimate : Prop) : Prop :=
  consumerAcceptedEstimate ∧ chargeForRepairInEstimate

/-- Section 172. Models express prior authorization and recording when oral. -/
def extraRepairAuthorizationComplies
    (expressPriorAuthorization verbal recordedRequiredDetails : Prop) : Prop :=
  expressPriorAuthorization ∧ (verbal → recordedRequiredDetails)

/-- Section 173. Models statutory content of a repair bill. -/
def repairBillContentsComply
    (partyDetails vehicleDetails deliveryDateAndOdometer repairsDone partsConditionAndPrice
    labourAndRates duties total warranty : Prop) : Prop :=
  partyDetails ∧ vehicleDetails ∧ deliveryDateAndOdometer ∧ repairsDone ∧ partsConditionAndPrice
    ∧ labourAndRates ∧ duties ∧ total ∧ warranty

/-- Section 174. Models continued merchant responsibility despite subcontracting. -/
def merchantRetainsSubcontractedRepairDuties
    (repairsPerformedBySubcontractor : Prop) : Prop :=
  repairsPerformedBySubcontractor

/-- Section 175. Models the timely request, delivery duty and three exceptions. -/
def mustReturnReplacedPartsAtDelivery
    (requestedWhenOrderingRepairs freeRepair exchangedForReTooledOrReconditioned
    warrantyRequiresReturn : Prop) : Prop :=
  requestedWhenOrderingRepairs ∧ ¬ freeRepair ∧ ¬ exchangedForReTooledOrReconditioned ∧ ¬
    warrantyRequiresReturn

/-- Section 176. Models both independent expiry limits from delivery. -/
def repairGuaranteeAppliesSinceDelivery
    (monthsSinceDelivery kilometresSinceDelivery : Nat) : Prop :=
  monthsSinceDelivery < 3 ∧ kilometresSinceDelivery < 5000

end QuebecLaw.ConsumerProtection.LeaseRemediesAndAutomobiles

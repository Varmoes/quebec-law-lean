namespace QuebecLaw.ConsumerProtection.AutomobileRepairsAndServices

/-- Section 177. Exclusion from section 176 warranty. -/
def repairGuaranteeExcludesDamage (resultedFromConsumerAbuseAfterRepairs : Prop) : Prop :=
  resultedFromConsumerAbuseAfterRepairs

/-- Section 178. Recourses unaffected by estimate acceptance or payment. -/
def repairRecoursePreserved (lackOfPriorAuthorization badWorkmanship exceededApplicablePrice : Prop) : Prop :=
  lackOfPriorAuthorization ∨ badWorkmanship ∨ exceededApplicablePrice

/-- Section 179. Bar on retaining the consumer’s vehicle. -/
def automobileRetentionProhibited (noEstimateBeforeRepair priceAboveEstimate consumerPaidEstimate priceAboveEstimatePlusAuthorizedChange consumerPaidEstimatePlusAuthorizedChange : Prop) : Prop :=
  noEstimateBeforeRepair ∨ (priceAboveEstimate ∧ consumerPaidEstimate) ∨ (priceAboveEstimatePlusAuthorizedChange ∧ consumerPaidEstimatePlusAuthorizedChange)

/-- Section 180. Repair shop signage. -/
def repairSignDutyComplies (merchantRepairsAutomobiles conspicuousSign statesPrincipalRules regulatoryRequirementsMet : Prop) : Prop :=
  merchantRepairsAutomobiles → conspicuousSign ∧ statesPrincipalRules ∧ regulatoryRequirementsMet

/-- Section 181. One-month motorcycle repair warranty from delivery. -/
def motorcycleRepairWarrantyApplies (adaptedForPublicHighway repair delivered withinOneMonthOfDelivery : Prop) : Prop :=
  adaptedForPublicHighway ∧ repair ∧ delivered ∧ withinOneMonthOfDelivery

/-- Section 182. Household appliance, merchant and repair definitions. -/
def applianceRepairDivisionApplies (statutoryAppliance repairWork performedForRemuneration regulatoryWorkExclusion : Prop) : Prop :=
  statutoryAppliance ∧ repairWork ∧ performedForRemuneration ∧ ¬ regulatoryWorkExclusion

/-- Section 183. Written estimate, waiver and estimate-charge notice. -/
def applianceEstimateComplies (estimateProvidedBeforeRepair estimateWaivedInConsumerHandwritingAndSigned freeRepair chargeForEstimate priceDisclosedBeforePreparingEstimate : Prop) : Prop :=
  (estimateProvidedBeforeRepair ∨ estimateWaivedInConsumerHandwritingAndSigned ∨ freeRepair) ∧ (chargeForEstimate → priceDisclosedBeforePreparingEstimate)

/-- Section 184. Mandatory estimate particulars. -/
def applianceEstimateContentsComply (namesAndAddresses applianceDescription natureAndTotalPrice dateAndDuration : Prop) : Prop :=
  namesAndAddresses ∧ applianceDescription ∧ natureAndTotalPrice ∧ dateAndDuration

/-- Section 185. Repair bill particulars. -/
def applianceRepairBillComplies (namesAndAddresses applianceDescription workDone partsClassificationAndPrice labourBreakdown duties totalPayable warrantyCharacteristics : Prop) : Prop :=
  namesAndAddresses ∧ applianceDescription ∧ workDone ∧ partsClassificationAndPrice ∧ labourBreakdown ∧ duties ∧ totalPayable ∧ warrantyCharacteristics

/-- Section 186. Three-month repair warranty for parts and labour. -/
def applianceRepairWarrantyApplies (repairDelivered withinThreeMonthsOfDelivery : Prop) : Prop :=
  repairDelivered ∧ withinThreeMonthsOfDelivery

/-- Section 187. The sections incorporated with necessary adaptation. -/
def applianceRepairCrossReferences : List Nat := [171, 172, 174, 175, 177, 178, 179]

/-- Section 187. Adapted automobile repair provisions. -/
def automobileRulesApplyToApplianceRepair (coveredHouseholdApplianceRepair : Prop)
    (sectionNumber : Nat) : Prop :=
  coveredHouseholdApplianceRepair ∧ sectionNumber ∈ applianceRepairCrossReferences

/-- Section 187.1. Definition of prepaid card. -/
def prepaidCardDefinitionMet (mediumOfExchange paidInAdvance permitsAcquiringGoodsOrServicesFromMerchants : Prop) : Prop :=
  mediumOfExchange ∧ paidInAdvance ∧ permitsAcquiringGoodsOrServicesFromMerchants

/-- Section 187.2. Pre-contract use and balance disclosure. -/
def prepaidDisclosureComplies (beforeContract termsDisclosed balanceCheckExplained informationOnCard writtenInformationProvided : Prop) : Prop :=
  beforeContract ∧ termsDisclosed ∧ balanceCheckExplained ∧ (informationOnCard ∨ writtenInformationProvided)

/-- Section 187.3. Restriction on expiry terms. -/
def prepaidExpiryProhibited (stipulatedFixedDateOrElapsedTimeExpiry unlimitedUseOfService regulatoryException : Prop) : Prop :=
  stipulatedFixedDateOrElapsedTimeExpiry ∧ ¬ unlimitedUseOfService ∧ ¬ regulatoryException

/-- Section 187.4. Restriction on issue or use fees. -/
def prepaidFeeProhibited (chargeForIssueOrUse regulatoryException : Prop) : Prop :=
  chargeForIssueOrUse ∧ ¬ regulatoryException

/-- Section 187.5. Refund of small prepaid balance. -/
def prepaidBalanceRefundRequired (merchantPartyToSale consumerRequested balanceBelowRegulatoryThreshold : Prop) : Prop :=
  merchantPartyToSale ∧ consumerRequested ∧ balanceBelowRegulatoryThreshold

/-- Section 187.6. Loyalty programs and prepaid card exclusion. -/
def loyaltyProgramContract (programAwardsUnitsOnContracts redeemableForFreeOrReducedPriceGoodsOrServices prepaidCardSale : Prop) : Prop :=
  programAwardsUnitsOnContracts ∧ redeemableForFreeOrReducedPriceGoodsOrServices ∧ ¬ prepaidCardSale

/-- Section 187.7. Loyalty program pre-contract disclosures. -/
def loyaltyDisclosureComplies (beforeContract disclosedInWriting allPrescribedInformation : Prop) : Prop :=
  beforeContract ∧ disclosedInWriting ∧ allPrescribedInformation

/-- Section 187.8. Restriction on loyalty unit expiry. -/
def loyaltyExpiryProhibited (stipulatedFixedDateOrElapsedTimeExpiry regulatoryException : Prop) : Prop :=
  stipulatedFixedDateOrElapsedTimeExpiry ∧ ¬ regulatoryException

/-- Section 187.9. Permission to stipulate unilateral essential amendment. -/
def loyaltyAmendmentStipulationAllowed (indeterminateTerm specifiesAmendableElements stipulatesProperWrittenNotice compliantWithApplicableRegulation : Prop) : Prop :=
  indeterminateTerm ∧ specifiesAmendableElements ∧ stipulatesProperWrittenNotice ∧ compliantWithApplicableRegulation

/-- Section 187.10. Timeshare division scope and short term exclusion. -/
def timeshareDivisionApplies (onerousListedRightsOrExchangeObject prescribedContract termLessThanYear couldExtendBeyondYear : Prop) : Prop :=
  (onerousListedRightsOrExchangeObject ∨ prescribedContract) ∧ (¬ termLessThanYear ∨ couldExtendBeyondYear)

/-- Section 187.11. Application to related or third-party contracts. -/
def timeshareDivisionAppliesToRelatedContract (otherwiseOutsideDivision enteredOnOrInRelationToTimeshareContract appliesSection187point13 : Prop) : Prop :=
  otherwiseOutsideDivision ∧ enteredOnOrInRelationToTimeshareContract ∧ ¬ appliesSection187point13

/-- Section 187.12. Exclusions for timeshare contracts. -/
def ordinaryProvisionsDisplaced (timeshareContract provisionWithinListedExclusions : Prop) : Prop :=
  timeshareContract ∧ provisionWithinListedExclusions

/-- Section 187.13. Deemed service contract. -/
def timeshareDeemedServiceContract (timeshareContract : Prop) : Prop :=
  timeshareContract

/-- Section 187.14. Required writing, terms, and form for timeshare contracts. -/
def timeshareWritingComplies (written requiredModel usedRequiredContents statementAndFormAttached changeNoticeIfApplicable : Prop) : Prop :=
  written ∧ requiredModel ∧ usedRequiredContents ∧ statementAndFormAttached ∧ changeNoticeIfApplicable

/-- Section 187.15. Prohibition of automatic renewal. -/
def automaticTimeshareRenewalProhibited (timeshareContract stipulationResultsInAutomaticRenewal : Prop) : Prop :=
  timeshareContract ∧ stipulationResultsInAutomaticRenewal

/-- Section 187.16. Prohibition of tying contract to credit. -/
def timeshareCreditTyingProhibited (timeshareContract enteringOrPerformanceConditionedOnEnteringCredit : Prop) : Prop :=
  timeshareContract ∧ enteringOrPerformanceConditionedOnEnteringCredit


/-- Section 187.9. Required features of a notice of unilateral change. -/
def loyaltyAmendmentNoticeComplies
    (sentWithinRegulatoryPeriod writtenClearLegible permittedClausePresentation
      statesEffectiveDate : Prop) : Prop :=
  sentWithinRegulatoryPeriod ∧ writtenClearLegible ∧ permittedClausePresentation ∧
    statesEffectiveDate

end QuebecLaw.ConsumerProtection.AutomobileRepairsAndServices

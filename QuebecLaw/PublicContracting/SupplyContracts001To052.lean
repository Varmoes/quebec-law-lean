namespace QuebecLaw.PublicContracting.SupplyContracts001To052


/-- Section 1. Covered supply contracts except those governed by information technology regulation. -/
def supplyContractScope
    (archivedVersionVerified : Prop) (classifiedSupplyContract underInformationTechnologyRegulation : Prop) : Prop :=
  archivedVersionVerified ∧ (classifiedSupplyContract ∧ ¬ underInformationTechnologyRegulation)

/-- Section 2. Electronic tendering system is that approved under Act section 11. -/
def electronicTenderSystemDefinition
    (archivedVersionVerified : Prop) (governmentApprovedUnderSection11 : Prop) : Prop :=
  archivedVersionVerified ∧ (governmentApprovedUnderSection11)

/-- Section 3. Below-threshold calls can vary named timing and establishment rules. -/
def belowThresholdVarianceGate
    (archivedVersionVerified : Prop) (publicTender belowStatutoryThreshold variesOnlyExemptTimingOrEstablishmentRules : Prop) : Prop :=
  archivedVersionVerified ∧ (publicTender ∧ belowStatutoryThreshold ∧ variesOnlyExemptTimingOrEstablishmentRules)

/-- Section 4. Public notice published in electronic system and forms part of tender documents. -/
def publicTenderNoticePublication
    (archivedVersionVerified : Prop) (onElectronicTenderSystem partOfTenderDocuments : Prop) : Prop :=
  archivedVersionVerified ∧ (onElectronicTenderSystem ∧ partOfTenderDocuments)

/-- Section 5. Core tender document contents; paragraph 2 struck in both editions. -/
def tenderDocumentCoreContents
    (archivedVersionVerified : Prop) (procurementAndDelivery describedApplicableOptions eligibilityAndCompliance docsAndItems openingAndAwardProcedure : Prop) : Prop :=
  archivedVersionVerified ∧ (procurementAndDelivery ∧ describedApplicableOptions ∧ eligibilityAndCompliance ∧ docsAndItems ∧ openingAndAwardProcedure)

/-- Section 6. Required credentials and permanent establishment in covered territory. -/
def supplierBasicEligibility
    (archivedVersionVerified : Prop) (holdsRequiredCredentials permanentQualifyingEstablishment : Prop) : Prop :=
  archivedVersionVerified ∧ (holdsRequiredCredentials ∧ permanentQualifyingEstablishment)

/-- Section 7. All distinct tenders by same supplier for same call automatically rejected; identical electronic and paper copies reject paper tender only. Subparagraph 3 revoked. -/
def multipleTenderRejectionGate
    (archivedVersionVerified : Prop) (sameSupplier sameCall multipleDistinctTenders : Prop) : Prop :=
  archivedVersionVerified ∧ (sameSupplier ∧ sameCall ∧ multipleDistinctTenders)

/-- Section 7.0.1. Two business days to cure faulty electronic integrity after default notice. -/
def electronicIntegrityCureTimely
    (archivedVersionVerified : Prop) (resubmittedThroughSystem curesIntegrityIssue : Prop) (businessDaysSinceDefaultNotice : Nat) : Prop :=
  archivedVersionVerified ∧ (resubmittedThroughSystem ∧ curesIntegrityIssue ∧ businessDaysSinceDefaultNotice ≤ 2)

/-- Section 7.0.2. Conditional or restrictive tender is non-compliant and may be rejected. -/
def conditionalTenderMayBeRejected
    (archivedVersionVerified : Prop) (conditional restrictive : Prop) : Prop :=
  archivedVersionVerified ∧ (conditional ∨ restrictive)

/-- Section 7.1. Unusually low tender noncompliant and must be rejected after statutory process. -/
def unusuallyLowTenderRejectionGate
    (archivedVersionVerified : Prop) (unusuallyLowUnderDivisionIV1 : Prop) : Prop :=
  archivedVersionVerified ∧ (unusuallyLowUnderDivisionIV1)

/-- Section 8. May refuse supplier for enumerated events in prior two years if tender documents reserve power. -/
def priorPerformanceRefusalGate
    (archivedVersionVerified : Prop) (tenderDocumentsSpecify eligibleAdversePerformanceOrCancellation : Prop) (yearsBeforeOpening : Nat) : Prop :=
  archivedVersionVerified ∧ (tenderDocumentsSpecify ∧ eligibleAdversePerformanceOrCancellation ∧ yearsBeforeOpening ≤ 2)

/-- Section 9. Price-affecting addendum sent at least seven days before closing, with closing extended if necessary. -/
def priceAffectingAddendumLeadTime
    (archivedVersionVerified : Prop) (likelyAffectsPrices : Prop) (daysBeforeActualClosing : Nat) : Prop :=
  archivedVersionVerified ∧ (likelyAffectsPrices → 7 ≤ daysBeforeActualClosing)

/-- Section 9.1. Only electronic system supplies tender documents and addenda. -/
def tenderDocumentAcquisitionChannel
    (archivedVersionVerified : Prop) (tenderDocumentsOrAddendum obtainedViaTenderSystem : Prop) : Prop :=
  archivedVersionVerified ∧ (tenderDocumentsOrAddendum → obtainedViaTenderSystem)

/-- Section 9.2. Electronic tender can only be transmitted through designated system. -/
def electronicTenderSubmissionChannel
    (archivedVersionVerified : Prop) (electronicTender throughElectronicTenderSystem : Prop) : Prop :=
  archivedVersionVerified ∧ (electronicTender → throughElectronicTenderSystem)

/-- Section 9.3. Complaint by listed deadline confined to documents available by two days before it. -/
def tenderComplaintFilingGate
    (archivedVersionVerified : Prop) (filedWithPublicBody byComplaintDeadline concernsDocumentsAvailableTwoDaysBeforeDeadline : Prop) : Prop :=
  archivedVersionVerified ∧ (filedWithPublicBody ∧ byComplaintDeadline ∧ concernsDocumentsAvailableTwoDaysBeforeDeadline)

/-- Section 9.4. First complaint logged promptly after standing verified. -/
def firstComplaintEntryDuty
    (archivedVersionVerified : Prop) (receivedFirstComplaint complainantInterestAscertained promptSystemEntry : Prop) : Prop :=
  archivedVersionVerified ∧ ((receivedFirstComplaint ∧ complainantInterestAscertained) → promptSystemEntry)

/-- Section 9.5. Decision sent after complaint deadline and no later than three days before closing. -/
def publicBodyComplaintDecisionNotice
    (archivedVersionVerified : Prop) (electronicallySent afterComplaintDeadline : Prop) (daysBeforeTenderClose : Nat) : Prop :=
  archivedVersionVerified ∧ (electronicallySent ∧ afterComplaintDeadline ∧ 3 ≤ daysBeforeTenderClose)

/-- Section 9.6. Multiple complaints on same call receive coordinated decision dispatch. -/
def sameCallDecisionsSimultaneous
    (archivedVersionVerified : Prop) (multipleComplaintsOnSameCall sendsAllDecisionsAtSameTime : Prop) : Prop :=
  archivedVersionVerified ∧ (multipleComplaintsOnSameCall → sendsAllDecisionsAtSameTime)

/-- Section 9.7. Prompt platform entry on sending complaint decision. -/
def complaintDecisionSystemEntry
    (archivedVersionVerified : Prop) (sendsDecision promptSystemEntry : Prop) : Prop :=
  archivedVersionVerified ∧ (sendsDecision → promptSystemEntry)

/-- Section 9.8. Defer closing where needed to retain at least seven days after dispatch. -/
def postDecisionClosingFloor
    (archivedVersionVerified : Prop) (daysFromDecisionDispatchToClosing : Nat) : Prop :=
  archivedVersionVerified ∧ (7 ≤ daysFromDecisionDispatchToClosing)

/-- Section 9.9. Four-day initial system deferral when decision entry absent two days before closing. -/
def systemDefaultClosingDeferral
    (archivedVersionVerified : Prop) (noDecisionEntryTwoDaysBefore : Prop) (minimumInitialExtension : Nat) : Prop :=
  archivedVersionVerified ∧ (noDecisionEntryTwoDaysBefore ∧ minimumInitialExtension = 4)

/-- Section 10. Default supply award solicitation concerns price alone. -/
def ordinarySupplySolicitationPriceOnly
    (archivedVersionVerified : Prop) (priceSolicited qualityAlsoSolicited : Prop) : Prop :=
  archivedVersionVerified ∧ (priceSolicited ∧ ¬ qualityAlsoSolicited)

/-- Section 10.1. Check electronic tender integrity via system at opening. -/
def electronicTenderIntegrityCheck
    (archivedVersionVerified : Prop) (electronicTender checkedThroughSystemAtOpening : Prop) : Prop :=
  archivedVersionVerified ∧ (electronicTender → checkedThroughSystemAtOpening)

/-- Section 11. Ordinary public opening with witness at designated time/place, subject to price-list exception. -/
def ordinaryPublicTenderOpeningGate
    (archivedVersionVerified : Prop) (exceptionPriceList publicOpening witness presentAtDesignatedTimeAndPlace : Prop) : Prop :=
  archivedVersionVerified ∧ (¬ exceptionPriceList ∧ publicOpening ∧ witness ∧ presentAtDesignatedTimeAndPlace)

/-- Section 12. Lateness alone cannot justify rejection when public body solely responsible. -/
def solePublicBodyDelayBarsLateRejection
    (archivedVersionVerified : Prop) (afterClosing delaySolelyPublicBody : Prop) : Prop :=
  archivedVersionVerified ∧ (afterClosing ∧ delaySolelyPublicBody)

/-- Section 13. Award to lowest-price eligible compliant tender under default path. -/
def ordinaryLowestPriceAwardGate
    (archivedVersionVerified : Prop) (supplierEligible tenderCompliant lowestPrice : Prop) : Prop :=
  archivedVersionVerified ∧ (supplierEligible ∧ tenderCompliant ∧ lowestPrice)

/-- Section 14. Tie normally resolved by lot. -/
def ordinaryTieLotteryGate
    (archivedVersionVerified : Prop) (multipleSuppliersHaveIdenticalResults : Prop) : Prop :=
  archivedVersionVerified ∧ (multipleSuppliersHaveIdenticalResults)

/-- Section 15. Single compliant supplier may agree to lower price as only change. -/
def downwardPriceNegotiationGate
    (archivedVersionVerified : Prop) (onlyOneCompliantSupplier agrees noOtherChanges : Prop) (proposedPrice tenderPrice : Nat) : Prop :=
  archivedVersionVerified ∧ (onlyOneCompliantSupplier ∧ agrees ∧ noOtherChanges ∧ proposedPrice < tenderPrice)

/-- Section 15.1. Contract award occurs on selection or applicable lottery. -/
def awardEvent
    (archivedVersionVerified : Prop) (successfulTendererChosen tieLotteryApplicable lotsDrawn : Prop) : Prop :=
  archivedVersionVerified ∧ (((¬ tieLotteryApplicable) ∧ successfulTendererChosen) ∨ (tieLotteryApplicable ∧ lotsDrawn))

/-- Section 15.1.1. Add life-cycle costs based on disclosed measurable terms and tender data. -/
def totalAcquisitionCostRelation
    (archivedVersionVerified : Prop) (quantifiedMeasurableElementsDisclosed calculatedAfterFilingFromTender : Prop) (price additionalCosts total : Nat) : Prop :=
  archivedVersionVerified ∧ (quantifiedMeasurableElementsDisclosed ∧ calculatedAfterFilingFromTender ∧ total = price + additionalCosts)

/-- Section 15.1.2. Individual additional cost values sent within fifteen days of award. -/
def additionalCostNoticeTimely
    (archivedVersionVerified : Prop) (sentValueToEachTenderer : Prop) (daysAfterAward : Nat) : Prop :=
  archivedVersionVerified ∧ (sentValueToEachTenderer ∧ daysAfterAward ≤ 15)

/-- Section 15.2. Unusually low price established through documented analysis of performance risk. -/
def unusuallyLowPriceCriterion
    (archivedVersionVerified : Prop) (extensiveDocumentedAnalysis priceInsufficientForTermsWithoutJeopardy : Prop) : Prop :=
  archivedVersionVerified ∧ (extensiveDocumentedAnalysis ∧ priceInsufficientForTermsWithoutJeopardy)

/-- Section 15.3. Supplier provides written price explanation within five days of receipt of request. -/
def unusuallyLowPriceExplanationDeadline
    (archivedVersionVerified : Prop) (writtenExplanation : Prop) (daysAfterRequestReceipt : Nat) : Prop :=
  archivedVersionVerified ∧ (writtenExplanation ∧ daysAfterRequestReceipt ≤ 5)

/-- Section 15.4. Public body analyses price if explanations late/absent or suspicion persists despite explanation. -/
def tenderPriceAnalysisTrigger
    (archivedVersionVerified : Prop) (noExplanationWithinDeadline continuingUnusualPriceConcern : Prop) : Prop :=
  archivedVersionVerified ∧ (noExplanationWithinDeadline ∨ continuingUnusualPriceConcern)

/-- Section 15.5. Three comparative analytical factors. -/
def priceAnalysisComparisonFactors
    (archivedVersionVerified : Prop) (comparesRigorousEstimate comparesOtherCompliantPrices comparesRelevantSimilarContracts : Prop) : Prop :=
  archivedVersionVerified ∧ (comparesRigorousEstimate ∧ comparesOtherCompliantPrices ∧ comparesRelevantSimilarContracts)

/-- Section 15.6. Report provides conclusions/reasons and transmitted when adverse. -/
def lowPriceReportDispatchGate
    (archivedVersionVerified : Prop) (statedConclusionsAndReasons unusuallyLowConclusion reportSentToSupplier : Prop) : Prop :=
  archivedVersionVerified ∧ (statedConclusionsAndReasons ∧ (unusuallyLowConclusion → reportSentToSupplier))

/-- Section 15.7. Written supplier comments within ten days of receipt. -/
def supplierCommentsTimely
    (archivedVersionVerified : Prop) (commentsSentInWriting : Prop) (daysSinceReportReceipt : Nat) : Prop :=
  archivedVersionVerified ∧ (commentsSentInWriting ∧ daysSinceReportReceipt ≤ 10)

/-- Section 15.8. If public body upholds report after considering comments, timely rejection follows. -/
def finalLowPriceRejectionGate
    (archivedVersionVerified : Prop) (commentsConsideredWhereAny upholdsReport rejectedBeforeTenderValidityExpires : Prop) : Prop :=
  archivedVersionVerified ∧ ((commentsConsideredWhereAny ∧ upholdsReport) → rejectedBeforeTenderValidityExpires)

/-- Section 16. Delivery order contract can address recurrent uncertain needs. -/
def deliveryOrderContractGate
    (archivedVersionVerified : Prop) (recurrentRequirements quantityRateOrFrequencyUncertain : Prop) : Prop :=
  archivedVersionVerified ∧ (recurrentRequirements ∧ quantityRateOrFrequencyUncertain)

/-- Section 16.1. May evaluate minimum quality despite ordinary price-only solicitation. -/
def deliveryOrderMinimumQualityRoute
    (archivedVersionVerified : Prop) (deliveryOrderContract appliesDivisionIIForMinimumQuality : Prop) : Prop :=
  archivedVersionVerified ∧ (deliveryOrderContract ∧ appliesDivisionIIForMinimumQuality)

/-- Section 17. Tender documents show expected quantities or approximate total value, with applicable delivery places. -/
def deliveryOrderDocumentDisclosure
    (archivedVersionVerified : Prop) (estimatedQuantities estimatedValue applicableDeliveryLocationsDisclosed : Prop) : Prop :=
  archivedVersionVerified ∧ ((estimatedQuantities ∨ estimatedValue) ∧ applicableDeliveryLocationsDisclosed)

/-- Section 18. Special pre-authorized route to selected supplier priced within ten percent of lowest. -/
def diversifiedDeliveryOrderPriceGate
    (archivedVersionVerified : Prop) (executiveAuthorizedRuleBeforeTenderNotice selectedSupplier : Prop) (supplierPrice lowest : Nat) : Prop :=
  archivedVersionVerified ∧ (executiveAuthorizedRuleBeforeTenderNotice ∧ selectedSupplier ∧ 100 * supplierPrice ≤ 110 * lowest)

/-- Section 18.1. Replacement goods compliant and no more expensive where contract permits. -/
def replacementGoodsGate
    (archivedVersionVerified : Prop) (deliveryOrderAllows compliesWithTechnicalSpecifications : Prop) (newPrice replacedPrice : Nat) : Prop :=
  archivedVersionVerified ∧ (deliveryOrderAllows ∧ compliesWithTechnicalSpecifications ∧ newPrice ≤ replacedPrice)

/-- Section 18.2. Five years including renewal. -/
def deliveryOrderTermCap
    (archivedVersionVerified : Prop) (totalYearsIncludingRenewal : Nat) : Prop :=
  archivedVersionVerified ∧ (totalYearsIncludingRenewal ≤ 5)

/-- Section 19. Quality path solicits price and demonstration on predetermined criteria. -/
def qualityEvaluationSolicitationGate
    (archivedVersionVerified : Prop) (publicBodyElectsQuality priceRequested qualityDemonstrationRequested evaluationCriteriaPredetermined : Prop) : Prop :=
  archivedVersionVerified ∧ (publicBodyElectsQuality ∧ priceRequested ∧ qualityDemonstrationRequested ∧ evaluationCriteriaPredetermined)

/-- Section 20. Quality tender opening discloses names only, including unverified electronic submissions. -/
def qualityTenderOpeningDisclosure
    (archivedVersionVerified : Prop) (onlySupplierNamesDisclosed includesUnverifiedElectronicSuppliers resultsPublished : Prop) : Prop :=
  archivedVersionVerified ∧ (onlySupplierNamesDisclosed ∧ includesUnverifiedElectronicSuppliers ∧ resultsPublished)

/-- Section 21. Use applicable Schedule 1 or 2 to evaluate quality. -/
def qualityEvaluationScheduleGate
    (archivedVersionVerified : Prop) (schedule1Applies schedule2Applies followsRelevantSchedule : Prop) : Prop :=
  archivedVersionVerified ∧ ((schedule1Applies ∨ schedule2Applies) ∧ followsRelevantSchedule)

/-- Section 22. Minimum quality route awards lowest price among qualifying tenders under Schedule 1. -/
def minimumQualityAwardGate
    (archivedVersionVerified : Prop) (followedSchedule1 meetsMinimumQuality lowestPriceAmongAcceptable : Prop) : Prop :=
  archivedVersionVerified ∧ (followedSchedule1 ∧ meetsMinimumQuality ∧ lowestPriceAmongAcceptable)

/-- Section 23. Price-quality award to lowest adjusted price, with documented statutory tie-break. -/
def priceQualityAwardGate
    (archivedVersionVerified : Prop) (schedule2Complied submittedLowestAdjustedPrice statutoryTieBreakAppliedWhereNeeded : Prop) : Prop :=
  archivedVersionVerified ∧ (schedule2Complied ∧ submittedLowestAdjustedPrice ∧ statutoryTieBreakAppliedWhereNeeded)

/-- Section 24. Quality evaluated blind to price and, at threshold, committee includes secretary plus at least three members. -/
def thresholdCommitteeGate
    (archivedVersionVerified : Prop) (atOrAboveThreshold secretaryCoordinates evaluationBlindToPrice : Prop) (members : Nat) : Prop :=
  archivedVersionVerified ∧ (evaluationBlindToPrice ∧ (atOrAboveThreshold → secretaryCoordinates ∧ 3 ≤ members))

/-- Section 25. Quality-based section 15 negotiation requires one acceptable tender. -/
def qualityRouteNegotiationSingleSupplier
    (archivedVersionVerified : Prop) (qualityEvaluation : Prop) (acceptableSuppliers : Nat) : Prop :=
  archivedVersionVerified ∧ (qualityEvaluation ∧ acceptableSuppliers = 1)


end QuebecLaw.PublicContracting.SupplyContracts001To052

namespace QuebecLaw.PublicContracting.ConstructionContracts001To056

/-- C-65.1, r. 5, s. 1. Three covered classes. -/
def constructionRegulationSubjectMatter (constructionAct3 mixedConstructionAndProfessionalServices
    energySavingsContract : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (constructionAct3 ∨ mixedConstructionAndProfessionalServices ∨
    energySavingsContract)

/-- C-65.1, r. 5, s. 2. Identification of approved electronic system. -/
def recognizedConstructionTenderingSystem (governmentApprovedUnderAct11 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (governmentApprovedUnderAct11)

/-- C-65.1, r. 5, s. 3. Exception for closing date, establishment location and addendum timing. -/
def belowThresholdSpecifiedRulesMayDiffer (publicTender belowThreshold : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (publicTender ∧ belowThreshold)

/-- C-65.1, r. 5, s. 4. Ordinary minimum periods. -/
def constructionNoticeMinimumPeriods (tenderDays complaintDays gapBusinessDays : Nat)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (15 ≤ tenderDays ∧ 10 ≤ complaintDays ∧ 4 ≤ gapBusinessDays)

/-- C-65.1, r. 5, s. 5. Selected required documents and particulars. -/
def constructionTenderDocumentCore (workAndConditions eligibilityAndCompliance awardRule
    contractToBeSigned : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (workAndConditions ∧ eligibilityAndCompliance ∧ awardRule ∧
    contractToBeSigned)

/-- C-65.1, r. 5, s. 6. Ordinary eligibility and competition exception. -/
def constructionContractorEligible (qualified ordinaryEstablishment insufficientCompetition
    alternativeEstablishment permittedByTenderDocuments otherRequirements : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (qualified ∧ otherRequirements ∧ (ordinaryEstablishment ∨
    (insufficientCompetition ∧ alternativeEstablishment ∧ permittedByTenderDocuments)))

/-- C-65.1, r. 5, s. 7. Automatic security defects. -/
def constructionTenderSecurityDefectAutomaticallyRejects (requiredSecurityMissing
    securitySignatureMissing : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (requiredSecurityMissing ∨ securitySignatureMissing)

/-- C-65.1, r. 5, s. 7.0.1. Uncured failure after two business days. -/
def electronicIntegrityFailureEntailsRejection (businessDaysAfterNotice : Nat)
    (integrityUnascertained remediedInTime : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (2 ≤ businessDaysAfterNotice ∧ integrityUnascertained ∧ ¬
    remediedInTime)

/-- C-65.1, r. 5, s. 7.0.2. Discretionary noncompliance grounds. -/
def constructionTenderMayBeRejected (securityFormOrConditionsDefectExcludingMissingSignature
    conditionalOrRestrictive : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (securityFormOrConditionsDefectExcludingMissingSignature ∨
    conditionalOrRestrictive)

/-- C-65.1, r. 5, s. 7.1. Mandatory rejection after statutory review. -/
def unusuallyLowConstructionTenderMustBeRejected (unusuallyLowEstablishedUnderDivision : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (unusuallyLowEstablishedUnderDivision)

/-- C-65.1, r. 5, s. 8. Two-year discretionary refusal. -/
def pastConstructionPerformanceMayDisqualify (reservedInTenderDocuments
    qualifyingEventWithinPriorTwoYears : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (reservedInTenderDocuments ∧
    qualifyingEventWithinPriorTwoYears)

/-- C-65.1, r. 5, s. 9. Minimum ordinary window for price-affecting changes. -/
def priceAffectingAddendumMinimumPeriodMet (daysBeforeClosing : Nat)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (7 ≤ daysBeforeClosing)

/-- C-65.1, r. 5, s. 9.1. Exclusive tender document and addendum source. -/
def constructionTenderDocumentsAcquiredCompliantly (throughApprovedElectronicSystem : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (throughApprovedElectronicSystem)

/-- C-65.1, r. 5, s. 9.2. Exclusive electronic submission channel. -/
def constructionElectronicTenderChannelComplies (throughApprovedElectronicSystem : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (throughApprovedElectronicSystem)

/-- C-65.1, r. 5, s. 10. Guarantee particulars. -/
def constructionGuaranteesSpecified (guarantees forms conditions : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (guarantees ∧ forms ∧ conditions)

/-- C-65.1, r. 5, s. 11. Tender security threshold. -/
def mandatoryConstructionTenderSecurity (estimatedDollars : Nat) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (2000000 ≤ estimatedDollars)

/-- C-65.1, r. 5, s. 12. Bond schedule and issuer category. -/
def constructionSecurityBondComplies (appropriateScheduleFollowed permittedBondIssuer : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (appropriateScheduleFollowed ∧ permittedBondIssuer)

/-- C-65.1, r. 5, s. 12.1. Filing deadline and document cut-off. -/
def constructionTenderComplaintTimely (filedByPublishedDeadline
    concernsDocumentAvailableAtLeastTwoDaysBeforeDeadline : Prop) (verifiedHistoricalVersionApplies
    : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (filedByPublishedDeadline ∧
    concernsDocumentAvailableAtLeastTwoDaysBeforeDeadline)

/-- C-65.1, r. 5, s. 12.2. Immediate system entry upon receiving qualifying first complaint. -/
def constructionFirstComplaintEntryRequired (firstComplaint interestAscertained : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (firstComplaint ∧ interestAscertained)

/-- C-65.1, r. 5, s. 12.3. Electronic decision window. -/
def constructionComplaintDecisionTimingComplies (daysBeforeClosing : Nat) (sentAfterFilingDeadline
    sentElectronically : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (3 ≤ daysBeforeClosing ∧ sentAfterFilingDeadline ∧
    sentElectronically)

/-- C-65.1, r. 5, s. 12.4. Concurrent delivery for multiple complaints on same call. -/
def constructionMultipleComplaintDecisionsSentTogether (complaints : Nat) (sameCall
    allDecisionsSentAtSameTime : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (2 ≤ complaints → sameCall → allDecisionsSentAtSameTime)

/-- C-65.1, r. 5, s. 12.5. System entry upon dispatch. -/
def constructionComplaintDecisionEntryComplies (decisionSent immediateSystemEntry : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (decisionSent → immediateSystemEntry)

/-- C-65.1, r. 5, s. 12.6. Minimum seven-day interval after dispatch. -/
def constructionDecisionToClosingIntervalComplies (daysAfterDispatch : Nat)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (7 ≤ daysAfterDispatch)

/-- C-65.1, r. 5, s. 12.7. Operator deferral trigger. -/
def constructionOperatorDeferralRequired (atTwoDayCheckpoint noRecordedDispatch : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (atTwoDayCheckpoint ∧ noRecordedDispatch)

/-- C-65.1, r. 5, s. 13. Ordinary price-only awards, subject to special chapter. -/
def ordinaryConstructionPriceSolicitationComplies (onlyPriceSolicited : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (onlyPriceSolicited)

/-- C-65.1, r. 5, s. 13.1. Integrity verification via system at opening. -/
def constructionTenderIntegrityCheckComplies (electronicTender checkedViaSystemAtOpening : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (electronicTender → checkedViaSystemAtOpening)

/-- C-65.1, r. 5, s. 14. Publication deadline. -/
def constructionOpeningResultPublishedTimely (businessDaysAfterOpening : Nat)
    (publishedInTenderingSystem : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (businessDaysAfterOpening ≤ 4 ∧ publishedInTenderingSystem)

/-- C-65.1, r. 5, s. 15. Notice for ineligibility or noncompliance. -/
def constructionTenderRejectionNoticeTimely (daysAfterAward : Nat) (contractorNotified reasonsGiven
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (daysAfterAward ≤ 15 ∧ contractorNotified ∧ reasonsGiven)

/-- C-65.1, r. 5, s. 16. Ordinary lowest-price award. -/
def ordinaryConstructionPriceAwardComplies (selectedEligibleCompliantLowestPrice : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (selectedEligibleCompliantLowestPrice)

/-- C-65.1, r. 5, s. 17. Ordinary tie rule. -/
def ordinaryConstructionTieRequiresDraw (multipleIdenticalResults : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (multipleIdenticalResults)

/-- C-65.1, r. 5, s. 18. Reduced price after negotiation. -/
def constructionReducedPriceNegotiationAvailable (onlyOneCompliant contractorAgrees
    onlyReductionChanges : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (onlyOneCompliant ∧ contractorAgrees ∧ onlyReductionChanges)

/-- C-65.1, r. 5, s. 18.1. Selection date or applicable draw date. -/
def constructionContractAwardDay (selectionDay : Nat) (applicableDrawDay : Option Nat) (awardDay :
    Nat) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (awardDay = applicableDrawDay.getD selectionDay)

/-- C-65.1, r. 5, s. 18.2. Statutory definition. -/
def constructionPriceUnusuallyLow (extensiveDocumentedAnalysisShowsPerformanceJeopardized : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (extensiveDocumentedAnalysisShowsPerformanceJeopardized)

/-- C-65.1, r. 5, s. 18.3. Five-day written explanation period after request. -/
def constructionLowPriceExplanationTimely (daysSinceReceipt : Nat) (written : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (daysSinceReceipt ≤ 5 ∧ written)

/-- C-65.1, r. 5, s. 18.4. Two alternative triggers for analysis. -/
def constructionPriceAnalysisRequired (noTimelyExplanation stillSeemsUnusuallyLowAfterExplanation :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (noTimelyExplanation ∨ stillSeemsUnusuallyLowAfterExplanation)

/-- C-65.1, r. 5, s. 18.5. Required analysis factors. -/
def constructionPriceReviewFactorsConsidered (auditedEstimate otherCompliantPrices
    similarContractPriceInContext contractorRepresentations : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (auditedEstimate ∧ otherCompliantPrices ∧
    similarContractPriceInContext ∧ contractorRepresentations)

/-- C-65.1, r. 5, s. 18.6. Copy to contractor. -/
def constructionPriceReportDispatchRequired (conclusionOfUnusuallyLowPrice : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (conclusionOfUnusuallyLowPrice)

/-- C-65.1, r. 5, s. 18.7. Written comments window. -/
def constructionPriceReportCommentsTimely (daysAfterReceipt : Nat) (written : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (daysAfterReceipt ≤ 10 ∧ written)

/-- C-65.1, r. 5, s. 18.8. Rejection timing when conclusions upheld. -/
def constructionTenderRejectedInTimeAfterReportUpheld (reportUpheld rejectionBeforeExpiry : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (reportUpheld → rejectionBeforeExpiry)

/-- C-65.1, r. 5, s. 19. Task-order authority trigger. -/
def constructionTaskOrderContractAvailable (recurrentRequirements uncertainValueRateOrFrequency :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (recurrentRequirements ∧ uncertainValueRateOrFrequency)

/-- C-65.1, r. 5, s. 19.1. Permitted two-stage route, subject to cross-reference. -/
def constructionTaskOrderQualityRouteUsed (twoStages followsSubdivision1Division2 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (twoStages ∧ followsSubdivision1Division2)

/-- C-65.1, r. 5, s. 20. Approximate value disclosure. -/
def constructionTaskOrderEstimateDisclosed (approximateValueInTenderDocuments : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (approximateValueInTenderDocuments)

/-- C-65.1, r. 5, s. 20.1. Rank sequence for multiple contractors. -/
def constructionTaskOrderPerformancePriorityMet (lowestPriceContractorAble
    requestedLowestPriceContractor requestedOthersByRank : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ ((lowestPriceContractorAble ∧ requestedLowestPriceContractor) ∨
    (¬ lowestPriceContractorAble ∧ requestedOthersByRank))

/-- C-65.1, r. 5, s. 21. Five-year maximum including renewal, expressed in whole months. -/
def constructionTaskOrderTermComplies (monthsIncludingRenewals : Nat)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (monthsIncludingRenewals ≤ 60)

/-- C-65.1, r. 5, s. 22. Core two-stage setup. -/
def constructionTwoStageQualityThenPrice (firstStageOnlyQuality secondStageOnlyPriceFromSelected :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (firstStageOnlyQuality ∧ secondStageOnlyPriceFromSelected)

/-- C-65.1, r. 5, s. 23. Lowest price among second-stage tenders. -/
def constructionTwoStagePriceAwardComplies (selectedContractorLowestPrice : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (selectedContractorLowestPrice)

/-- C-65.1, r. 5, s. 24. Separate submissions and Schedule 5 evaluation. -/
def constructionOneStageQualityPriceSeparationComplies (schedule5Procedure
    submitsPriceAndQualitySeparately : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (schedule5Procedure ∧ submitsPriceAndQualitySeparately)

/-- C-65.1, r. 5, s. 25. Lowest adjusted price and a specified permitted tie rule. -/
def constructionOneStageAdjustedPriceAwardComplies (lowestAdjustedPrice tie
    specifiedPermittedTieRuleFollowed : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (lowestAdjustedPrice ∧ (tie →
    specifiedPermittedTieRuleFollowed))

/-- C-65.1, r. 5, s. 26. Stage sequence. -/
def constructionTwoStageQualityPriceSequence (firstStageOnlyQuality
    secondStageSeparatePriceAndQualityFromSelected : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (firstStageOnlyQuality ∧
    secondStageSeparatePriceAndQualityFromSelected)

/-- C-65.1, r. 5, s. 26.1. Lowest adjusted price and a specified permitted tie rule. -/
def constructionTwoStageAdjustedPriceAwardComplies (lowestAdjustedPrice tie
    specifiedPermittedSecondStageTieRuleFollowed : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (lowestAdjustedPrice ∧ (tie →
    specifiedPermittedSecondStageTieRuleFollowed))

/-- C-65.1, r. 5, s. 27. Contract subject and source-of-payment requirements. -/
def constructionEnergySavingsSubdivisionApplies (energyEfficiencySavings professionalServices
    constructionWork paidDirectlyFromSavings : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (energyEfficiencySavings ∧ professionalServices ∧
    constructionWork ∧ paidDirectlyFromSavings)

/-- C-65.1, r. 5, s. 28. Required selection and evaluation disclosures. -/
def constructionEnergySavingsEvaluationDisclosed (selectionProcess tenderEvaluationProcess
    evaluationGrid criteria weights : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (selectionProcess ∧ tenderEvaluationProcess ∧ evaluationGrid ∧
    criteria ∧ weights)

/-- C-65.1, r. 5, s. 29. Numerator of weighted value using percent units. -/
def constructionEnergySavingsWeightedValueNumerator (discountedSavings discountedCosts : Int)
    (qualityPercent : Nat) (weightedValueNumerator : Int) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (weightedValueNumerator = (discountedSavings - discountedCosts)
    * Int.ofNat qualityPercent)

/-- C-65.1, r. 5, s. 30. Names-only disclosure including unverified electronic bidders. -/
def constructionQualityOpeningDisclosureComplies (namesOnlyDisclosed resultPublishedUnder14 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (namesOnlyDisclosed ∧ resultPublishedUnder14)

/-- C-65.1, r. 5, s. 31. At or above public tender threshold, committee has secretary and at least
    three members; price blindness also applies below threshold. -/
def constructionQualityCommitteeMinimumMet (members : Nat) (coordinatingSecretary priceBlind : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (3 ≤ members ∧ coordinatingSecretary ∧ priceBlind)

end QuebecLaw.PublicContracting.ConstructionContracts001To056

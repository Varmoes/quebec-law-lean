namespace QuebecLaw.AssemblyEthics.CommissionerContracts

/-- A verified case using the French text of Decision 2364 in its applicable version.
    The date is a verified calendar date encoded as YYYYMMDD. -/
structure Applicability where
  verifiedFrenchVersionApplies : Prop
  date : Nat

/-- Bureau approval was on October 9, 2025, before Gazette publication. -/
def Applicability.verified (scope : Applicability) : Prop :=
  scope.verifiedFrenchVersionApplies ∧ 20251009 ≤ scope.date

/-- C-23.1, r. 1.1, s. 6. Supply includes applicable leases and movable goods. -/
def publicTenderThresholdCents (isSupply : Bool) : Nat :=
  if isSupply then 5000000 else 10000000

/-- C-23.1, r. 1.1, s. 7. Facts supporting the selected ground are verified separately. -/
inductive DirectAwardGround where
  | eligiblePublicOrUniversityCounterparty
  | lowerCostAtSource
  | exclusiveSupplier
  | tenderContraryToPublicInterest
  | purchaseResultingFromLeasingContract
  | subscriptionsAndSpecifiedMaterials
  | financialOrBankingServices
  | legalOrOtherSpecifiedProfessionalServices
  | emergencyEndangeringPeopleOrProperty
  | confidentialityAndSpecifiedHarm
  deriving DecidableEq, Repr

inductive ProfessionalFeeMethod where
  | hourly | fixedFee | other
  deriving DecidableEq, Repr

/-- Duration is measured since full entitlement to practise. -/
inductive PracticeBand where
  | belowSixYears | sixThroughTenYears | aboveTenYears
  deriving DecidableEq, Repr

def hourlyRateCeilingCents : PracticeBand → Nat
  | .belowSixYears => 20000
  | .sixThroughTenYears => 30000
  | .aboveTenYears => 50000

/-- C-23.1, r. 1.1, s. 1. -/
def commissionerContractCovered (scope : Applicability)
    (commissionerContract employeeEmploymentContract adHocCommissionerUnder72 freeAssemblyServicesUnder74 : Prop) : Prop :=
  scope.verified ∧ (commissionerContract ∧ ¬ employeeEmploymentContract ∧ ¬ adHocCommissionerUnder72 ∧ ¬ freeAssemblyServicesUnder74)

/-- C-23.1, r. 1.1, s. 2. -/
def contractingPrinciplesMet (scope : Applicability)
    (transparentIntegrityAndFairness qualifiedCompetitorsMayContract efficientProcesses rigorousNeedsAssessmentWithSustainability commissionerAccountableForPublicFunds : Prop) : Prop :=
  scope.verified ∧ (transparentIntegrityAndFairness ∧ qualifiedCompetitorsMayContract ∧ efficientProcesses ∧ rigorousNeedsAssessmentWithSustainability ∧ commissionerAccountableForPublicFunds)

/-- C-23.1, r. 1.1, s. 3. -/
def contractAuthorization (scope : Applicability)
    (authorizedByCommissionerOrDesignee concludedByCommissionerOrDesignee signedByCommissionerOrDesignee : Prop) : Prop :=
  scope.verified ∧ (authorizedByCommissionerOrDesignee ∧ concludedByCommissionerOrDesignee ∧ signedByCommissionerOrDesignee)

/-- C-23.1, r. 1.1, s. 4. -/
def accessoryModificationAllowed (scope : Applicability)
    (lawfullyConcluded modificationAccessory natureUnchanged : Prop) : Prop :=
  scope.verified ∧ (lawfullyConcluded ∧ modificationAccessory ∧ natureUnchanged)

/-- C-23.1, r. 1.1, s. 5. -/
def contractRulesOfficer (scope : Applicability)
    (officerDesignated entrustedNecessaryFunctions : Prop) : Prop :=
  scope.verified ∧ (officerDesignated ∧ entrustedNecessaryFunctions)

/-- C-23.1, r. 1.1, s. 6. -/
def publicTenderRequiredByThreshold (scope : Applicability)
    (commissionerContractCovered : Prop) (isSupply : Bool) (amountCents : Nat) : Prop :=
  scope.verified ∧ (commissionerContractCovered ∧ publicTenderThresholdCents isSupply ≤ amountCents)

/-- C-23.1, r. 1.1, s. 7. -/
def aboveThresholdDirectAward (scope : Applicability)
    (commissionerContractCovered : Prop) (isSupply : Bool) (amountCents : Nat) (ground : DirectAwardGround) (verifiedGroundFacts electronicIntentNoticePublished : Prop) (daysBetweenNoticeAndConclusion : Nat) : Prop :=
  scope.verified ∧ (commissionerContractCovered ∧ publicTenderThresholdCents isSupply ≤ amountCents ∧ verifiedGroundFacts ∧ (ground = .tenderContraryToPublicInterest → electronicIntentNoticePublished ∧ 15 ≤ daysBetweenNoticeAndConclusion))

/-- C-23.1, r. 1.1, s. 8. -/
def belowThresholdAwardProcess (scope : Applicability)
    (coveredContract respectsPrinciples consideredInvitedOrPublicBids consideredRotationOrNewSuppliers consideredCostControls consideredProcedureMonitoring : Prop) (isSupply : Bool) (amountCents : Nat) : Prop :=
  scope.verified ∧ (coveredContract ∧ amountCents < publicTenderThresholdCents isSupply ∧ respectsPrinciples ∧ consideredInvitedOrPublicBids ∧ consideredRotationOrNewSuppliers ∧ consideredCostControls ∧ consideredProcedureMonitoring)

/-- C-23.1, r. 1.1, s. 9. -/
def reservedTenderMeasureAllowed (scope : Applicability)
    (documentedInTender statutoryMeasureFactsEstablished : Prop) : Prop :=
  scope.verified ∧ (documentedInTender ∧ statutoryMeasureFactsEstablished)

/-- C-23.1, r. 1.1, s. 10. -/
def assemblyBureauTenderOverride (scope : Applicability)
    (commissionerRequested bureauDecided imposedConditionsMet : Prop) : Prop :=
  scope.verified ∧ (commissionerRequested ∧ bureauDecided ∧ imposedConditionsMet)

/-- C-23.1, r. 1.1, s. 11. -/
def tenderAdjudication (scope : Applicability)
    (lowestConformingBidSelected tenderPrescribesDifferentRule differentRuleFollowed : Prop) : Prop :=
  scope.verified ∧ ((tenderPrescribesDifferentRule ∧ differentRuleFollowed) ∨ (¬ tenderPrescribesDifferentRule ∧ lowestConformingBidSelected))

/-- C-23.1, r. 1.1, s. 12. -/
def tenderTieBrokenByLot (scope : Applicability)
    (tiedResults awardByLot : Prop) : Prop :=
  scope.verified ∧ (tiedResults → awardByLot)

/-- C-23.1, r. 1.1, s. 13. -/
def bidPriceNegotiation (scope : Applicability)
    (usesQualityEvaluation onlyOneConformingBid onlyOneAcceptableBid acceptedNewPrice soleChangeToBidOrTerms : Prop) (oldPriceCents newPriceCents : Nat) : Prop :=
  scope.verified ∧ (((usesQualityEvaluation ∧ onlyOneAcceptableBid) ∨ (¬ usesQualityEvaluation ∧ onlyOneConformingBid)) ∧ acceptedNewPrice ∧ soleChangeToBidOrTerms ∧ newPriceCents < oldPriceCents)

/-- C-23.1, r. 1.1, s. 14. -/
def singleBidPriorApproval (scope : Applicability)
    (onlyOneConformingBid qualityEvaluatedAndOnlyOneAcceptableBid commissionerAuthorizedBeforeConclusion : Prop) (isSupply : Bool) (amountCents : Nat) : Prop :=
  scope.verified ∧ (publicTenderThresholdCents isSupply ≤ amountCents ∧ (onlyOneConformingBid ∨ qualityEvaluatedAndOnlyOneAcceptableBid) → commissionerAuthorizedBeforeConclusion)

/-- C-23.1, r. 1.1, s. 15. -/
def professionalServicesContractTerms (scope : Applicability)
    (professionalServicesRetained performanceTermsInContract feesInContract : Prop) : Prop :=
  scope.verified ∧ (professionalServicesRetained → performanceTermsInContract ∧ feesInContract)

/-- C-23.1, r. 1.1, s. 16. -/
def professionalFeeMethod (scope : Applicability)
    (method : ProfessionalFeeMethod) : Prop :=
  scope.verified ∧ (method = .hourly ∨ method = .fixedFee)

/-- C-23.1, r. 1.1, s. 17. -/
def lawyerOrNotaryHourlyRateAllowed (scope : Applicability)
    (lawyerOrNotary usingHourlyMethod bureauExpresslyPermittedHigherRate : Prop) (practiceBand : PracticeBand) (hourlyRateCents : Nat) : Prop :=
  scope.verified ∧ (lawyerOrNotary ∧ usingHourlyMethod ∧ (hourlyRateCents ≤ hourlyRateCeilingCents practiceBand ∨ bureauExpresslyPermittedHigherRate))

/-- C-23.1, r. 1.1, s. 18. -/
def parliamentaryPrivilegeLegalRateException (scope : Applicability)
    (lawyer parliamentaryPrivilegeQuestion bureauReportAtNextMeeting : Prop) : Prop :=
  scope.verified ∧ (lawyer ∧ parliamentaryPrivilegeQuestion ∧ bureauReportAtNextMeeting)

/-- C-23.1, r. 1.1, s. 19. -/
def fixedFeeMandate (scope : Applicability)
    (usingFixedFee estimatedHoursUsed lawyerOrNotary correctHourlyRateUsed explicitResultsAndMethodology : Prop) : Prop :=
  scope.verified ∧ (usingFixedFee ∧ estimatedHoursUsed ∧ (lawyerOrNotary → correctHourlyRateUsed) ∧ explicitResultsAndMethodology)

/-- C-23.1, r. 1.1, s. 20. -/
def professionalFeeInvoice (scope : Applicability)
    (monthlyWhenApplicable detailedAsMandateAdvances approvedBeforePaymentByCommissionerOrDesignee hoursStatedToNearestQuarter : Prop) : Prop :=
  scope.verified ∧ (monthlyWhenApplicable ∧ detailedAsMandateAdvances ∧ approvedBeforePaymentByCommissionerOrDesignee ∧ hoursStatedToNearestQuarter)

/-- C-23.1, r. 1.1, s. 21. -/
def abandonedOrDeferredMandatePayment (scope : Applicability)
    (commissionerAbandonedOrDeferredMandate paidProportionToProgress : Prop) : Prop :=
  scope.verified ∧ (commissionerAbandonedOrDeferredMandate → paidProportionToProgress)

/-- C-23.1, r. 1.1, s. 22. -/
def professionalExpenseReimbursement (scope : Applicability)
    (travelAndLivingExpensesProvidedByContract reimbursedUnderDirective necessaryDisbursement reimbursedOnVouchers : Prop) : Prop :=
  scope.verified ∧ ((travelAndLivingExpensesProvidedByContract → reimbursedUnderDirective) ∧ (necessaryDisbursement → reimbursedOnVouchers))

/-- C-23.1, r. 1.1, s. 23. -/
def expertConsultantFees (scope : Applicability)
    (engagementProvidedByContract feesAcceptedByCommissionerOrDesignee reimbursedOnVouchers : Prop) : Prop :=
  scope.verified ∧ (engagementProvidedByContract → feesAcceptedByCommissionerOrDesignee ∧ reimbursedOnVouchers)

/-- C-23.1, r. 1.1, s. 24. -/
def movablePropertyDisposal (scope : Applicability)
    (fairMarketValueCents : Nat) (article6TenderUsed commissionerOrDesigneeDecidesOtherwise cededToProcurementCentreForDisposal : Prop) : Prop :=
  scope.verified ∧ (100000 ≤ fairMarketValueCents → article6TenderUsed ∨ commissionerOrDesigneeDecidesOtherwise ∨ cededToProcurementCentreForDisposal)

/-- C-23.1, r. 1.1, s. 25. -/
def propertyDisposalAuthorization (scope : Applicability)
    (negotiatedByCommissionerOrDesignee concludedByCommissionerOrDesignee signedByCommissionerOrDesignee : Prop) : Prop :=
  scope.verified ∧ (negotiatedByCommissionerOrDesignee ∧ concludedByCommissionerOrDesignee ∧ signedByCommissionerOrDesignee)

/-- C-23.1, r. 1.1, s. 26. -/
def contractComplaintHandling (scope : Applicability)
    (interestedPersonPartnershipOrRepresentative concernsCommissionerAwardProcess filedWithContractRulesOfficer officerReceivedAndHandled policyRequiresCommissionerDecision commissionerDecided : Prop) : Prop :=
  scope.verified ∧ (interestedPersonPartnershipOrRepresentative ∧ concernsCommissionerAwardProcess ∧ filedWithContractRulesOfficer ∧ officerReceivedAndHandled ∧ (policyRequiresCommissionerDecision → commissionerDecided))

/-- C-23.1, r. 1.1, s. 27. -/
def fairContractComplaintProcedure (scope : Applicability)
    (complaintsProcessedFairly receptionAndHandlingPolicyAndProcedure adoptedAndAvailableOnWebsite : Prop) : Prop :=
  scope.verified ∧ (complaintsProcessedFairly ∧ receptionAndHandlingPolicyAndProcedure ∧ adoptedAndAvailableOnWebsite)

/-- C-23.1, r. 1.1, s. 28. -/
def closedContractDisclosureRequired (scope : Applicability)
    (contractConcluded : Prop) (amountCents : Nat) (section29ExceptionApplies : Prop) : Prop :=
  scope.verified ∧ (contractConcluded ∧ 2500000 ≤ amountCents ∧ ¬ section29ExceptionApplies)

/-- C-23.1, r. 1.1, s. 29. -/
def closedContractDisclosureException (scope : Applicability)
    (commissionerConsidersConfidentialOrProtected reasonableBeliefAgainstPublicInterest reasonableBeliefInquiryAuditSecrecyOrFunctionsImpaired : Prop) : Prop :=
  scope.verified ∧ (commissionerConsidersConfidentialOrProtected ∧ (reasonableBeliefAgainstPublicInterest ∨ reasonableBeliefInquiryAuditSecrecyOrFunctionsImpaired))

/-- C-23.1, r. 1.1, s. 30. -/
def writtenContractsDelegation (scope : Applicability)
    (inOrganizationEligibleRecipient inWriting withinSpecifiedScope powerAttributedByRegulation : Prop) : Prop :=
  scope.verified ∧ (inOrganizationEligibleRecipient ∧ inWriting ∧ withinSpecifiedScope ∧ powerAttributedByRegulation)

/-- C-23.1, r. 1.1, s. 31. -/
def contractsGuidanceDocument (scope : Applicability)
    (adoptedByCommissioner concernsContractManagement : Prop) : Prop :=
  scope.verified ∧ (adoptedByCommissioner ∧ concernsContractManagement)

/-- C-23.1, r. 1.1, s. 32. -/
def priorCommissionerContractsRegulationReplaced (scope : Applicability)
    (targetIsC231R1 : Prop) : Prop :=
  scope.verified ∧ (targetIsC231R1)

/-- C-23.1, r. 1.1, s. 6. A required tender uses a public electronic notice. -/
def publicTenderNoticeComplies (scope : Applicability)
    (publicTenderRequired electronicPublicTenderNoticePublished : Prop) : Prop :=
  scope.verified ∧ (publicTenderRequired → electronicPublicTenderNoticePublished)

/-- C-23.1, r. 1.1, s. 9(1). The opening-date window is a verified calendar fact. -/
def bidderRefusalReservationAllowed (scope : Applicability)
    (reservedInTenderDocuments eventWithinTwoYearsBeforeBidOpening
      unsatisfactoryPerformanceAssessedByCommissioner failureToFollowBidOrContract
      contractTerminatedForNoncompliance : Prop) : Prop :=
  scope.verified ∧ reservedInTenderDocuments ∧ eventWithinTwoYearsBeforeBidOpening ∧
    (unsatisfactoryPerformanceAssessedByCommissioner ∨ failureToFollowBidOrContract ∨
      contractTerminatedForNoncompliance)

end QuebecLaw.AssemblyEthics.CommissionerContracts

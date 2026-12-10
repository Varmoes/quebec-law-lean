namespace QuebecLaw.PublicContracting.PromptPayment001To047

/-- C-65.1, r. 8.001, s. 1. Act may validly be done on next working day when fixed date is a holiday. -/
def fixedDateHolidayExtensionSatisfied (prescribedDateHoliday doneOnNextWorkingDay : Prop) : Prop :=
  prescribedDateHoliday ∧ doneOnNextWorkingDay

/-- C-65.1, r. 8.001, s. 2. Elapsed-day arithmetic excludes starting day and counts nominal last day. -/
def ordinaryPeriodLastDayMatches (start duration nominalLast : Nat) : Prop :=
  nominalLast = start + duration

/-- C-65.1, r. 8.001, s. 3. Where a rate was agreed, apply higher of legal and agreed rates. -/
def interestRateMatches (legalRate agreedRate effectiveRate : Nat) : Prop :=
  effectiveRate = max legalRate agreedRate

/-- C-65.1, r. 8.001, s. 4. Covered public-subcontract references include service providers. -/
def contractorReferenceCoversServiceProvider (provisionAppliesToPublicSubcontractor serviceProviderUnderSubcontract : Prop) : Prop :=
  provisionAppliesToPublicSubcontractor ∧ serviceProviderUnderSubcontract

/-- C-65.1, r. 8.001, s. 5. Ordinary filing date for a public contractor or covered subcontractor. -/
def requestSendingDaySatisfied (publicContractParty : Bool) (dayOfMonth : Nat) : Prop :=
  if publicContractParty then dayOfMonth = 1 else 1 ≤ dayOfMonth ∧ dayOfMonth ≤ 25

/-- C-65.1, r. 8.001, s. 6. Public body may require supporting documents where the contract specifies conditions and documents. -/
def supportingDocumentsConditionAvailable
    (publicBody conditionSpecifiedInContract documentsSpecifiedInContract
      documentsEssentialForAssessment : Prop) : Prop :=
  publicBody ∧ conditionSpecifiedInContract ∧ documentsSpecifiedInContract ∧
    documentsEssentialForAssessment

/-- C-65.1, r. 8.001, s. 7. Presumption of validity subject to timeliness exception. -/
def requestDeemedValidByUnraisedDeficiency (sentOnValidDate invalidityRaisedByRefusalDeadline : Prop) : Prop :=
  sentOnValidDate ∧ ¬ invalidityRaisedByRefusalDeadline

/-- C-65.1, r. 8.001, s. 8. Agreed amendment does not create a new request. -/
def agreedAmendmentPreservesRequestIdentity (sentRequest partiesAgreedToAmendment : Prop) : Prop :=
  sentRequest ∧ partiesAgreedToAmendment

/-- C-65.1, r. 8.001, s. 9. Agreement cannot require debtor authorization to send request. -/
def debtorAuthorizationConditionProhibited (agreementConditionsSendingOnDebtorAuthorization : Prop) : Prop :=
  agreementConditionsSendingOnDebtorAuthorization

/-- C-65.1, r. 8.001, s. 10. Public body refusal deadline is day 21 of receipt month. -/
def publicBodyRefusalOrdinaryDeadlineSatisfied (dayOfReceiptMonth : Nat) : Prop :=
  dayOfReceiptMonth ≤ 21

/-- C-65.1, r. 8.001, s. 11. Refusal is written and specifies refused amount. -/
def refusalWrittenNoticeThreshold (writtenNotice specifiesRefusedAmount : Prop) : Prop :=
  writtenNotice ∧ specifiesRefusedAmount

/-- C-65.1, r. 8.001, s. 12. Public body cannot refuse solely because change value remains unsettled. -/
def publicBodySoleUnpricedChangeRefusalBar (coveredChangeWork valueNotYetAgreedOrDetermined soleReasonForRefusal : Prop) : Prop :=
  coveredChangeWork ∧ valueNotYetAgreedOrDetermined ∧ soleReasonForRefusal

/-- C-65.1, r. 8.001, s. 13. Upstream unsettled value alone does not justify subcontractor refusal. -/
def subcontractorSoleUnpricedChangeRefusalBar (subcontractorClaimsCoveredChange soleReasonIsValueNotAgreedOrDetermined : Prop) : Prop :=
  subcontractorClaimsCoveredChange ∧ soleReasonIsValueNotAgreedOrDetermined

/-- C-65.1, r. 8.001, s. 14. Division IV grounds cannot support refusal to pay. -/
def deductionOrWithholdingGroundCannotJustifyRefusal (groundInvocableUnderDivisionIV : Prop) : Prop :=
  groundInvocableUnderDivisionIV

/-- C-65.1, r. 8.001, s. 15. Direct subcontract day-10 deadline with five days per additional level. -/
def subcontractPaymentDayOffset (additionalSubcontractingLevels : Nat) (deadlineDaysIntoSecondFollowingMonth : Nat) : Prop :=
  deadlineDaysIntoSecondFollowingMonth = 10 + 5 * additionalSubcontractingLevels

/-- C-65.1, r. 8.001, s. 16. Flow-through deduction requires refusal copy and prior written amount notice. -/
def flowThroughDeductionNoticeGate (coveredWorkIdentifiedInOtherDebtorRefusal copySentFirst writtenAmountNoticeSentFirst : Prop) : Prop :=
  coveredWorkIdentifiedInOtherDebtorRefusal ∧ copySentFirst ∧ writtenAmountNoticeSentFirst

/-- C-65.1, r. 8.001, s. 17. Deduction can match stipulated contractual penalty. -/
def contractualPenaltyDeductionAmountMatches (qualifyingPenaltyClauseInvoked : Prop) (deducted stipulatedPenalty : Nat) : Prop :=
  qualifyingPenaltyClauseInvoked ∧ deducted = stipulatedPenalty

/-- C-65.1, r. 8.001, s. 18. Public body deducts the amount allocated to section 31.1.1 tax debt. -/
def taxDebtDeductionAmountMatches (deduction fiscalDebtAllocation : Nat) : Prop :=
  deduction = fiscalDebtAllocation

/-- C-65.1, r. 8.001, s. 19. Sections 17 and 18 deductions require grounds and amount communicated. -/
def penaltyOrDebtDeductionReasonsDisclosed (groundsStated amountStated : Prop) : Prop :=
  groundsStated ∧ amountStated

/-- C-65.1, r. 8.001, s. 20. Public body performance retention cannot exceed 10 percent. -/
def publicBodyPerformanceWithholdingWithinCap (sumOwed amountWithheld : Nat) : Prop :=
  100 * amountWithheld ≤ 10 * sumOwed

/-- C-65.1, r. 8.001, s. 21. Contractor may claim unpaid performance retention on acceptance. -/
def performanceRetentionClaimAfterAcceptance (workAccepted unpaidSection20Withholding : Prop) : Prop :=
  workAccepted ∧ unpaidSection20Withholding

/-- C-65.1, r. 8.001, s. 22. Sufficient security bars public body defect retention. -/
def sufficientSecurityBarsDefectWithholding (contractorProvidedSufficientSecurity : Prop) : Prop :=
  contractorProvidedSufficientSecurity

/-- C-65.1, r. 8.001, s. 23. Repair purpose for damage retention. -/
def damageRetentionPurposeGate (damageCausedByContractorOrSubcontractor qualifyingWorkOrRenovatedBuilding : Prop) : Prop :=
  damageCausedByContractorOrSubcontractor ∧ qualifyingWorkOrRenovatedBuilding

/-- C-65.1, r. 8.001, s. 24. Claim repair retention upon body’s satisfaction declaration. -/
def repairRetentionClaimAfterSatisfaction (withheldUnder22Or23 bodyDeclaredSatisfaction : Prop) : Prop :=
  withheldUnder22Or23 ∧ bodyDeclaredSatisfaction

/-- C-65.1, r. 8.001, s. 25. General contractor can claim corresponding retained amount once subcontractor paid. -/
def subcontractorPaymentAllowsRetentionClaim (withheldToSecureSubcontractorClaim paymentOfRelevantPartMade : Prop) : Prop :=
  withheldToSecureSubcontractorClaim ∧ paymentOfRelevantPartMade

/-- C-65.1, r. 8.001, s. 26. Withholding gate for non-subcontractor creditor with hypothec and notice. -/
def otherCreditorWithholdingGate (nonSubcontractor canInvokeLegalHypothec gaveContractNotice supplyOrWorkAfterNotice sufficientSecurity : Prop) : Prop :=
  nonSubcontractor ∧ canInvokeLegalHypothec ∧ gaveContractNotice ∧ supplyOrWorkAfterNotice ∧ ¬ sufficientSecurity

/-- C-65.1, r. 8.001, s. 27. Claim included in compliant request with extra evidence for sections 25 and 26. -/
def publicBodyRetentionClaimProcedure (includedInDivisionIRequest withheldUnder25Or26 creditorAcquittance allowedWrittenDeclaration : Prop) : Prop :=
  includedInDivisionIRequest ∧ (withheldUnder25Or26 → creditorAcquittance ∨ allowedWrittenDeclaration)

/-- C-65.1, r. 8.001, s. 28. Final-payment hold where required documents missing. -/
def finalPaymentWithholdingGate (receivedFinalRequest requiredDocumentsNotProvidedOnTerms : Prop) : Prop :=
  receivedFinalRequest ∧ requiredDocumentsNotProvidedOnTerms

/-- C-65.1, r. 8.001, s. 29. Nonperformance after reasonable period following notice permits nonpayment of retained sum. -/
def retainedSumNeedNotBePaidAfterDefault (noticeOfWithholding reasonableTimeElapsed obligationUnperformed : Prop) : Prop :=
  noticeOfWithholding ∧ reasonableTimeElapsed ∧ obligationUnperformed

/-- C-65.1, r. 8.001, s. 30. Subcontract retention requires written terms and cannot duplicate public body retention. -/
def subcontractWithholdingAgreementGate (writtenAgreementSpecifiesRightPurposeAndTerms duplicatesPublicBodyWithholding : Prop) : Prop :=
  writtenAgreementSpecifiesRightPurposeAndTerms ∧ ¬ duplicatesPublicBodyWithholding

/-- C-65.1, r. 8.001, s. 31. Contractor requests withheld payment in compliant payment request. -/
def subcontractRetentionClaimProcedure (includedInDivisionIRequest : Prop) : Prop :=
  includedInDivisionIRequest

/-- C-65.1, r. 8.001, s. 32. Statutory prompt-payment exclusion classes and related subcontracts. -/
def promptPaymentContractExclusionApplies (qualifyingEmergencyContract foreignRepresentationContract relatedPublicSubcontractOfExcludedContract : Prop) : Prop :=
  qualifyingEmergencyContract ∨ foreignRepresentationContract ∨ relatedPublicSubcontractOfExcludedContract

/-- C-65.1, r. 8.001, s. 33. Specified change-related loss claims excluded from prompt-payment division. -/
def changeRelatedLossExcluded (lostProfitProductivityOrBusinessOpportunity causedByContractChange : Prop) : Prop :=
  lostProfitProductivityOrBusinessOpportunity ∧ causedByContractChange

/-- C-65.1, r. 8.001, s. 34. Scope and exclusions for third-person intervention. -/
def thirdPersonInterventionSubjectMatterGate (qualifyingContractOrSubcontract attemptedAmicableSettlement section33Claim qualifyingForeignContractDispute : Prop) : Prop :=
  qualifyingContractOrSubcontract ∧ attemptedAmicableSettlement ∧ ¬ section33Claim ∧ ¬ qualifyingForeignContractDispute

/-- C-65.1, r. 8.001, s. 35. Ninety-day notice deadline from applicable acceptance or correction trigger. -/
def interventionRequestOrdinaryDeadlineSatisfied (daysAfterApplicableAcceptanceOrCorrectionTrigger : Nat) : Prop :=
  daysAfterApplicableAcceptanceOrCorrectionTrigger ≤ 90

/-- C-65.1, r. 8.001, s. 36. Existing proceedings among same parties bar intervention. -/
def existingProceedingsBarIntervention (sameDispute judicialOrArbitralProceedings sameParties : Prop) : Prop :=
  sameDispute ∧ judicialOrArbitralProceedings ∧ sameParties

/-- C-65.1, r. 8.001, s. 37. Prohibits splitting dispute into multiple intervention requests. -/
def splittingAbuseProhibited (separatesDisputeElementsToMakeMultipleRequests : Prop) : Prop :=
  separatesDisputeElementsToMakeMultipleRequests

/-- C-65.1, r. 8.001, s. 38. Intervention notice and selected contents. -/
def interventionNoticeCoreSatisfied (notifiedOtherParty describesNatureOfDispute statesGroundsAndRelief : Prop) : Prop :=
  notifiedOtherParty ∧ describesNatureOfDispute ∧ statesGroundsAndRelief

/-- C-65.1, r. 8.001, s. 39. Proposed decider must be registered and available. -/
def proposedDeciderAvailableAndRegistered (inMinisterRegister availableForMandate : Prop) : Prop :=
  inMinisterRegister ∧ availableForMandate

/-- C-65.1, r. 8.001, s. 40. Deduction intervention forwarded to originating debtor and affected contractors within two days. -/
def deductionDisputeForwardingTimely (daysSinceReceipt : Nat) (notifiedOriginatingDebtorAndAffectedContractors : Prop) : Prop :=
  daysSinceReceipt ≤ 2 ∧ notifiedOriginatingDebtorAndAffectedContractors

/-- C-65.1, r. 8.001, s. 41. Five days to respond to intervention request. -/
def interventionResponseDeadlineSatisfied (daysSinceNotification : Nat) : Prop :=
  daysSinceNotification ≤ 5

/-- C-65.1, r. 8.001, s. 42. Five-day written response to consolidation proposal by matter. -/
def consolidationResponseTimely (daysSinceResponse : Nat) (writtenDispositionForEachMatter : Prop) : Prop :=
  daysSinceResponse ≤ 5 ∧ writtenDispositionForEachMatter

/-- C-65.1, r. 8.001, s. 43. Notice reaches affected subcontractors and continues down chain. -/
def subcontractorChainNoticeRequired (notifiedOrReceivedPublicContractRequest hasAffectedSubcontractor : Prop) : Prop :=
  notifiedOrReceivedPublicContractRequest ∧ hasAffectedSubcontractor

/-- C-65.1, r. 8.001, s. 44. Unanswered request triggers two-day designation deadline. -/
def noResponseDesignationTimely (contractingPartyFailedToRespond : Prop) (daysSinceResponseDeadline : Nat) : Prop :=
  contractingPartyFailedToRespond ∧ daysSinceResponseDeadline ≤ 2

/-- C-65.1, r. 8.001, s. 45. Designation date is when decider receives required first-paragraph documents. -/
def designationDateMatchesNotificationCompletion (designationDate allRequiredDocumentsReceivedDate : Nat) : Prop :=
  designationDate = allRequiredDocumentsReceivedDate

/-- C-65.1, r. 8.001, s. 46. Serious doubts about impartiality justify recusation. -/
def recusationSubstantiveGroundExists (seriousGroundsToDoubtImpartiality : Prop) : Prop :=
  seriousGroundsToDoubtImpartiality

/-- C-65.1, r. 8.001, s. 47. Ordinary two-day period and restrictions for proposing, designating or nonparticipating parties. -/
def ordinaryRecusationNoticeTimely (daysSinceDesignationKnown : Nat) (proposedOrDesignatedDecider failedToParticipate groundsNotifiedToOtherPartyAndDecider : Prop) : Prop :=
  daysSinceDesignationKnown ≤ 2 ∧ ¬ proposedOrDesignatedDecider ∧ ¬ failedToParticipate ∧ groundsNotifiedToOtherPartyAndDecider

end QuebecLaw.PublicContracting.PromptPayment001To047

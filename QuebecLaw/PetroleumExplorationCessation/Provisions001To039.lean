namespace QuebecLaw.PetroleumExplorationCessation.Provisions001To039

/-- R-1.01 s. 1. Statutory purpose. -/
def petroleumCessationPurpose (endsPetroleumAndReservoirExploration endsPetroleumAndBrineProduction :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (endsPetroleumAndReservoirExploration ∧
    endsPetroleumAndBrineProduction)

/-- R-1.01 s. 2. Brine threshold in whole basis points by weight. -/
def petroleumCessationBrineDefinition (dissolvedSolidsBasisPoints : Nat) (naturalAqueousSolution : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (naturalAqueousSolution ∧ 400 < dissolvedSolidsBasisPoints)

/-- R-1.01 s. 3. Binding force for State. -/
def petroleumCessationActBindsState (partyIsState : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (partyIsState)

/-- R-1.01 s. 4. State domain classifications. -/
def petroleumCessationStateDomainResource (petroleum undergroundReservoir brine : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (petroleum ∨ undergroundReservoir ∨ brine)

/-- R-1.01 s. 5. Best-practices legal duty. -/
def petroleumCessationGeneralSafetyDutyComplies (activityUnderAct
    recognizedSafetyAndEnvironmentalBestPracticesMet : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (activityUnderAct → recognizedSafetyAndEnvironmentalBestPracticesMet)

/-- R-1.01 s. 6. Three prohibition branches. -/
def petroleumCessationActivityProhibited (petroleumExplorationOrProduction brineProduction
    reservoirExploration intendedPetroleumOrBrineExplorationStorageOrProduction : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (petroleumExplorationOrProduction ∨ brineProduction ∨
    (reservoirExploration ∧ intendedPetroleumOrBrineExplorationStorageOrProduction))

/-- R-1.01 s. 7. Revocation for specified Petroleum Resources Act titles. -/
def petroleumCessationHistoricalLicenceRevoked (coveredPetroleumLicenceOrBrineAuthorization
    issuedOrDeemedIssuedUnderApril12_2022Version : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (coveredPetroleumLicenceOrBrineAuthorization ∧
    issuedOrDeemedIssuedUnderApril12_2022Version)

/-- R-1.01 s. 8. Deemed holder routes. -/
def petroleumCessationRevokedHolderDeemingCore (heldCoveredLicenceOrShareOn19October2021
    partnershipConductedActivitiesUnderLicenceHeldByMemberOnThatDate : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (heldCoveredLicenceOrShareOn19October2021 ∨
    partnershipConductedActivitiesUnderLicenceHeldByMemberOnThatDate)

/-- R-1.01 s. 9. Retroactive transfer date conditions in YYYYMMDD. -/
def petroleumCessationLicenceTransferDeemedOn19October2021 (receiptDate approvalDate : Nat)
    (coveredTransferOrSurrenderApplication : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredTransferOrSurrenderApplication ∧ receiptDate < 20211019 ∧
    20211019 ≤ approvalDate ∧ approvalDate ≤ 20220413)

/-- R-1.01 s. 10. Closure and restoration duty, storage use exception. -/
def petroleumCessationWellClosureDutyApplies (revokedHolder wellDrilledUnderLicence storageLicenceUse :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (revokedHolder ∧ wellDrilledUnderLicence ∧ ¬ storageLicenceUse)

/-- R-1.01 s. 11. Four initial items and 120-day deadline. -/
def petroleumCessationInitialFilingComplies (daysAfterSection10Commencement : Nat) (coveredHolder
    sentToMinister prescribedForm allFourItems : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredHolder ∧ sentToMinister ∧ prescribedForm ∧ allFourItems ∧
    daysAfterSection10Commencement ≤ 120)

/-- R-1.01 s. 12. Ministerial request duty. -/
def petroleumCessationRequestedDocumentsComply (ministerRequestedCoveredItems
    sentWithinTimeAndMannerDetermined : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerRequestedCoveredItems → sentWithinTimeAndMannerDetermined)

/-- R-1.01 s. 13. Required approval under historical section 105. -/
def petroleumCessationClosurePlanRequired (wellSubjectToSection10 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (wellSubjectToSection10)

/-- R-1.01 s. 14. Timing, estimate and engineer signature/seal. -/
def petroleumCessationRevisedPlanCore (ministerRequiredRevision timelySubmission
    planIncludesCostEstimate signedAndSealedByEngineer : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (ministerRequiredRevision ∧ timelySubmission ∧
    planIncludesCostEstimate ∧ signedAndSealedByEngineer)

/-- R-1.01 s. 15. Environmental Minister opinion prerequisite. -/
def petroleumCessationRevisedPlanApprovalGate (favourableEnvironmentalMinisterOpinion : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (favourableEnvironmentalMinisterOpinion)

/-- R-1.01 s. 16. Strict latest-of deadline in ordinal days. -/
def petroleumCessationClosureNoticeTimely (noticeDay receivedItemsDay : Nat) (studySentDay
    revisedPlanApprovedDay : Option Nat) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (noticeDay < max (receivedItemsDay + 120) (max ((studySentDay.map (·
    + 120)).getD 0) ((revisedPlanApprovedDay.map (· + 90)).getD 0)))

/-- R-1.01 s. 17. Written notice gates. -/
def petroleumCessationWorkMayBegin (receivedClosureNotice applicableLocalNoticeNeeded
    localWrittenNoticeAtLeastThirtyDaysBefore ministerWrittenNoticeAtLeastSevenDaysBefore : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (receivedClosureNotice ∧ (applicableLocalNoticeNeeded →
    localWrittenNoticeAtLeastThirtyDaysBefore) ∧ ministerWrittenNoticeAtLeastSevenDaysBefore)

/-- R-1.01 s. 18. Delegated regulatory scope. -/
def petroleumCessationClosureWorkRulemakingCore (governmentRegulation
    concernsObligationsOrPerformanceConditionsForSection10Holder : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentRegulation ∧
    concernsObligationsOrPerformanceConditionsForSection10Holder)

/-- R-1.01 s. 18.1. Government discretionary authorization prerequisites. -/
def petroleumCessationExceptionalWellClosureAuthorizationCore (jointMinisterialRecommendation
    requiredPlanWorkPerformed engineerReportSubmitted reportShowsStatutoryFindings : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (jointMinisterialRecommendation ∧ requiredPlanWorkPerformed ∧
    engineerReportSubmitted ∧ reportShowsStatutoryFindings)

/-- R-1.01 s. 19. Risk-based deadlines and bounded extension, in whole months. -/
def petroleumCessationWellClosureCompletionTimely (monthsSinceNotice extensionMonths : Nat)
    (posesRegulatoryRisk : Bool) (ministerGrantedExtension : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (extensionMonths ≤ 12 ∧ (0 < extensionMonths →
    ministerGrantedExtension) ∧ monthsSinceNotice ≤ (if posesRegulatoryRisk then 12 else 36) +
    extensionMonths)

/-- R-1.01 s. 20. Remedial performance authority without prejudice to other remedies. -/
def petroleumCessationMinisterialPerformanceAtHolderExpenseAvailable
    (coveredHolderFailedToCompleteWithinApplicableTime : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (coveredHolderFailedToCompleteWithinApplicableTime)

/-- R-1.01 s. 21. Purpose-bound access until declaration. -/
def petroleumCessationClosureTerritoryAccessCore (revokedHolderOrMinisterialContractor
    planningOrPerformingCoveredWork withinRevokedLicenceTerritory declarationOfSatisfactionIssued :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (revokedHolderOrMinisterialContractor ∧
    planningOrPerformingCoveredWork ∧ withinRevokedLicenceTerritory ∧ ¬ declarationOfSatisfactionIssued)

/-- R-1.01 s. 22. General prohibition and written authorization exception. -/
def petroleumCessationInterferenceProhibited (movingDisturbingOrDamagingCoveredProperty
    ministerOrHolderWrittenAuthorization : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (movingDisturbingOrDamagingCoveredProperty ∧ ¬
    ministerOrHolderWrittenAuthorization)

/-- R-1.01 s. 23. Removal and sixty-day deadline. -/
def petroleumCessationPropertyRemovalComplies (daysAfterCompletion : Nat) (coveredProperty
    storageLicenceProperty removed validExtensionApplies : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ ((coveredProperty ∧ ¬ storageLicenceProperty) → removed ∧
    (daysAfterCompletion ≤ 60 ∨ validExtensionApplies))

/-- R-1.01 s. 24. Ninety-day filing and three items. -/
def petroleumCessationEndOfWorkFilingComplies (daysAfterWorkEnd : Nat) (engineerReport
    propertyRemovalConfirmation qualifiedProfessionalRestorationReport sentToMinister : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (daysAfterWorkEnd ≤ 90 ∧ engineerReport ∧ propertyRemovalConfirmation
    ∧ qualifiedProfessionalRestorationReport ∧ sentToMinister)

/-- R-1.01 s. 25. Statutory declaration conditions. -/
def petroleumCessationDeclarationOfSatisfactionCore
    (ministerSatisfiedAfterInspectionAndApplicable18Or18Point1 noWorkAmountsOutstanding
    favourableEnvironmentalOpinion receivedSection24Material : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerSatisfiedAfterInspectionAndApplicable18Or18Point1 ∧
    noWorkAmountsOutstanding ∧ favourableEnvironmentalOpinion ∧ receivedSection24Material)

/-- R-1.01 s. 26. Two thirty-day limits, registry and copy recipients. -/
def petroleumCessationDeclarationRegistrationAndCopiesTimely (daysToRegister
    daysFromRegistrationToCopies : Nat) (enteredInRequiredRegisters
    certifiedRegistrationEvidenceSentToMinister otherRecipientsApplicable copiesSentToOtherRecipients :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (daysToRegister ≤ 30 ∧ daysFromRegistrationToCopies ≤ 30 ∧
    enteredInRequiredRegisters ∧ certifiedRegistrationEvidenceSentToMinister ∧
    (otherRecipientsApplicable → copiesSentToOtherRecipients))

/-- R-1.01 s. 27. No-fault reparation within per-event cap and Government standing for public non-use
    loss. -/
def petroleumCessationStrictReparationDutyCore (amount regulationPerEventCap : Nat)
    (injuryThroughCoveredHolderWork nonUseValueOfPublicResource claimantIsGovernment : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (injuryThroughCoveredHolderWork ∧ amount ≤ regulationPerEventCap ∧
    (nonUseValueOfPublicResource → claimantIsGovernment))

/-- R-1.01 s. 28. Preservation of fault action. -/
def petroleumCessationFaultActionUnaffectedBy27
    (actionAgainstHolderForFaultOfHolderOrTheirSubcontractorOrEmployee : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (actionAgainstHolderForFaultOfHolderOrTheirSubcontractorOrEmployee)

/-- R-1.01 s. 29. Authority to issue remedial order. -/
def petroleumCessationRiskRemedialOrderAvailable (coveredWellReleasePosesRisk
    holderOrOtherStatutoryAddressee : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredWellReleasePosesRisk ∧ holderOrOtherStatutoryAddressee)

/-- R-1.01 s. 30. Interim regulatory safety duty. -/
def petroleumCessationInterimSafetyDutyComplies (section10Holder declarationIssued
    prescribedProtectiveMeasuresImplemented : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((section10Holder ∧ ¬ declarationIssued) →
    prescribedProtectiveMeasuresImplemented)

/-- R-1.01 s. 31. Program establishment and administration. -/
def petroleumCessationCompensationProgramCore (governmentEstablished onBothRequiredRecommendations
    meetsChapterParameters administeredByEconomyInnovationEnergyMinister : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentEstablished ∧ onBothRequiredRecommendations ∧
    meetsChapterParameters ∧ administeredByEconomyInnovationEnergyMinister)

/-- R-1.01 s. 32. Exhaustive scheme categories. -/
def petroleumCessationCompensationAmountQualifies (determinedInProgram withinSections33To35 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (determinedInProgram ∧ withinSections33To35)

/-- R-1.01 s. 33. Expense eligibility window in YYYYMMDD. -/
def petroleumCessationPersonalCompensationExpenseQualifies (incurredDate : Nat) (eligiblePayee
    qualifyingPaidExplorationDevelopmentExpense incurredForRevokedLicence inFormerLicenceTerritory :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (20151019 ≤ incurredDate ∧ incurredDate ≤ 20211019 ∧ eligiblePayee ∧
    qualifyingPaidExplorationDevelopmentExpense ∧ incurredForRevokedLicence ∧ inFormerLicenceTerritory)

/-- R-1.01 s. 34. Maximum 75% closure or restoration component in consistent units. -/
def petroleumCessationGeneralClosureExpenseCompensationWithinCap (expense component : Nat)
    (qualifyingClosureOrRestorationExpense : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingClosureOrRestorationExpense ∧ 100 * component ≤ 75 *
    expense)

/-- R-1.01 s. 35. Alternative lump sum gate. -/
def petroleumCessationCompensationLumpSumPermitted (programProvidesLumpSum coveredSection33Or34Category
    computedUnderProgram : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (programProvidesLumpSum ∧ coveredSection33Or34Category ∧
    computedUnderProgram)

/-- R-1.01 s. 36. Signed subtraction for qualifying non-tax amounts. -/
def petroleumCessationCompensationNetAfterQualifyingReductions (gross qualifyingNonTaxDebts
    qualifyingNonTaxSubsidies net : Int) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (net = gross - qualifyingNonTaxDebts - qualifyingNonTaxSubsidies)

/-- R-1.01 s. 37. Immunity. -/
def petroleumCessationAuditorGoodFaithImmunityCore (externalAuditor goodFaith withinAuditingFunctions :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (externalAuditor ∧ goodFaith ∧ withinAuditingFunctions)

/-- R-1.01 s. 38. Ministerial request purpose, including personal information. -/
def petroleumCessationInformationRequestCore (ministerRequestsDocumentsOrInformation
    forCompensationCalculationOrEligibilityVerification : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerRequestsDocumentsOrInformation ∧
    forCompensationCalculationOrEligibilityVerification)

end QuebecLaw.PetroleumExplorationCessation.Provisions001To039

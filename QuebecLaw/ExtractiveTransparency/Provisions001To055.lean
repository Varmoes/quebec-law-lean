namespace QuebecLaw.ExtractiveTransparency.Provisions001To055

/-- M-11.5, s. 1. -/
def transparencyPurposeScope (verifiedVersionApplicability : Prop) (paymentInMoneyOrKind coveredExtractiveEnterprise : Prop) : Prop :=
  verifiedVersionApplicability ∧ (paymentInMoneyOrKind ∧ coveredExtractiveEnterprise)

/-- M-11.5, s. 2. -/
def statuteBindsStateEntity (verifiedVersionApplicability : Prop) (government department stateMandatary : Prop) : Prop :=
  verifiedVersionApplicability ∧ (government ∨ department ∨ stateMandatary)

/-- M-11.5, s. 3. -/
def extractivePaymentWithinDefinition
    (verifiedVersionApplicability : Prop) (monetaryOrInKind toQualifiedPayee extractiveActivityConnection listedPaymentCategory : Prop) : Prop :=
  verifiedVersionApplicability ∧ (monetaryOrInKind ∧ toQualifiedPayee ∧ extractiveActivityConnection ∧ listedPaymentCategory)

/-- M-11.5, s. 4. -/
def entitySizeTestForFiscalYear (verifiedVersionApplicability : Prop) (assets revenue averageEmployees : Nat) : Prop :=
  verifiedVersionApplicability ∧ ((20000000 ≤ assets ∧
    40000000 ≤ revenue) ∨ (20000000 ≤ assets ∧ 250 ≤ averageEmployees) ∨ (40000000 ≤ revenue ∧ 250 ≤ averageEmployees))

/-- M-11.5, s. 4. The financial branch must satisfy the test in at
    least one of the two most recent consolidated fiscal years. -/
def entityWithinStatutoryScope (verifiedVersionApplicability coveredExtractiveConnection
    canadianListed quebecHeadOffice businessOrAssetsInQuebec
    meetsTestInEitherOfLastTwoFiscalYears : Prop) : Prop :=
  verifiedVersionApplicability ∧ coveredExtractiveConnection ∧
    ((canadianListed ∧ quebecHeadOffice) ∨
     (businessOrAssetsInQuebec ∧ meetsTestInEitherOfLastTwoFiscalYears))

/-- M-11.5, s. 5. -/
def indirectControlDeemed
    (verifiedVersionApplicability : Prop) (controlsIntermediate intermediateControlsOrDeemedControls regulatoryException : Prop) : Prop :=
  verifiedVersionApplicability ∧ (controlsIntermediate ∧ intermediateControlsOrDeemedControls ∧ ¬ regulatoryException)

/-- M-11.5, s. 6. -/
def paymentClassStatementRequired
    (verifiedVersionApplicability : Prop) (coveredEntity sameYearPayeeAndCategory : Prop) (totalValue : Nat) : Prop :=
  verifiedVersionApplicability ∧ (coveredEntity ∧ sameYearPayeeAndCategory ∧ 100000 ≤ totalValue)

/-- M-11.5, s. 7. -/
def inKindReportedValue (verifiedVersionApplicability : Prop) (cost : Option Nat) (marketValue reportedValue : Nat) : Prop :=
  verifiedVersionApplicability ∧ (reportedValue = cost.getD marketValue)

/-- M-11.5, s. 8. -/
def publicStatementPeriodCompliant
    (verifiedVersionApplicability : Prop) (madePublicOnSending prescribedManner : Prop) (yearsPublic : Nat) : Prop :=
  verifiedVersionApplicability ∧ (madePublicOnSending ∧ prescribedManner ∧ 5 ≤ yearsPublic)

/-- M-11.5, s. 9. -/
def externalStatementSubstitutionAvailable
    (verifiedVersionApplicability : Prop) (filedWithCompetentAuthority regulatoryAcceptance conditionsMet : Prop) : Prop :=
  verifiedVersionApplicability ∧ (filedWithCompetentAuthority ∧ regulatoryAcceptance ∧ conditionsMet)

/-- M-11.5, s. 10. -/
def subsidiaryDeemedFiled
    (verifiedVersionApplicability : Prop) (whollyOwnedCoveredSubsidiary parentStatementCoversAtLeastPart writtenNotice coverageGapCompliant : Prop) (noticeDays : Nat) : Prop :=
  verifiedVersionApplicability ∧ (whollyOwnedCoveredSubsidiary ∧
    parentStatementCoversAtLeastPart ∧ writtenNotice ∧ noticeDays < 150 ∧ coverageGapCompliant)

/-- M-11.5, s. 11. -/
def paymentRecordsRetentionCompliant
    (verifiedVersionApplicability : Prop) (allYearPaymentRecordsKept : Prop) (yearsFromStatement : Nat) : Prop :=
  verifiedVersionApplicability ∧ (allYearPaymentRecordsKept ∧ 7 ≤ yearsFromStatement)

/-- M-11.5, s. 12. -/
def authorityInformationDemandAvailable
    (verifiedVersionApplicability : Prop) (coveredEntity usefulToAct timeFixedByAuthority : Prop) : Prop :=
  verifiedVersionApplicability ∧ (coveredEntity ∧ usefulToAct ∧ timeFixedByAuthority)

/-- M-11.5, s. 13. -/
def independentAuditDeliveryCompliant
    (verifiedVersionApplicability : Prop) (authorityRequired independentAudit resultsSentWithinSpecifiedTime : Prop) : Prop :=
  verifiedVersionApplicability ∧ (authorityRequired ∧ independentAudit ∧ resultsSentWithinSpecifiedTime)

/-- M-11.5, s. 14. -/
def complianceOrderAvailable
    (verifiedVersionApplicability : Prop) (ministerOrAuthority coveredEntity timeSpecified requiredComplianceMeasures : Prop) : Prop :=
  verifiedVersionApplicability ∧ (ministerOrAuthority ∧ coveredEntity ∧ timeSpecified ∧ requiredComplianceMeasures)

/-- M-11.5, s. 15. -/
def competentAuthorityAgreementAvailable
    (verifiedVersionApplicability : Prop) (ministerActs otherCompetentAuthorityOrBody implementationOrReportRequirements : Prop) : Prop :=
  verifiedVersionApplicability ∧ (ministerActs ∧ otherCompetentAuthorityOrBody ∧ implementationOrReportRequirements)

/-- M-11.5, s. 16. -/
def authorityAnnualReportCompliant
    (verifiedVersionApplicability : Prop) (reportedByJuly31 priorYearActivities containsRequiredInformation : Prop) : Prop :=
  verifiedVersionApplicability ∧ (reportedByJuly31 ∧ priorYearActivities ∧ containsRequiredInformation)

/-- M-11.5, s. 17. -/
def assemblyTablingTimely
    (verifiedVersionApplicability : Prop) (sittingAtReceipt : Bool) (daysSinceReceipt daysSinceResumption : Nat) : Prop :=
  verifiedVersionApplicability ∧ (if sittingAtReceipt then daysSinceReceipt ≤ 30 else daysSinceResumption ≤ 30)

/-- M-11.5, s. 18. -/
def governmentTransparencyRegulationAvailable
    (verifiedVersionApplicability : Prop) (governmentRegulation subjectListedUnderSection18 : Prop) : Prop :=
  verifiedVersionApplicability ∧ (governmentRegulation ∧ subjectListedUnderSection18)

/-- M-11.5, s. 19. -/
def transparencyRegulationRecommendations
    (verifiedVersionApplicability : Prop) (responsibleMinisterRecommends financeMinisterRecommends : Prop) : Prop :=
  verifiedVersionApplicability ∧ (responsibleMinisterRecommends ∧ financeMinisterRecommends)

/-- M-11.5, s. 20. -/
def administrativePenaltyAuthority
    (verifiedVersionApplicability : Prop) (coveredEntity noncompliance occursInProvidedCaseAndConditions : Prop) : Prop :=
  verifiedVersionApplicability ∧ (coveredEntity ∧ noncompliance ∧ occursInProvidedCaseAndConditions)

/-- M-11.5, s. 21. -/
def administrativePenaltyNotificationBarred
    (verifiedVersionApplicability : Prop) (offenceStatementServed sameProvision sameDay sameFacts : Prop) : Prop :=
  verifiedVersionApplicability ∧ (offenceStatementServed ∧ sameProvision ∧ sameDay ∧ sameFacts)

/-- M-11.5, s. 22. -/
def noncomplianceNoticeWarningSatisfied
    (verifiedVersionApplicability : Prop) (warnsOfAdministrativePenalty warnsOfPenalProceedings : Prop) : Prop :=
  verifiedVersionApplicability ∧ (warnsOfAdministrativePenalty ∧ warnsOfPenalProceedings)

/-- M-11.5, s. 23. -/
def penaltyAccumulationBarred (verifiedVersionApplicability : Prop) (sameEntity sameProvision sameDay sameFacts : Prop) : Prop :=
  verifiedVersionApplicability ∧ (sameEntity ∧ sameProvision ∧ sameDay ∧ sameFacts)

/-- M-11.5, s. 24. -/
def penaltyReviewApplicationTimely (verifiedVersionApplicability : Prop) (written : Prop) (daysAfterClaimNotice : Nat) : Prop :=
  verifiedVersionApplicability ∧ (written ∧ daysAfterClaimNotice ≤ 30)

/-- M-11.5, s. 25. -/
def penaltyReviewerQualification (verifiedVersionApplicability : Prop) (authorityDesignated separateAdministrativeAuthority : Prop) : Prop :=
  verifiedVersionApplicability ∧ (authorityDesignated ∧ separateAdministrativeAuthority)

/-- M-11.5, s. 26. -/
def penaltyReviewRecordGate
    (verifiedVersionApplicability : Prop) (observationsAndDocumentsOpportunity decidesOnRecord otherProcedureNecessary : Prop) : Prop :=
  verifiedVersionApplicability ∧ (observationsAndDocumentsOpportunity ∧ (decidesOnRecord ∨ otherProcedureNecessary))

/-- M-11.5, s. 27. -/
def penaltyReviewInterestPause
    (verifiedVersionApplicability : Prop) (daysSinceApplicableTrigger : Nat) (decisionOutstanding : Prop) : Prop :=
  verifiedVersionApplicability ∧ (30 < daysSinceApplicableTrigger ∧ decisionOutstanding)

/-- M-11.5, s. 28. -/
def penaltyPrescriptionAnchor
    (verifiedVersionApplicability : Prop) (falseRepresentations : Bool) (violationDate investigationStart selectedDate : Nat) : Prop :=
  verifiedVersionApplicability ∧ (selectedDate = (if falseRepresentations then investigationStart else violationDate))

/-- M-11.5, s. 29. -/
def administrativeFailuresCountedPerDay (verifiedVersionApplicability : Prop) (continuesForEachCountedDay eligibleFailure : Prop) : Prop :=
  verifiedVersionApplicability ∧ (continuesForEachCountedDay ∧ eligibleFailure)

/-- M-11.5, s. 30. -/
def documentPenaltyAvailable
    (verifiedVersionApplicability : Prop) (coveredEntity nonproductionOrLateFiling statutoryContravention otherPenaltyProvided : Prop) : Prop :=
  verifiedVersionApplicability ∧ (coveredEntity ∧ nonproductionOrLateFiling ∧ statutoryContravention ∧ ¬ otherPenaltyProvided)

/-- M-11.5, s. 31. -/
def orderPenaltyAvailable
    (verifiedVersionApplicability : Prop) (coveredEntity refusesOrNeglectsCompliance hindersOrPreventsEnforcement : Prop) : Prop :=
  verifiedVersionApplicability ∧ (coveredEntity ∧ (refusesOrNeglectsCompliance ∨ hindersOrPreventsEnforcement))

/-- M-11.5, s. 32. -/
def regulatoryAdministrativePenaltyAmountWithinCap (verifiedVersionApplicability : Prop) (amount : Nat) : Prop :=
  verifiedVersionApplicability ∧ (amount ≤ 10000)

/-- M-11.5, s. 33. -/
def ordinaryClaimInterestAccrues (verifiedVersionApplicability : Prop) (daysSinceNotification : Nat) (contraryRule : Prop) : Prop :=
  verifiedVersionApplicability ∧ (31 ≤ daysSinceNotification ∧ ¬ contraryRule)

/-- M-11.5, s. 34. -/
def tribunalContestTimely
    (verifiedVersionApplicability : Prop) (applicableNoticeOrConfirmingDecision : Prop) (daysAfterNotification : Nat) : Prop :=
  verifiedVersionApplicability ∧ (applicableNoticeOrConfirmingDecision ∧ daysAfterNotification ≤ 60)

/-- M-11.5, s. 35. -/
def solidaryDirectorOrOfficerLiable
    (verifiedVersionApplicability : Prop) (directorOrOfficer entityDefaulted establishedDueCareAndDiligence : Prop) : Prop :=
  verifiedVersionApplicability ∧ (directorOrOfficer ∧ entityDefaulted ∧ ¬ establishedDueCareAndDiligence)

/-- M-11.5, s. 36. -/
def recoveryCertificateAvailable
    (verifiedVersionApplicability : Prop) (amountNotFullyPaid reviewOrContestWindowExpired finalConfirmationThirtyDaysElapsed authorityFindsAttemptedEvasion : Prop) : Prop :=
  verifiedVersionApplicability ∧ (amountNotFullyPaid ∧
    (reviewOrContestWindowExpired ∨ finalConfirmationThirtyDaysElapsed ∨ authorityFindsAttemptedEvasion))

/-- M-11.5, s. 37. -/
def taxRefundOffsetRequired (verifiedVersionApplicability : Prop) (recoveryCertificateIssued qualifyingRefundDue : Prop) : Prop :=
  verifiedVersionApplicability ∧ (recoveryCertificateIssued ∧ qualifyingRefundDue)

/-- M-11.5, s. 38. -/
def decisionEnforceableAsFinalJudgment
    (verifiedVersionApplicability : Prop) (certificateFiled competentCourt finalDecisionCopyStatesDebt : Prop) : Prop :=
  verifiedVersionApplicability ∧ (certificateFiled ∧ competentCourt ∧ finalDecisionCopyStatesDebt)

/-- M-11.5, s. 39. -/
def regulatoryRecoveryChargeDue (verifiedVersionApplicability : Prop) (casePrescribed conditionsMet : Prop) : Prop :=
  verifiedVersionApplicability ∧ (casePrescribed ∧ conditionsMet)

/-- M-11.5, s. 40. -/
def authorityRetainsAdministrativeAmounts
    (verifiedVersionApplicability : Prop) (authorityReceivedUnderAdministrativePenaltyChapter : Prop) : Prop :=
  verifiedVersionApplicability ∧ (authorityReceivedUnderAdministrativePenaltyChapter)

/-- M-11.5, s. 41. -/
def penalGroundCommonCore
    (verifiedVersionApplicability : Prop) (listedStatutoryBreach falseOrMisleadingSubmission hindrance regulatoryOffence : Prop) : Prop :=
  verifiedVersionApplicability ∧ (listedStatutoryBreach ∨ falseOrMisleadingSubmission ∨ hindrance ∨ regulatoryOffence)

/-- M-11.5, s. 42. -/
def continuingPenalOffenceSeparateDay (verifiedVersionApplicability : Prop) (offenceUnder41 continuesOnDay : Prop) : Prop :=
  verifiedVersionApplicability ∧ (offenceUnder41 ∧ continuesOnDay)

/-- M-11.5, s. 43. -/
def penalPrescriptionPeriod (verifiedVersionApplicability : Prop) (elapsedWithinFiveYearsOfOffence : Prop) : Prop :=
  verifiedVersionApplicability ∧ (elapsedWithinFiveYearsOfOffence)

/-- M-11.5, s. 44. -/
def authorityPenalProceedingsAndFine (verifiedVersionApplicability : Prop) (authorityInstitutesUnderAct fineImposedByCourt : Prop) : Prop :=
  verifiedVersionApplicability ∧ (authorityInstitutesUnderAct ∧ fineImposedByCourt)

/-- M-11.5, s. 45. -/
def investigationCostRecoveryProcedureAvailable
    (verifiedVersionApplicability : Prop) (foundGuilty costsStatementToCourtOfQuebec : Prop) (noticeDays : Nat) : Prop :=
  verifiedVersionApplicability ∧ (foundGuilty ∧ costsStatementToCourtOfQuebec ∧ 5 ≤ noticeDays)

/-- M-11.5, s. 51. -/
def ministerImplementationReviewCore
    (verifiedVersionApplicability : Prop) (reportsToGovernment implementationAndAmendmentReview initialOrFiveYearDeadlineMet : Prop) : Prop :=
  verifiedVersionApplicability ∧ (reportsToGovernment ∧ implementationAndAmendmentReview ∧ initialOrFiveYearDeadlineMet)

/-- M-11.5, s. 52. -/
def transitionalPayeeReportingExempt (verifiedVersionApplicability : Prop) (listedTransitionalPayee : Prop) (paymentDate : Nat) : Prop :=
  verifiedVersionApplicability ∧ (listedTransitionalPayee ∧ paymentDate < 20170601)

/-- M-11.5, s. 53. -/
def initialFiscalYearStatementExcused (verifiedVersionApplicability : Prop) (fiscalYearInProgressOnOctober212015 : Prop) : Prop :=
  verifiedVersionApplicability ∧ (fiscalYearInProgressOnOctober212015)

/-- M-11.5, s. 54. -/
def responsibleMinisterDesignated (verifiedVersionApplicability : Prop) (governmentDesignates : Prop) : Prop :=
  verifiedVersionApplicability ∧ (governmentDesignates)

end QuebecLaw.ExtractiveTransparency.Provisions001To055

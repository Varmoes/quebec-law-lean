namespace QuebecLaw.BuildingAct.Provisions083To164

/-- B-1.1, s. 53. -/
def entityLicenceDisclosureSatisfied
    (verifiedEditionApplicability : Prop) (structureDisclosed officerNamesAndAddressesDisclosed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (structureDisclosed ∧ officerNamesAndAddressesDisclosed)

/-- B-1.1, s. 54. -/
def multipleLicenceGuarantorProhibition (verifiedEditionApplicability : Prop) (licenceCount : Nat) (regulatoryException : Prop) : Prop :=
  verifiedEditionApplicability ∧ (1 < licenceCount ∧ ¬ regulatoryException)

/-- B-1.1, s. 55. -/
def licenceIssuanceRequired (verifiedEditionApplicability : Prop) (statutoryAndRegulatoryConditionsMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (statutoryAndRegulatoryConditionsMet)

/-- B-1.1, s. 56. -/
def holderLicenceTransferProhibited (verifiedEditionApplicability : Prop) (holderPurportsToTransferLicence : Prop) : Prop :=
  verifiedEditionApplicability ∧ (holderPurportsToTransferLicence)

/-- B-1.1, s. 57. -/
def issuancePaymentConditionSatisfied (verifiedEditionApplicability : Prop) (feesPayablePaid : Prop) : Prop :=
  verifiedEditionApplicability ∧ (feesPayablePaid)

/-- B-1.1, s. 57.1. -/
def licenceHolderIdentificationDutySatisfied
    (verifiedEditionApplicability : Prop) (numberInPublicity requiredPrescribedInformationOnCoveredDocuments : Prop) : Prop :=
  verifiedEditionApplicability ∧ (numberInPublicity ∧ requiredPrescribedInformationOnCoveredDocuments)

/-- B-1.1, s. 58. -/
def naturalPersonCompetencyConditionSatisfied
    (verifiedEditionApplicability : Prop) (knowledgeOrExperienceDemonstratedByApprovedMeans : Prop) : Prop :=
  verifiedEditionApplicability ∧ (knowledgeOrExperienceDemonstratedByApprovedMeans)

/-- B-1.1, s. 59. -/
def naturalPersonBankruptcyRelatedRefusalAvailable
    (verifiedEditionApplicability : Prop) (officerWithinTwelveMonthsBeforeBankruptcy bankruptcyLessThanThreeYearsBeforeApplication : Prop) : Prop :=
  verifiedEditionApplicability ∧ (officerWithinTwelveMonthsBeforeBankruptcy ∧ bankruptcyLessThanThreeYearsBeforeApplication)

/-- B-1.1, s. 59.1. -/
def cessationRelatedRefusalAvailable
    (verifiedEditionApplicability : Prop) (officerWithinTwelveMonthsBeforeCessation boardFindsNoLegitimateCause : Prop) : Prop :=
  verifiedEditionApplicability ∧ (officerWithinTwelveMonthsBeforeCessation ∧ boardFindsNoLegitimateCause)

/-- B-1.1, s. 60. -/
def entitySolvencyConditionSatisfied (verifiedEditionApplicability : Prop) (solvencyDemonstratedUnderRegulatoryCriteria : Prop) : Prop :=
  verifiedEditionApplicability ∧ (solvencyDemonstratedUnderRegulatoryCriteria)

/-- B-1.1, s. 61. -/
def entityBankruptcyRelatedRefusalAvailable
    (verifiedEditionApplicability : Prop) (currentOfficerWasPriorEntityOfficerInLookback bankruptcyInApplicableThreeYearWindow : Prop) : Prop :=
  verifiedEditionApplicability ∧ (currentOfficerWasPriorEntityOfficerInLookback ∧ bankruptcyInApplicableThreeYearWindow)

/-- B-1.1, s. 61.1. -/
def nonPaymentRefusalAvailable (verifiedEditionApplicability : Prop) (applicantUnpaidSumDueToBoardUnderActOrRegulations : Prop) : Prop :=
  verifiedEditionApplicability ∧ (applicantUnpaidSumDueToBoardUnderActOrRegulations)

/-- B-1.1, s. 62. -/
def priorEntityApplicationRefusalAvailable
    (verifiedEditionApplicability : Prop) (representativeAppliedForAnotherEntity cancelledUnderSection70LessThanThreeYearsAgo : Prop) : Prop :=
  verifiedEditionApplicability ∧ (representativeAppliedForAnotherEntity ∧ cancelledUnderSection70LessThanThreeYearsAgo)

/-- B-1.1, s. 62.0.1. -/
def publicInterestRefusalAvailable (verifiedEditionApplicability : Prop) (issuingContraryToPublicInterest : Prop) : Prop :=
  verifiedEditionApplicability ∧ (issuingContraryToPublicInterest)

/-- B-1.1, s. 62.0.2. -/
def unqualifiedControllerRefusalAvailable
    (verifiedEditionApplicability : Prop) (directOrIndirectDirectionOrControl controllingPersonFailsStatutoryConditions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (directOrIndirectDirectionOrControl ∧ controllingPersonFailsStatutoryConditions)

/-- B-1.1, s. 62.0.3. -/
def earlierApplicationMisstatementRefusalAvailable
    (verifiedEditionApplicability : Prop) (coveredActor earlierApplicationFalsificationMisstatementOrOmission purposeToObtainLicence : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredActor ∧ earlierApplicationFalsificationMisstatementOrOmission ∧ purposeToObtainLicence)

/-- B-1.1, s. 62.0.4. -/
def continuationRefusalAvailable
    (verifiedEditionApplicability : Prop) (boardFindsContinuation predecessorWouldNotHaveObtainedLicence : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardFindsContinuation ∧ predecessorWouldNotHaveObtainedLicence)

/-- B-1.1, s. 62.1. -/
def partialSubclassLicenceAvailable (verifiedEditionApplicability : Prop) (workObjectAndScopeCoincideWithOnlyPartOfSubclass : Prop) : Prop :=
  verifiedEditionApplicability ∧ (workObjectAndScopeCoincideWithOnlyPartOfSubclass)

/-- B-1.1, s. 63. -/
def multipleLicenceHoldingProhibited
    (verifiedEditionApplicability : Prop) (coveredPersonOrPartnership : Prop) (licenceCount : Nat) (authorizedRegulatoryException : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredPersonOrPartnership ∧ 1 < licenceCount ∧ ¬ authorizedRegulatoryException)

/-- B-1.1, s. 65. -/
def licenceApplicationRulingTimely (verifiedEditionApplicability : Prop) (daysSinceIssueOrAmendmentApplicationReceived : Nat) : Prop :=
  verifiedEditionApplicability ∧ (daysSinceIssueOrAmendmentApplicationReceived ≤ 60)

/-- B-1.1, s. 65.1. -/
def publicContractRestrictionIndicationDutySatisfied
    (verifiedEditionApplicability : Prop) (licenceIndicatesWhetherRestricted onRequiredData : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceIndicatesWhetherRestricted ∧ onRequiredData)

/-- B-1.1, s. 65.1.0.1. -/
def priorCompletedIntegrityReviewExemptsRestriction
    (verifiedEditionApplicability : Prop) (sameOffencePreviouslyConsidered completedReview noNontemporaryIneligibilityRegistrationAtCompletion : Prop) : Prop :=
  verifiedEditionApplicability ∧ (sameOffencePreviouslyConsidered ∧
    completedReview ∧ noNontemporaryIneligibilityRegistrationAtCompletion)

/-- B-1.1, s. 65.1.0.2. -/
def restrictedHolderAuthorizationApplicationAvailable (verifiedEditionApplicability : Prop) (restrictedLicenceHeld : Prop) : Prop :=
  verifiedEditionApplicability ∧ (restrictedLicenceHeld)

/-- B-1.1, s. 65.1.1. -/
def restrictedHolderContractDisclosureSatisfied
    (verifiedEditionApplicability : Prop) (coveredPartiesNamed requiredContractInformationSent withinBoardDeadline : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredPartiesNamed ∧ requiredContractInformationSent ∧ withinBoardDeadline)

/-- B-1.1, s. 65.2. -/
def restrictedHolderTenderOrContractProhibited
    (verifiedEditionApplicability : Prop) (restrictedLicence tenderForCoveredCallOrEnterPublicContract : Prop) : Prop :=
  verifiedEditionApplicability ∧ (restrictedLicence ∧ tenderForCoveredCallOrEnterPublicContract)

/-- B-1.1, s. 65.2.1. -/
def restrictedContractPerformanceMustCease
    (verifiedEditionApplicability : Prop) (restrictedLicence coveredCounterparty noGuaranteeInvocation noControllingNonTemporaryIneligibility timelyApplication timelyBoardAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (restrictedLicence ∧
    coveredCounterparty ∧ noGuaranteeInvocation ∧ noControllingNonTemporaryIneligibility ∧ ¬ (timelyApplication ∧ timelyBoardAuthorization))

/-- B-1.1, s. 65.3. -/
def restrictedSubcontractorRetentionProhibited
    (verifiedEditionApplicability : Prop) (restrictedContractor subcontractRelatesDirectlyOrIndirectlyToPublicContract : Prop) : Prop :=
  verifiedEditionApplicability ∧ (restrictedContractor ∧ subcontractRelatesDirectlyOrIndirectlyToPublicContract)

/-- B-1.1, s. 65.4. -/
def constructionPublicContractClassified
    (verifiedEditionApplicability : Prop) (constructionContractOrConnectedConstructionSubcontract qualifyingBodyParty : Prop) : Prop :=
  verifiedEditionApplicability ∧ (constructionContractOrConnectedConstructionSubcontract ∧ qualifyingBodyParty)

/-- B-1.1, s. 66. -/
def publicLicenceRegisterDutySatisfied
    (verifiedEditionApplicability : Prop) (publicRegisterMaintained requiredLicenceHolderAndGuarantorFields : Prop) : Prop :=
  verifiedEditionApplicability ∧ (publicRegisterMaintained ∧ requiredLicenceHolderAndGuarantorFields)

/-- B-1.1, s. 67. -/
def licenceChangeReportTimely (verifiedEditionApplicability : Prop) (daysSinceChange : Nat) (writtenChangeNoticeToBoard : Prop) : Prop :=
  verifiedEditionApplicability ∧ (daysSinceChange ≤ 30 ∧ writtenChangeNoticeToBoard)

/-- B-1.1, s. 68. -/
def licenceScopeDisclosureSatisfied (verifiedEditionApplicability : Prop) (permittedWorkClassesAndSubclassesIndicated : Prop) : Prop :=
  verifiedEditionApplicability ∧ (permittedWorkClassesAndSubclassesIndicated)

/-- B-1.1, s. 69. -/
def lossOfLicenceEntitlementNoticeTimely
    (verifiedEditionApplicability : Prop) (daysSinceEntitlementCeased : Nat) (holderSentWrittenNotification : Prop) : Prop :=
  verifiedEditionApplicability ∧ (daysSinceEntitlementCeased ≤ 30 ∧ holderSentWrittenNotification)

/-- B-1.1, s. 69.1. -/
def voluntaryLicenceRelinquishmentEffective (verifiedEditionApplicability : Prop) (boardReceivedWrittenHolderNotice : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardReceivedWrittenHolderNotice)

/-- B-1.1, s. 70. -/
def licenceSuspensionOrCancellationAvailable (verifiedEditionApplicability : Prop) (classifiedSection70GroundEstablished : Prop) : Prop :=
  verifiedEditionApplicability ∧ (classifiedSection70GroundEstablished)

/-- B-1.1, s. 70.0.1. -/
def guarantorMisconductLicenceActionAvailable (verifiedEditionApplicability : Prop) (guarantorMisstatementOmissionOrBreach : Prop) : Prop :=
  verifiedEditionApplicability ∧ (guarantorMisstatementOmissionOrBreach)

/-- B-1.1, s. 70.2. -/
def repeatWorkSuspensionLicencePeriod
    (verifiedEditionApplicability : Prop) (coveredSecondDecisionWithinTwoYears : Prop) (suspensionMonths : Nat) : Prop :=
  verifiedEditionApplicability ∧ (coveredSecondDecisionWithinTwoYears ∧ suspensionMonths = 12)

/-- B-1.1, s. 71. -/
def contractorOrOwnerBuilderLicenceCessation
    (verifiedEditionApplicability : Prop) (licenseeContractorOrOwnerBuilder statutoryCessationEvent : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenseeContractorOrOwnerBuilder ∧ statutoryCessationEvent)

/-- B-1.1, s. 71.1. -/
def guarantyPlanSubclassCessation (verifiedEditionApplicability : Prop) (coveredSubclass lostPlanParticipation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredSubclass ∧ lostPlanParticipation)

/-- B-1.1, s. 72. -/
def continuationAfterLicenceHolderDeathAvailable
    (verifiedEditionApplicability : Prop) (qualifyingSuccessor : Prop) (daysSinceDeath : Nat) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingSuccessor ∧ daysSinceDeath ≤ 120)

/-- B-1.1, s. 73. -/
def ordinaryLicenceCessationAfterGuarantorDeparture
    (verifiedEditionApplicability : Prop) (guarantorDeceased : Bool) (daysSinceGuarantorDeparted : Nat) (replacementOrPartialSubclassException : Prop) : Prop :=
  verifiedEditionApplicability ∧ (¬ replacementOrPartialSubclassException ∧
    (if guarantorDeceased then 120 else 90) ≤ daysSinceGuarantorDeparted)

/-- B-1.1, s. 74. -/
def interimLicenceSuspensionApplies (verifiedEditionApplicability : Prop) (betweenCoveredNoticeAndRuling classifiedTrigger : Prop) : Prop :=
  verifiedEditionApplicability ∧ (betweenCoveredNoticeAndRuling ∧ classifiedTrigger)

/-- B-1.1, s. 75. -/
def adverseLicenceDecisionProcedureSatisfied
    (verifiedEditionApplicability : Prop) (prescribedWrittenNotice writtenReasonedRuling : Prop) (daysAllowedForObservations : Nat) : Prop :=
  verifiedEditionApplicability ∧ (prescribedWrittenNotice ∧ 10 ≤ daysAllowedForObservations ∧ writtenReasonedRuling)

/-- B-1.1, s. 76. -/
def completionLicenceAvailable
    (verifiedEditionApplicability : Prop) (bankruptcyTrusteeOrLiquidator coveredWorkCompletion : Prop) (licenceDays : Nat) : Prop :=
  verifiedEditionApplicability ∧ (bankruptcyTrusteeOrLiquidator ∧ coveredWorkCompletion ∧ licenceDays ≤ 30)

/-- B-1.1, s. 76.1. -/
def activeWorkDisclosureDuty (verifiedEditionApplicability : Prop) (licenceSuspendedOrCancelled boardRequestedDisclosure : Prop) : Prop :=
  verifiedEditionApplicability ∧ (licenceSuspendedOrCancelled ∧ boardRequestedDisclosure)

/-- B-1.1, s. 77. -/
def newResidentialGuarantyMandateRegulationAuthorized
    (verifiedEditionApplicability : Prop) (contractForSaleOrConstructionOfNewResidentialBuilding : Prop) : Prop :=
  verifiedEditionApplicability ∧ (contractForSaleOrConstructionOfNewResidentialBuilding)

/-- B-1.1, s. 78. -/
def coveredRenovationGuarantyMandateRegulationAuthorized
    (verifiedEditionApplicability : Prop) (contractForCoveredRenovationRepairMaintenanceOrAlteration : Prop) : Prop :=
  verifiedEditionApplicability ∧ (contractForCoveredRenovationRepairMaintenanceOrAlteration)

/-- B-1.1, s. 79. -/
def guarantyContractDeliveryRequired (verifiedEditionApplicability : Prop) (contractorRequiredToJoinGuarantyPlan : Prop) : Prop :=
  verifiedEditionApplicability ∧ (contractorRequiredToJoinGuarantyPlan)

/-- B-1.1, s. 79.1. -/
def contractorDefectRepairDuty
    (verifiedEditionApplicability : Prop) (mandatoryGuarantyParticipant defectFromPerformanceOrNonperformanceOfCoveredWork : Prop) : Prop :=
  verifiedEditionApplicability ∧ (mandatoryGuarantyParticipant ∧ defectFromPerformanceOrNonperformanceOfCoveredWork)

/-- B-1.1, s. 79.2. -/
def guarantyManagerSubrogationApplies (verifiedEditionApplicability : Prop) (managerRemediedContractorsCoveredFailure : Prop) : Prop :=
  verifiedEditionApplicability ∧ (managerRemediedContractorsCoveredFailure)

/-- B-1.1, s. 80. -/
def guarantyPlanAndContractApprovalCompliant
    (verifiedEditionApplicability : Prop) (planAndContractMeetRegulatoryStandards boardApproved : Prop) : Prop :=
  verifiedEditionApplicability ∧ (planAndContractMeetRegulatoryStandards ∧ boardApproved)

/-- B-1.1, s. 81. -/
def guarantyPlanManagerEligible
    (verifiedEditionApplicability : Prop) (nonprofitLegalPerson soleObjectManagesChapterGuarantees authorizedUnderBoardRegulation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (nonprofitLegalPerson ∧ soleObjectManagesChapterGuarantees ∧ authorizedUnderBoardRegulation)

/-- B-1.1, s. 81.0.1. -/
def guarantyFundInterventionPurpose
    (verifiedEditionApplicability : Prop) (exceptionalOrUnforeseeableMajorLoss managerCannotMeetPlanObligations : Prop) : Prop :=
  verifiedEditionApplicability ∧ (exceptionalOrUnforeseeableMajorLoss ∨ managerCannotMeetPlanObligations)

/-- B-1.1, s. 81.1. -/
def guarantyReservePaymentDutySatisfied (verifiedEditionApplicability : Prop) (prescribedAmountsPaidIntoReserveAndFund : Prop) : Prop :=
  verifiedEditionApplicability ∧ (prescribedAmountsPaidIntoReserveAndFund)

/-- B-1.1, s. 81.2. -/
def guarantyPlanInformationMayBePublished
    (verifiedEditionApplicability : Prop) (informationObtainedFromManager statutorilyEnumeratedInformation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (informationObtainedFromManager ∧ statutorilyEnumeratedInformation)

/-- B-1.1, s. 82. -/
def nonStatutoryGuaranteeOfferProhibited
    (verifiedEditionApplicability : Prop) (nonRequiredContract offeredForCoveredContractorObligations : Prop) : Prop :=
  verifiedEditionApplicability ∧ (nonRequiredContract ∧ offeredForCoveredContractorObligations)

/-- B-1.1, s. 83. -/
def guarantyManagerAuthorizationWithdrawalAvailable
    (verifiedEditionApplicability : Prop) (coveredManager establishedWithdrawalGround : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredManager ∧ establishedWithdrawalGround)

/-- B-1.1, s. 83.0.1. -/
def provisionalAppointmentObservationsSafeguardSatisfied
    (verifiedEditionApplicability : Prop) (opportunityBeforeAction urgentSituation : Prop) (daysAllowedForLaterObservations : Nat) (laterObservationOpportunity : Prop) : Prop :=
  verifiedEditionApplicability ∧ (opportunityBeforeAction ∨ (urgentSituation ∧
    10 ≤ daysAllowedForLaterObservations ∧ laterObservationOpportunity))

/-- B-1.1, s. 83.0.2. -/
def provisionalAppointmentDecisionNoticeCompliant
    (verifiedEditionApplicability : Prop) (decisionReasoned boardNotifiedManagerInWriting : Prop) : Prop :=
  verifiedEditionApplicability ∧ (decisionReasoned ∧ boardNotifiedManagerInWriting)

/-- B-1.1, s. 83.0.3. -/
def provisionalAdministratorActWithinScope
    (verifiedEditionApplicability : Prop) (necessaryForAssignedMandate honoursRestrictions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (necessaryForAssignedMandate ∧ honoursRestrictions)

/-- B-1.1, s. 83.0.4. -/
def managerMaterialsTurnoverRequired
    (verifiedEditionApplicability : Prop) (administratorAppointed materialsRelateToManagerAffairs possessorRequestedToDeliver : Prop) : Prop :=
  verifiedEditionApplicability ∧ (administratorAppointed ∧ materialsRelateToManagerAffairs ∧ possessorRequestedToDeliver)

/-- B-1.1, s. 83.0.5. -/
def managerFundsTransactionProhibited
    (verifiedEditionApplicability : Prop) (depositaryReceivedAdministratorNotice proposedWithdrawalOrPayment noWrittenAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (depositaryReceivedAdministratorNotice ∧ proposedWithdrawalOrPayment ∧ noWrittenAuthorization)

/-- B-1.1, s. 83.0.6. -/
def provisionalAdministrationCostsPayable (verifiedEditionApplicability : Prop) (boardApprovedCostsAndFees : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardApprovedCostsAndFees)

/-- B-1.1, s. 83.1. -/
def arbitrationBodyCoreConditionsSatisfied
    (verifiedEditionApplicability : Prop) (devotedToDisputeArbitration hasPanelOfArbitrators : Prop) : Prop :=
  verifiedEditionApplicability ∧ (devotedToDisputeArbitration ∧ hasPanelOfArbitrators)

/-- B-1.1, s. 84. -/
def contractorSecurityMandateRegulationAuthorized
    (verifiedEditionApplicability : Prop) (compensatesClientsForCoveredConstructionLoss : Prop) : Prop :=
  verifiedEditionApplicability ∧ (compensatesClientsForCoveredConstructionLoss)

/-- B-1.1, s. 85. -/
def fallbackSecurityMandateRegulationAuthorized
    (verifiedEditionApplicability : Prop) (noCompliantPlanOrContractWithinTwelveMonths noAuthorizedManagerWithinTwelveMonths approvedPlanOrContractNoLongerCompliant : Prop) : Prop :=
  verifiedEditionApplicability ∧ (noCompliantPlanOrContractWithinTwelveMonths ∨ noAuthorizedManagerWithinTwelveMonths ∨ approvedPlanOrContractNoLongerCompliant)

/-- B-1.1, s. 86. -/
def supplementalCompensationFundScope
    (verifiedEditionApplicability : Prop) (securityInsufficient compensationInExcessOfSecurity : Prop) : Prop :=
  verifiedEditionApplicability ∧ (securityInsufficient ∧ compensationInExcessOfSecurity)

/-- B-1.1, s. 86.1. -/
def compensationFromFundRequired (verifiedEditionApplicability : Prop) (applicationSubmitted regulatoryConditionsSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (applicationSubmitted ∧ regulatoryConditionsSatisfied)

/-- B-1.1, s. 86.2. -/
def compensationRulemakingAvailable (verifiedEditionApplicability : Prop) (rulesGovernClaimsAgainstFundOrSecurity : Prop) : Prop :=
  verifiedEditionApplicability ∧ (rulesGovernClaimsAgainstFundOrSecurity)

/-- B-1.1, s. 86.3. -/
def compensationFundComponentsMatch
    (verifiedEditionApplicability : Prop) (contributions generatedRevenue subrogationRecoveries total : Int) : Prop :=
  verifiedEditionApplicability ∧ (total = contributions + generatedRevenue + subrogationRecoveries)

/-- B-1.1, s. 86.4. -/
def compensationFundAccountingCompliant
    (verifiedEditionApplicability : Prop) (separateAccounts operatingCostsPaidFromFund assetsSeparateFromBoard : Prop) : Prop :=
  verifiedEditionApplicability ∧ (separateAccounts ∧ operatingCostsPaidFromFund ∧ assetsSeparateFromBoard)

/-- B-1.1, s. 86.5. -/
def compensationFundFiscalYearEnd (verifiedEditionApplicability : Prop) (month day : Nat) : Prop :=
  verifiedEditionApplicability ∧ (month = 3 ∧ day = 31)

/-- B-1.1, s. 86.6. -/
def compensationFundDepositRequired (verifiedEditionApplicability : Prop) (boardForeseesNoImmediateNeedForCompensation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardForeseesNoImmediateNeedForCompensation)

/-- B-1.1, s. 86.7. -/
def compensationSubrogationLimit
    (verifiedEditionApplicability : Prop) (eligibleCompensationPaid : Prop) (paid subrogatedAmount : Nat) : Prop :=
  verifiedEditionApplicability ∧ (eligibleCompensationPaid ∧ subrogatedAmount ≤ paid)

/-- B-1.1, s. 86.8. -/
def inspectionCertificateRequired
    (verifiedEditionApplicability : Prop) (naturalPersonActsAsInspector coveredByRegulation statutoryOrRegulatoryException : Prop) : Prop :=
  verifiedEditionApplicability ∧ (naturalPersonActsAsInspector ∧ coveredByRegulation ∧ ¬ statutoryOrRegulatoryException)

/-- B-1.1, s. 86.9. -/
def falseInspectorCertificateImpressionProhibited
    (verifiedEditionApplicability : Prop) (gaveImpressionOfCertificate lacksCertificate : Prop) : Prop :=
  verifiedEditionApplicability ∧ (gaveImpressionOfCertificate ∧ lacksCertificate)

/-- B-1.1, s. 86.10. -/
def inspectorCertificateRegulationDutySatisfied
    (verifiedEditionApplicability : Prop) (regulationSetsIssuanceAmendmentRenewalConditions validityAndHolderStandards : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regulationSetsIssuanceAmendmentRenewalConditions ∧ validityAndHolderStandards)

/-- B-1.1, s. 86.11. -/
def inspectionCertificateAdverseActionAvailable
    (verifiedEditionApplicability : Prop) (coveredApplicantOrHolder classifiedStatutoryGround : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredApplicantOrHolder ∧ classifiedStatutoryGround)

/-- B-1.1, s. 86.11.1. -/
def prepurchaseInspectionMandateRegulationAuthorized
    (verifiedEditionApplicability : Prop) (acquisitionOfCoveredBuilding certifiedBuildingInspectorRequired : Prop) : Prop :=
  verifiedEditionApplicability ∧ (acquisitionOfCoveredBuilding ∧ certifiedBuildingInspectorRequired)

/-- B-1.1, s. 86.12. -/
def inspectorCertificationRecognitionAvailable
    (verifiedEditionApplicability : Prop) (personOrBody recognizedForInspectorCertificationPurpose : Prop) : Prop :=
  verifiedEditionApplicability ∧ (personOrBody ∧ recognizedForInspectorCertificationPurpose)

end QuebecLaw.BuildingAct.Provisions083To164

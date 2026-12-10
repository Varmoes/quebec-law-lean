namespace QuebecLaw.BuildingAct.Provisions246To326

/-- B-1.1, s. 129.8. -/
def boardLicenceContinuityUnderMandate (verifiedApplicableVersion : Prop)
    (licenceIssuedByBoard expiredOrCorporationAmendedSuspendedOrCancelled remainsInForce : Prop) : Prop :=
  verifiedApplicableVersion ∧ (licenceIssuedByBoard ∧ ¬ expiredOrCorporationAmendedSuspendedOrCancelled → remainsInForce)

/-- B-1.1, s. 129.9. -/
def mandataryRegulationApprovalDuty (verifiedApplicableVersion : Prop)
    (regulationMadeByMandatary submittedForGovernmentApproval : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regulationMadeByMandatary → submittedForGovernmentApproval)

/-- B-1.1, s. 129.10. -/
def mandateAccountingAndExclusiveUse (verifiedApplicableVersion : Prop)
    (separateAccounts mandateCollectionsUsedOnlyForMandateActivity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (separateAccounts ∧ mandateCollectionsUsedOnlyForMandateActivity)

/-- B-1.1, s. 129.11. -/
def ministerialMeetingObserverDesignation (verifiedApplicableVersion : Prop)
    (designatedByMinister participationUnderDesignatedTerms entitledToVote : Prop) : Prop :=
  verifiedApplicableVersion ∧ (designatedByMinister ∧ participationUnderDesignatedTerms ∧ ¬ entitledToVote)

/-- B-1.1, s. 129.11.1. -/
def mandataryTribunalFundContributionDuty (verifiedApplicableVersion : Prop)
    (expenseArisesFromCoveredRuling proceedsUnderGovernmentContributionTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expenseArisesFromCoveredRuling → proceedsUnderGovernmentContributionTerms)

/-- B-1.1, s. 129.12. -/
def mandataryVerifierAccessGate (verifiedApplicableVersion : Prop)
    (personDesignatedByMinister verificationRelatesToTransmittedDocumentsOrInformation
      reasonableGroundsActivitiesByOrForMandatary reasonableTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (personDesignatedByMinister ∧ verificationRelatesToTransmittedDocumentsOrInformation ∧
    reasonableGroundsActivitiesByOrForMandatary ∧ reasonableTime)

/-- B-1.1, s. 129.13. -/
def mandataryVerifierGoodFaithImmunity (verifiedApplicableVersion : Prop)
    (verifier actsInFunctions goodFaith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifier ∧ actsInFunctions ∧ goodFaith)

/-- B-1.1, s. 129.14. -/
def mandataryVerifierCredentialDuty (verifiedApplicableVersion : Prop)
    (requested identifiedSelf producedMinisterSignedProof : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requested → identifiedSelf ∧ producedMinisterSignedProof)

/-- B-1.1, s. 129.15. -/
def mandataryVerifierObstructionBar (verifiedApplicableVersion : Prop)
    (verifierExercisingFunctions hindered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifierExercisingFunctions → ¬ hindered)

/-- B-1.1, s. 129.16. -/
def mandataryInquiryDesignation (verifiedApplicableVersion : Prop)
    (ministerDesignatesInvestigator matterConcernsCorporationOperationsAdministrationOrDirectorsInMandate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerDesignatesInvestigator ∧ matterConcernsCorporationOperationsAdministrationOrDirectorsInMandate)

/-- B-1.1, s. 129.17. -/
def mandataryCorrectiveActionScope (verifiedApplicableVersion : Prop)
    (verificationOrInquiryUnderListedProvisions orderCorrectiveActionBySpecifiedTime acceptVoluntaryCorrectiveUndertaking : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verificationOrInquiryUnderListedProvisions ∧ (orderCorrectiveActionBySpecifiedTime ∨ acceptVoluntaryCorrectiveUndertaking))

/-- B-1.1, s. 129.18. -/
def mandateRevocationEffectiveDate (verifiedApplicableVersion : Prop)
    (governmentDecisionDateSet effectiveDate : Nat) (promptCommunicationToCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (effectiveDate = governmentDecisionDateSet ∧ promptCommunicationToCorporation)

/-- B-1.1, s. 129.19. -/
def mandateRevocationContinuationOfMatters (verifiedApplicableVersion : Prop)
    (revocationEffective pendingMandateMatter boardContinuesWithoutFurtherFormality : Prop) : Prop :=
  verifiedApplicableVersion ∧ (revocationEffective ∧ pendingMandateMatter → boardContinuesWithoutFurtherFormality)

/-- B-1.1, s. 130. -/
def boardPrimaryOfficerDelegationGate (verifiedApplicableVersion : Prop)
    (writtenInstrument specifiesScope eligiblePrimaryOfficer excludedStatutoryFunction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writtenInstrument ∧ specifiesScope ∧ eligiblePrimaryOfficer ∧ ¬ excludedStatutoryFunction)

/-- B-1.1, s. 132. -/
def localMunicipalDelegationGate (verifiedApplicableVersion : Prop)
    (writtenAgreement withinMunicipalTerritory specifiedScope coveredStatutoryPowers : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writtenAgreement ∧ withinMunicipalTerritory ∧ specifiedScope ∧ coveredStatutoryPowers)

/-- B-1.1, s. 133. -/
def municipalDelegationSecondaryAgreementGate (verifiedApplicableVersion : Prop)
    (delegatedMunicipality boardConsents writtenAgreement coveredPublicCounterparty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (delegatedMunicipality ∧ boardConsents ∧ writtenAgreement ∧ coveredPublicCounterparty)

/-- B-1.1, s. 134. -/
def municipalPermitBylawGate (verifiedApplicableVersion : Prop)
    (municipalityHasAgreement adoptedBylaw coveredPermitOrOccupancyCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (municipalityHasAgreement ∧ adoptedBylaw ∧ coveredPermitOrOccupancyCertificate)

/-- B-1.1, s. 135. -/
def municipalDelegationTermsDuty (verifiedApplicableVersion : Prop)
    (municipalDelegation termsAndConditionsInAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (municipalDelegation → termsAndConditionsInAgreement)

/-- B-1.1, s. 136. -/
def municipalDelegationCommencementGate (verifiedApplicableVersion : Prop)
    (ministerApproved gazetteNoticePublished atLeastTenthDayOrLaterStatedDateReached : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerApproved ∧ gazetteNoticePublished ∧ atLeastTenthDayOrLaterStatedDateReached)

/-- B-1.1, s. 137. -/
def municipalUnsafeBuildingPowersPreserved (verifiedApplicableVersion : Prop)
    (otherActConfersSpecifiedUnsafeBuildingPowers impairedByDelegationDivision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherActConfersSpecifiedUnsafeBuildingPowers → ¬ impairedByDelegationDivision)

/-- B-1.1, s. 138. -/
def municipalDifferentMeasuresGate (verifiedApplicableVersion : Prop)
    (withinAgreementScope authorizedConsistentlyWithSection128 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinAgreementScope ∧ authorizedConsistentlyWithSection128)

/-- B-1.1, s. 139. -/
def boardDelegatedResponsibilityVerification (verifiedApplicableVersion : Prop)
    (boardChecksExerciseOfDelegatedResponsibility entrustedCheckToPersonOrAgency : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardChecksExerciseOfDelegatedResponsibility ∨ entrustedCheckToPersonOrAgency)

/-- B-1.1, s. 140.1. -/
def boardMinutesAuthenticityGate (verifiedApplicableVersion : Prop)
    (boardApprovedMinutes certifiedByAuthorizedPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardApprovedMinutes ∧ certifiedByAuthorizedPerson)

/-- B-1.1, s. 141. -/
def bindingBoardWritingSignatureGate (verifiedApplicableVersion : Prop)
    (writingBindsOrAttributedToBoard signedByAuthorizedPersonWithinScope : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writingBindsOrAttributedToBoard → signedByAuthorizedPersonWithinScope)

/-- B-1.1, s. 142. -/
def facsimileSignatureForceGate (verifiedApplicableVersion : Prop)
    (facsimileAllowedUnderBoardConditions countersignedByAuthorizedPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (facsimileAllowedUnderBoardConditions ∧ countersignedByAuthorizedPerson)

/-- B-1.1, s. 142.1. -/
def boardDocumentRegisterDuty (verifiedApplicableVersion : Prop)
    (boardKeepsRegister includesCoveredLicensingPermittingCertificationAndRecognitionRecords : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardKeepsRegister ∧ includesCoveredLicensingPermittingCertificationAndRecognitionRecords)

/-- B-1.1, s. 143. -/
def boardDocumentSelfProof (verifiedApplicableVersion : Prop)
    (boardIssuedOrKeptDocumentOrCopy signedOrCertifiedTrueBySection141Person : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardIssuedOrKeptDocumentOrCopy ∧ signedOrCertifiedTrueBySection141Person)

/-- B-1.1, s. 143.1. -/
def computerizedTransmissionAuthorizationGate (verifiedApplicableVersion : Prop)
    (boardAuthorized coveredSubmissionToDesignatedRecipient : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardAuthorized ∧ coveredSubmissionToDesignatedRecipient)

/-- B-1.1, s. 143.2. -/
def computerizedRecordTranscriptProofGate (verifiedApplicableVersion : Prop)
    (intelligibleWrittenTranscriptOfCoveredStoredData properlyCertified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (intelligibleWrittenTranscriptOfCoveredStoredData ∧ properlyCertified)

/-- B-1.1, s. 144. -/
def boardMemberSolvencyAccessRestriction (verifiedApplicableVersion : Prop)
    (boardMember chiefExecutive accessesContractorOrOwnerBuilderSolvency : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardMember ∧ ¬ chiefExecutive → ¬ accessesContractorOrOwnerBuilderSolvency)

/-- B-1.1, s. 145. -/
def buildingOfficialGoodFaithImmunityGate (verifiedApplicableVersion : Prop)
    (coveredEntityOrPerson officialActInPerformanceOfDuty goodFaith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntityOrPerson ∧ officialActInPerformanceOfDuty ∧ goodFaith)

/-- B-1.1, s. 146. -/
def judicialReviewOrInjunctionRestriction (verifiedApplicableVersion : Prop)
    (proceedingAgainstBoardInOfficialCapacity jurisdictionQuestion restrictedProceeding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (proceedingAgainstBoardInOfficialCapacity ∧ ¬ jurisdictionQuestion → ¬ restrictedProceeding)

/-- B-1.1, s. 147. -/
def boardAnnualReportingDuty (verifiedApplicableVersion : Prop)
    (sentPriorFiscalYearFinancialStatementsAndManagementReport ministerReceived : Prop) (filingMonthDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sentPriorFiscalYearFinancialStatementsAndManagementReport ∧ ministerReceived ∧ filingMonthDay ≤ 731)

/-- B-1.1, s. 148. -/
def ministerRequiredActivityInformationDuty (verifiedApplicableVersion : Prop)
    (ministerRequestedParticularsOfActivities boardProvidedParticulars : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerRequestedParticularsOfActivities → boardProvidedParticulars)

/-- B-1.1, s. 149. -/
def boardAuditDuty (verifiedApplicableVersion : Prop)
    (annualAudit auditedWheneverGovernmentOrders auditReportAccompaniesPrescribedDocuments : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annualAudit ∧ auditedWheneverGovernmentOrders ∧ auditReportAccompaniesPrescribedDocuments)

/-- B-1.1, s. 150. -/
def boardRevenueFinancingDuty (verifiedApplicableVersion : Prop)
    (activitiesFinancedWithCollectedRevenue : Prop) : Prop :=
  verifiedApplicableVersion ∧ (activitiesFinancedWithCollectedRevenue)

/-- B-1.1, s. 151. -/
def boardLicenceFeeCollectionDuty (verifiedApplicableVersion : Prop)
    (coveredLicenceIssueAmendmentOrMaintenanceFee collectedByBoard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredLicenceIssueAmendmentOrMaintenanceFee → collectedByBoard)

/-- B-1.1, s. 152. -/
def boardCollectedAmountsAssetTreatment (verifiedApplicableVersion : Prop)
    (sumCollectedOrRecoveredByBoardUnderAct boardAsset : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sumCollectedOrRecoveredByBoardUnderAct → boardAsset)

/-- B-1.1, s. 152.1. -/
def boardTribunalFundContributionDuty (verifiedApplicableVersion : Prop)
    (expenseFromTribunalProceedingUnderAct excludedMandataryCase contributionUnderGovernmentTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expenseFromTribunalProceedingUnderAct ∧ ¬ excludedMandataryCase → contributionUnderGovernmentTerms)

/-- B-1.1, s. 153. -/
def boardAnnualLevyDuty (verifiedApplicableVersion : Prop)
    (boardSetsAnnualLevyOnCoveredPayers : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardSetsAnnualLevyOnCoveredPayers)

/-- B-1.1, s. 155. -/
def boardClaimInterestRules (verifiedApplicableVersion : Prop)
    (appliesSection28TaxRateFromDueDate countsPartialMonthAsFull capitalizesMonthly : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesSection28TaxRateFromDueDate ∧ countsPartialMonthAsFull ∧ capitalizesMonthly)

/-- B-1.1, s. 155.1. -/
def boardBorrowingLimitGate (verifiedApplicableVersion : Prop)
    (loanWouldExceedGovernmentOutstandingLoanLimit governmentAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (loanWouldExceedGovernmentOutstandingLoanLimit → governmentAuthorized)

/-- B-1.1, s. 155.2. -/
def governmentBoardFinancingPower (verifiedApplicableVersion : Prop)
    (guaranteesBoardObligationsOrLoanPayments authorizesNecessaryFinanceAdvance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (guaranteesBoardObligationsOrLoanPayments ∨ authorizesNecessaryFinanceAdvance)

/-- B-1.1, s. 159. -/
def boardFiscalYearEnd (verifiedApplicableVersion : Prop)
    (monthDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (monthDay = 331)

/-- B-1.1, s. 159.1. -/
def boardPenaltyFrameworkDuty (verifiedApplicableVersion : Prop)
    (developsGeneralPenaltyFramework makesFrameworkPublic : Prop) : Prop :=
  verifiedApplicableVersion ∧ (developsGeneralPenaltyFramework ∧ makesFrameworkPublic)

/-- B-1.1, s. 159.2. -/
def boardAdministrativePenaltyPowerGate (verifiedApplicableVersion : Prop)
    (failureToComplyWithActOrRegulations applicableStatutoryCaseAndConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (failureToComplyWithActOrRegulations ∧ applicableStatutoryCaseAndConditions)

/-- B-1.1, s. 159.3. -/
def buildingPenaltyTierThree (verifiedApplicableVersion : Prop)
    (coveredSection159Point3Breach : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredSection159Point3Breach ∧ dollars = (if naturalPerson then 500 else 1500))

/-- B-1.1, s. 159.4. -/
def buildingPenaltyTierFour (verifiedApplicableVersion : Prop)
    (coveredSection159Point4Breach : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredSection159Point4Breach ∧ dollars = (if naturalPerson then 1000 else 5000))

/-- B-1.1, s. 159.5. -/
def buildingPenaltyTierFive (verifiedApplicableVersion : Prop)
    (coveredSection159Point5Breach : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredSection159Point5Breach ∧ dollars = (if naturalPerson then 3000 else 7500))

/-- B-1.1, s. 159.6. -/
def buildingPenaltyTierSix (verifiedApplicableVersion : Prop)
    (coveredSection159Point6Breach : Prop) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredSection159Point6Breach ∧ dollars = (if naturalPerson then 5000 else 10000))

/-- B-1.1, s. 159.7. -/
def boardRegulatedPenaltyCap (verifiedApplicableVersion : Prop)
    (naturalPerson : Bool) (dollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (dollars ≤ (if naturalPerson then 5000 else 10000))

/-- B-1.1, s. 159.8. -/
def buildingPenaltyPriorOffenceStatementBar (verifiedApplicableVersion : Prop)
    (samePersonOrPartnership previouslyServedStatement sameProvision sameDay sameFacts penaltyImposed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (samePersonOrPartnership ∧ previouslyServedStatement ∧ sameProvision ∧ sameDay ∧ sameFacts → ¬ penaltyImposed)

/-- B-1.1, s. 159.9. -/
def buildingPenaltyNoAccumulation (verifiedApplicableVersion : Prop)
    (samePersonOrPartnership sameProvision sameDay sameFacts : Prop) (penaltyCount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (samePersonOrPartnership ∧ sameProvision ∧ sameDay ∧ sameFacts → penaltyCount ≤ 1)

/-- B-1.1, s. 159.10. -/
def buildingPenaltyContinuingBreachCount (verifiedApplicableVersion : Prop)
    (coveredContinuingBreach : Prop) (days failures : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredContinuingBreach ∧ 1 < days → failures = days)

/-- B-1.1, s. 159.11. -/
def buildingPenaltyPriorNoticeDuty (verifiedApplicableVersion : Prop)
    (beforePenalty notifiedCoveredPersonOrPartnership outlinesDefaultAndOpportunityForObservations urgesRemedy warnsOfPenaltyOrProceedings : Prop) : Prop :=
  verifiedApplicableVersion ∧ (beforePenalty → notifiedCoveredPersonOrPartnership ∧ outlinesDefaultAndOpportunityForObservations ∧ urgesRemedy ∧ warnsOfPenaltyOrProceedings)

/-- B-1.1, s. 159.12. -/
def buildingPenaltyPrescriptionGate (verifiedApplicableVersion : Prop)
    (withinTwoYearsOfBreachAscertainment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinTwoYearsOfBreachAscertainment)

/-- B-1.1, s. 159.13. -/
def buildingPenaltyNoticeOfClaim (verifiedApplicableVersion : Prop)
    (noticeOfClaimNotified moreThanOneDebtor debtorsSolidarilyLiable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noticeOfClaimNotified ∧ (moreThanOneDebtor → debtorsSolidarilyLiable))

/-- B-1.1, s. 159.14. -/
def buildingPenaltyInternalReviewGate (verifiedApplicableVersion : Prop)
    (penaltyImposed writtenReviewApplicationToBoard : Prop) (daysAfterNoticeOfClaim : Nat) : Prop :=
  verifiedApplicableVersion ∧ (penaltyImposed ∧ writtenReviewApplicationToBoard ∧ daysAfterNoticeOfClaim ≤ 30)

/-- B-1.1, s. 159.15. -/
def buildingPenaltyReviewParticipationDuty (verifiedApplicableVersion : Prop)
    (reviewDecision opportunityForObservationsAndApplicableDocuments : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reviewDecision → opportunityForObservationsAndApplicableDocuments)

/-- B-1.1, s. 159.16. -/
def buildingPenaltyReviewLateInterestPause (verifiedApplicableVersion : Prop)
    (reviewDecisionStillPending thirtyDaysExpiredFromApplicableStart interestStops : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reviewDecisionStillPending ∧ thirtyDaysExpiredFromApplicableStart → interestStops)

/-- B-1.1, s. 159.17. -/
def buildingPenaltyTribunalContestationGate (verifiedApplicableVersion : Prop)
    (affectedPersonOrPartnership reviewConfirmsPenalty : Prop) (daysAfterNotification : Nat) : Prop :=
  verifiedApplicableVersion ∧ (affectedPersonOrPartnership ∧ reviewConfirmsPenalty ∧ daysAfterNotification ≤ 30)

/-- B-1.1, s. 159.18. -/
def buildingPenaltyOfficerLiabilityGate (verifiedApplicableVersion : Prop)
    (legalPersonOrPartnershipPaymentDefault coveredOfficer establishesDueCareAndDiligence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (legalPersonOrPartnershipPaymentDefault ∧ coveredOfficer ∧ ¬ establishesDueCareAndDiligence)

/-- B-1.1, s. 159.19. -/
def buildingPenaltyLegalHypothec (verifiedApplicableVersion : Prop)
    (penaltyOwing securedByHypothecOnDebtorMovablesAndImmovables : Prop) : Prop :=
  verifiedApplicableVersion ∧ (penaltyOwing → securedByHypothecOnDebtorMovablesAndImmovables)

/-- B-1.1, s. 159.20. -/
def buildingPenaltyPaymentAgreementNonAdmission (verifiedApplicableVersion : Prop)
    (agreementOrPayment treatedAsAdmissionForOtherPenaltyOrPenalProceeding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementOrPayment → ¬ treatedAsAdmissionForOtherPenaltyOrPenalProceeding)

/-- B-1.1, s. 159.21. -/
def buildingPenaltyRecoveryCertificateGate (verifiedApplicableVersion : Prop)
    (amountNotFullyPaid agreementNotAdheredTo decisionIsFinal boardBelievesDebtorEvadesPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((amountNotFullyPaid ∨ agreementNotAdheredTo) ∧ (decisionIsFinal ∨ boardBelievesDebtorEvadesPayment))

/-- B-1.1, s. 159.22. -/
def buildingPenaltyRefundWithholdingGate (verifiedApplicableVersion : Prop)
    (recoveryCertificateIssued revenueMinisterOwesRefund section31ConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recoveryCertificateIssued ∧ revenueMinisterOwesRefund ∧ section31ConditionsMet)

/-- B-1.1, s. 159.23. -/
def buildingPenaltyCourtFilingEffect (verifiedApplicableVersion : Prop)
    (certificateAndFinalDecisionCopyFiledInCompetentCourt decisionEnforceableAsFinalJudgment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (certificateAndFinalDecisionCopyFiledInCompetentCourt → decisionEnforceableAsFinalJudgment)

/-- B-1.1, s. 159.24. -/
def buildingPenaltyRecoveryChargeDuty (verifiedApplicableVersion : Prop)
    (prescribedCaseAndConditions debtorPaysPrescribedAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribedCaseAndConditions → debtorPaysPrescribedAmount)

/-- B-1.1, s. 159.25. -/
def buildingPenaltyRecoveryDelegationGate (verifiedApplicableVersion : Prop)
    (delegationByAgreement toGovernmentDepartmentOrBody relatesToChapterDebtRecovery : Prop) : Prop :=
  verifiedApplicableVersion ∧ (delegationByAgreement ∧ toGovernmentDepartmentOrBody ∧ relatesToChapterDebtRecovery)

/-- B-1.1, s. 159.26. -/
def buildingPenaltyRegisterDuty (verifiedApplicableVersion : Prop)
    (publicRegisterKept includesPrescribedPenaltyInformation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicRegisterKept ∧ includesPrescribedPenaltyInformation)

/-- B-1.1, s. 160. -/
def buildingRulingReviewGate (verifiedApplicableVersion : Prop)
    (interestedPerson rulingByCoveredBody noTribunalProceeding coveredEnumeratedRulingOrLicenceDecision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interestedPerson ∧ rulingByCoveredBody ∧ noTribunalProceeding ∧ coveredEnumeratedRulingOrLicenceDecision)

/-- B-1.1, s. 161. -/
def buildingRulingReviewDeadlineGate (verifiedApplicableVersion : Prop)
    (submittedToRelevantBody : Prop) (daysFromRulingDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (submittedToRelevantBody ∧ daysFromRulingDate ≤ 30)

/-- B-1.1, s. 162. -/
def buildingRulingReviewObservationDuty (verifiedApplicableVersion : Prop)
    (coveredReviewDecision beforeDecisionOpportunityForInterestedPartyObservations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredReviewDecision → beforeDecisionOpportunityForInterestedPartyObservations)

end QuebecLaw.BuildingAct.Provisions246To326

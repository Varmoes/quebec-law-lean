namespace QuebecLaw.ResidentialGuarantee.Provisions031To060

/-- B-1.1, r. 8, s. 28. -/
def outstandingBalanceSetAsideCompliant
    (verifiedEditionApplicability : Prop) (managerCompletesOrCorrectsBuildingWork keptByFinancialInstitution paidIntoQualifyingTrustAccount : Prop) : Prop :=
  verifiedEditionApplicability ∧ (managerCompletesOrCorrectsBuildingWork → (keptByFinancialInstitution ∨ paidIntoQualifyingTrustAccount))

/-- B-1.1, r. 8, s. 29. -/
def normalMaterialsOrForceMajeureExclusionApplies
    (verifiedEditionApplicability : Prop) (classifiedParagraphTwoOrFive contractorFailedApplicableStandardOrAcceptedPractice : Prop) : Prop :=
  verifiedEditionApplicability ∧ (classifiedParagraphTwoOrFive ∧ ¬ contractorFailedApplicableStandardOrAcceptedPractice)

/-- B-1.1, r. 8, s. 30. -/
def coownershipPartialPaymentCapCompliant (verifiedEditionApplicability : Prop) (paymentDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (paymentDollars ≤ 50000)

/-- B-1.1, r. 8, s. 31. -/
def initiallyUnallocatedPrivatePortionCoverage
    (verifiedEditionApplicability : Prop) (noBeneficiaryAtEndOfCommonWork : Prop) (monthsFromCompletionToAcceptance : Nat) : Prop :=
  verifiedEditionApplicability ∧ (noBeneficiaryAtEndOfCommonWork ∧ monthsFromCompletionToAcceptance ≤ 24)

/-- B-1.1, r. 8, s. 32. -/
def subsequentPurchaserGuaranteeApplies (verifiedEditionApplicability : Prop) (subsequentPurchaser termRemaining : Prop) : Prop :=
  verifiedEditionApplicability ∧ (subsequentPurchaser ∧ termRemaining)

/-- B-1.1, r. 8, s. 33. -/
def knownBeneficiaryPrivatePortionInspectionCompliant
    (verifiedEditionApplicability : Prop) (beforeAcceptance contractorAndBeneficiaryInspectedTogether usedManagerChecklist : Prop) : Prop :=
  verifiedEditionApplicability ∧ (beforeAcceptance ∧ contractorAndBeneficiaryInspectedTogether ∧ usedManagerChecklist)

/-- B-1.1, r. 8, s. 33.1. -/
def section26InitialExpenseClaimTimely
    (verifiedEditionApplicability : Prop) (writtenToContractor copiedToManager vouchersEnclosed : Prop) (monthsAfterAcceptance : Nat) : Prop :=
  verifiedEditionApplicability ∧ (writtenToContractor ∧ copiedToManager ∧ vouchersEnclosed ∧ monthsAfterAcceptance ≤ 6)

/-- B-1.1, r. 8, s. 34. -/
def section27EscalationStageCompliant
    (verifiedEditionApplicability : Prop) (unsatisfactoryOrNoContractorIntervention writtenEscalationToManager : Prop) (daysFromSendingInitialNotice feeDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (unsatisfactoryOrNoContractorIntervention ∧
    writtenEscalationToManager ∧ 15 ≤ daysFromSendingInitialNotice ∧ feeDollars = 100)

/-- B-1.1, r. 8, s. 35. -/
def guaranteeArbitrationReferralTimely
    (verifiedEditionApplicability timelyJointMediationReferral registeredManagerDecisionReceived
      registeredMediationFailureNoticeReceived : Prop)
    (daysAfterApplicableRegisteredNotice : Nat) : Prop :=
  verifiedEditionApplicability ∧ daysAfterApplicableRegisteredNotice ≤ 30 ∧
    ((¬ timelyJointMediationReferral ∧ registeredManagerDecisionReceived) ∨
      (timelyJointMediationReferral ∧ registeredMediationFailureNoticeReceived))

/-- B-1.1, r. 8, s. 35.1. -/
def beneficiaryLatenessCannotBeOpposed
    (verifiedEditionApplicability : Prop) (omittedSpecifiedObligation noEffectShown moreThanOneYearExpired inducedByRepresentations : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inducedByRepresentations ∨ (omittedSpecifiedObligation ∧
    ¬ noEffectShown ∧ ¬ moreThanOneYearExpired))

/-- B-1.1, r. 8, s. 36. -/
def arbitralDecisionBindsParties (verifiedEditionApplicability : Prop) (arbitratorRenderedDecision : Prop) : Prop :=
  verifiedEditionApplicability ∧ (arbitratorRenderedDecision)

/-- B-1.1, r. 8, s. 37. -/
def contractorInitiatedArbitrationFeesSplitEqually
    (verifiedEditionApplicability : Prop) (contractorApplicant managerAndContractorShareEqually : Prop) : Prop :=
  verifiedEditionApplicability ∧ (contractorApplicant ∧ managerAndContractorShareEqually)

/-- B-1.1, r. 8, s. 38. -/
def successfulApplicantExpertFeesAssessmentRequired
    (verifiedEditionApplicability : Prop) (applicantWinsInWholeOrPart reasonableFeesForRelevantExpertReport : Prop) : Prop :=
  verifiedEditionApplicability ∧ (applicantWinsInWholeOrPart ∧ reasonableFeesForRelevantExpertReport)

/-- B-1.1, r. 8, s. 39. -/
def partyExpensesRemainWithParty (verifiedEditionApplicability : Prop) (ordinaryBeneficiaryContractorOrManagerExpenses : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ordinaryBeneficiaryContractorOrManagerExpenses)

/-- B-1.1, r. 8, s. 40. -/
def managerSubrogationWithinPayment
    (verifiedEditionApplicability : Prop) (coveredCompensationPaid : Prop) (paidDollars subrogatedDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (coveredCompensationPaid ∧ subrogatedDollars ≤ paidDollars)

/-- B-1.1, r. 8, s. 41. -/
def planManagerNonprofitConditionSatisfied
    (verifiedEditionApplicability : Prop) (nonprofitLegalPerson solePurposeManagesChapterVFinancialGuarantees : Prop) : Prop :=
  verifiedEditionApplicability ∧ (nonprofitLegalPerson ∧ solePurposeManagesChapterVFinancialGuarantees)

/-- B-1.1, r. 8, s. 42. -/
def planManagerCoreAuthorizationConditions
    (verifiedEditionApplicability : Prop) (noOfficerNameLending bankruptcyDischargeConditionSatisfied noWindingUpOrder : Prop) : Prop :=
  verifiedEditionApplicability ∧ (noOfficerNameLending ∧ bankruptcyDischargeConditionSatisfied ∧ noWindingUpOrder)

/-- B-1.1, r. 8, s. 42.1. -/
def planManagerBoardAppointmentCounts (verifiedEditionApplicability : Prop) (memberAppointees regulatorAppointees : Nat) : Prop :=
  verifiedEditionApplicability ∧ (memberAppointees = 6 ∧ regulatorAppointees = 7)

/-- B-1.1, r. 8, s. 42.2. -/
def managerInternalByLawApprovalSatisfied
    (verifiedEditionApplicability : Prop) (internalByLawAndAmendmentsApproved conflictProvisionsEquivalent committeeRulesIncluded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (internalByLawAndAmendmentsApproved ∧ conflictProvisionsEquivalent ∧ committeeRulesIncluded)

/-- B-1.1, r. 8, s. 42.3. -/
def managerDirectorCodeOfEthicsFiling
    (verifiedEditionApplicability : Prop) (filedWithBoard appliesToDirectors atOneYearAfterAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (filedWithBoard ∧ appliesToDirectors ∧ atOneYearAfterAuthorization)

/-- B-1.1, r. 8, s. 42.4. -/
def managerContinuingAuthorizationCompliance
    (verifiedEditionApplicability : Prop) (byLawChangesSubmitted maintainsAuthorizationConditions changedFiledDocumentsReported : Prop) : Prop :=
  verifiedEditionApplicability ∧ (byLawChangesSubmitted ∧ maintainsAuthorizationConditions ∧ changedFiledDocumentsReported)

/-- B-1.1, r. 8, s. 43. -/
def planManagerApplicationIdentityDisclosure
    (verifiedEditionApplicability : Prop) (headOfficeAndEntityDetailsSupplied coveredOfficerAndManagerDetailsSupplied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (headOfficeAndEntityDetailsSupplied ∧ coveredOfficerAndManagerDetailsSupplied)

/-- B-1.1, r. 8, s. 44. -/
def planManagerSeparateBusinessDutySatisfied
    (verifiedEditionApplicability : Prop) (managerOffersOtherChapterVGuarantees separatePlanManagement separateAccountsAndBankTransactions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (managerOffersOtherChapterVGuarantees → (separatePlanManagement ∧
    separateAccountsAndBankTransactions))

/-- B-1.1, r. 8, s. 45. -/
def planExpenseAccountingCompliant
    (verifiedEditionApplicability : Prop) (allocatedExpensesSeparatelyIdentified relatedPartyServiceCostsIdentified : Prop) : Prop :=
  verifiedEditionApplicability ∧ (allocatedExpensesSeparatelyIdentified ∧ relatedPartyServiceCostsIdentified)

/-- B-1.1, r. 8, s. 46. -/
def planProceedsCustodyCompliant
    (verifiedEditionApplicability : Prop) (section49RequirementsRespected separateBankAccount allowedInvestment : Prop) : Prop :=
  verifiedEditionApplicability ∧ (section49RequirementsRespected ∧ (separateBankAccount ∨ allowedInvestment))

/-- B-1.1, r. 8, s. 47. -/
def startupContributionMatches
    (verifiedEditionApplicability : Prop) (qualifyingAdditionalGuaranteeUndertaking : Bool) (contributionDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (contributionDollars = (if qualifyingAdditionalGuaranteeUndertaking then 7500000 else 8500000))

/-- B-1.1, r. 8, s. 48. -/
def managerAssetExcessMinimumSatisfied
    (verifiedEditionApplicability : Prop) (operationsFloor claimsAndReserveFloor : Nat) (netAssets : Int) : Prop :=
  verifiedEditionApplicability ∧ ((↑(max operationsFloor claimsAndReserveFloor) : Int) ≤ netAssets)

/-- B-1.1, r. 8, s. 49. -/
def planReserveAccountCompliant
    (verifiedEditionApplicability : Prop) (separateTrustAccount alwaysSufficientForApprovedPlanObligations : Prop) : Prop :=
  verifiedEditionApplicability ∧ (separateTrustAccount ∧ alwaysSufficientForApprovedPlanObligations)

/-- B-1.1, r. 8, s. 50. -/
def certificateAmountsAllocationsMatch
    (verifiedEditionApplicability : Prop) (certificateCollectionCents reserveDepositCents separateFundPaymentCents : Nat) : Prop :=
  verifiedEditionApplicability ∧ (5 * reserveDepositCents = 3 * certificateCollectionCents ∧ separateFundPaymentCents = 30000)

/-- B-1.1, r. 8, s. 51. -/
def reserveAccountDisbursementPurposePermitted
    (verifiedEditionApplicability : Prop) (qualifyingFundedCertificate enumeratedClaimOrRefundOrSettlementExpense : Prop) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingFundedCertificate ∧ enumeratedClaimOrRefundOrSettlementExpense)

end QuebecLaw.ResidentialGuarantee.Provisions031To060

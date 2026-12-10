namespace QuebecLaw.ResidentialGuarantee.Provisions061To089

/-- Section 54 minimum reserve percentage by complete years since certificate issue. -/
def minimumReservePercent : Nat → Nat
  | 0 => 95
  | 1 => 85
  | 2 => 75
  | 3 => 65
  | 4 => 50
  | 5 => 25
  | _ => 0

/-- B-1.1, r. 8, s. 52. Deposit agreement and five-year term ceiling. -/
def reserveDepositTermComplies (termYears : Nat) (reserveEntrustedAsDeposit
    termAndConditionsInAgreement : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (reserveEntrustedAsDeposit ∧ termAndConditionsInAgreement ∧
    termYears ≤ 5)

/-- B-1.1, r. 8, s. 53. Manager investment choice and trust-company execution, qualifying
    instruments, deposit limit and income frequency. -/
def chosenTrustCompanyInvestmentComplies (depositTermYears : Nat) (trustCompanyDepositary
    managerChoosesInvestments investedByTrustCompany eligibleDebtSecurity
    qualifyingFinancialInstitutionDeposit incomePaidAtLeastAnnually : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (trustCompanyDepositary ∧ managerChoosesInvestments ∧
    investedByTrustCompany ∧ (eligibleDebtSecurity ∨ (qualifyingFinancialInstitutionDeposit ∧
    depositTermYears ≤ 5)) ∧ incomePaidAtLeastAnnually)

/-- B-1.1, r. 8, s. 54. All seven certificate-age bands, with cross multiplication to retain exact
    percentages. -/
def fiscalYearEndReserveMeetsFloor (completedYears reserveBase reserveHeld : Nat)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (100 * reserveHeld ≥ reserveBase * minimumReservePercent
    completedYears)

/-- B-1.1, r. 8, s. 55. Characterizes covered reserve and assets as non-transferable and
    non-seizable. -/
def reserveProtectedFromTransferAndSeizure (reserveAccountOrCoveredAssets : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (reserveAccountOrCoveredAssets)

/-- B-1.1, r. 8, s. 56. Minimum reserve, supplemental reserve, outstanding claims and exclusion of
    guarantee fund. -/
def actuarialReserveCompositionComplies (minimumIncluded actuaryFindsMinimumInsufficient
    additionalReserveIncluded sufficientOutstandingClaimsProvision guaranteeFundExcluded : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (minimumIncluded ∧ (actuaryFindsMinimumInsufficient →
    additionalReserveIncluded) ∧ sufficientOutstandingClaimsProvision ∧ guaranteeFundExcluded)

/-- B-1.1, r. 8, s. 57. Top-up equal to positive actuarial shortfall. -/
def actuarialReserveTopUpComplies (actuarialReserve accountBalance depositAmount : Nat)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (accountBalance < actuarialReserve → depositAmount =
    actuarialReserve - accountBalance)

/-- B-1.1, r. 8, s. 58. Security amount and restoration or replacement after use. -/
def managerSecurityCoreComplies (securityDollars : Nat) (usedInWholeOrPart replenishedWithin30Days
    newSecurityFurnishedToBoard : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (securityDollars = 100000 ∧ (usedInWholeOrPart →
    replenishedWithin30Days ∨ newSecurityFurnishedToBoard))

/-- B-1.1, r. 8, s. 59. Examples of permitted security forms. -/
def listedSecurityFormAvailable (cash issuedOrGuaranteedDebtOfListedEntity : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (cash ∨ issuedOrGuaranteedDebtOfListedEntity)

/-- B-1.1, r. 8, s. 60. Three uses of Board-held security. -/
def boardSecurityUseWithinListedPurposes (beneficiaryCompensationAfterDefault
    reinsuringToProtectBeneficiaries provisionalManagementCostsAfterWithdrawal : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (beneficiaryCompensationAfterDefault ∨
    reinsuringToProtectBeneficiaries ∨ provisionalManagementCostsAfterWithdrawal)

/-- B-1.1, r. 8, s. 61. Continued conformity condition for withdrawal or substitution. -/
def securityInstrumentWithdrawalOrReplacementAllowed (coveredBondOrDebtSecurity
    securityRemainsCompliant : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredBondOrDebtSecurity ∧ securityRemainsCompliant)

/-- B-1.1, r. 8, s. 62. Continuing risk coverage and confirmation to the Board. -/
def continuingRiskCoverageComplies (insuranceOrEquivalentGuarantee
    coversObligationsThroughoutCertificateCoverage confirmationSentToBoard : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (insuranceOrEquivalentGuarantee ∧
    coversObligationsThroughoutCertificateCoverage ∧ confirmationSentToBoard)

/-- B-1.1, r. 8, s. 63. True copy filing and Board acceptance if coverage invoked to reduce
    contribution. -/
def contributionReductionCoverageComplies (insuranceOrGuaranteeInvokedToReduceContribution
    copyFiledWithBoard boardAcceptsCoverage : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (insuranceOrGuaranteeInvokedToReduceContribution →
    copyFiledWithBoard ∧ boardAcceptsCoverage)

/-- B-1.1, r. 8, s. 64. Deadline and selected required report components. -/
def annualReportCoreComplies (filedWithinFourMonths auditedFinancialStatements
    experienceDataWithBoardForm actuarialReportIncluded : Prop)  (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (filedWithinFourMonths ∧ auditedFinancialStatements ∧
    experienceDataWithBoardForm ∧ actuarialReportIncluded)

/-- B-1.1, r. 8, s. 64.1. Quarter-end 30-day deadlines. -/
def interimStatementsTimely (marchQuarterWithin30Days juneQuarterWithin30Days
    septemberQuarterWithin30Days decemberQuarterWithin30Days : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (marchQuarterWithin30Days ∧ juneQuarterWithin30Days ∧
    septemberQuarterWithin30Days ∧ decemberQuarterWithin30Days)

/-- B-1.1, r. 8, s. 65. Certified reserve shortfall and full pre-filing deposit. -/
def preFilingReserveTopUpComplies (certifiedAdequateAmount accumulatedReserve amountDeposited :
    Nat) (depositedBeforeFiling : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (accumulatedReserve < certifiedAdequateAmount →
    depositedBeforeFiling ∧ amountDeposited = certifiedAdequateAmount - accumulatedReserve)

/-- B-1.1, r. 8, s. 65.1. Binding listed management policies. -/
def applicableManagementPolicyBinding (listedPolicy boardOfDirectorsAdopted
    policyAppliesToPlanManagement : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (listedPolicy ∧ boardOfDirectorsAdopted ∧
    policyAppliesToPlanManagement)

/-- B-1.1, r. 8, s. 66. Shared requirements of membership and claim decisions. -/
def managerDecisionCoreComplies (coveredMembershipOrClaimDecision writtenDecision reasonsGiven
    decisionDateIncluded remediesAndTimeLimitsIncluded : Prop)  (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredMembershipOrClaimDecision → writtenDecision ∧
    reasonsGiven ∧ decisionDateIncluded ∧ remediesAndTimeLimitsIncluded)

/-- B-1.1, r. 8, s. 67. Prompt forwarding to arbitration body for covered disputes. -/
def arbitrationFileForwardingDutyComplies (coveredDecisionContested
    fileSentToArbitrationBodyWithoutDelay : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (coveredDecisionContested →
    fileSentToArbitrationBodyWithoutDelay)

/-- B-1.1, r. 8, s. 68. Inspection program approval and required considerations. -/
def inspectionProgramCoreComplies (programEstablished approvalObtained
    variousConstructionStepsIncluded experienceProjectNatureAndCategoriesConsidered : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (programEstablished ∧ approvalObtained ∧
    variousConstructionStepsIncluded ∧ experienceProjectNatureAndCategoriesConsidered)

/-- B-1.1, r. 8, s. 69. Board-approved checklist to each contractor by building class. -/
def preAcceptanceChecklistDutyComplies (allContractorsReceivedChecklist byBuildingClass
    boardApproved : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (allContractorsReceivedChecklist ∧ byBuildingClass ∧
    boardApproved)

/-- B-1.1, r. 8, s. 69.1. Send Board explanatory document upon registration application or as soon
    as beneficiary identified. -/
def beneficiaryExplanatoryDocumentDutyComplies (beneficiaryAppliedOrIsKnown
    sentBoardDocumentAtTrigger : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (beneficiaryAppliedOrIsKnown → sentBoardDocumentAtTrigger)

/-- B-1.1, r. 8, s. 70. Parallel immediate notifications to Board about licence concerns and
    contractor refusals. -/
def licensingNotificationsComply (informationQuestionsLicence immediateTransmission
    contractorRefusesDecisionOrAward immediateNoticeOfRefusal : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((informationQuestionsLicence → immediateTransmission) ∧
    (contractorRefusesDecisionOrAward → immediateNoticeOfRefusal))

/-- B-1.1, r. 8, s. 71. Training duty covers plan and resulting contract. -/
def contractorTrainingDutyComplies (contractorsTrainedOnPlan contractorsTrainedOnContract : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (contractorsTrainedOnPlan ∧ contractorsTrainedOnContract)

/-- B-1.1, r. 8, s. 72. Requested copy or extract and maximum fee. -/
def registerCopyFeeComplies (fee reproductionAndTransmissionCost : Nat) (copyOrExcerptRequested
    suppliedCopyOrExcerpt : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (copyOrExcerptRequested → suppliedCopyOrExcerpt ∧ fee ≤
    reproductionAndTransmissionCost)

/-- B-1.1, r. 8, s. 73. Beneficiary access on request. -/
def beneficiaryFileAccessDutyComplies (beneficiaryRequestsOwnBuildingFile accessProvided : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (beneficiaryRequestsOwnBuildingFile → accessProvided)

/-- B-1.1, r. 8, s. 74. Manager assumes covered obligations when contractor is absent or fails to
    intervene. -/
def managerAssumesCoveredObligation (contractorAbsent contractorFailsToIntervene
    obligationWithinApprovedPlan : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((contractorAbsent ∨ contractorFailsToIntervene) ∧
    obligationWithinApprovedPlan)

/-- B-1.1, r. 8, s. 74.1. Two compensation grounds. -/
def beneficiaryCompensationFundGround (exceptionalOrUnforeseenMajorClaimByBeneficiaries
    diligentJudiciousManager threatToRegulatoryFinancialCriteria
    financialInabilityToMeetPlanObligations provisionalManagerAppointed : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((exceptionalOrUnforeseenMajorClaimByBeneficiaries ∧
    diligentJudiciousManager ∧ threatToRegulatoryFinancialCriteria) ∨
    (financialInabilityToMeetPlanObligations ∧ provisionalManagerAppointed))

/-- B-1.1, r. 8, s. 74.2. Certificate contribution component. -/
def guaranteeFundCertificateComponent (dollars : Nat) (collectedUnder50ForCertificate : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (collectedUnder50ForCertificate ∧ dollars = 300)

/-- B-1.1, r. 8, s. 74.3. Quarterly remittances and certificate details. -/
def quarterlyRemittanceDutyComplies (allCollectedAmountsSentToBoardQuarterly
    certificateDetailSentToBoardQuarterly : Prop)  (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (allCollectedAmountsSentToBoardQuarterly ∧
    certificateDetailSentToBoardQuarterly)

end QuebecLaw.ResidentialGuarantee.Provisions061To089

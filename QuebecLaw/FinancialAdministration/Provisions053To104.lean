namespace QuebecLaw.FinancialAdministration.Provisions053To104

/-- A-6.001, s. 45.1. -/
def policyDirectionsProposedJointly
    (financeMinisterDevelops treasuryChairDevelops jointlyProposedToTreasuryBoard : Prop) : Prop :=
  financeMinisterDevelops ∧ treasuryChairDevelops ∧ jointlyProposedToTreasuryBoard

/-- A-6.001, s. 45.2. -/
def directionsForwardingSatisfied
    (treasuryBoardApproved forwardedToResponsibleMinisters onwardToBodies annualBudgetDirectivesAppended : Prop) : Prop :=
  treasuryBoardApproved ∧
    forwardedToResponsibleMinisters ∧ onwardToBodies ∧ annualBudgetDirectivesAppended

/-- A-6.001, s. 45.3. -/
def budgetAdopterQualified (boardExists boardAdopts seniorOfficerAdopts : Prop) : Prop :=
  (boardExists ∧ boardAdopts) ∨ (¬ boardExists ∧ seniorOfficerAdopts)

/-- A-6.001, s. 45.4. -/
def ministerMayRequireBudgetCorrection
    (underResponsibility inconsistentWithApplicableDirections : Prop) : Prop :=
  underResponsibility ∧ inconsistentWithApplicableDirections

/-- A-6.001, s. 45.5. -/
def estimatesSubmissionSatisfied
    (chairCollectsAndForwardsToFinance jointApprovalRequest boardApproved submittedToGovernment : Prop) : Prop :=
  chairCollectsAndForwardsToFinance ∧ jointApprovalRequest ∧ boardApproved ∧ submittedToGovernment

/-- A-6.001, s. 45.6. -/
def requiredAnnualBudgetAmendmentSatisfied
    (amendmentNecessary authorizedOfficerAmends submittedToResponsibleMinister : Prop) : Prop :=
  amendmentNecessary → authorizedOfficerAmends ∧ submittedToResponsibleMinister

/-- A-6.001, s. 45.7. -/
def correctiveMeasuresMayBeRequired
    (underMinisterResponsibility anticipatedAnnualBudgetNoncompliance : Prop) : Prop :=
  underMinisterResponsibility ∧ anticipatedAnnualBudgetNoncompliance

/-- A-6.001, s. 45.8. -/
def budgetDirectionsChapterExcluded (notBudgetFunded estimatesInSpecialFundsBudget : Prop) : Prop :=
  notBudgetFunded ∧ estimatesInSpecialFundsBudget

/-- A-6.001, s. 46. -/
def publicAdministrationSectionExcludedForFund
    (specialFundDebit coveredEntity fromChapterIV : Prop) (sectionNumber : Nat) : Prop :=
  specialFundDebit ∧
    coveredEntity ∧ fromChapterIV ∧ sectionNumber ≠ 44 ∧ sectionNumber ≠ 51 ∧ sectionNumber ≠ 52 ∧ sectionNumber ≠ 57

/-- A-6.001, s. 47. -/
def specialFundsBudgetSubmissionSatisfied
    (financeMinisterSubmitsToGovernment jointlyWithTreasuryChair : Prop) : Prop :=
  financeMinisterSubmitsToGovernment ∧ jointlyWithTreasuryChair

/-- A-6.001, s. 48. -/
def specialFundEstimatesApprovalProcess
    (submittedToParliament attachedToAssemblyEstimates : Prop) : Prop :=
  submittedToParliament ∧ attachedToAssemblyEstimates

/-- A-6.001, s. 49. -/
def specialFundWithdrawalGate
    (estimatesApproved responsibleActor creditedMoney forFundPurpose : Prop) : Prop :=
  estimatesApproved ∧ responsibleActor ∧ creditedMoney ∧ forFundPurpose

/-- A-6.001, s. 50. -/
def withdrawalFiscalYearAllowed (approvedFiscalYear currentFiscalYear : Nat) : Prop :=
  approvedFiscalYear = currentFiscalYear

/-- A-6.001, s. 51. -/
def specialFundAccountsCompliant (booksKept commitmentsRecorded separateRecords : Prop) : Prop :=
  booksKept ∧ commitmentsRecorded ∧ separateRecords

/-- A-6.001, s. 52. -/
def excessForNextFiscalYear (actual approved : Nat) : Nat :=
  actual - approved

/-- A-6.001, s. 53. -/
def specialFundBorrowingAvailable
    (responsibleIssuer fundsCreditedToFinancingFund borrowsFromFinanceMinister : Prop) : Prop :=
  responsibleIssuer ∧ fundsCreditedToFinancingFund ∧ borrowsFromFinanceMinister

/-- A-6.001, s. 54. -/
def advanceBetweenFundsAllowed
    (generalToSpecial : Bool) (governmentAuthorized governmentConditions fundsNotNeeded ministerConditions : Prop) : Prop :=
  if generalToSpecial then governmentAuthorized ∧
    governmentConditions else fundsNotNeeded ∧ ministerConditions

/-- A-6.001, s. 55. -/
def specialFundEmploymentCostsChargeable
    (staffAssignedUnderPublicServiceAct workRelatedToFund employmentCost : Prop) : Prop :=
  staffAssignedUnderPublicServiceAct ∧ workRelatedToFund ∧ employmentCost

/-- A-6.001, s. 56. -/
def fundGovernanceSettings
    (governmentDeterminesEligibleActivitiesAndCosts treasuryBoardDeterminesManagement : Prop) : Prop :=
  governmentDeterminesEligibleActivitiesAndCosts ∧ treasuryBoardDeterminesManagement

/-- A-6.001, s. 61. -/
def governmentBorrowingAuthorized (ministerEffects governmentAuthorizes : Prop) : Prop :=
  ministerEffects ∧ governmentAuthorizes

/-- A-6.001, s. 62. -/
def borrowingTermsSetByGovernment (governmentDeterminesTermsConsideredNecessary : Prop) : Prop :=
  governmentDeterminesTermsConsideredNecessary

/-- A-6.001, s. 63. -/
def borrowingWithinPlan
    (authorizedPlan conformsToCharacteristics : Prop) (totalBorrowings limit : Nat) : Prop :=
  authorizedPlan ∧ conformsToCharacteristics ∧ totalBorrowings ≤ limit

/-- A-6.001, s. 63.1. -/
def securityFormAllowed (certificated uncertificated : Prop) : Prop :=
  certificated ∨ uncertificated

/-- A-6.001, s. 63.2. -/
def securityConversionAuthorized
    (governmentDetermines formerlyCertificated mannerSpecifiedFollowed : Prop) : Prop :=
  governmentDetermines ∧ formerlyCertificated ∧ mannerSpecifiedFollowed

/-- A-6.001, s. 64. -/
def sinkingFundWithdrawalGate (governmentAuthorizes paidIntoSinkingFund : Prop) : Prop :=
  governmentAuthorizes ∧ paidIntoSinkingFund

/-- A-6.001, s. 65. -/
def section17ExtendsToBorrowings (inDivision borrowingOrRelatedDocument : Prop) : Prop :=
  inDivision ∧ borrowingOrRelatedDocument

/-- A-6.001, s. 66. -/
def debtRegistrationPower
    (bondOrDebtSecurity issuedForBorrowing governmentRegistrationTerms : Prop) : Prop :=
  bondOrDebtSecurity ∧ issuedForBorrowing ∧ governmentRegistrationTerms

/-- A-6.001, s. 67. -/
def debtRegulationCategoryListed (category : Nat) : Prop :=
  1 ≤ category ∧ category ≤ 4

/-- A-6.001, s. 68. -/
def publicDebtReplacementAllowed (rightStipulated holderOrCreditorConsented : Prop) : Prop :=
  rightStipulated ∨ holderOrCreditorConsented

/-- A-6.001, s. 69. -/
def reissueAvailable (redeemedEarly purchasedByAgreement issueExpresslyBars : Prop) : Prop :=
  (redeemedEarly ∨ purchasedByAgreement) ∧ ¬ issueExpresslyBars

/-- A-6.001, s. 70. -/
def savingsProductIssueGate (governmentAuthorizes borrowingPlan : Prop) : Prop :=
  governmentAuthorizes ∧ borrowingPlan

/-- A-6.001, s. 71. -/
def savingsProductTermsDetermined (planEstablished ministerSetsIssueAndSaleTerms : Prop) : Prop :=
  planEstablished ∧ ministerSetsIssueAndSaleTerms

/-- A-6.001, s. 72. -/
def fixedTermAnnuityContractAllowed (compliantBorrowingPlan planAuthorizes : Prop) : Prop :=
  compliantBorrowingPlan ∧ planAuthorizes

/-- A-6.001, s. 73. -/
def savingsRegulationCategoryListed (category : Nat) : Prop :=
  1 ≤ category ∧ category ≤ 6

/-- A-6.001, s. 74. -/
def ruleAppliesByMinisterDecision
    (regulationSpecifies decisionApplies authorizedIssuedProduct : Prop) : Prop :=
  regulationSpecifies ∧ decisionApplies ∧ authorizedIssuedProduct

/-- A-6.001, s. 75. -/
def clientFormInformationSetByQualifiedActor
    (setByMinister delegateAuthorizedInWriting : Prop) : Prop :=
  setByMinister ∨ delegateAuthorizedInWriting

/-- A-6.001, s. 76. -/
def borrowingCrossReference (borrowingUnderDivision : Prop) (sectionNumber : Nat) : Prop :=
  borrowingUnderDivision ∧ 63 ≤ sectionNumber ∧ sectionNumber ≤ 67

/-- A-6.001, s. 77. -/
def financialInstrumentDefinition (purposeManagesFinancialRisk : Prop) : Prop :=
  purposeManagesFinancialRisk

/-- A-6.001, s. 77.1. -/
def bodyBorrowingAuthorizations
    (governmentApprovalRequired unsubsidizedUniversityProject financeRegulationExempts governingMinisterApproves financeApprovesTerms : Prop) : Prop :=
  ¬ governmentApprovalRequired → (unsubsidizedUniversityProject ∨ governingMinisterApproves) ∧
    (financeRegulationExempts ∨ financeApprovesTerms)

/-- A-6.001, s. 77.2. -/
def bodyInvestmentAuthorizations
    (outsideFirstParagraph governingMinisterExempt financeMinisterExempt governingMinisterApproves financeApprovesTerms : Prop) : Prop :=
  ¬ outsideFirstParagraph → (governingMinisterExempt ∨ governingMinisterApproves) ∧
    (financeMinisterExempt ∨ financeApprovesTerms)

/-- A-6.001, s. 77.3. -/
def bodyCommitmentAuthorizations
    (regulationLists governmentApprovalRequired financeRegulationExempts governingMinisterApproves financeApprovesTerms : Prop) : Prop :=
  regulationLists ∧
    ¬ governmentApprovalRequired → governingMinisterApproves ∧ (financeRegulationExempts ∨ financeApprovesTerms)

/-- A-6.001, s. 77.4. -/
def authorizationDelegatedValidly
    (qualifiedMinister qualifiedAuthorization designatedPerson meetsDelegationConditions : Prop) : Prop :=
  qualifiedMinister ∧ qualifiedAuthorization ∧ designatedPerson ∧ meetsDelegationConditions

/-- A-6.001, s. 77.5. -/
def bodyExemptionOrderAvailable
    (governmentOrder concernsSections771Through773 meetsSpecifiedTerms : Prop) : Prop :=
  governmentOrder ∧ concernsSections771Through773 ∧ meetsSpecifiedTerms

/-- A-6.001, s. 77.6. -/
def sections771Through775Excluded
    (expressFiduciaryFunction caisseOrSubsidiary listedRetraiteTransactions pensionFund foundation : Prop) : Prop :=
  expressFiduciaryFunction ∨ caisseOrSubsidiary ∨ listedRetraiteTransactions ∨ pensionFund ∨ foundation

/-- A-6.001, s. 77.7. -/
def financeDecisionDeadlineSatisfied (elapsed allowed : Nat) (financeExtended : Prop) : Prop :=
  elapsed ≤ allowed ∨ financeExtended

end QuebecLaw.FinancialAdministration.Provisions053To104

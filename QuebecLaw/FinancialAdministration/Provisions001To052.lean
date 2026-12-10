namespace QuebecLaw.FinancialAdministration.Provisions001To052


/-- Section 1. Framework manages financial resources and specifies accountability to Assembly. -/
def financialAdministrationFrameworkPurpose
    (financialResourceManagement accountabilityToAssembly : Prop) : Prop :=
  financialResourceManagement ∧ accountabilityToAssembly

/-- Section 2. Government-body classification through Schedules 1 and 2. -/
def governmentBodyScheduleClassification
    (listedInSchedule1 listedInSchedule2 : Prop) : Prop :=
  listedInSchedule1 ∨ listedInSchedule2

/-- Section 3. Three principal Government schedule amendment grounds. -/
def scheduleAmendmentGround
    (bodyEstablishedOrAbolished constitutingActAmended accountingCategoryNoLongerFits : Prop) : Prop :=
  bodyEstablishedOrAbolished ∨ constitutingActAmended ∨ accountingCategoryNoLongerFits

/-- Section 4. Applies budget-body framework to Assembly subject to National Assembly Act and section exclusions. -/
def assemblyBudgetBodyRulesGate
    (coveredFinancialManagement noSection110Barrier isSection30Or31 : Prop) : Prop :=
  coveredFinancialManagement ∧ noSection110Barrier ∧ ¬ isSection30Or31

/-- Section 5. Consolidated Revenue Fund receives money subject to Parliamentary appropriation. -/
def consolidatedFundCoreReceiptGate
    (moneyReceivedOrCollected parliamentMayAppropriate : Prop) : Prop :=
  moneyReceivedOrCollected ∧ parliamentMayAppropriate

/-- Section 5.1. Statutory commitment funds and explicitly named funds qualify. -/
def specialFundDefinitionGate
    (establishedByAct coversCommitmentsOfCoveredActor namedSpecialFund : Prop) : Prop :=
  (establishedByAct ∧ coversCommitmentsOfCoveredActor) ∨ namedSpecialFund

/-- Section 5.2. General fund is default debit or credit unless law otherwise provides. -/
def defaultGeneralFundPosting
    (consolidatedFundTransaction differentStatutoryDestination : Prop) : Prop :=
  consolidatedFundTransaction ∧ ¬ differentStatutoryDestination

/-- Section 5.3. General-to-special needs appropriation or other legal authority; special-source transfer needs legal authority. -/
def fundTransferAuthority
    (sourceIsGeneral : Bool) (appropriation legislativeAuthority : Prop) : Prop :=
  if sourceIsGeneral then appropriation ∨ legislativeAuthority else legislativeAuthority

/-- Section 5.4. Special fund money held in statutorily mandated trust is outside Consolidated Revenue Fund. -/
def trustMoneyExcludedFromConsolidatedFund
    (creditedSpecialFund lawRequiresDepositInTrustWithResponsibleActor : Prop) : Prop :=
  creditedSpecialFund ∧ lawRequiresDepositInTrustWithResponsibleActor

/-- Section 6. Qualifying purpose-restricted money may be accounted in specified account, subject to source exclusions. -/
def specifiedPurposeAccountEligibility
    (contractOrAgreementRestrictsPurpose conditionalAllocation excludedTaxOrFederalSource : Prop) : Prop :=
  (contractOrAgreementRestrictsPurpose ∨ conditionalAllocation) ∧ ¬ excludedTaxOrFederalSource

/-- Section 7. Government establishes on joint proposal and defines costs, activities and limits. -/
def specifiedPurposeAccountEstablishment
    (chairAndMinisterJointProposal establishedByGovernment governmentSetsActivitiesCostsAndLimits : Prop) : Prop :=
  chairAndMinisterJointProposal ∧ establishedByGovernment ∧ governmentSetsActivitiesCostsAndLimits

/-- Section 8. Pension sinking fund deposit with Caisse limited to recorded nonbudgetary account. -/
def pensionSinkingFundDepositCap
    (consolidatedFundDepositedWithCaisse forPensionSinkingFund : Prop) (deposit recordedNonbudgetaryAccount : Nat) : Prop :=
  consolidatedFundDepositedWithCaisse ∧ forPensionSinkingFund ∧ deposit ≤ recordedNonbudgetaryAccount

/-- Section 8.1. Sick leave fund deposit with Caisse limited to recorded obligation. -/
def sickLeaveFundDepositCap
    (consolidatedFundDepositedWithCaisse forAccumulatedSickLeaveFund : Prop) (deposit recordedSickLeaveObligation : Nat) : Prop :=
  consolidatedFundDepositedWithCaisse ∧ forAccumulatedSickLeaveFund ∧ deposit ≤ recordedSickLeaveObligation

/-- Section 9. Fund management and collection expenses constitute permanent charge and charged to fund. -/
def fundManagementCostCharge
    (attributableManagementCost attributableCollectionCost : Prop) : Prop :=
  attributableManagementCost ∨ attributableCollectionCost

/-- Section 9.1. Qualifying consumption taxes constitute permanent Consolidated Revenue Fund charge. -/
def salesTaxPermanentChargeGate
    (coveredDepartmentOrBudgetBody coveredQuebecOrFederalSalesTax : Prop) : Prop :=
  coveredDepartmentOrBudgetBody ∧ coveredQuebecOrFederalSalesTax

/-- Section 10. Government debt, related costs and repayment sinking funds are Consolidated Revenue Fund charges. -/
def governmentDebtChargeGate
    (governmentLoanOrDebt relatedInterestCostsOrSinkingFund : Prop) : Prop :=
  governmentLoanOrDebt ∨ relatedInterestCostsOrSinkingFund

/-- Section 10.1. General fund deficiency allows special fund debit for three enumerated liabilities. -/
def deficientGeneralFundSpecialFundDebitGate
    (generalFundDeficiency coveredDebtRepayment guaranteedObligationWithStatutoryCharge finalJudgmentAgainstState : Prop) : Prop :=
  generalFundDeficiency ∧ (coveredDebtRepayment ∨ guaranteedObligationWithStatutoryCharge ∨ finalJudgmentAgainstState)

/-- Section 11. Covered body's receipts credited to Minister and deposited per Treasury Board rules. -/
def departmentReceiptsDepositGate
    (coveredDepartmentOrBudgetBody moneyCreditedToMinister depositedWithDesignatedInstitution treasuryRulesMet : Prop) : Prop :=
  coveredDepartmentOrBudgetBody → moneyCreditedToMinister ∧ depositedWithDesignatedInstitution ∧ treasuryRulesMet

/-- Section 12. Interim deposit duty for covered third-party receipts pending remittance. -/
def temporaryCustodyDepositDuty
    (collectsForCoveredPublicEntity notYetRemitted depositWithDesignatedInstitution treasuryRulesMet : Prop) : Prop :=
  (collectsForCoveredPublicEntity ∧ notYetRemitted) → depositWithDesignatedInstitution ∧ treasuryRulesMet

/-- Section 13. Funds outside Parliamentary appropriation returned to rightful party. -/
def returnOfNonappropriableMoney
    (paidIntoConsolidatedFund noParliamentaryAppropriationPower returnToRightfulPersonUnderRules : Prop) : Prop :=
  (paidIntoConsolidatedFund ∧ noParliamentaryAppropriationPower) → returnToRightfulPersonUnderRules

/-- Section 14. Minister/CEO keeps receipts and claims records and system entries. -/
def publicClaimsAndReceiptsRecordDuty
    (ministerOrBudgetBodyExecutive recordsReceiptsAndClaims makesProperAccountingEntries : Prop) : Prop :=
  ministerOrBudgetBodyExecutive → recordsReceiptsAndClaims ∧ makesProperAccountingEntries

/-- Section 15. Minister can deposit unused special fund money with Caisse. -/
def unusedSpecialFundMoneyMayBeDeposited
    (creditedSpecialFund notRequiredForOperation depositWithCaisse : Prop) : Prop :=
  creditedSpecialFund ∧ notRequiredForOperation ∧ depositWithCaisse

/-- Section 16. Minister manages eligible transactions for statutory public finance purposes. -/
def ministerFinancialInstrumentAuthority
    (soundManagementPurpose ministerDeemsAdvisable coveredFinancialInstrument : Prop) : Prop :=
  soundManagementPurpose ∧ ministerDeemsAdvisable ∧ coveredFinancialInstrument

/-- Section 16.1. Incidental hypothec route on eligible claims and securities under instrument. -/
def incidentalFinancialCollateralAuthority
    (incidentalTo16Transaction ministerDeemsAdvisable instrumentEntered eligibleMonetaryClaimOrSecurity : Prop) : Prop :=
  incidentalTo16Transaction ∧ ministerDeemsAdvisable ∧ instrumentEntered ∧ eligibleMonetaryClaimOrSecurity

/-- Section 16.2. Special set-off where instrument authorizes it and conditions complied with. -/
def authorizedSetoffGate
    (coveredTransactionOrInstrument authorizesSetoff conditionsMet : Prop) : Prop :=
  coveredTransactionOrInstrument ∧ authorizesSetoff ∧ conditionsMet

/-- Section 17. Covered transactions and related documents require ministerial authorization of signer and means. -/
def transactionSignatureAuthority
    (coveredTransaction authorizedPerson authorizedMeans : Prop) : Prop :=
  coveredTransaction ∧ authorizedPerson ∧ authorizedMeans

/-- Section 18. Qualifying transaction expenses and incidental hypothec payments treated as fund management costs. -/
def financialTransactionManagementCostTreatment
    (transactionCostsUnder15Or16 incidentalHypothecPayment relatedToSinkingFund : Prop) : Prop :=
  (transactionCostsUnder15Or16 ∨ incidentalHypothecPayment) ∧ ¬ relatedToSinkingFund

/-- Section 19. Covered transaction, hypothec or money transfer valid and incontestable if section 17 followed unless invalidity cause is in terms. -/
def specifiedFinancialTransactionIncontestable
    (authorizedCoveredTransaction followsSection17 invalidityCauseInTerms : Prop) : Prop :=
  authorizedCoveredTransaction ∧ followsSection17 ∧ ¬ invalidityCauseInTerms

/-- Section 20. Covered officeholders accountable for resources, commitments and expenditures/payments. -/
def ministerOrExecutiveFinancialAccountability
    (ministerOrBudgetBodyExecutive resourcesAllocated : Prop) : Prop :=
  ministerOrBudgetBodyExecutive ∧ resourcesAllocated

/-- Section 21. Commitment and subsequent-year performance require sufficient appropriate-year balance. -/
def appropriationBalanceGate
    (eligibleAppropriation : Prop) (available requiredAmount : Nat) : Prop :=
  eligibleAppropriation ∧ requiredAmount ≤ available

/-- Section 22. Specified borrowings and fund charges excepted from section 21. -/
def appropriationBalanceRequirementExcluded
    (statutoryBorrowing legallyChargedToConsolidatedFund permanentCharge : Prop) : Prop :=
  statutoryBorrowing ∨ legallyChargedToConsolidatedFund ∨ permanentCharge

/-- Section 23. Covered employment expenditures charged against parliamentary appropriations or constituting Act route. -/
def publicServantEmploymentCostAllocation
    (publicServiceRemunerationBenefitsOrConditions chargedToParliamentaryAppropriationOrGoverningAct : Prop) : Prop :=
  publicServiceRemunerationBenefitsOrConditions → chargedToParliamentaryAppropriationOrGoverningAct

/-- Section 24. Record commitments/costs by allotment and make proper accounting entries. -/
def commitmentAndExpenditureRecords
    (ministerOrBudgetBodyExecutive recordedCommitmentsCostsByAllotment treasuryRulesEntries : Prop) : Prop :=
  ministerOrBudgetBodyExecutive → recordedCommitmentsCostsByAllotment ∧ treasuryRulesEntries

/-- Section 25. Excess expenditures or capital costs charged to following same-purpose appropriation. -/
def overspendCarryforwardAmount
    (amountRecorded appropriation chargedToFollowingYear : Nat) : Prop :=
  chargedToFollowingYear = amountRecorded - appropriation

/-- Section 26. Authorized electronic or cheque payment and Minister-approved alternative route. -/
def consolidatedFundPaymentMethodGate
    (electronicTransferOrCheque authorizedSignerOrTransferor alternativeAuthorized alternativeConditionsMet : Prop) : Prop :=
  (electronicTransferOrCheque ∧ authorizedSignerOrTransferor) ∨ (alternativeAuthorized ∧ alternativeConditionsMet)

/-- Section 27. Payment requires authorized requisition with prescribed form and supporting documents. -/
def paymentRequisitionGate
    (eligibleRequester treasuryPrescribedForm supportingDocuments : Prop) : Prop :=
  eligibleRequester ∧ treasuryPrescribedForm ∧ supportingDocuments

/-- Section 28. Requester certifies legal authority, lawful appropriation charge, valid obligation and compliance. -/
def paymentRequisitionCertification
    (legislativeAuthority lawfulAppropriationCharge obligationValidlyAssumedOrPerformed underTreasuryBoardRules : Prop) : Prop :=
  legislativeAuthority ∧ lawfulAppropriationCharge ∧ obligationValidlyAssumedOrPerformed ∧ underTreasuryBoardRules

/-- Section 29. Minister can delegate payment instruction on determined case and terms. -/
def ministerDelegatesPaymentInstruction
    (ministerDesignates caseAndConditionsMet : Prop) : Prop :=
  ministerDesignates ∧ caseAndConditionsMet

/-- Section 30. Prompt reasons required on refusal. -/
def paymentInstructionRefusalReasonsDuty
    (ministerRefuses promptlyAdvisesRequesterOfReasons : Prop) : Prop :=
  ministerRefuses → promptlyAdvisesRequesterOfReasons

/-- Section 31. Suspension requires fixed time and notice to responsible office and Treasury Board. -/
def paymentSuspensionNoticeDuty
    (ministerSuspends fixedTime notifiesResponsibleOfficeholderAndTreasuryBoard : Prop) : Prop :=
  ministerSuspends → fixedTime ∧ notifiesResponsibleOfficeholderAndTreasuryBoard

/-- Section 32. Sections 30 and 31 do not govern listed statutory payment categories. -/
def paymentRefusalAndSuspensionPowerExcluded
    (transactionOrBorrowingUnderAct legislativelyChargedExpenseOrObligation permanentFundCharge : Prop) : Prop :=
  transactionOrBorrowingUnderAct ∨ legislativelyChargedExpenseOrObligation ∨ permanentFundCharge


end QuebecLaw.FinancialAdministration.Provisions001To052

namespace QuebecLaw.CourtBailiffs.BailiffTrustAccountsAndIndemnity

/-- s. 1. Definition of bailiff. -/
def bailiffWithinRegulation (enteredOnChamberRoll practisesAloneOrInPartnership : Prop) : Prop :=
  enteredOnChamberRoll ∧ practisesAloneOrInPartnership

/-- s. 2. Use of data processing. -/
def computerizedRecordKeepingPermitted (otherwiseCompliantTrustRecords : Prop) : Prop :=
  otherwiseCompliantTrustRecords

/-- s. 3. Accounting and authorized use of entrusted property. -/
def entrustedPropertyComplies (recorded accountedFor usedForEntrustedPurposes : Prop) : Prop :=
  recorded ∧ accountedFor ∧ usedForEntrustedPurposes

/-- s. 4. Personal funds prohibited in trust. -/
def personalMoneyExcluded (personalMoneyDepositedOrLeftInTrust : Prop) : Prop :=
  ¬ personalMoneyDepositedOrLeftInTrust

/-- s. 5. Authorized fees and expense withdrawals. -/
def feesOrExpensesWithdrawable (feesConformToTariff expensesIncurredForAnother : Prop) : Prop :=
  feesConformToTariff ∨ expensesIncurredForAnother

/-- s. 6. Prompt deposit and statutory exceptions. -/
def generalDepositDutyComplies (coveredReceipt applicableMunicipalException surrenderedToPartnership promptDeposit inOwnName authorizedFinancialInstitution : Prop) : Prop :=
  coveredReceipt ∧ ¬ applicableMunicipalException ∧ ¬ surrenderedToPartnership → promptDeposit ∧ inOwnName ∧ authorizedFinancialInstitution

/-- s. 7. Register details for proceedings involving receipts. -/
def receiptRegisterComplies (receiptDateAndNumber clientName caseNumber parties proceedingNature totalReceived withdrawalDateAndAmount payee chequeNumber : Prop) : Prop :=
  receiptDateAndNumber ∧ clientName ∧ caseNumber ∧ parties ∧ proceedingNature ∧ totalReceived ∧ withdrawalDateAndAmount ∧ payee ∧ chequeNumber

/-- s. 8. Account opening declaration and irrevocable authorization. -/
def openingDutyComplies (schedule1Completed sentToInstitution sentToSecretary authorizedInformationAccess authorizedBlocking authorizedDispositionOnStatutoryEvents : Prop) : Prop :=
  schedule1Completed ∧ sentToInstitution ∧ sentToSecretary ∧ authorizedInformationAccess ∧ authorizedBlocking ∧ authorizedDispositionOnStatutoryEvents

/-- s. 9. General trust account withdrawal purposes. -/
def generalWithdrawalAllowed (remittedToParty directlyTransferredToSpecialAccountUnderSection11 : Prop) : Prop :=
  remittedToParty ∨ directlyTransferredToSpecialAccountUnderSection11

/-- s. 10. Notice of account closing. -/
def closingNoticeComplies (secretaryNotifiedWithoutDelay schedule2Used : Prop) : Prop :=
  secretaryNotifiedWithoutDelay ∧ schedule2Used

/-- s. 11. Special trust account deposits. -/
def specialDepositAllowed (requiredByParties courtOrder partiesNamed section8Met : Prop) : Prop :=
   (requiredByParties ∨ courtOrder) ∧ partiesNamed ∧ section8Met

/-- s. 12. Separate accounting records. -/
def separateRecordsComply (separateForEveryTrustAccount upToDate : Prop) : Prop :=
  separateForEveryTrustAccount ∧ upToDate

/-- s. 13. Official receipt to payer. -/
def receiptIssuedCompliantly (givenToPayer officialSchedule3Form : Prop) : Prop :=
  givenToPayer ∧ officialSchedule3Form

/-- s. 14. Official receipt purpose. -/
def receiptPurposeComplies (statesApplicableCollectionAdvanceOrSeizingGuarantee : Prop) : Prop :=
  statesApplicableCollectionAdvanceOrSeizingGuarantee

/-- s. 15. Sequential receipts and duplicate copies. -/
def receiptCopiesComply (consecutivelyNumbered identicalCopies : Prop) (numberOfCopies : Nat) : Prop :=
  consecutivelyNumbered ∧ identicalCopies ∧ 2 ≤ numberOfCopies

/-- s. 16. Payment marking and cheque numbering. -/
def paymentInstrumentComplies (markedTrustAccount isCheque chequeNumbered : Prop) : Prop :=
  markedTrustAccount ∧ (isCheque → chequeNumbered)

/-- s. 17. Prohibition on cash withdrawals. -/
def cashWithdrawalAllowed (withdrawalInCash : Prop) : Prop :=
  ¬ withdrawalInCash

/-- s. 18. Monthly reconciliation. -/
def reconciliationComplies (recordsCurrent monthlyReconciliation generallyAcceptedProcedures : Prop) : Prop :=
  recordsCurrent ∧ monthlyReconciliation ∧ generallyAcceptedProcedures

/-- s. 19. Annual sworn declaration. -/
def annualTrustDeclarationComplies (sentBeforeMarch31 sworn schedule4Used priorYearComplianceAttested sentToSecretary : Prop) : Prop :=
  sentBeforeMarch31 ∧ sworn ∧ schedule4Used ∧ priorYearComplianceAttested ∧ sentToSecretary

/-- s. 20. Declaration contents and common accounts. -/
def declarationContentsComply (december31Balances specialAccountsOpenedAndClosed commonAccountSingleDeclaration allBailiffsNamed : Prop) : Prop :=
  december31Balances ∧ specialAccountsOpenedAndClosed ∧ (commonAccountSingleDeclaration → allBailiffsNamed)

/-- s. 21. Indemnity fund purpose and authority. -/
def fundEstablishedCompliantly (boardEstablished reimbursesMisappliedEntrustedFundsOrSecurities : Prop) : Prop :=
  boardEstablished ∧ reimbursesMisappliedEntrustedFundsOrSecurities

/-- s. 22. Minimum fund and permitted sources. -/
def fundMinimumComplies (authorizedSources : Prop) (wholeDollars : Nat) : Prop :=
  authorizedSources ∧ 100000 ≤ wholeDollars

/-- s. 23. Group insurance for the fund. -/
def insurancePremiumPaymentAllowed (executiveCommittee groupInsuranceForFund : Prop) : Prop :=
  executiveCommittee ∧ groupInsuranceForFund

/-- s. 24. Separate fund accounting. -/
def fundAccountingComplies (separateFromChamberAccounts : Prop) : Prop :=
  separateFromChamberAccounts

/-- s. 25. Fund administration and investment. -/
def fundInvestmentsComply (executiveCommitteeAdministers shortTermFundsDeposited balanceInvestedUnderCivilCode1339 : Prop) : Prop :=
  executiveCommitteeAdministers ∧ shortTermFundsDeposited ∧ balanceInvestedUnderCivilCode1339

/-- s. 26. Place and recipient of claim. -/
def claimFiledCompliantly (filedWithSecretary atHeadOffice : Prop) : Prop :=
  filedWithSecretary ∧ atHeadOffice

/-- s. 27. Placing claims on agendas. -/
def claimAgendaComplies (enteredOnFirstBoardAgenda enteredOnFirstExecutiveAgenda : Prop) : Prop :=
  enteredOnFirstBoardAgenda ∧ enteredOnFirstExecutiveAgenda

/-- s. 28. Claim contents and attestation. -/
def claimFormComplies (written sworn supportingFacts amountsShown supportingDocuments : Prop) : Prop :=
  written ∧ sworn ∧ supportingFacts ∧ amountsShown ∧ supportingDocuments

/-- s. 29. Prior tribunal decision unnecessary to file. -/
def priorDecisionUnnecessary (meetsOtherFilingConditions : Prop) : Prop :=
  meetsOtherFilingConditions

/-- s. 30. One-year filing period. -/
def claimTimely (filedWithinYearOfAwareness : Prop) : Prop :=
  filedWithinYearOfAwareness

/-- s. 31. Discretion to extend deadline. -/
def extensionAvailable (unableToFileTimely reasonsBeyondClaimantControl : Prop) : Prop :=
  unableToFileTimely ∧ reasonsBeyondClaimantControl

/-- s. 32. Inquiry and report designation. -/
def claimInquiryDesignationAuthorized (executiveCommitteeDesignated inquiryAndReportConcernClaim : Prop) : Prop :=
  executiveCommitteeDesignated ∧ inquiryAndReportConcernClaim

/-- s. 33. Evidence and documents after written request. -/
def claimEvidenceDutyComplies (authorizedWrittenRequest detailsAndDocumentsProvided relevantEvidenceAdduced : Prop) : Prop :=
  authorizedWrittenRequest → detailsAndDocumentsProvided ∧ relevantEvidenceAdduced

/-- s. 34. Final claim decision and indemnity. -/
def claimDecisionComplies (executiveCommitteeRecommendation boardDecidedClaim indemnitySetIfAllowed : Prop) : Prop :=
  executiveCommitteeRecommendation ∧ boardDecidedClaim ∧ indemnitySetIfAllowed

/-- s. 35. Aggregate annual indemnity cap per bailiff. -/
def indemnityLimitComplies (totalPaidForBailiffFiscalYearDollars : Nat) : Prop :=
  totalPaidForBailiffFiscalYearDollars ≤ 25000

/-- s. 36. Acquittance and limited subrogation. -/
def paymentReleaseComplies (signedBeforeReceipt acquittanceToChamber subrogatesUpToIndemnity : Prop) : Prop :=
  signedBeforeReceipt ∧ acquittanceToChamber ∧ subrogatesUpToIndemnity

/-- s. 37. Replacement of specified former divisions. -/
def formerDivisionsReplaced (formerRegulationIsH4r2 : Prop) (division : Nat) : Prop :=
  formerRegulationIsH4r2 ∧ (division = 4 ∨ division = 5 ∨ division = 6)

/-- Schedule 1. Opening declaration form. -/
def openingFormComplies (bailiffAndInstitutionIdentified accountIdentification designatedSigners irrevocableAuthorizations sworn copyToSecretary : Prop) : Prop :=
  bailiffAndInstitutionIdentified ∧ accountIdentification ∧ designatedSigners ∧ irrevocableAuthorizations ∧ sworn ∧ copyToSecretary

/-- Schedule 2. Closing notice form. -/
def closingFormComplies (accountsAndInstitutionIdentified openingAndClosingDates practiceContactDetails sworn : Prop) : Prop :=
  accountsAndInstitutionIdentified ∧ openingAndClosingDates ∧ practiceContactDetails ∧ sworn

/-- Schedule 3. Official receipt form. -/
def receiptFormComplies (practiceIdentified receiptNumber payer amount paymentMedium paymentStage fileReference receiptPurpose signature : Prop) : Prop :=
  practiceIdentified ∧ receiptNumber ∧ payer ∧ amount ∧ paymentMedium ∧ paymentStage ∧ fileReference ∧ receiptPurpose ∧ signature

/-- Schedule 4. Annual declaration form. -/
def annualFormComplies (formYearAndMember scopeBranchCompleted applicableAccountDetails officeAndHomeContacts signedAndSworn : Prop) : Prop :=
  formYearAndMember ∧ scopeBranchCompleted ∧ applicableAccountDetails ∧ officeAndHomeContacts ∧ signedAndSworn


/-- Section 6(1), French archived municipal-account exception. -/
def municipalExceptionFrench
    (exclusiveMunicipalFunctions municipalityDoesNotRequireTrustOrFeeAccounts : Prop) : Prop :=
  exclusiveMunicipalFunctions ∧ municipalityDoesNotRequireTrustOrFeeAccounts

/-- Section 6(1), English archived municipal-account exception. -/
def municipalExceptionEnglish
    (exclusiveMunicipalFunctions municipalityDoesNotRequireTrustOrFeeAccounts
      notCalledToLevyOrCollectForMunicipality : Prop) : Prop :=
  exclusiveMunicipalFunctions ∧ municipalityDoesNotRequireTrustOrFeeAccounts ∧
    notCalledToLevyOrCollectForMunicipality

/-- Section 35. Pro rata equality before currency rounding, in common exact monetary units. -/
def indemnityProRataComplies (totalAllowed claimAllowed distributable individualAward : Nat) : Prop :=
  0 < totalAllowed ∧ individualAward * totalAllowed = claimAllowed * distributable

end QuebecLaw.CourtBailiffs.BailiffTrustAccountsAndIndemnity

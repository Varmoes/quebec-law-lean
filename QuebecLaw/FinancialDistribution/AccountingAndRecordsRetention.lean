namespace QuebecLaw.FinancialDistribution.AccountingAndRecordsRetention

/-- D-9.2, r. 19, s. 1. Establishment location, current accounting books and conditional separate-account register. -/
def registryMaintenanceComplies (keptAtQuebecEstablishment currentAccountingBooks receivesMoneyForOthers keepsSeparateAccountRegister : Prop) : Prop :=
  keptAtQuebecEstablishment ∧ currentAccountingBooks ∧ (receivesMoneyForOthers → keepsSeparateAccountRegister)

/-- D-9.2, r. 19, s. 3. Safeguards and availability to authorized verifiers. -/
def electronicRecordkeepingComplies (reasonablePreservationAndIntegrity measuresProvideAccurateComprehensibleInformationOnRequest : Prop) : Prop :=
  reasonablePreservationAndIntegrity ∧ measuresProvideAccurateComprehensibleInformationOnRequest

/-- D-9.2, r. 19, s. 4. Accounting books and registers duty. -/
def accountingRecordsMaintained (maintainsAccountingBooks maintainsAccountingRegisters : Prop) : Prop :=
  maintainsAccountingBooks ∧ maintainsAccountingRegisters

/-- D-9.2, r. 19, s. 5. Integrated general accounting and distinct separate-account treatment, with deposits and payouts. -/
def separateAccountingComplies (partOfAccountingSystem separateFromGeneral accountsForAllDeposits accountsForAllPayouts : Prop) : Prop :=
  partOfAccountingSystem ∧ separateFromGeneral ∧ accountsForAllDeposits ∧ accountsForAllPayouts

/-- D-9.2, r. 19, s. 6. Duty covering receipt or collection of amounts for others. -/
def separateAccountRegisterRequired (receivesOrCollectsThirdPartyAmounts : Prop) : Prop :=
  receivesOrCollectsThirdPartyAmounts

/-- D-9.2, r. 19, s. 7. General, representative-specific and mortgage-sector entry fields. -/
def separateAccountEntryComplies (clientName contractNumberIfApplicable amountAndObject representativeNameIfRequired mortgageSector dateAndPayeeDetails : Prop) : Prop :=
  clientName ∧ contractNumberIfApplicable ∧ amountAndObject ∧ representativeNameIfRequired ∧ (mortgageSector → dateAndPayeeDetails)

/-- D-9.2, r. 19, s. 13. Five-year retention for books, registers and supporting documents. -/
def booksAndSupportingDocumentsRetentionApplies (withinFiveYearsFromApplicableClosure : Prop) : Prop :=
  withinFiveYearsFromApplicableClosure

/-- D-9.2, r. 19, s. 14. Minimum retention period keyed to last registration. -/
def separateAccountRetentionApplies (withinFiveYearsFromLastEntry : Prop) : Prop :=
  withinFiveYearsFromLastEntry

/-- D-9.2, r. 19, s. 15. The latest of the three triggering dates on a common ordered date scale. -/
def latestClientRecordEvent (closing lastService expiryOrReplacement : Nat) : Nat :=
  max closing (max lastService expiryOrReplacement)

/-- D-9.2, r. 19, s. 15.1. Retention period begins when representative ceases acting in the specified capacity. -/
def outsideActivityRetentionApplies (withinFiveYearsAfterRepresentativeStopped : Prop) : Prop :=
  withinFiveYearsAfterRepresentativeStopped

/-- D-9.2, r. 19, s. 16. Permission after expiry subject to other Acts and regulations. -/
def recordDestructionAllowed (coveredClientOrOutsideActivityRecord fiveYearPeriodExpired otherLawAllowsDestruction : Prop) : Prop :=
  coveredClientOrOutsideActivityRecord ∧ fiveYearPeriodExpired ∧ otherLawAllowsDestruction

/-- D-9.2, r. 19, s. 17. Conditional removal of covered entries older than five years. -/
def olderTransactionsMayBeRemoved (coveredSalesServiceOrAccountingTransaction strictlyOlderThanFiveYears otherLawAllowsRemoval : Prop) : Prop :=
  coveredSalesServiceOrAccountingTransaction ∧ strictlyOlderThanFiveYears ∧ otherLawAllowsRemoval

/-- D-9.2, r. 19, s. 18. Duty to protect confidentiality when destroying material containing personal information. -/
def destructionMustPreserveConfidentiality (destructionContainsPersonalInformation confidentialityPreserved : Prop) : Prop :=
  destructionContainsPersonalInformation → confidentialityPreserved

end QuebecLaw.FinancialDistribution.AccountingAndRecordsRetention

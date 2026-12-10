namespace QuebecLaw.ElectricAndGasPayment.Provisions001To027

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 1. Scope depends on covered utility, residential tenancy and lease allocation. -/
def serviceCovered (c : Context) (electricOrNaturalGasService atLeastOneRentedDwelling costIncludedUnderLease : Prop) : Prop :=
  c.applicableEditionVerified ∧ (electricOrNaturalGasService ∧ atLeastOneRentedDwelling ∧ costIncludedUnderLease)

/-- Section 2. Rent assignment application after expiry of the 45-day payment window. -/
def supplierMayApplyForAssignment (c : Context) (coveredService supplier unpaid : Prop) (daysSinceDeemedReceipt : Nat) : Prop :=
  c.applicableEditionVerified ∧ (coveredService ∧ supplier ∧ unpaid ∧ 45 < daysSinceDeemedReceipt)

/-- Section 3. District, service and creditor notice requirements. -/
def applicationServiceComplies (c : Context) (filedInBuildingDistrict servedOwnerOrLessor accountSentToDifferentPerson servedAccountRecipient hypothecaryCreditorExists creditorNotified : Prop) : Prop :=
  c.applicableEditionVerified ∧ (filedInBuildingDistrict ∧ servedOwnerOrLessor ∧ (accountSentToDifferentPerson → servedAccountRecipient) ∧ (hypothecaryCreditorExists → creditorNotified))

/-- Section 4. Account nonpayment evidence sufficient to grant valid application. -/
def applicationMustBeGrantedOnAccountEvidence (c : Context) (validApplication accountNotFullyDischargedShown : Prop) : Prop :=
  c.applicableEditionVerified ∧ (validApplication ∧ accountNotFullyDischargedShown)

/-- Section 5. Debtor's affidavit lists tenant and vacancy information by hearing. -/
def debtorAffidavitComplies (c : Context) (filedAtOrBeforeHearing completeLesseeDetails vacantUnitsDisclosed : Prop) : Prop :=
  c.applicableEditionVerified ∧ (filedAtOrBeforeHearing ∧ completeLesseeDetails ∧ vacantUnitsDisclosed)

/-- Section 6. Judge or clerk determines assigned percentage. -/
def judicialOfficerDeterminesShare (c : Context) (judgeOrClerk determinesAllocationPercentage : Prop) : Prop :=
  c.applicableEditionVerified ∧ (judgeOrClerk ∧ determinesAllocationPercentage)

/-- Section 7. Whole-number statutory bounds, with dual-service bounds per debt. -/
def assignmentPercentageWithinBounds (c : Context) (bothElectricAndGas : Bool) (percentage : Nat) : Prop :=
  c.applicableEditionVerified ∧ (if bothElectricAndGas then 10 ≤ percentage ∧ percentage ≤ 20 else 15 ≤ percentage ∧ percentage ≤ 25)

/-- Section 8. Termination requires full payment and security guaranteeing four months of consumption. -/
def assignmentTerminates (c : Context) (allCoveredDebtAndCostsPaid fourMonthsSecurityDelivered : Prop) : Prop :=
  c.applicableEditionVerified ∧ (allCoveredDebtAndCostsPaid ∧ fourMonthsSecurityDelivered)

/-- Section 9. Supplier must give quittance on compliance with section 8. -/
def quittanceRequired (c : Context) (section8Satisfied : Prop) : Prop :=
  c.applicableEditionVerified ∧ (section8Satisfied)

/-- Section 10. Notice of assignment informs tenants how to split payment. -/
def assignmentNoticeComplies (c : Context) (judiciallyDeterminedMethod existenceNotified explainsSplitPayment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (judiciallyDeterminedMethod ∧ existenceNotified ∧ explainsSplitPayment)

/-- Section 11. Assigned portion becomes a personal service debt upon judgment. -/
def assignedAmountBecomesServiceDebt (c : Context) (assignmentJudgmentRendered withinAssignedPercentage : Prop) : Prop :=
  c.applicableEditionVerified ∧ (assignmentJudgmentRendered ∧ withinAssignedPercentage)

/-- Section 12. Assigned amount belongs to supplier and is protected from third-party seizure and competing rights. -/
def assignedAmountProtectedFromThirdParties (c : Context) (assignmentJudgmentRendered coveredAssignedAmount : Prop) : Prop :=
  c.applicableEditionVerified ∧ (assignmentJudgmentRendered ∧ coveredAssignedAmount)

/-- Section 13. Notified tenant must pay assigned share to supplier and balance to lessor. -/
def splitPaymentApplies (c : Context) (tenantNotified assignmentInForce : Prop) : Prop :=
  c.applicableEditionVerified ∧ (tenantNotified ∧ assignmentInForce)

/-- Section 14. Full lease rent resumes on termination. -/
def fullRentResumes (c : Context) (assignmentTerminated : Prop) : Prop :=
  c.applicableEditionVerified ∧ (assignmentTerminated)

/-- Section 15. Assigned service amount excluded from authorized withholding. -/
def serviceShareExcludedFromWithholding (c : Context) (withholdingUnderCivilCode1867 assignedServiceShare : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withholdingUnderCivilCode1867 ∧ assignedServiceShare)

/-- Section 16. Return deadline for qualifying postdated cheques. -/
def chequeReturnTimely (c : Context) (chequesCoverMoreThanOneMonth judgmentRendered returnedToTenant : Prop) (daysAfterJudgment : Nat) : Prop :=
  c.applicableEditionVerified ∧ (chequesCoverMoreThanOneMonth ∧ judgmentRendered ∧ returnedToTenant ∧ daysAfterJudgment ≤ 15)

/-- Section 17. Tenant orders stop-payment during assignment if cheques were not returned. -/
def stopPaymentRequired (c : Context) (notReturnedUnderSection16 assignmentInForce : Prop) : Prop :=
  c.applicableEditionVerified ∧ (notReturnedUnderSection16 ∧ assignmentInForce)

/-- Section 18. Debtor must notify supplier of tenant change with section 5 information. -/
def changeOfTenantNoticeRequired (c : Context) (tenantChangedDuringAssignment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (tenantChangedDuringAssignment)

/-- Section 19. Reasonable additional administration and collection costs join debt. -/
def additionalCostsAddedToDebt (c : Context) (actuallyIncurred reasonable forStatutoryAdministrationOrCollection : Prop) : Prop :=
  c.applicableEditionVerified ∧ (actuallyIncurred ∧ reasonable ∧ forStatutoryAdministrationOrCollection)

/-- Section 20. Prohibits interruption of covered service for debtor's nonpayment or missing security. -/
def interruptionProhibited (c : Context) (coveredService supplierInterruption becauseOfUnpaidDebt becauseOfMissingSecurity : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredService ∧ supplierInterruption ∧ (becauseOfUnpaidDebt ∨ becauseOfMissingSecurity))

/-- Section 21. Per-day or part-day fine bounds subject to defence regarding shared meter visibility. -/
def interruptionFineWithinDailyBounds (c : Context) (contravenesSection20 statutoryExceptionProven : Prop) (dailyFine : Nat) : Prop :=
  c.applicableEditionVerified ∧ (contravenesSection20 ∧ ¬ statutoryExceptionProven ∧ 1000 ≤ dailyFine ∧ dailyFine ≤ 3000)

/-- Section 22. Retaliation-related and cheque-return offences. -/
def retaliationOrChequeOffence (c : Context) (prohibitedConduct becauseTenantComplied contravenesSection16 : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((prohibitedConduct ∧ becauseTenantComplied) ∨ contravenesSection16)

/-- Section 24. Priority over inconsistent general and special laws. -/
def priorityOverInconsistentLaw (c : Context) (inconsistentGeneralOrSpecialAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (inconsistentGeneralOrSpecialAct)

/-- Section 24.1. Application to government, departments and agencies. -/
def governmentActorSubjectToAct (c : Context) (government governmentDepartment governmentAgency : Prop) : Prop :=
  c.applicableEditionVerified ∧ (government ∨ governmentDepartment ∨ governmentAgency)

/-- Section 25. Application to covered amounts unpaid before December 16, 1982. -/
def legacyUnpaidUtilityCostCovered (c : Context) (coveredUtilityCost notPaidBefore16December1982 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredUtilityCost ∧ notPaidBefore16December1982)

end QuebecLaw.ElectricAndGasPayment.Provisions001To027

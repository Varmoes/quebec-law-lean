namespace QuebecLaw.CourtsOfJustice.OathsCourtRecordsAndPensionEligibility

/-- Section 214. Commission for oaths and territorial extension. -/
def quebecCommissionTerritorialAuthority (ministerCommissionUnderSeal oathInQuebec authorizesOutsideQuebec : Prop) : Prop :=
  ministerCommissionUnderSeal ∧ (oathInQuebec ∨ authorizesOutsideQuebec)

/-- Section 215. Commission for a person outside Québec. -/
def outsideQuebecCommissionAuthority (ministerCommissionUnderSeal appointableResidentOfAnotherJurisdiction atPlaceOfResidence quebecProceedingOrQuebecLegalEffect otherLocationAuthorized otherPurposeAuthorized : Prop) : Prop :=
  ministerCommissionUnderSeal ∧ appointableResidentOfAnotherJurisdiction ∧ (atPlaceOfResidence ∨ otherLocationAuthorized) ∧ (quebecProceedingOrQuebecLegalEffect ∨ otherPurposeAuthorized)

/-- Section 216. Duration and fees of commissions. -/
def commissionTermsComply (withinPrescribedTerm prescribedFeeApplied : Prop) : Prop :=
  withinPrescribedTerm ∧ prescribedFeeApplied

/-- Section 217. Minister’s registers of commissioners. -/
def commissionersRegistersKept (section214CommissionersRecorded section215CommissionersRecorded : Prop) : Prop :=
  section214CommissionersRecorded ∧ section215CommissionersRecorded

/-- Section 218. Oath authority and oath-of-office exception. -/
def commissionerMayAdminister (commissionerTerritorialAuthority quebecLawRequiresOrPermits oathOfOffice officeOathPermittedBeforeCommissionerOrJustice : Prop) : Prop :=
  commissionerTerritorialAuthority ∧ quebecLawRequiresOrPermits ∧ (oathOfOffice → officeOathPermittedBeforeCommissionerOrJustice)

/-- Section 219. Authority for listed civil and military officers. -/
def section219OathAuthority (listedCivilOfficerWithinScope listedMilitaryOfficerForEnrollee : Prop) : Prop :=
  listedCivilOfficerWithinScope ∨ listedMilitaryOfficerForEnrollee

/-- Section 220. Equivalent effects under section 215. -/
def equivalentAffidavitEffect (qualifyingCivilAffidavit qualifyingMilitaryDeposition : Prop) : Prop :=
  qualifyingCivilAffidavit ∨ qualifyingMilitaryDeposition

/-- Section 221. Family and representative disqualification. -/
def affidavitRelationshipPermitted (listedFamilyMember representsAffiantInProceeding lawAuthorizesNotary : Prop) : Prop :=
  lawAuthorizesNotary ∨ ¬ (listedFamilyMember ∨ representsAffiantInProceeding)

/-- Section 222. Fee ceiling for administering or receiving an oath. -/
def oathFeeAllowed (feeCents : Nat) : Prop :=
  feeCents ≤ 500

/-- Section 223. Peace officer’s summons-proof oath and fee prohibition. -/
def summonsAffidavitComplies (peaceOfficer criminalCodeSummonsProof : Prop) (feeCents : Nat) : Prop :=
  peaceOfficer ∧ criminalCodeSummonsProof ∧ feeCents = 0

/-- Section 223.1. Registration of criminal and penal proceedings. -/
def registerEntryDutyComplies (coveredProceeding enteredInRegister : Prop) : Prop :=
  coveredProceeding → enteredInRegister

/-- Section 223.2. Separate criminal and penal registers. -/
def separateRegistersComply (separateCriminalAndPenalRegisters prescribedContent : Prop) : Prop :=
  separateCriminalAndPenalRegisters ∧ prescribedContent

/-- Section 223.3. Accounting and reporting duties. -/
def accountsAndReturnsComply (accountBooksKept returnsRequiredByLawAndMinisterMade : Prop) : Prop :=
  accountBooksKept ∧ returnsRequiredByLawAndMinisterMade

/-- Section 223.4. Inspection and document production. -/
def inspectionRequestComplies (mandatedPersonRequested allCoveredDocumentsSupplied : Prop) : Prop :=
  mandatedPersonRequested → allCoveredDocumentsSupplied

/-- Section 223.5. Ministerial accounting order permitting global payment. -/
def globalPaymentAccountingAllowed (ministerialOrder considersMoreAdvantageous fixedPaymentDates : Prop) : Prop :=
  ministerialOrder ∧ considersMoreAdvantageous ∧ fixedPaymentDates

/-- Section 223.6. Supply of registers and return forms. -/
def formsMayBeSupplied (requiredRegistersOrReturnForms : Prop) : Prop :=
  requiredRegistersOrReturnForms

/-- Section 223.6.1. Digital judicial services pilot duration. -/
def digitalPilotTermsComply (extensionMadeBeforeExpiry : Prop) (initialYears extensionYears : Nat) : Prop :=
  initialYears ≤ 3 ∧ extensionYears ≤ 3 ∧ (extensionYears > 0 → extensionMadeBeforeExpiry)

/-- Section 223.7. Appointment of constables to execute orders. -/
def constableAppointmentAuthorized (judgeOrJustice needForOrderExecution : Prop) : Prop :=
  judgeOrJustice ∧ needForOrderExecution

/-- Section 223.8. Duty to act as constable without special appointment. -/
def bailiffMustServeAsConstable (courtBailiff judgeOrJusticeRequiresService : Prop) : Prop :=
  courtBailiff ∧ judgeOrJusticeRequiresService

/-- Section 224. Filing fee default and post-filing assessment exception. -/
def requiredFilingFeeComplies (feeRequired paidBeforeFiling clerkDeterminedAmountAfterFiling paidAfterNotice : Prop) (workingDaysAfterNotice : Nat) : Prop :=
  feeRequired → paidBeforeFiling ∨ (clerkDeterminedAmountAfterFiling ∧ paidAfterNotice ∧ workingDaysAfterNotice ≤ 2)

/-- Section 224.1. Judicial pension plan’s appointment and election routes. -/
def quebecCourtPlanApplies (appointedAfter2000 earlierAppointment stillInOfficeJanuary2001 electedBeforeJanuary2002 : Prop) : Prop :=
  appointedAfter2000 ∨ (earlierAppointment ∧ stillInOfficeJanuary2001 ∧ electedBeforeJanuary2002)

/-- Section 224.2. Salary base, rate and additional contributions. -/
def pensionContributionsComply (prescribedPercentage appliedToStatutorySalaryBase includedPriorYearAdjustments paidUntilCessationSubjectToFiscalRules : Prop) : Prop :=
  prescribedPercentage ∧ appliedToStatutorySalaryBase ∧ includedPriorYearAdjustments ∧ paidUntilCessationSubjectToFiscalRules

/-- Section 224.3. Age and each credited service amount are measured in the same exact units. -/
def pensionEligible (ceasedHoldingOffice : Prop)
    (unitsPerYear age serviceForParagraph2 serviceForParagraph3 serviceForParagraph4 : Nat) : Prop :=
  ceasedHoldingOffice ∧ 0 < unitsPerYear ∧
    (65 * unitsPerYear ≤ age ∨ 217 * unitsPerYear ≤ 10 * serviceForParagraph2 ∨
      80 * unitsPerYear ≤ age + serviceForParagraph3 ∨
      (55 * unitsPerYear ≤ age ∧ 5 * unitsPerYear ≤ serviceForParagraph4))

/-- Section 224.3.1. Full and half transfer-credit rules. -/
def transferredServiceCreditComplies (recognizedTransferredUnits creditForParagraphs2And4 creditForParagraph3 : Nat) : Prop :=
  creditForParagraphs2And4 = recognizedTransferredUnits ∧ 2 * creditForParagraph3 = recognizedTransferredUnits

/-- Section 224.4. Age and service are measured in the same exact units. -/
def contributionRefundDue (ceasedHoldingOffice transferElected : Prop)
    (unitsPerYear age service : Nat) : Prop :=
  ceasedHoldingOffice ∧ 0 < unitsPerYear ∧ age < 65 * unitsPerYear ∧
    service < 2 * unitsPerYear ∧ ¬ transferElected

/-- Section 224.5. Interest rate and accrual periods. -/
def contributionInterestPeriodComplies (paidOrExemptAmount transferredAmount fromPaymentYearMidpoint fromTransferDate endsFirstDayOfBenefitOrRefundMonth prescribedRate : Prop) : Prop :=
  (paidOrExemptAmount → fromPaymentYearMidpoint) ∧ (transferredAmount → fromTransferDate) ∧ endsFirstDayOfBenefitOrRefundMonth ∧ prescribedRate

end QuebecLaw.CourtsOfJustice.OathsCourtRecordsAndPensionEligibility

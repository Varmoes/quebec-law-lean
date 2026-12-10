namespace QuebecLaw.NorthernVillages.Provisions469To502

/-- V-6.1, s. 385. Enumerated allocation bases and combinations within those bases. -/
def regionalCostShareBasisAllowed (population ratepayers area taxableImmovableValue usesUnlistedFactor : Prop) : Prop :=
  (population ∨ ratepayers ∨ area ∨ taxableImmovableValue) ∧ ¬ usesUnlistedFactor

/-- V-6.1, s. 386. Ordinance after budget adoption and allocation under §385. -/
def mayRequireMunicipalShare (budgetOrSupplementAdopted ordinance allocationUnder385 : Prop) : Prop := budgetOrSupplementAdopted ∧ ordinance ∧ allocationUnder385

/-- V-6.1, s. 387. Department head responsibility under executive supervision. -/
def departmentBudgetManagedUnderSupervision (departmentHead underExecutiveCommitteeSupervision compliesWithAct : Prop) : Prop := departmentHead ∧ underExecutiveCommitteeSupervision ∧ compliesWithAct

/-- V-6.1, s. 388. Interdepartmental transfer with recommendations and approval. -/
def appropriationTransferAllowed (betweenDepartments headsRecommend councilApproves : Prop) : Prop := betweenDepartments ∧ headsRecommend ∧ councilApproves

/-- V-6.1, s. 389. Effectiveness prerequisite for authorizing or recommending expenditure. -/
def expenditureInstrumentHasRequiredCertificate (treasurerCertifiesAvailableFunds : Prop) : Prop := treasurerCertifiesAvailableFunds

/-- V-6.1, s. 390. Carryover of appropriations for the same specified works whether commenced or not. -/
def appropriationAvailableNextYear (appropriatedInBudget specifiedWork sameWorkEnsuingFiscalYear : Prop) : Prop := appropriatedInBudget ∧ specifiedWork ∧ sameWorkEnsuingFiscalYear

/-- V-6.1, s. 391. General-fund treatment of unassigned sums. -/
def nonSpeciallyAppropriatedMoneyInGeneralFund (speciallyAppropriated : Prop) : Prop := ¬ speciallyAppropriated

/-- V-6.1, s. 392. General fund guarantee includes interest and loan amortization. -/
def generalFundGuaranteesExpense (regionalExpense : Prop) : Prop := regionalExpense

/-- V-6.1, s. 393. Authorized recipients of regional revenues. -/
def mayReceiveRegionalRevenue (treasurer designatedByTreasurer speciallyAuthorizedByCouncil : Prop) : Prop := treasurer ∨ designatedByTreasurer ∨ speciallyAuthorizedByCouncil

/-- V-6.1, s. 394. Financial ordinance subject matter. -/
def mayRegulateFinancialAdministration (financialAdministrationOrPaymentFormalities : Prop) : Prop := financialAdministrationOrPaymentFormalities

/-- V-6.1, s. 395. Direct investment classes. -/
def permittedDirectInvestmentClass (canadianBankOrCooperativeInterestDeposit canadaOrQuebecPublicFunds firstHypothecLoan : Prop) : Prop := canadianBankOrCooperativeInterestDeposit ∨ canadaOrQuebecPublicFunds ∨ firstHypothecLoan

/-- V-6.1, s. 396. Personal responsibility for knowingly paying above appropriation. -/
def treasurerPersonallyResponsible (paidByTreasurer knowinglyExceedsAppropriation : Prop) : Prop := paidByTreasurer ∧ knowinglyExceedsAppropriation

/-- V-6.1, s. 397. Municipal compensation determination on disagreement. -/
def commissionSetsCompensation (directBenefitFromServiceOrWork amountAgreed : Prop) : Prop := directBenefitFromServiceOrWork ∧ ¬ amountAgreed

/-- V-6.1, s. 398. Ministerial authorization route. -/
def ministerMayAuthorizeLoan (councilResolutionRequestsLoan : Prop) : Prop := councilResolutionRequestsLoan

/-- V-6.1, s. 398.1. Representative borrowing authority with authorization. -/
def mayBorrowOnVillageBehalf (authorizedByVillageUnder227_1 loanInVillagesNameAndOnBehalf : Prop) : Prop := authorizedByVillageUnder227_1 ∧ loanInVillagesNameAndOnBehalf

/-- V-6.1, s. 399. Audit report to council within 120 days after fiscal year. -/
def annualAuditorReportTimely (afterFiscalYearDays : Nat) : Prop := afterFiscalYearDays ≤ 120

/-- V-6.1, s. 400. Surplus as revenue or deficit as expenditure in ensuing budget. -/
def mustCarryResultToNextBudget (fiscalYearSurplusOrDeficit : Prop) : Prop := fiscalYearSurplusOrDeficit

/-- V-6.1, s. 401. Five-elector threshold, written application, five-year lookback, no duplicate and deposit gate. -/
def specialAuditRequestThreshold (electors : Nat) (writtenRequest forYearsWithinLastFive noPriorAuditForRequestedYears requiredDepositPaid : Prop) : Prop := 5 ≤ electors ∧ writtenRequest ∧ forYearsWithinLastFive ∧ noPriorAuditForRequestedYears ∧ requiredDepositPaid

/-- V-6.1, s. 402. Five-year period from auditor reporting shortage to council. -/
def treasurerClaimPrescriptionYears : Nat := 5

/-- V-6.1, s. 403. Preserves Regional Government recourse under security. -/
def treasurerSecurityRecoursePreserved (recourseUnderTreasurerSecurity : Prop) : Prop := recourseUnderTreasurerSecurity

/-- V-6.1, s. 404. Authorized recipient and place for legal service. -/
def serviceOnRegionalGovernmentCompliant (secretaryOrDesignatedOfficer servedAtOfficeOrDomicile : Prop) : Prop := secretaryOrDesignatedOfficer ∧ servedAtOfficeOrDomicile

/-- V-6.1, s. 405. Thirty-day bar for civil money-only judgments. -/
def civilPecuniaryJudgmentExecutionBar (solelyPecuniaryCivilJudgmentAgainstRegionalGovernment : Prop) (daysSinceJudgment : Nat) : Prop := solelyPecuniaryCivilJudgmentAgainstRegionalGovernment ∧ daysSinceJudgment < 30

/-- V-6.1, s. 406. Prompt payment from funds at treasurer disposal on authorization after notification. -/
def treasurerMustPayJudgment (copyNotifiedAtRegionalOffice committeeAuthorized availableFunds : Prop) : Prop := copyNotifiedAtRegionalOffice ∧ committeeAuthorized ∧ availableFunds

/-- V-6.1, s. 407. Discretion to allow time to raise necessary money. -/
def renderingCourtMayAllowTime (applicationToRenderingCourt courtDeemsTimeNecessaryToRaiseMoney : Prop) : Prop := applicationToRenderingCourt ∧ courtDeemsTimeNecessaryToRaiseMoney

/-- V-6.1, s. 408. Application as a municipality under seven listed laws. -/
def treatedAsMunicipalityUnderListedAct (listedAct : Prop) : Prop := listedAct

/-- V-6.1, s. 408.1. Payments under April 9, 2002 partnership agreement §2.5.1 exempt from taxation, fee and levy. -/
def nunavikPartnershipPaymentExempt (quebecPaymentUnderPartnershipAgreementSection2_5_1 : Prop) : Prop := quebecPaymentUnderPartnershipAgreementSection2_5_1

/-- V-6.1, s. 409. Preserves other municipal formation authority. -/
def otherMunicipalConstitutionPermitted (underOtherGeneralOrSpecialAct : Prop) : Prop := underOtherGeneralOrSpecialAct

/-- V-6.1, s. 410. Ordinary Gazette commencement or stated future date. -/
def ordinaryOrderEffectiveDate (gazettePublication : Nat) (statedFutureDate : Option Nat) : Nat := statedFutureDate.getD gazettePublication

/-- V-6.1, s. 411. Repayment-grant and interest immunity unless qualifying final judgment. -/
def borrowedSumGrantProtectedFromSeizure (qualifyingGrantOrInterest finalJudgmentForQualifiedLenderOrHolder : Prop) : Prop := qualifyingGrantOrInterest ∧ ¬ finalJudgmentForQualifiedLenderOrHolder

/-- V-6.1, s. 412. Interim appointments until Regional officers take oath. -/
def ministerialInterimOfficerAppointment (appointedRegionalOfficersTakenOath : Prop) : Prop := ¬ appointedRegionalOfficersTakenOath

/-- V-6.1, s. 413. Applicable Québec law applies subject to preservation of V-6.1. -/
def quebecLawAppliesToRegionalGovernment (applicableToRegionalGovernment derogatesFromAct : Prop) : Prop := applicableToRegionalGovernment ∧ ¬ derogatesFromAct

/-- V-6.1, s. 414. Minister responsible subject to express §§369–379 exception, applied to verified section numbers. -/
def generalMinisterialResponsibility (sectionOfThisAct : Nat) : Prop := sectionOfThisAct < 369 ∨ 379 < sectionOfThisAct

end QuebecLaw.NorthernVillages.Provisions469To502

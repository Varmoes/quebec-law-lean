import Std

namespace QuebecLaw.HealthInsuranceBoard.Provisions091To174

/-- R-5, s. 34.0.0.4. Models the ministerial opinion gateway to excluding section 34.0.0.3. -/
def contributionReductionPurposeException (verifiedApplicableVersion : Prop)
    (coveredPayPeriod ministerFindsNoContributionReductionPurposeOrExpectedResult : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPayPeriod ∧ ministerFindsNoContributionReductionPurposeOrExpectedResult)

/-- R-5, s. 34.0.1. Models the gateway for deeming the wage payer an employer. -/
def deemedEmployerForUncoveredWages (verifiedApplicableVersion : Prop)
    (wagesPaid excludedTaxationActAmount noOtherEmployerContributionDue noDutyToReportAtPayingEmployer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (wagesPaid ∧ ¬ excludedTaxationActAmount ∧ noOtherEmployerContributionDue ∧ noDutyToReportAtPayingEmployer)

/-- R-5, s. 34.0.2. Models deemed reporting at the Québec establishment in the secondment period. -/
def secondedEmployeeDeemedQuebecEstablishment (verifiedApplicableVersion : Prop)
    (reciprocityAgreement employeeSecondedByEmployerWithQuebecEstablishment QuebecLawAloneUnderAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reciprocityAgreement ∧ employeeSecondedByEmployerWithQuebecEstablishment ∧ QuebecLawAloneUnderAgreement)

/-- R-5, s. 34.1. Models the historical obligation to remit an equivalent amount at each maturity. -/
def historicalCollectiveContributionUndertaking (verifiedApplicableVersion : Prop)
    (coveredCollectiveAgreement preReplacementContributionUndertaken undertakingContinues : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCollectiveAgreement ∧ preReplacementContributionUndertaken ∧ undertakingContinues)

/-- R-5, s. 34.1.0.3. Models the aggregate ceiling under section 34(6)(d.1)(i). -/
def investmentContributionExemptionCap (verifiedApplicableVersion : Prop)
    (notPayable aggregateProjectExemptions : Nat) : Prop :=
  verifiedApplicableVersion ∧ (notPayable ≤ aggregateProjectExemptions)

/-- R-5, s. 34.1.0.3.1. Models the ceiling under section 34(6)(d.1)(ii). -/
def investmentContributionHolidayCap (verifiedApplicableVersion : Prop)
    (notPayable contributionHoliday : Nat) : Prop :=
  verifiedApplicableVersion ∧ (notPayable ≤ contributionHoliday)

/-- R-5, s. 34.1.0.4. Models the ordinary 15% partnership limit for exact amounts. -/
def ordinaryPartnershipAssistanceLimit (verifiedApplicableVersion : Prop)
    (ordinaryBranchApplies : Prop) (qualifiedCapitalAtEndOfStartup assistanceLimit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryBranchApplies ∧ 100 * assistanceLimit = 15 * qualifiedCapitalAtEndOfStartup)

/-- R-5, s. 34.1.0.5. Models the exemption cap under section 34(6)(d.2). -/
def employerProjectExemptionCap (verifiedApplicableVersion : Prop)
    (notPayable amountUnderSecondParagraph : Nat) : Prop :=
  verifiedApplicableVersion ∧ (notPayable ≤ amountUnderSecondParagraph)

/-- R-5, s. 34.1.0.6. Models the ordinary cumulative-expense formula using an exact statutory rate ratio. -/
def ordinaryTotalTaxAssistance (verifiedApplicableVersion : Prop)
    (ordinaryNonAcquisitionBranch : Prop) (cumulativeEligibleExpenses rateNumerator rateDenominator assistance : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryNonAcquisitionBranch ∧ 0 < rateDenominator ∧ rateDenominator * assistance = cumulativeEligibleExpenses * rateNumerator)

/-- R-5, s. 34.1.1. Models the residency test and statutory tax exemptions. -/
def individualFundContributionApplies (verifiedApplicableVersion : Prop)
    (quebecResidentOnLastDay specifiedTaxExemption : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecResidentOnLastDay ∧ ¬ specifiedTaxExemption)

/-- R-5, s. 34.1.2. Models the alternative year-end date for section 34.1.1. -/
def individualContributionDeemedYearEnd (verifiedApplicableVersion : Prop)
    (deathOrDepartureApplies : Prop) (deathOrLastResidenceDay deemedYearEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deathOrDepartureApplies ∧ deemedYearEnd = deathOrLastResidenceDay)

/-- R-5, s. 34.1.3. Models the corresponding residence deeming for this subdivision. -/
def individualContributionDeemedResidence (verifiedApplicableVersion : Prop)
    (deemedQuebecResidentThroughoutForTaxationActPartOne : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedQuebecResidentThroughoutForTaxationActPartOne)

/-- R-5, s. 34.1.4. Models the difference between the two statutory aggregates. -/
def individualContributionIncome (verifiedApplicableVersion : Prop)
    (allStatutoryInclusions allStatutoryDeductions totalIncome : Int) : Prop :=
  verifiedApplicableVersion ∧ (totalIncome = allStatutoryInclusions - allStatutoryDeductions)

/-- R-5, s. 34.1.5. Models the residency-period filter and whole-year computation assumption. -/
def partYearIncomeCanadianResidenceFilter (verifiedApplicableVersion : Prop)
    (partYearCanadianResident relevantItemFromResidentPeriod computedAsWholeTaxYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partYearCanadianResident ∧ relevantItemFromResidentPeriod ∧ computedAsWholeTaxYear)

/-- R-5, s. 34.1.6. Models the express overall ceiling. -/
def individualContributionMaximum (verifiedApplicableVersion : Prop)
    (contributionDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (contributionDollars ≤ 1000)

/-- R-5, s. 34.1.6.1. Models the post-2004 indexation ratio before rounding. -/
def indexationPriorAmountRatio (verifiedApplicableVersion : Prop)
    (year priorAmount currentIndex previousIndex indexedAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2004 < year ∧ 0 < previousIndex ∧ previousIndex * indexedAmount = priorAmount * currentIndex)

/-- R-5, s. 34.1.7. Models the numbered section 1000–1002 incorporation branch. -/
def individualContributionSelectedTaxSections (verifiedApplicableVersion : Prop)
    (inconsistentWithSubdivision : Prop) (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ inconsistentWithSubdivision ∧ 1000 ≤ sectionNumber ∧ sectionNumber ≤ 1002)

/-- R-5, s. 34.1.8. Models exemption from instalments where none are required under Taxation Act Part I. -/
def individualContributionInstalmentException (verifiedApplicableVersion : Prop)
    (partOneTaxPartialPaymentsRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ partOneTaxPartialPaymentsRequired)

/-- R-5, s. 34.1.9. Models eligibility and timing of the election-based deemed overpayment. -/
def corporateElectionDeemedOverpayment (verifiedApplicableVersion : Prop)
    (corporationUnderSpecifiedTaxSections prescribedElectionFiled : Prop) (filingDay deemedOverpaymentDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (corporationUnderSpecifiedTaxSections ∧ prescribedElectionFiled ∧ filingDay = deemedOverpaymentDay)

/-- R-5, s. 34.1.10. Models the applicable determination and notice sequence. -/
def corporateOverpaymentDetermination (verifiedApplicableVersion : Prop)
    (qualifyingFormFiled determinedRefund sentNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingFormFiled ∧ determinedRefund ∧ sentNotice)

/-- R-5, s. 34.1.11. Models the tax revenue source for the refund. -/
def corporateRefundFundingSource (verifiedApplicableVersion : Prop)
    (refundUnder34_1_9 fromTaxationActRevenue : Prop) : Prop :=
  verifiedApplicableVersion ∧ (refundUnder34_1_9 ∧ fromTaxationActRevenue)

/-- R-5, s. 34.1.12. Models the pre-2021 employer and strict payroll threshold gate. -/
def pre2021EmployerPayrollRefundGate (verifiedApplicableVersion : Prop)
    (specifiedEmployer prescribedFormEnclosed : Prop) (year payroll threshold : Nat) : Prop :=
  verifiedApplicableVersion ∧ (specifiedEmployer ∧ prescribedFormEnclosed ∧ year < 2021 ∧ payroll < threshold)

/-- R-5, s. 34.1.12.1. Models the scope of the special 2018 refund computation. -/
def employer2018OverpaymentSpecialRule (verifiedApplicableVersion : Prop)
    (year : Nat) (specifiedEmployerWithin34_1_12 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (year = 2018 ∧ specifiedEmployerWithin34_1_12)

/-- R-5, s. 34.1.13. Models the agreement participants and allocation limit. -/
def associatedEmployerAllocationCeiling (verifiedApplicableVersion : Prop)
    (allYearEndAssociatedEmployersAgreed : Prop) (allocatedAggregate eligibleExcess : Nat) : Prop :=
  verifiedApplicableVersion ∧ (allYearEndAssociatedEmployersAgreed ∧ allocatedAggregate ≤ eligibleExcess)

/-- R-5, s. 34.1.14. Models ministerial allocation when no compliant agreement follows written notice. -/
def ministerialAllocationAfterNotice (verifiedApplicableVersion : Prop)
    (associatedAtYearEnd writtenNotice noAgreementFiledWithin30Days : Prop) : Prop :=
  verifiedApplicableVersion ∧ (associatedAtYearEnd ∧ writtenNotice ∧ noAgreementFiledWithin30Days)

/-- R-5, s. 34.1.15. Models the merger and immediate-successor gateways to applying transitional rules. -/
def employerSuccessorTransition (verifiedApplicableVersion : Prop)
    (qualifyingCorporateMerger immediatelySucceedingCorporationOrPartnership : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingCorporateMerger ∨ immediatelySucceedingCorporationOrPartnership)

/-- R-5, s. 34.1.16. Models the determination and notice duties after a payroll refund filing. -/
def payrollRefundDetermination (verifiedApplicableVersion : Prop)
    (prescribedFormUnder34_1_12Filed determinedRefund sentNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribedFormUnder34_1_12Filed ∧ determinedRefund ∧ sentNotice)

/-- R-5, s. 34.1.17. Models deemed overpayment eligibility for specified public secondments. -/
def governmentSecondmentOverpaymentGate (verifiedApplicableVersion : Prop)
    (employerIsStateOrMandatary coveredWages employeeDeemedReportingUnderRegulationSection4 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employerIsStateOrMandatary ∧ coveredWages ∧ employeeDeemedReportingUnderRegulationSection4)

/-- R-5, s. 34.1.18. Models the four-year filing and supporting-document requirements. -/
def governmentSecondmentReimbursementApplication (verifiedApplicableVersion : Prop)
    (writtenApplication requiredSupportingDocumentsIncluded withinFourYearsAfterYearEnd : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writtenApplication ∧ requiredSupportingDocumentsIncluded ∧ withinFourYearsAfterYearEnd)

/-- R-5, s. 34.1.18.1. Models deemed overpayment prerequisites subject to paragraph three. -/
def designatedEmployerOverpaymentGate (verifiedApplicableVersion : Prop)
    (designatedEmployer requiredEnclosuresWithReturn statutoryQualificationMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (designatedEmployer ∧ requiredEnclosuresWithReturn ∧ statutoryQualificationMet)

/-- R-5, s. 34.1.18.2. Models the required determination and notice workflow. -/
def designatedEmployerDetermination (verifiedApplicableVersion : Prop)
    (documentsUnder34_1_18_1Filed determinedOverpayment noticeSent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (documentsUnder34_1_18_1Filed ∧ determinedOverpayment ∧ noticeSent)

/-- R-5, s. 34.2. Models the interest requirement and the two exclusions. -/
def refundedAmountInterestGate (verifiedApplicableVersion : Prop)
    (refundedOrAppliedToOtherLiability contributionUnderSubdivision3 overpaymentUnderSubdivision3_1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (refundedOrAppliedToOtherLiability ∧ ¬ contributionUnderSubdivision3 ∧ ¬ overpaymentUnderSubdivision3_1)

/-- R-5, s. 35. Models the subject matter of paragraph a. -/
def deemedWorkLocationRegulatoryScope (verifiedApplicableVersion : Prop)
    (prescribesWhenEmployeeReportsAtQuebecEstablishmentFor34 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribesWhenEmployeeReportsAtQuebecEstablishmentFor34)

/-- R-5, s. 36. Models commencement on Gazette publication, separate from any prescribed effective date. -/
def fundRegulationCommencement (verifiedApplicableVersion : Prop)
    (publicationDate commencementDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (publicationDate = commencementDate)

/-- R-5, s. 37. Models the division’s listed fiscal-law classification. -/
def healthServicesContributionDivisionFiscalLaw (verifiedApplicableVersion : Prop)
    (fiscalLawChapter : String) : Prop :=
  verifiedApplicableVersion ∧ (fiscalLawChapter = "A-6.002")

/-- R-5, s. 37.1. Models a non-2021 average using rates expressed in hundredths of a percentage point, rounding halves upward. -/
def averageContributionRateOutside2021 (verifiedApplicableVersion : Prop)
    (year rateCurrent ratePrevious roundedAverage : Nat) : Prop :=
  verifiedApplicableVersion ∧ (year ≠ 2021 ∧ roundedAverage = (rateCurrent + ratePrevious + 1) / 2)

/-- R-5, s. 37.2.2. Models the deemed income under hypothetical Québec and Canadian residence for the applicable period. -/
def familyIncomeNonresidentDeeming (verifiedApplicableVersion : Prop)
    (notResidentCanadaThroughout diedDuringYear : Prop) (wholeYearHypotheticalIncome preDeathHypotheticalIncome deemedIncome : Int) : Prop :=
  verifiedApplicableVersion ∧ (notResidentCanadaThroughout ∧ (diedDuringYear → deemedIncome = preDeathHypotheticalIncome) ∧ (¬ diedDuringYear → deemedIncome = wholeYearHypotheticalIncome))

/-- R-5, s. 37.4. Models the published baseline in paragraph a(i). -/
def singleWithoutChildrenBaseReduction (verifiedApplicableVersion : Prop)
    (eligibleSpouse : Prop) (children amount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ eligibleSpouse ∧ children = 0 ∧ amount = 19500)

/-- R-5, s. 37.6. Models the operative lesser-of comparison. -/
def drugInsurancePremiumLesserAmount (verifiedApplicableVersion : Prop)
    (monthlyAggregate incomeBasedAggregate premium : Nat) : Prop :=
  verifiedApplicableVersion ∧ (premium = min monthlyAggregate incomeBasedAggregate)

/-- R-5, s. 37.7. Models the insurance-based branch of excluded beneficiaries. -/
def groupCoverageExcludedBeneficiary (verifiedApplicableVersion : Prop)
    (coveredByQualifyingGroupContractBenefitPlanOrIndividualContract : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredByQualifyingGroupContractBenefitPlanOrIndividualContract)

/-- R-5, s. 37.8. Models the additional amount paid by the elector and the deemed zero premium for the eligible spouse. -/
def spouseElectionTransfersPremium (verifiedApplicableVersion : Prop)
    (prescribedElectionMade : Prop) (otherwiseSpousePremium electingPersonExtra spousePremium : Nat) : Prop :=
  verifiedApplicableVersion ∧ (prescribedElectionMade ∧ electingPersonExtra = otherwiseSpousePremium ∧ spousePremium = 0)

/-- R-5, s. 37.8.1. Models adding qualifying preceding-year premium differences. -/
def priorIncomeAllocationPremiumAddition (verifiedApplicableVersion : Prop)
    (deductionUnder37_4_b : Prop) (priorYearPremiumIncreases : List Nat) (otherwisePremium totalPremium : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deductionUnder37_4_b ∧ totalPremium = otherwisePremium + priorYearPremiumIncreases.sum)

/-- R-5, s. 37.9. Models the deadline tied to the actual or hypothetical income tax filing date. -/
def prescribedPremiumFormDeadline (verifiedApplicableVersion : Prop)
    (formRequired : Prop) (sentDay returnFilingDeadline : Nat) : Prop :=
  verifiedApplicableVersion ∧ (formRequired ∧ sentDay ≤ returnFilingDeadline)

/-- R-5, s. 37.10. Models the exclusion of the listed Taxation Act sections for the spouse election. -/
def spouseElectionInstalmentSectionsExcluded (verifiedApplicableVersion : Prop)
    (matterUnder37_8 : Prop) (sectionLabel : String) : Prop :=
  verifiedApplicableVersion ∧ (matterUnder37_8 ∧ sectionLabel ∈ ["1025", "1026", "1026.0.1"])

/-- R-5, s. 37.11. Models the instalment exception for section 37.6. -/
def drugInsurancePremiumInstalmentException (verifiedApplicableVersion : Prop)
    (taxationActPartOneInstalmentDuty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ taxationActPartOneInstalmentDuty)

/-- R-5, s. 37.12. Models the allowable addressees and medical-information exclusion. -/
def informationDemandExcludesMedicalData (verifiedApplicableVersion : Prop)
    (recipientPublicBodyOrPrescribedClass personalMedicalInformation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recipientPublicBodyOrPrescribedClass ∧ ¬ personalMedicalInformation)

/-- R-5, s. 37.13. Models the amount-prescribing regulation power in paragraph a. -/
def governmentMayPrescribeDivisionAmount (verifiedApplicableVersion : Prop)
    (amountContemplatedAsPrescribedByDivision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountContemplatedAsPrescribedByDivision)

/-- R-5, s. 37.14. Models the 1 January 1997 floor for earlier effect, using YYYYMMDD. -/
def drugInsuranceRegulationRetroactivityFloor (verifiedApplicableVersion : Prop)
    (effectiveBeforePublication : Prop) (effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (effectiveBeforePublication ∧ 19970101 ≤ effectiveDate)

/-- R-5, s. 37.15. Models the division’s fiscal-law classification. -/
def drugInsuranceDivisionFiscalLaw (verifiedApplicableVersion : Prop)
    (fiscalLawChapter : String) : Prop :=
  verifiedApplicableVersion ∧ (fiscalLawChapter = "A-6.002")

/-- R-5, s. 37.16. Models the ordinary due-date branch. -/
def ordinaryHealthContributionDueDate (verifiedApplicableVersion : Prop)
    (specialDeathWindowApplies : Prop) (april30FollowingYear dueDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ specialDeathWindowApplies ∧ dueDate = april30FollowingYear)

/-- R-5, s. 37.16.1. Models income deeming for the taxation year beginning on bankruptcy. -/
def bankruptcyIncomeDeeming (verifiedApplicableVersion : Prop)
    (becameBankruptDuringYear : Prop) (taxYearBeginningOnBankruptcyIncome deemedIncome : Int) : Prop :=
  verifiedApplicableVersion ∧ (becameBankruptDuringYear ∧ deemedIncome = taxYearBeginningOnBankruptcyIncome)

/-- R-5, s. 37.17. Models the historical zero base component in the published 2016 bracket. -/
def historical2016LowIncomeContributionComponent (verifiedApplicableVersion : Prop)
    (year income baseComponent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (year = 2016 ∧ income ≤ 134095 ∧ baseComponent = 0)

/-- R-5, s. 37.18. Models residency, age and exemption conditions. -/
def individualHealthContributionScope (verifiedApplicableVersion : Prop)
    (residentQuebecAtEnd exemptIndividual : Prop) (ageAtEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (residentQuebecAtEnd ∧ 18 ≤ ageAtEnd ∧ ¬ exemptIndividual)

/-- R-5, s. 37.19. Models the alternative date for age and Québec residence tests. -/
def healthContributionAlternativeYearEnd (verifiedApplicableVersion : Prop)
    (deathOrDepartureDuringYear : Prop) (actualDeathOrLastResidenceDay deemedYearEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deathOrDepartureDuringYear ∧ deemedYearEnd = actualDeathOrLastResidenceDay)

/-- R-5, s. 37.20. Models the deemed-residence rule and express section 8(a) exception. -/
def healthContributionDeemedResident (verifiedApplicableVersion : Prop)
    (deemedResidentForPartOne onlyDeemedUnderTaxationAct8_a : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedResidentForPartOne ∧ ¬ onlyDeemedUnderTaxationAct8_a)

/-- R-5, s. 37.21. Models the first incorporated range subject to conflict and adaptation. -/
def healthContributionSelectedIncorporation (verifiedApplicableVersion : Prop)
    (contraryToDivision : Prop) (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ contraryToDivision ∧ 1000 ≤ sectionNumber ∧ sectionNumber ≤ 1002)

/-- R-5, s. 37.21.1. Models the declared-exempt branch of the health contribution withholding exception. -/
def healthContributionNoWithholding (verifiedApplicableVersion : Prop)
    (coveredRemuneration ordinarilyWithheld providedReturnUnder1015_3 declaredExemptIndividual : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredRemuneration ∧ ordinarilyWithheld ∧ providedReturnUnder1015_3 ∧ declaredExemptIndividual)

/-- R-5, s. 37.22. Models the section 37.17 instalment exception. -/
def healthContributionInstalmentException (verifiedApplicableVersion : Prop)
    (taxationActPartOneInstalmentsRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ taxationActPartOneInstalmentsRequired)

/-- R-5, s. 37.23. Models the division’s listed fiscal-law classification. -/
def healthContributionDivisionFiscalLaw (verifiedApplicableVersion : Prop)
    (fiscalLawChapter : String) : Prop :=
  verifiedApplicableVersion ∧ (fiscalLawChapter = "A-6.002")

/-- R-5, s. 38. Models the fund’s two statutory purpose branches. -/
def healthServicesFundPermittedPurposes (verifiedApplicableVersion : Prop)
    (boardStatutoryPaymentsExceptRecoverable hospitalServiceProgramFinancing : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardStatutoryPaymentsExceptRecoverable ∨ hospitalServiceProgramFinancing)

/-- R-5, s. 39. Models the monthly minimum transfer frequency for eligible contributions. -/
def healthServicesContributionTransferFrequency (verifiedApplicableVersion : Prop)
    (contributionUnder34Or34_1_1 : Prop) (monthlyTransfers : Nat) : Prop :=
  verifiedApplicableVersion ∧ (contributionUnder34Or34_1_1 ∧ 1 ≤ monthlyTransfers)

/-- R-5, s. 40. Models the constraint on ministerial disposition of fund amounts. -/
def healthServicesFundDisbursementNeeds (verifiedApplicableVersion : Prop)
    (forNeedsOfBoardOrHealthMinistry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (forNeedsOfBoardOrHealthMinistry)

/-- R-5, s. 40.1. Models the contribution receipt branch for deposits into the Prescription Drug Insurance Fund. -/
def prescriptionFundTaxReceipts (verifiedApplicableVersion : Prop)
    (remittedByRevenueMinister under37_6Or37_8 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (remittedByRevenueMinister ∧ under37_6Or37_8)

/-- R-5, s. 40.1.1. Models minimum combined financing and the statutory cap on the Consolidated Revenue Fund supplement. -/
def prescriptionFundSupplementBounded (verifiedApplicableVersion : Prop)
    (ordinaryReceipts supplement obligations allowableServiceAndAdministrationCosts : Nat) : Prop :=
  verifiedApplicableVersion ∧ (obligations ≤ ordinaryReceipts + supplement ∧ supplement ≤ allowableServiceAndAdministrationCosts)

/-- R-5, s. 40.2. Models the three expenditure classes. -/
def prescriptionFundPermittedPayment (verifiedApplicableVersion : Prop)
    (coveredMedicationOrServiceCosts approvedAdministrationExpenses advanceLoanRepaymentOrInterest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredMedicationOrServiceCosts ∨ approvedAdministrationExpenses ∨ advanceLoanRepaymentOrInterest)

/-- R-5, s. 40.3. Models long-term deposit coverage of statutory expenses. -/
def prescriptionFundLongTermCoverage (verifiedApplicableVersion : Prop)
    (deposits expenses : Nat) : Prop :=
  verifiedApplicableVersion ∧ (expenses ≤ deposits)

/-- R-5, s. 40.4. Models the required annual budget amount categories. -/
def prescriptionFundAnnualBudgetAmounts (verifiedApplicableVersion : Prop)
    (contains40_1Amounts contains40_1_1Amounts contains40_2Amounts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contains40_1Amounts ∧ contains40_1_1Amounts ∧ contains40_2Amounts)

/-- R-5, s. 40.5. Models the Finance Minister’s advance gateway. -/
def prescriptionFundAdvanceConditions (verifiedApplicableVersion : Prop)
    (governmentAuthorized compliesWithGovernmentConditions advanceFromConsolidatedRevenueFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentAuthorized ∧ compliesWithGovernmentConditions ∧ advanceFromConsolidatedRevenueFund)

/-- R-5, s. 40.6. Models the designated manager of fund sums. -/
def prescriptionFundManagedByBoard (verifiedApplicableVersion : Prop)
    (managerIsBoard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (managerIsBoard)

/-- R-5, s. 40.7. Models the fixed fiscal year-end date. -/
def prescriptionFundYearEnd (verifiedApplicableVersion : Prop)
    (month day : Nat) : Prop :=
  verifiedApplicableVersion ∧ (month = 3 ∧ day = 31)

/-- R-5, s. 40.8. Models timing and permitted depositories. -/
def prescriptionFundDepositOnCollection (verifiedApplicableVersion : Prop)
    (coveredReceipts depositedAsCollected eligibleBankOrFinancialCoop : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredReceipts ∧ depositedAsCollected ∧ eligibleBankOrFinancialCoop)

/-- R-5, s. 40.9. Models the annual report deadline, recipient and accounting period. -/
def prescriptionFundAnnualReportDeadline (verifiedApplicableVersion : Prop)
    (reportDay july31 : Nat) (reportToHealthMinister precedingFiscalYearOperations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportDay ≤ july31 ∧ reportToHealthMinister ∧ precedingFiscalYearOperations)

/-- R-5, s. 41. Models the Finance Minister’s authority to advance working-fund amounts. -/
def boardWorkingFundAdvance (verifiedApplicableVersion : Prop)
    (governmentAuthorized governmentConditionsMet necessaryForWorkingFundOfActs fromConsolidatedRevenueFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentAuthorized ∧ governmentConditionsMet ∧ necessaryForWorkingFundOfActs ∧ fromConsolidatedRevenueFund)

/-- R-5, s. 42. Models the responsibility allocation written in the section itself. -/
def ministerialResponsibilityAllocation (verifiedApplicableVersion : Prop)
    (chapterFourDivisionsOneThroughOnePointTwo chapterFourDivisionsTwoOrThree : Prop) (healthMinister revenueMinister financeMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (((chapterFourDivisionsOneThroughOnePointTwo → revenueMinister) ∧ (chapterFourDivisionsTwoOrThree → financeMinister) ∧ (¬ chapterFourDivisionsOneThroughOnePointTwo ∧ ¬ chapterFourDivisionsTwoOrThree → healthMinister)))

end QuebecLaw.HealthInsuranceBoard.Provisions091To174

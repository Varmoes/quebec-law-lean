namespace QuebecLaw.WorkforceSkills.Provisions047To091

/-- D-8.3 s. 34. Subsidy-program content and ministerial approval of scales and limits. -/
def subsidyProgramCoreComplies (establishedByCommission eligibilityCriteriaSet scalesAndLimitsSet
    grantTermsAndConditionsSet ministerApprovedScalesAndLimits : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (establishedByCommission ∧ eligibilityCriteriaSet ∧
    scalesAndLimitsSet ∧ grantTermsAndConditionsSet ∧ ministerApprovedScalesAndLimits)

/-- D-8.3 s. 34.1. Annual allocation report, statutory addressees and prescribed format. -/
def annualAllocationReportComplies (coveredSection27_1_1Amounts annualReport
    submittedToResponsibleAndFinanceMinisters formAndMannerDeterminedByMinisters
    sentToNamedEducationAndHigherEducationMinisters : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSection27_1_1Amounts ∧ annualReport ∧
    submittedToResponsibleAndFinanceMinisters ∧ formAndMannerDeterminedByMinisters ∧
    sentToNamedEducationAndHigherEducationMinisters)

/-- D-8.3 s. 35. Investment pursuant to an approved Commission regulation. -/
def fundInvestmentAuthorized (ministerInvests fundMoney complianceWithCommissionRegulation
    governmentApprovedRegulation : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerInvests ∧ fundMoney ∧
    complianceWithCommissionRegulation ∧ governmentApprovedRegulation)

/-- D-8.3 s. 36. Borrowing route from statutory financing fund through finance minister. -/
def fundBorrowingAuthorized (borrowingMinisterAdministersFund borrowedFromMinisterOfFinance
    drawnFromStatutoryFinancingFund : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (borrowingMinisterAdministersFund ∧
    borrowedFromMinisterOfFinance ∧ drawnFromStatutoryFinancingFund)

/-- D-8.3 s. 37. Government authorization and conditions for an advance from consolidated revenues.
    -/
def advanceFromConsolidatedRevenueFundAuthorized (ministerOfFinanceAdvances
    drawnFromConsolidatedRevenueFund governmentAuthorized governmentConditionsMet : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOfFinanceAdvances ∧ drawnFromConsolidatedRevenueFund ∧
    governmentAuthorized ∧ governmentConditionsMet)

/-- D-8.3 s. 38. Same-year spending and obligation cost ceiling. -/
def fiscalYearCommitmentWithinLimit (payments sameYearObligationCosts availableForYear : Nat)
    (figuresForSameFundFiscalYear : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (figuresForSameFundFiscalYear ∧ payments +
    sameYearObligationCosts ≤ availableForYear)

/-- D-8.3 s. 40. Fund year-end date. -/
def fundFiscalYearEndsOn (month day : Nat) (dateIsFundFiscalYearEnd : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (dateIsFundFiscalYearEnd ∧ month = 3 ∧ day = 31)

/-- D-8.3 s. 41. Annual filing deadline and both financial and activity disclosures. -/
def fundReportFilingComplies (ministerFiledBySeptember30 fundFinancialStatements
    includedPrecedingYearActivityReport statutoryExpensesSeparatelyStated
    recipientsAndAmountsStated : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerFiledBySeptember30 ∧ fundFinancialStatements ∧
    includedPrecedingYearActivityReport ∧ statutoryExpensesSeparatelyStated ∧
    recipientsAndAmountsStated)

/-- D-8.3 s. 42. Separate tabling timing for sitting Assembly or resumption. -/
def assemblyTablingTimely (assemblyWasSitting reportsTabledWithin15DaysOfReceipt
    reportsTabledWithin15DaysOfResumption : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((assemblyWasSitting ∧ reportsTabledWithin15DaysOfReceipt) ∨ (¬
    assemblyWasSitting ∧ reportsTabledWithin15DaysOfResumption))

/-- D-8.3 s. 43. Annual review by competent Assembly committee. -/
def committeeExaminationDutyComplies (competentAssemblyCommittee
    examinedFinancialStatementsAndReport annualExamination : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (competentAssemblyCommittee ∧
    examinedFinancialStatementsAndReport ∧ annualExamination)

/-- D-8.3 s. 44. Annual audit, additional audit on order and accompaniment requirement. -/
def auditorGeneralAuditDutiesComply (annualAuditPerformed governmentOrderedAdditionalAudit
    additionalAuditPerformed auditorsReportAccompaniesStatementsAndActivityReport : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (annualAuditPerformed ∧ (governmentOrderedAdditionalAudit →
    additionalAuditPerformed) ∧ auditorsReportAccompaniesStatementsAndActivityReport)

/-- D-8.3 s. 44.5. Recognition criteria and one-committee-per-sector limit. -/
def sectorWorkforceCommitteeRecognitionAvailable (commissionRecognizes legalPerson
    identifiesSectorWorkforceDevelopmentNeeds supportsSectorSkillsImprovement
    existingRecognizedCommitteeInSector : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (commissionRecognizes ∧ legalPerson ∧
    identifiesSectorWorkforceDevelopmentNeeds ∧ supportsSectorSkillsImprovement ∧ ¬
    existingRecognizedCommitteeInSector)

/-- D-8.3 s. 44.6. Alternative framework and sector-partner strategy routes. -/
def recognizedCommitteeSkillsInitiativeAuthorized (recognizedSectorCommittee
    supportsSkillsInOwnSector frameworkImplementationWithinChapterII_1
    strategiesOrPlansWithMainPartnersMeetingSectorNeeds : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (recognizedSectorCommittee ∧ supportsSkillsInOwnSector ∧
    (frameworkImplementationWithinChapterII_1 ∨
    strategiesOrPlansWithMainPartnersMeetingSectorNeeds))

/-- D-8.3 s. 64. Application from 1996. -/
def employerTrainingParticipationTemporalScope (year : Nat) (employerTrainingParticipation : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (employerTrainingParticipation ∧ 1996 ≤ year)

/-- D-8.3 s. 64.1. Historical 1996 contribution and deemed expenditure treatment. -/
def constructionContributionIncludedFor1996 (paidYear : Nat) (constructionIndustryEmployer
    paidToOrder1883_92TrainingPlanFund : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (constructionIndustryEmployer ∧
    paidToOrder1883_92TrainingPlanFund ∧ (paidYear = 1995 ∨ paidYear = 1996))

/-- D-8.3 s. 64.2. Historical 1997 contribution and deemed expenditure treatment. -/
def constructionContributionIncludedFor1997 (paidYear : Nat) (constructionIndustryEmployer
    paidToOrder1883_92TrainingPlanFund paidToFundUnderCurrentSectorCollectiveAgreement : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (constructionIndustryEmployer ∧ paidYear = 1997 ∧
    (paidToOrder1883_92TrainingPlanFund ∨ paidToFundUnderCurrentSectorCollectiveAgreement))

/-- D-8.3 s. 65. Historical transfer of specified regulatory powers. -/
def historicalGovernmentRegulatorySubstitutionApplies (beforeJanuary1_1996
    eligibleTrainingExpenditurePowerUnderChapterII section21Paragraph2Or3 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (beforeJanuary1_1996 ∧
    eligibleTrainingExpenditurePowerUnderChapterII ∧ ¬ section21Paragraph2Or3)

/-- D-8.3 s. 66. First statutory examination covers fiscal year ending in 1998. -/
def firstCommitteeExaminationFiscalYear (fiscalYearEnding : Nat) (section43FirstExamination : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (section43FirstExamination ∧ fiscalYearEnding = 1998)

/-- D-8.3 s. 67. Preserves statutory assignment and exception. -/
def statutoryMinisterialAssignmentComplies (divisionIIOfChapterII
    designatedEmploymentAndSocialSolidarityMinister designatedRevenueMinister : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((divisionIIOfChapterII ∧ designatedRevenueMinister) ∨ (¬
    divisionIIOfChapterII ∧ designatedEmploymentAndSocialSolidarityMinister))

end QuebecLaw.WorkforceSkills.Provisions047To091

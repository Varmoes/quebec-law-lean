namespace QuebecLaw.FinancialDistribution.HistoricalCertificateQualifications

/-- Archived rules require verification of the version applicable to the historical event. -/
def historicalApplicability (verifiedEventAndVersionBeforeRevocation : Prop) : Prop :=
  verifiedEventAndVersionBeforeRevocation

inductive ArchiveEdition where
  | french | english

inductive CertificateTitle where
  | financialSecurityAdvisor | accidentSicknessRepresentative
  | groupInsuranceAndAnnuityPlansAdvisor | groupInsurancePlansAdvisor | groupAnnuityPlansAdvisor
  | damageInsuranceAgent | damageInsuranceBroker
  | personalLinesDamageInsuranceAgent | personalLinesDamageInsuranceBroker
  | commercialLinesDamageInsuranceAgent | commercialLinesDamageInsuranceBroker
  | claimsAdjuster | personalLinesClaimsAdjuster | commercialLinesClaimsAdjuster
  | financialPlanner | financialPlannerAbbreviation | mortgageBroker
  deriving DecidableEq

inductive CertificateClass where
  | accidentAndSickness | groupInsurancePlans | groupAnnuityPlans
  | personalLinesDamageInsurance | commercialLinesDamageInsurance | personalLinesClaims
  | commercialLinesClaims
  deriving DecidableEq

inductive PersonalLinesScope where
  | domesticPropertyAndLiability
  | residentialBuilding (dwellings : Nat)
  | other

def personalLinesScopeAllowed : PersonalLinesScope → Prop
  | .domesticPropertyAndLiability => True
  | .residentialBuilding dwellings => dwellings ≤ 6
  | .other => False

inductive ExamValidityCategory where
  | damageOrClaims | personsOrGroup | mortgage

inductive ExamValidityStart where
  | individualPass | firstPass
  deriving DecidableEq

def examinationValidity : ExamValidityCategory → Nat × ExamValidityStart
  | .damageOrClaims | .mortgage => (2, .individualPass)
  | .personsOrGroup => (1, .firstPass)

/-- Section 1. Financial security advisor title and accident/sickness authorized class. -/
def personsInsuranceSectorTitles
    (title : CertificateTitle) (sectorClass : CertificateClass) : Prop :=
  title = .financialSecurityAdvisor ∧ sectorClass = .accidentAndSickness

/-- Section 2. Limits products and advice to accident and sickness, with prescribed title. -/
def accidentAndSicknessPracticeCompliant
    (offersOnlyAccidentSicknessProductsAndAdvice addsOtherPersonsInsuranceEvenByEndorsement : Prop) (title : CertificateTitle) : Prop :=
  offersOnlyAccidentSicknessProductsAndAdvice ∧ ¬ addsOtherPersonsInsuranceEvenByEndorsement ∧ title = .accidentSicknessRepresentative

/-- Section 3. Group sector title and two authorized classes. -/
def groupInsuranceSectorTitles
    (title : CertificateTitle) (sectorClass : CertificateClass) : Prop :=
  title = .groupInsuranceAndAnnuityPlansAdvisor ∧ (sectorClass = .groupInsurancePlans ∨ sectorClass = .groupAnnuityPlans)

/-- Section 4. Group insurance plans class title and activity limit. -/
def groupInsurancePlansPracticeCompliant
    (offersOnlyGroupInsurancePlanProductsAndAdvice : Prop) (title : CertificateTitle) : Prop :=
  offersOnlyGroupInsurancePlanProductsAndAdvice ∧ title = .groupInsurancePlansAdvisor

/-- Section 5. Group annuity plans class title and activity limit. -/
def groupAnnuityPlansPracticeCompliant
    (offersOnlyGroupAnnuityPlanProductsAndAdvice : Prop) (title : CertificateTitle) : Prop :=
  offersOnlyGroupAnnuityPlanProductsAndAdvice ∧ title = .groupAnnuityPlansAdvisor

/-- Section 6. Agent or broker title and authorized personal/commercial classes. -/
def damageInsuranceSectorTitle
    (actsAsAgent : Bool) (title : CertificateTitle) (sectorClass : CertificateClass) : Prop :=
  title = (if actsAsAgent then .damageInsuranceAgent else .damageInsuranceBroker) ∧ (sectorClass = .personalLinesDamageInsurance ∨ sectorClass = .commercialLinesDamageInsurance)

/-- Section 7. Domestic person or home-based independent worker products and residential buildings up to six dwellings, with title. -/
def personalLinesDistributionAllowed
    (lines : PersonalLinesScope) (actsAsAgent : Bool) (title : CertificateTitle) : Prop :=
  personalLinesScopeAllowed lines ∧ title = (if actsAsAgent then .personalLinesDamageInsuranceAgent else .personalLinesDamageInsuranceBroker)

/-- Section 8. Commercial lines products and advice, including independent workers, plus correct title. -/
def commercialLinesDistributionAllowed
    (commercialBusinessIncludingIndependentWorker : Prop) (actsAsAgent : Bool) (title : CertificateTitle) : Prop :=
  commercialBusinessIncludingIndependentWorker ∧ title = (if actsAsAgent then .commercialLinesDamageInsuranceAgent else .commercialLinesDamageInsuranceBroker)

/-- Section 9. Claims adjuster title and two authorized classes. -/
def claimsAdjustmentSectorTitle
    (title : CertificateTitle) (sectorClass : CertificateClass) : Prop :=
  title = .claimsAdjuster ∧ (sectorClass = .personalLinesClaims ∨ sectorClass = .commercialLinesClaims)

/-- Section 10. Personal-lines claims within the shared domestic and building categories. -/
def personalLinesAdjustmentAllowed
    (lines : PersonalLinesScope) (title : CertificateTitle) : Prop :=
  personalLinesScopeAllowed lines ∧ title = .personalLinesClaimsAdjuster

/-- Section 11. Commercial claims, including independent workers, with class-specific title. -/
def commercialLinesAdjustmentAllowed
    (commercialBusinessIncludingIndependentWorker : Prop) (title : CertificateTitle) : Prop :=
  commercialBusinessIncludingIndependentWorker ∧ title = .commercialLinesClaimsAdjuster

/-- Section 12. Financial planner title/abbreviation and Divisions I–VI and section 55 exception. -/
def financialPlanningTitleAllowed
    (section57Certificate : Prop) (title : CertificateTitle) : Prop :=
  section57Certificate ∧ (title = .financialPlanner ∨ title = .financialPlannerAbbreviation)

/-- Section 12.1. Mortgage broker title tied to authorized sector. -/
def mortgageBrokerTitleAllowed
    (authorizedMortgageSector : Prop) (title : CertificateTitle) : Prop :=
  authorizedMortgageSector ∧ title = .mortgageBroker

/-- Section 13. Six issuance gates for ordinary candidate, including foreign national work permit. -/
def ordinaryCertificateIssuanceEligible
    (verifiedHistoricalVersion minimumQualificationsWhereApplicable examsPassedWhereApplicable probationCompletedWhereApplicable applicationWithinSection55 divisionsSevenAndEightMet foreignNational validQuebecEmploymentPermit : Prop) : Prop :=
  verifiedHistoricalVersion ∧ minimumQualificationsWhereApplicable ∧ examsPassedWhereApplicable ∧ probationCompletedWhereApplicable ∧ applicationWithinSection55 ∧ divisionsSevenAndEightMet ∧ (foreignNational → validQuebecEmploymentPermit)

/-- Section 13.1. Ordinary financial planning examination within prior six years. -/
def planningExamRouteEligible
    (issuanceConditions4Through6 section57Satisfied diplomaLeadingExamPassed withinSixYearsBeforeApplication : Prop) : Prop :=
  issuanceConditions4Through6 ∧ section57Satisfied ∧ diplomaLeadingExamPassed ∧ withinSixYearsBeforeApplication

/-- Section 13.2. Older-exam exemption, preserving French alternatives and English conjunctive wording. -/
def olderPlanningExamExempt
    (edition : ArchiveEdition) (examMoreThanSixYearsOld instituteDiploma certificateHistoryWithDevelopment fortyDevelopmentUnitsProperlyDistributed orderTitleAuthorizationHistory : Prop) : Prop :=
  examMoreThanSixYearsOld ∧ instituteDiploma ∧ (match edition with | .french => certificateHistoryWithDevelopment ∨ fortyDevelopmentUnitsProperlyDistributed ∨ orderTitleAuthorizationHistory | .english => certificateHistoryWithDevelopment ∧ fortyDevelopmentUnitsProperlyDistributed ∧ orderTitleAuthorizationHistory)

/-- Section 14. Minimum training with accredited provider for persons/group insurance. -/
def personsGroupInsuranceMinimumTraining
    (requiredCanadianRegulatoryOrganizationsTraining completedTraining deliveredByProviderAccreditedUnderAuthorityAgreement : Prop) : Prop :=
  requiredCanadianRegulatoryOrganizationsTraining ∧ completedTraining ∧ deliveredByProviderAccreditedUnderAuthorityAgreement

/-- Section 16. Four education alternatives, including secondary plus thirty months of full-time work. -/
def damageAndClaimsMinimumQualifications
    (collegeDiplomaOrEquivalent recognizedInsuranceCollegeAttestation recognizedUniversityInsuranceCertificate secondaryDiplomaOrEquivalent : Prop) (fullTimeMonths : Nat) : Prop :=
  collegeDiplomaOrEquivalent ∨ recognizedInsuranceCollegeAttestation ∨ recognizedUniversityInsuranceCertificate ∨ (secondaryDiplomaOrEquivalent ∧ 30 ≤ fullTimeMonths)

/-- Section 16.1. Recognized training, agreement, evidence, two-year validity; AMF lists providers and programs. -/
def mortgageMinimumTrainingCompliant
    (recognizedProgram underAuthorityProviderAgreement completed trainingWithinTwoYearValidity confirmationWithExamApplication : Prop) : Prop :=
  recognizedProgram ∧ underAuthorityProviderAgreement ∧ completed ∧ trainingWithinTwoYearValidity ∧ confirmationWithExamApplication

/-- Section 17. Potential qualification exemption for qualifying post-cutoff certified practice. -/
def damageAndClaimsQualificationsExemptionAvailable
    (certificateIssueOrRenewalDate : Nat) (heldAtLeastOneYear practisedInRelevantSectorOrClass : Prop) : Prop :=
  20021001 < certificateIssueOrRenewalDate ∧ heldAtLeastOneYear ∧ practisedInRelevantSectorOrClass

/-- Section 17.1. Partial training exemption within three years, except legislation qualification. -/
def threeYearPartialTrainingExemption
    (relevantInsuranceOrMortgageSector sameSectorOrClass appliedWithinThreeYearsAfterSurrenderOrNonrenewal actedAtLeastOneYear legislationQualification : Prop) : Prop :=
  relevantInsuranceOrMortgageSector ∧ sameSectorOrClass ∧ appliedWithinThreeYearsAfterSurrenderOrNonrenewal ∧ actedAtLeastOneYear ∧ ¬ legislationQualification

/-- Section 18. Full training exemption in same sector/class within one year after surrender/nonrenewal. -/
def oneYearTrainingExemption
    (relevantInsuranceOrMortgageSector sameSectorOrClass appliedWithinYearFollowingSurrenderOrNonrenewal : Prop) : Prop :=
  relevantInsuranceOrMortgageSector ∧ sameSectorOrClass ∧ appliedWithinYearFollowingSurrenderOrNonrenewal

/-- Section 19. Prescribed examinations for each sector/class and evidence of qualifying external exam. -/
def examCompliance
    (allApplicableExamsPassed qualifyingPersonsOrGroupExamPassedOutsideQuebec confirmationFurnished : Prop) : Prop :=
  allApplicableExamsPassed ∧ (qualifyingPersonsOrGroupExamPassedOutsideQuebec → confirmationFurnished)

/-- Section 20. Exam admission on application, qualifications, no statutory exclusions and fees. -/
def candidateMaySitExam
    (submittedApplications minimumQualificationsWhereApplicable noSituationUnderAct219Or220 paidPrescribedFees : Prop) : Prop :=
  submittedApplications ∧ minimumQualificationsWhereApplicable ∧ noSituationUnderAct219Or220 ∧ paidPrescribedFees

/-- Section 21. Previously passed examination exemption and insurance probation timing condition. -/
def crossSectorExamExempt
    (alreadyPassedForOtherCertifiedSectorOrClass damageOrClaimsSector personsOrGroupSector probationBeginsWithinThreeYearsOfOtherCertification : Prop) : Prop :=
  alreadyPassedForOtherCertifiedSectorOrClass ∧ (damageOrClaimsSector ∨ (personsOrGroupSector ∧ probationBeginsWithinThreeYearsOfOtherCertification))

/-- Section 22. Exam exemption for same sector/class within one year after surrender/nonrenewal. -/
def oneYearExamExemption
    (sameSectorOrClass appliedWithinYearFollowingSurrenderOrNonrenewal : Prop) : Prop :=
  sameSectorOrClass ∧ appliedWithinYearFollowingSurrenderOrNonrenewal

/-- Section 23. Partial examination exemption within three years after surrender/nonrenewal, except legislation exam. -/
def threeYearPartialExamExemption
    (sameSectorOrClass appliedWithinThreeYearsAfterSurrenderOrNonrenewal actedAtLeastOneYear legislationExam : Prop) : Prop :=
  sameSectorOrClass ∧ appliedWithinThreeYearsAfterSurrenderOrNonrenewal ∧ actedAtLeastOneYear ∧ ¬ legislationExam

/-- Section 24. At least 60% for each prescribed exam. -/
def examPasses
    (scoreBasisPoints : Nat) : Prop :=
  6000 ≤ scoreBasisPoints

/-- Section 25. Two years from each pass for damage/claims and mortgage, one year from first pass for persons/group insurance. -/
def examValidityRule
    (category : ExamValidityCategory) (years : Nat) (start : ExamValidityStart) : Prop :=
   (years, start) = examinationValidity category

/-- Section 12. Specific sections continue to apply despite the general exclusion. -/
def planningGeneralRulesDisapplied (divisionsOneThroughSixOrSection55
    section13ItemsFourToSixOrSections13OneAndTwo : Prop) : Prop :=
  divisionsOneThroughSixOrSection55 ∧ ¬ section13ItemsFourToSixOrSections13OneAndTwo

end QuebecLaw.FinancialDistribution.HistoricalCertificateQualifications

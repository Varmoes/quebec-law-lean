namespace QuebecLaw.UniversityLevelInstitutions.Provisions001To018

/-- Verify the applicable statutory edition and provision for the case. -/
structure Context where
  sectionApplies : String → Prop

inductive InstitutionClass
  | universiteLaval
  | mcGillUniversity
  | bishopsUniversity
  | universiteDeMontreal
  | ecolePolytechniqueDeMontreal
  | ecoleDesHautesEtudesCommercialesDeMontreal
  | concordiaUniversity
  | universiteDeSherbrooke
  | universiteDuQuebecOrConstituentUniversity
  | separatelyManagedComponentOfInstitutionInParagraphs1To9
  | affiliatedIncorporatedOrAnnexedInstitutionUnderApprovedAgreement
  | royalMilitaryCollegeSaintJean
  | otherCanadianProvinceInstitutionWithGovernmentRecognizedProgram
  deriving DecidableEq

/-- Section 1. For the last class, verify the programme, term and conditions
    set by the Government upon the Minister's recommendation. -/
def universityLevelInstitutionRecognized (c : Context) (institution : InstitutionClass)
    (qualifyingGovernmentRecognitionWithinProgramTermAndConditions : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (institution = .otherCanadianProvinceInstitutionWithGovernmentRecognizedProgram →
      qualifyingGovernmentRecognitionWithinProgramTermAndConditions)

def universityCredentialMayBeConferred (c : Context)
    (section1Institution recipientOfAuthorityUnderActOfParliament
     representativeOfQualifyingInstitutionOrBody : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (section1Institution ∨ recipientOfAuthorityUnderActOfParliament ∨
      representativeOfQualifyingInstitutionOrBody)

def institutionalUniversityNameUseProhibited (c : Context)
    (usesUniversityToSuggestInstitutionOperatedInQuebec section1Institution : Prop) : Prop :=
  c.sectionApplies "3" ∧ usesUniversityToSuggestInstitutionOperatedInQuebec ∧
    ¬ section1Institution

def universityInstructionRepresentationProhibited (c : Context)
    (usesUniversityToQualifyProgramOrAdvertisesItAsProvidedByUniversity
     suggestsInstructionInQuebecIsUniversityLevel recognizedProviderUnderSection4 : Prop) :
    Prop :=
  c.sectionApplies "4" ∧ usesUniversityToQualifyProgramOrAdvertisesItAsProvidedByUniversity ∧
    suggestsInstructionInQuebecIsUniversityLevel ∧
    ¬ recognizedProviderUnderSection4

def recognizedInstructionProvider (c : Context)
    (section1Institution tourismAndHotelInstitute nationalPoliceSchool federalCredentialAuthority :
      Prop) : Prop :=
  c.sectionApplies "4" ∧
    (section1Institution ∨ tourismAndHotelInstitute ∨ nationalPoliceSchool ∨ federalCredentialAuthority)

def fullAnnualDocumentationRequirementsMet (c : Context)
    (institutionUnderParagraphs1To11 salaryStatement performanceReport developmentProspectsReport
     includedInAnnualFinancialsSentToMinister : Prop) : Prop :=
  c.sectionApplies "4.1" ∧ institutionUnderParagraphs1To11 ∧ salaryStatement ∧
    performanceReport ∧ developmentProspectsReport ∧ includedInAnnualFinancialsSentToMinister

def universiteDuQuebecComponentSubmissionRequirementMet (c : Context)
    (constituentUniversityResearchInstituteOrSuperiorSchool
     documentsSentWithUniversiteDuQuebecFinancialStatements : Prop) : Prop :=
  c.sectionApplies "4.1" ∧ constituentUniversityResearchInstituteOrSuperiorSchool ∧
    documentsSentWithUniversiteDuQuebecFinancialStatements

def militaryCollegeAnnualReportsRequirementMet (c : Context)
    (section46PerformanceReport developmentProspectsReport sentAnnuallyToMinister : Prop) :
    Prop :=
  c.sectionApplies "4.1" ∧ section46PerformanceReport ∧ developmentProspectsReport ∧
    sentAnnuallyToMinister

def ministerialTablingRequirementMet (c : Context)
    (requiredStatementsAndReportsTabled : Prop) (daysFromReceiptOrResumptionAsApplicable : Nat) :
    Prop :=
  c.sectionApplies "4.2" ∧ requiredStatementsAndReportsTabled ∧
    daysFromReceiptOrResumptionAsApplicable ≤ 30

def parliamentaryCommitteeReviewRequirementsMet (c : Context)
    (examinedStatementsAtLeastAnnually heardHeadOfInstitution
     universiteDuQuebecComponent heardHeadOfUniversiteDuQuebec : Prop) (yearsBetweenHearings : Nat) :
    Prop :=
  c.sectionApplies "4.2" ∧ examinedStatementsAtLeastAnnually ∧ heardHeadOfInstitution ∧
    (universiteDuQuebecComponent → heardHeadOfUniversiteDuQuebec) ∧ yearsBetweenHearings ≤ 3

def separatedSalaryStatementsRequirementMet (c : Context)
    (seniorAndOtherAdministrativeSalariesListedSeparately : Prop) : Prop :=
  c.sectionApplies "4.3" ∧ seniorAndOtherAdministrativeSalariesListedSeparately

inductive SeniorAdministratorRole
  | principalOrDeputyPrincipalRole
  | presidentOrVicePresidentRoleOrEquivalent
  | deanOrEquivalent
  | secretaryGeneral

def seniorAdministratorRoleCovered (c : Context) (_role : SeniorAdministratorRole) : Prop :=
  c.sectionApplies "4.4"

def seniorAdministrativeSalaryStatementRequirementMet (c : Context)
    (allNamesAndPositionsStated basicSalaryStated taxableOtherComponentsStated
     nontaxableAllowancesAndReimbursementsStated severanceStated
     qualifyingFoundationOrLegalPersonBenefitsStated : Prop) : Prop :=
  c.sectionApplies "4.4" ∧ allNamesAndPositionsStated ∧ basicSalaryStated ∧
    taxableOtherComponentsStated ∧ nontaxableAllowancesAndReimbursementsStated ∧
    severanceStated ∧ qualifyingFoundationOrLegalPersonBenefitsStated

def seniorAdministratorBenefitDisclosureRequired (c : Context)
    (seniorAdministrator coveredPublicFundraisingEntityBenefit : Prop) : Prop :=
  c.sectionApplies "4.4" ∧ seniorAdministrator ∧ coveredPublicFundraisingEntityBenefit

inductive OtherAdministrativeStaffCategory
  | institutionalComponents
  | services
  | supportStaffManagement

def otherAdministrativeSalaryStatisticsRequirementMet (c : Context)
    (_category : OtherAdministrativeStaffCategory)
    (employeeCountStated averagesOfSection44Items1To3Stated highAndLowValuesStated : Prop) :
    Prop :=
  c.sectionApplies "4.5" ∧ employeeCountStated ∧ averagesOfSection44Items1To3Stated ∧
    highAndLowValuesStated

def performanceReportRequirementsMet (c : Context)
    (graduationRatesByDegreeAndBranch averageDurationByBranch
     implementedSupervisionMeasures researchPrograms : Prop) : Prop :=
  c.sectionApplies "4.6" ∧ graduationRatesByDegreeAndBranch ∧ averageDurationByBranch ∧
    implementedSupervisionMeasures ∧ researchPrograms

def ministerMayAppointPersonToPerformInstitutionDuties (c : Context)
    (section41Noncompliance : Prop) : Prop :=
  c.sectionApplies "4.7" ∧ section41Noncompliance

def substitutedPerformanceAtInstitutionExpense (c : Context)
    (section41Noncompliance ministerDesignatedPerson : Prop) : Prop :=
  c.sectionApplies "4.7" ∧ section41Noncompliance ∧ ministerDesignatedPerson

inductive OffenderClass
  | naturalPerson
  | legalPerson

def violationFineBounds (offender : OffenderClass) (secondOrLaterConviction : Bool) : Nat × Nat :=
  match offender, secondOrLaterConviction with
  | .naturalPerson, false => (100, 500)
  | .naturalPerson, true | .legalPerson, false => (200, 1000)
  | .legalPerson, true => (400, 2000)

def violationFineWithinBounds (c : Context) (section2_3Or4ContraventionEstablished : Prop)
    (offender : OffenderClass) (secondOrLaterConviction : Bool) (fineDollars : Nat) : Prop :=
  let bounds := violationFineBounds offender secondOrLaterConviction
  c.sectionApplies "5" ∧ section2_3Or4ContraventionEstablished ∧
    bounds.1 ≤ fineDollars ∧ fineDollars ≤ bounds.2

def higherEducationMinisterResponsible (c : Context) : Prop :=
  c.sectionApplies "10"

end QuebecLaw.UniversityLevelInstitutions.Provisions001To018

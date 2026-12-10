namespace QuebecLaw.PrivateEducation.RegulationR3

/-- The instrument edition and its application to the facts are independently verified. -/
structure Context where
  sectionApplies : Nat → Prop
  scheduleApplies : Prop

/-- Section 1. Institution as the operator for regulatory rights and obligations. -/
def institutionSubject (c : Context) (personOperatesRelevantInstitution : Prop) : Prop :=
  c.sectionApplies 1 ∧
    (personOperatesRelevantInstitution)

/-- Section 2. Responsibility of administrators and contractual partners. -/
def bodyCompliance (c : Context) (noLegalPersonality contractualPartnership administratorsComply partnershipAndPartnersComply : Prop) : Prop :=
  c.sectionApplies 2 ∧
    ((noLegalPersonality → administratorsComply) ∧ (contractualPartnership → partnershipAndPartnersComply))

/-- Section 3. Support personnel list, each curriculum vitae and description of correction service. -/
def distanceAuthorizationApplication (c : Context) (completeSupportList eachCV correctionServiceDescription : Prop) : Prop :=
  c.sectionApplies 3 ∧
    (completeSupportList ∧ eachCV ∧ correctionServiceDescription)

/-- Section 4. Specific programs listed in distance education authorization. -/
def distanceAuthorizationProgram (c : Context) (programSpecifiedInAuthorization : Prop) : Prop :=
  c.sectionApplies 4 ∧
    (programSpecifiedInAuthorization)

/-- Section 5. Capability to supply instructional materials and required manuals or textbooks. -/
def distanceEducationMaterials (c : Context) (canProvideInstructionalMaterial canProvideRequiredManualsOrTextbooks : Prop) : Prop :=
  c.sectionApplies 5 ∧
    (canProvideInstructionalMaterial ∧ canProvideRequiredManualsOrTextbooks)

/-- Section 6. Notify student of results within fifteen days of receipt. -/
def distanceEvaluationNotice (c : Context) (receivedFromDistanceStudent resultsCommunicated : Prop) (elapsedDays : Nat) : Prop :=
  c.sectionApplies 6 ∧
    (receivedFromDistanceStudent → resultsCommunicated ∧ elapsedDays ≤ 15)

/-- Section 7. Minimum student-file contents including conditional records. -/
def studentRecord (c : Context) (admissionAndEnrollmentApplications birthCertificate attendanceEvidenceIfRequired officialEnrollment englishProofOrDerogationIfRequired departureNoticeIfRelevant subjectResults enrollmentOrContractCopy : Prop) : Prop :=
  c.sectionApplies 7 ∧
    (admissionAndEnrollmentApplications ∧ birthCertificate ∧ attendanceEvidenceIfRequired ∧ officialEnrollment ∧ englishProofOrDerogationIfRequired ∧ departureNoticeIfRelevant ∧ subjectResults ∧ enrollmentOrContractCopy)

/-- Section 8. Student enrollment register and minor-specific entry. -/
def studentRegister (c : Context) (name residenceAddress birthDate teachingLanguage minor parentalAuthorityHolderRecorded : Prop) : Prop :=
  c.sectionApplies 8 ∧
    (name ∧ residenceAddress ∧ birthDate ∧ teachingLanguage ∧ (minor → parentalAuthorityHolderRecorded))

/-- Section 9. Deadline and schedule requirements for subsidy accreditation and changes. -/
def accreditationApplication (c : Context) (ministerSubmittedByPrecedingSeptemberFirst scheduleMaterialsSupplied : Prop) : Prop :=
  c.sectionApplies 9 ∧
    (ministerSubmittedByPrecedingSeptemberFirst ∧ scheduleMaterialsSupplied)

/-- Section 10. Maximum total contribution at student base allocation. -/
def educationalContributionCap (c : Context) (totalContribution baseAllocation : Nat) : Prop :=
  c.sectionApplies 10 ∧
    (totalContribution ≤ baseAllocation)

/-- Section 11. Fifty-dollar charge ceiling under Act s. 67. -/
def admissibilityChargeCap (c : Context) (chargeCents : Nat) : Prop :=
  c.sectionApplies 11 ∧
    (chargeCents ≤ 5000)

/-- Section 12. Lesser of $200 and one tenth of educational service contract total. -/
def admissionEnrollmentCap (c : Context) (feeCents totalContractCents : Nat) : Prop :=
  c.sectionApplies 12 ∧
    (feeCents ≤ 20000 ∧ 10 * feeCents ≤ totalContractCents)

/-- Section 13. Five-hundred-dollar reference amount under Act ss. 72 and 73. -/
def compensationPenaltyReferenceMaximum (c : Context) (amountCents : Nat) : Prop :=
  c.sectionApplies 13 ∧
    (amountCents = 50000)

/-- Schedule. Required filing groups for subsidy accreditation or modification. -/
structure AccreditationMaterials where
  applicantContact : Prop
  legalPerson : Prop
  boardResolutionCertifiesAndAuthorizes : Prop
  highestAuthorityDeclarationCertifiesAndAuthorizes : Prop
  coveredServicesAndProgramTitlesAndNumbers : Prop
  statutoryReasonsAndOrganizationalImpacts : Prop
  enrollmentByServiceAndRequiredStatusSplit : Prop
  multiYearImplementation : Prop
  forecastImplementationYearsWithData : Prop
  forecastFirstThreeYearsWithData : Prop
  budgetByFundAndRevenueAndExpenseCategory : Prop
  supportingResourcesDocumentsWhenApplicable : Prop
  allStudentFeesAndCharges : Prop

def accreditationSchedule (c : Context) (m : AccreditationMaterials) : Prop :=
  c.scheduleApplies ∧ m.applicantContact ∧
    ((m.legalPerson ∧ m.boardResolutionCertifiesAndAuthorizes) ∨
      (¬ m.legalPerson ∧ m.highestAuthorityDeclarationCertifiesAndAuthorizes)) ∧
    m.coveredServicesAndProgramTitlesAndNumbers ∧ m.statutoryReasonsAndOrganizationalImpacts ∧
    m.enrollmentByServiceAndRequiredStatusSplit ∧
    ((m.multiYearImplementation ∧ m.forecastImplementationYearsWithData) ∨
      (¬ m.multiYearImplementation ∧ m.forecastFirstThreeYearsWithData)) ∧
    m.budgetByFundAndRevenueAndExpenseCategory ∧ m.supportingResourcesDocumentsWhenApplicable ∧
    m.allStudentFeesAndCharges

end QuebecLaw.PrivateEducation.RegulationR3

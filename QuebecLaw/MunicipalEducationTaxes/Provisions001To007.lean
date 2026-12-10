namespace QuebecLaw.MunicipalEducationTaxes.Provisions001To007

/-- The instrument-level archive identifies repeal effective 21 December 1979. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 19791221

/-- M-40, s. 1. -/
def educationalEstablishmentScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (universityOrSuperiorSchoolInListedClass generalAndVocationalCollege governmentDesignated givesCollegeOrUniversityInstruction : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (universityOrSuperiorSchoolInListedClass ∨ generalAndVocationalCollege ∨ (governmentDesignated ∧
    givesCollegeOrUniversityInstruction))

/-- M-40, s. 2. -/
def ordinaryStudentLevyCents (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (eligibleFullTimeStudents amountCents : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (amountCents = 3500 * eligibleFullTimeStudents)

/-- M-40, s. 3. -/
def designatedEstablishmentStudentCounted
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (registeredFullTime collegeOrUniversityLevel : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (registeredFullTime ∧ collegeOrUniversityLevel)

/-- M-40, s. 4. -/
def levyUsesMinisterialInformation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (studentCountFromMinister apportionmentFromMinisterWhenRequired : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (studentCountFromMinister ∧ apportionmentFromMinisterWhenRequired)

/-- M-40, s. 5. -/
def taxExigibilityDateReached (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (monthDay : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (1101 ≤ monthDay)

/-- M-40, s. 6. -/
def statutoryPriorityOverInconsistentRule
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (inconsistentRule governsMunicipalityOrSectionTwoEstablishment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (inconsistentRule ∧ governsMunicipalityOrSectionTwoEstablishment)

/-- M-40, s. 7. -/
def ministerReimbursementDue (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (establishmentPaidUnderAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (establishmentPaidUnderAct)

end QuebecLaw.MunicipalEducationTaxes.Provisions001To007

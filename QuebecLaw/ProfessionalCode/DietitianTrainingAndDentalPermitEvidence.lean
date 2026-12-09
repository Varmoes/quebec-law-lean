namespace QuebecLaw.ProfessionalCode.DietitianTrainingAndDentalPermitEvidence

/-- Former r. 91 was replaced effective February 18, 2021. -/
structure VerifiedHistoricalApplicability where
  archivedVersionGovernsActivities : Prop
  verified : archivedVersionGovernsActivities

def studentActivityAuthorized (_ : VerifiedHistoricalApplicability)
    (registeredInQualifyingProgram activityRequiredForProgram supervisedByDietitian
      supervisorAvailableOnShortNotice : Prop) : Prop :=
  registeredInQualifyingProgram ∧ activityRequiredForProgram ∧ supervisedByDietitian ∧
    supervisorAvailableOnShortNotice

def equivalenceActivityAuthorized (_ : VerifiedHistoricalApplicability)
    (candidateUnderSection8 activityRequiredForEquivalenceTraining supervisedByDietitian
      supervisorAvailableOnShortNotice : Prop) : Prop :=
  candidateUnderSection8 ∧ activityRequiredForEquivalenceTraining ∧ supervisedByDietitian ∧
    supervisorAvailableOnShortNotice

def transcriptStandsForDiploma (coveredProgram allRequirementsSatisfied diplomaEntitlementConfirmed
    programOfficialSigned institutionSeal sentDirectlyToOrderByInstitution : Prop) : Prop :=
  coveredProgram ∧ allRequirementsSatisfied ∧ diplomaEntitlementConfirmed ∧
    (programOfficialSigned ∨ institutionSeal) ∧ sentDirectlyToOrderByInstitution

def repealedDentalHygienistPermitRegulation : String := "C-26, r. 139"

end QuebecLaw.ProfessionalCode.DietitianTrainingAndDentalPermitEvidence

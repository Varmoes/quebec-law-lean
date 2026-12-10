namespace QuebecLaw.MedicalAct.TechnologistAuthorization

/-- Verify the governing regulation, date and institution independently. -/
structure Applicability where
  verifiedVersion : Prop
  coveredCentre : Prop

def Applicability.verified (law : Applicability) : Prop :=
  law.verifiedVersion ∧ law.coveredCentre

/-- Section 1. The framework covers centres operated by institutions under the listed Acts. -/
def facilityScope (law : Applicability)
    (centreOperatedUnderHealthGovernanceAct InuitNaskapiHealthAct CreeHealthAct : Prop) : Prop :=
  law.verified ∧ (centreOperatedUnderHealthGovernanceAct ∨ InuitNaskapiHealthAct ∨ CreeHealthAct)

/-- Section 2. Order membership or a qualifying grandfathered practice route. -/
def medicalTechnologistClassification (law : Applicability)
    (memberOfQuebecOrder performedCoveredActivitiesOnNovember26_2009 HemaQuebecEmployee : Prop) : Prop :=
  law.verified ∧ (memberOfQuebecOrder ∨
    (performedCoveredActivitiesOnNovember26_2009 ∧ ¬ HemaQuebecEmployee))

/-- Section 3. Legal purpose and order requirements for the autopsy activity category. -/
def autopsyCategoryGate (law : Applicability)
    (authorizedTechnologistRole prescribedByMedicalOrder forAutopsy : Prop) : Prop :=
  law.verified ∧ authorizedTechnologistRole ∧ prescribedByMedicalOrder ∧ forAutopsy

/-- Section 4. Authorized purpose, medical-director responsibility and applicable standard. -/
def ocularTissueCategoryGate (law : Applicability)
    (authorizedRole transplantOrResearchPurpose medicalDirectorResponsible compliesWithIncorporatedStandard : Prop) : Prop :=
  law.verified ∧ authorizedRole ∧ transplantOrResearchPurpose ∧ medicalDirectorResponsible ∧
    compliesWithIncorporatedStandard

/-- Section 5. Authorized purpose, medical-director responsibility and applicable standard. -/
def otherTissueCategoryGate (law : Applicability)
    (authorizedRole transplantOrResearchPurpose medicalDirectorResponsible compliesWithIncorporatedStandard : Prop) : Prop :=
  law.verified ∧ authorizedRole ∧ transplantOrResearchPurpose ∧ medicalDirectorResponsible ∧
    compliesWithIncorporatedStandard

/-- Section 6. Verified equivalence trainee may exercise covered categories only as needed and supervised in person. -/
def equivalenceTraineeGate (law : Applicability)
    (traineeUnderReferencedProvision activityWithinSections3To5 necessaryToCompleteQualifyingTraining
      medicalTechnologistPresent : Prop) : Prop :=
  law.verified ∧ traineeUnderReferencedProvision ∧ activityWithinSections3To5 ∧
    necessaryToCompleteQualifyingTraining ∧ medicalTechnologistPresent

/-- Section 7. Héma-Québec employee with authorized attestation has the role for sections 4 and 5. -/
def hemaEmployeeRoleGate (law : Applicability)
    (hemaQuebecEmployee attestationIssuedByCertifiedHemaTrainer activityWithinSections4Or5 : Prop) : Prop :=
  law.verified ∧ hemaQuebecEmployee ∧ attestationIssuedByCertifiedHemaTrainer ∧ activityWithinSections4Or5

/-- Section 8. A student route covers sections 3 and 4 only as required to complete a qualifying program. -/
def studentTrainingGate (law : Applicability)
    (enrolledInPermitQualifyingProgram activityWithinSections3Or4 requiredToCompleteProgram
      medicalTechnologistPresent : Prop) : Prop :=
  law.verified ∧ enrolledInPermitQualifyingProgram ∧ activityWithinSections3Or4 ∧
    requiredToCompleteProgram ∧ medicalTechnologistPresent

end QuebecLaw.MedicalAct.TechnologistAuthorization

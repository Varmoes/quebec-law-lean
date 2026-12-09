namespace QuebecLaw.ProfessionalCode.PhysiotherapyPermitCategories

/-- Section 1. Exclusive categories of permit. -/
def categoriesCompatible (holdsPhysiotherapistPermit holdsTechnologistPermit : Prop) : Prop :=
  ¬ (holdsPhysiotherapistPermit ∧ holdsTechnologistPermit)

/-- Section 2. Physiotherapist permit activity cross-references. -/
def physiotherapistActivityAuthorized (holdsPhysiotherapistPermit code37nActivity code37point1Paragraph3Activity : Prop) : Prop :=
  holdsPhysiotherapistPermit ∧ (code37nActivity ∨ code37point1Paragraph3Activity)

/-- Section 3. Technologist permit activity cross-references. -/
def technologistActivityAuthorized (holdsTechnologistPermit code37nActivity code37point1Paragraph3eOrfActivity section4Conditions : Prop) : Prop :=
  holdsTechnologistPermit ∧ (code37nActivity ∨ code37point1Paragraph3eOrfActivity) ∧ section4Conditions

/-- Section 4. Information requirements and assignment gate under section 4. -/
def assignedTreatmentAuthorized (qualifyingNonSymptomOnlyAssessmentOrDiagnosis relevantMedicalInformation requiredStructureIdentified problemList treatmentObjectives contraindicationsOrPrecautions qualifyingProfessionalAssigned otherCondition : Prop) : Prop :=
  qualifyingNonSymptomOnlyAssessmentOrDiagnosis ∧ relevantMedicalInformation ∧ requiredStructureIdentified ∧ problemList ∧ treatmentObjectives ∧ contraindicationsOrPrecautions ∧ qualifyingProfessionalAssigned ∧ otherCondition

/-- Section 2. Titles and initials listed for a physiotherapist. -/
def physiotherapistDesignationAllowed (designation : String) : Prop :=
  designation = "physiothérapeute" ∨ designation = "Physical Therapist" ∨
    designation = "pht" ∨ designation = "P.T."

/-- Section 3. Title and abbreviation listed for a physiotherapy technologist. -/
def technologistDesignationAllowed (designation : String) : Prop :=
  designation = "technologue en physiothérapie" ∨ designation = "T. phys."

/-- Section 4, first paragraph and follow-up routes in paragraphs 1 and 2. -/
def followUpAuthorized
    (qualifyingAssessmentOrDiagnosis relevantMedicalInformation requiredStructureIdentified
      controlledConditionRequiringFunctionalReeducation qualifyingNonSymptomOnlyAssessmentOrDiagnosis
      nonGrowthInterferingOrthopedicOrRheumatologicCondition listedParagraph2Condition
      problemList treatmentObjectives : Prop) : Prop :=
  qualifyingAssessmentOrDiagnosis ∧ relevantMedicalInformation ∧ requiredStructureIdentified ∧
    (controlledConditionRequiringFunctionalReeducation ∨
      (qualifyingNonSymptomOnlyAssessmentOrDiagnosis ∧
        ((nonGrowthInterferingOrthopedicOrRheumatologicCondition ∧ (problemList ∨ treatmentObjectives)) ∨
          (listedParagraph2Condition ∧ problemList ∧ treatmentObjectives))))

end QuebecLaw.ProfessionalCode.PhysiotherapyPermitCategories

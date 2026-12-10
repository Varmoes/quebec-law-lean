namespace QuebecLaw.MedicalAct.ForcesAssistantAuthorization

/-- Verify legal applicability to the person, event and relevant date independently. -/
structure Applicability where
  verifiedVersion : Prop
  regulatedActivityScopeVerified : Prop

def Applicability.verified (law : Applicability) : Prop :=
  law.verifiedVersion ∧ law.regulatedActivityScopeVerified

/-- Section 1. Training and maintenance of competence are the covered purposes. -/
def assistantActivityPurpose (law : Applicability) (training maintainingCompetence : Prop) : Prop :=
  law.verified ∧ (training ∨ maintainingCompetence)

/-- Section 2. Canadian Forces membership and qualifying training or recognized designation. -/
def forcesPhysicianAssistantStatus (law : Applicability)
    (forcesMember enrolledInPrescribedProgram completedPrescribedProgram recognizedDesignation : Prop) : Prop :=
  law.verified ∧ forcesMember ∧ (enrolledInPrescribedProgram ∨
    (completedPrescribedProgram ∧ recognizedDesignation))

/-- Section 3. The regulated centre must be university-affiliated and have a covered institutional operator. -/
def physicianAssistantFacilityGate (law : Applicability)
    (operatorUnderHealthGovernanceAct operatorUnderInuitNaskapiHealthAct
      affiliatedWithUniversityIssuingMedicalDegree : Prop) : Prop :=
  law.verified ∧ (operatorUnderHealthGovernanceAct ∨ operatorUnderInuitNaskapiHealthAct) ∧
    affiliatedWithUniversityIssuingMedicalDegree

/-- Section 4. The shared archived core requires physician or resident supervision. -/
def supervisedAssessmentGate (law : Applicability)
    (assessmentActivityCoveredBySection4 supervisedByPhysician supervisedByResident
      applicableFamilyMedicineScopeVerified : Prop) : Prop :=
  law.verified ∧ assessmentActivityCoveredBySection4 ∧ (supervisedByPhysician ∨ supervisedByResident) ∧
    applicableFamilyMedicineScopeVerified

/-- Section 5. Verify the statutory category, prescription and presence of an authorized professional. -/
def orderedActivityPresenceGate (law : Applicability)
    (coveredSection5Activity performedAccordingToPrescription physicianPresent
      otherQualifiedProfessionalPresent medicalResidentPresent : Prop) : Prop :=
  law.verified ∧ coveredSection5Activity ∧ performedAccordingToPrescription ∧
    (physicianPresent ∨ otherQualifiedProfessionalPresent ∨ medicalResidentPresent)

/-- Section 6. The archived French formulation requires prescription and presence. -/
def frenchSection6ActivityGate (law : Applicability)
    (frenchTextApplicable coveredSection6Activity performedAccordingToPrescription
      physicianPresent medicalResidentPresent : Prop) : Prop :=
  law.verified ∧ frenchTextApplicable ∧ coveredSection6Activity ∧ performedAccordingToPrescription ∧
    (physicianPresent ∨ medicalResidentPresent)

/-- Section 6. The archived English formulation specifies the prescription issuer. -/
def englishSection6PrescriptionGate (law : Applicability)
    (englishTextApplicable coveredSection6Activity performedAccordingToPrescription
      prescribedByPhysician prescribedByMedicalResident : Prop) : Prop :=
  law.verified ∧ englishTextApplicable ∧ coveredSection6Activity ∧ performedAccordingToPrescription ∧
    (prescribedByPhysician ∨ prescribedByMedicalResident)

end QuebecLaw.MedicalAct.ForcesAssistantAuthorization

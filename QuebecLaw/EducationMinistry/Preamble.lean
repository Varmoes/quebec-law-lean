namespace QuebecLaw.EducationMinistry.Preamble

/-- Interpretive subjects stated by the four recitals of the M-15 preamble. -/
inductive RecitalSubject where
  | educationForChildDevelopment
  | parentalChoiceRespectingChildRights
  | autonomousInstitutionsAndMeansSubjectToCommonWelfare
  | establishmentOfDepartmentAccordingToPrinciples
  deriving DecidableEq, Repr

def archivedRecitals : List RecitalSubject :=
  [ .educationForChildDevelopment,
    .parentalChoiceRespectingChildRights,
    .autonomousInstitutionsAndMeansSubjectToCommonWelfare,
    .establishmentOfDepartmentAccordingToPrinciples ]

def preambleRecites (subject : RecitalSubject) (verifiedArchivedPreambleApplies : Prop) : Prop :=
  verifiedArchivedPreambleApplies ∧ subject ∈ archivedRecitals

end QuebecLaw.EducationMinistry.Preamble

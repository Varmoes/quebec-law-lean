import QuebecLaw.ProfessionalArchive.Schedules

namespace QuebecLaw.ProfessionalArchive

example : ¬ repealClauseLists .contractorQualifications1977 ⟨83, "", none⟩ := by
  simp [repealClauseLists]

example : repealClauseLists .contractorQualifications1980 ⟨83, "", none⟩ := by
  simp [repealClauseLists]

example : ¬ repealClauseLists .contractorQualifications1980 ⟨85, "", none⟩ := by
  simp [repealClauseLists]

example : ¬ repealClauseLists .masterPipeMechanics ⟨15, "", some "f"⟩ := by
  simp [repealClauseLists]

example : repealClauseLists .pipingInstallations ⟨23, "b", none⟩ := by
  simp [repealClauseLists]

example : ¬ repealClauseLists .pipingInstallations ⟨22, "", none⟩ := by
  simp [repealClauseLists]

example : ¬ repealClauseLists .landSurveyors ⟨88, "", none⟩ := by
  simp [repealClauseLists]

example : ¬ consolidationRepeals True True False .engineers ⟨1, "", none⟩ := by
  simp [consolidationRepeals]

end QuebecLaw.ProfessionalArchive

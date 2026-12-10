import QuebecLaw.HealthSystemGovernance.EmploymentRegulation

namespace QuebecLaw.HealthSystemGovernance.EmploymentRegulation

example : ¬ executiveTermsComply True 200000 200000 False := by
  simp [executiveTermsComply]

example : ¬ frenchExtension .assistantPresidentExecutiveDirector := by
  simp [frenchExtension]

example : englishExtension .assistantPresidentExecutiveDirector :=
  Or.inr rfl

example : directSalaryCapRole .assistantPresidentExecutiveDirector :=
  Or.inr rfl

example : scheduleI.length = 21 := by decide

example :
    (⟨"Directeur des projets immobiliers", "Director of building projects"⟩ :
      BilingualPosition) ∈ scheduleI := by decide

example : probationDuration True True 7 12 5 := by
  simp [probationDuration]

example : ¬ probationDuration True True 12 12 0 := by
  simp [probationDuration]

example : replacesPredecessor True "G-1.021, r. 1" := by
  simp [replacesPredecessor]

end QuebecLaw.HealthSystemGovernance.EmploymentRegulation

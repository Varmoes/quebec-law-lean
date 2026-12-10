import QuebecLaw.FinancialAdministration.Schedules

open QuebecLaw.FinancialAdministration.Schedules

example : (archivedLabels .budgetFunded .french).length = 36 := by decide
example : (archivedLabels .otherThanBudgetFunded .english).length = 56 := by decide
example : (archivedLabels .governmentEnterprise .english).length = 5 := by decide
example : hasScheduledLabel True .budgetFunded .english "Administrative Housing Tribunal" :=
  ⟨trivial, by decide⟩
example : hasScheduledLabel True .otherThanBudgetFunded .french "Mobilité Infra Québec" :=
  ⟨trivial, by decide⟩
example : hasScheduledLabel True .governmentEnterprise .french "Hydro-Québec" :=
  ⟨trivial, by decide⟩
example : ¬ hasScheduledLabel False .governmentEnterprise .french "Hydro-Québec" := by
  simp [hasScheduledLabel]
example : ¬ april2001VersionRepealed True True 155 := by simp [april2001VersionRepealed]
example : april2001VersionRepealed True True 157 := by simp [april2001VersionRepealed]
example : april2002VersionRepealed True True 164 := by simp [april2002VersionRepealed]
example : ¬ april2002VersionRepealed True True 67 := by simp [april2002VersionRepealed]

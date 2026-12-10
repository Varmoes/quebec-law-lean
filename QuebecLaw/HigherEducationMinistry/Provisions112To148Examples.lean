import QuebecLaw.HigherEducationMinistry.Provisions112To148

namespace QuebecLaw.HigherEducationMinistry.Provisions112To148

example : taxProvisionTitleAmendment "752.0.2.1" = some .insertHigherEducationAlternativeAfterSports := by
  decide

example : ¬ archivedTaxTitleInsertionDirection True False "752.0.2.1" := by
  simp [archivedTaxTitleInsertionDirection]

example : archivedTaxEducationMinisterReplacementDirection True "737.22.0.0.1" := by
  unfold archivedTaxEducationMinisterReplacementDirection
  decide

example : ¬ archivedTaxEducationMinisterReplacementDirection True "737.22.0.0.5" := by
  unfold archivedTaxEducationMinisterReplacementDirection
  decide

example : archivedTaxEconomicDevelopmentMinisterReplacementDirection True "1029.8.16.1.5" := by
  unfold archivedTaxEconomicDevelopmentMinisterReplacementDirection
  decide

example : taxProvisionTitleAmendment "1029.8.33.2" = none := by
  decide

end QuebecLaw.HigherEducationMinistry.Provisions112To148

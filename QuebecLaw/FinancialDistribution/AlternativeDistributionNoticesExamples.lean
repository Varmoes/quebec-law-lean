import QuebecLaw.FinancialDistribution.AlternativeDistributionNotices

namespace QuebecLaw.FinancialDistribution.AlternativeDistributionNotices

private def completeForm : RescissionForm := ⟨True, True, True, True, True⟩

example : firmNoticeCoversCoreRights completeForm True True True := by
  simp [firmNoticeCoversCoreRights, completeForm, RescissionForm.hasRequiredFields]

example : ¬ freeChoiceNoticeCoversCoreRights completeForm True False True True := by
  simp [freeChoiceNoticeCoversCoreRights, completeForm, RescissionForm.hasRequiredFields]

example : ¬ distributorNoticeCoversCoreRights completeForm True True False := by
  simp [distributorNoticeCoversCoreRights, completeForm, RescissionForm.hasRequiredFields]

end QuebecLaw.FinancialDistribution.AlternativeDistributionNotices

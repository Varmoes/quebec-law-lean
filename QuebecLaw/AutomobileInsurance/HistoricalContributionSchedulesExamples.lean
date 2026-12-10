import QuebecLaw.AutomobileInsurance.HistoricalContributionSchedules

namespace QuebecLaw.AutomobileInsurance.HistoricalContributionSchedules

example : scheduleIFrench.pages = 31 := rfl

example : ¬ listedMotorcycleRoute True True 400 := by simp [listedMotorcycleRoute]

example : scheduleIIParagraph .publicAgencyA19point1 true = none := rfl

example : scheduleIIParagraph .reciprocalForeignGovernment false = some 3 := rfl

example : ¬ scheduleIIOwnerApplies False .canadaGovernment false := by simp [scheduleIIOwnerApplies]

example : scheduleIIIEntities.length = 9 := rfl

example : scheduleIIIOwnerApplies True "Société de transport du Saguenay" := by
  simp [scheduleIIIOwnerApplies, scheduleIIIEntities]

end QuebecLaw.AutomobileInsurance.HistoricalContributionSchedules

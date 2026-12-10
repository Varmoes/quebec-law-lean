import QuebecLaw.WildlifeConservation.WildlifeActivitiesAndLicences

namespace QuebecLaw.WildlifeConservation.WildlifeActivitiesAndLicences

example : ¬ UnlicensedAnimalExportProhibited False True False := by
  simp [UnlicensedAnimalExportProhibited]

example : ¬ ResidentDelayedCredentialProductionTimely True True True 8 := by
  simp [ResidentDelayedCredentialProductionTimely]

example : FishingPlanPriorityOrder 1 2 3 4 := by
  simp [FishingPlanPriorityOrder]

end QuebecLaw.WildlifeConservation.WildlifeActivitiesAndLicences

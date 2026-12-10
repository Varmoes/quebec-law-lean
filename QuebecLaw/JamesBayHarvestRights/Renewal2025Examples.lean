import QuebecLaw.JamesBayHarvestRights.Renewal2025

open QuebecLaw.JamesBayHarvestRights.Renewal2025

example : enablingStatuteSection .commercialHunting = "32.1" := rfl
example : enablingStatuteSection .keepingOrBreedingSchedule9Wildlife = "32.2" := rfl
example : enablingStatuteSection .firstRefusalCategoryIIIOutfitting = "48" := rfl
example : withinRenewedPeriod 20241110 := by simp [withinRenewedPeriod, renewalBegins, fifthAnniversary]
example : ¬ withinRenewedPeriod 20291110 := by simp [withinRenewedPeriod, renewalBegins, fifthAnniversary]
example : ¬ regulationCommencedBy publicationDate := by
  simp [regulationCommencedBy, regulationCommences, publicationDate]
example : regulationCommencedBy 20260101 := by simp [regulationCommencedBy, regulationCommences]

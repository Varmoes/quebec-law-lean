import QuebecLaw.WildlifeConservation.HistoricalTrappingFurTradeLicences

open QuebecLaw.WildlifeConservation.HistoricalTrappingFurTradeLicences

example : ¬ historicalApplicability False := id

example : ¬ minorLicenceUsePermitted 17 17 True True False True := by
  simp [minorLicenceUsePermitted]

example : ¬ familyLicenceUsePermitted True True True True True False :=
  fun h => h.2.2.2 trivial

example : ¬ studentLicenceUsePermitted 25 True True False True False False := by
  simp [studentLicenceUsePermitted]

example : ¬ regulatedCaptureRegistrationCompliant True True False True True 10 :=
  fun h => (h trivial).1 trivial

example : archivedAnnualRentExact 1000000 2220 1 :=
  ⟨by decide, by decide⟩

example : ¬ structureValueCompliant 12401 := by simp [structureValueCompliant]

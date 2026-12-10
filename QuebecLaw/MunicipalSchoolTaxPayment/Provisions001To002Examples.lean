import QuebecLaw.MunicipalSchoolTaxPayment.Provisions001To002

open QuebecLaw.MunicipalSchoolTaxPayment.Provisions001To002

example : municipalCorporationCovered True := by simp [municipalCorporationCovered]
example : schoolCorporationCovered False False True := by simp [schoolCorporationCovered]
example : mayRequireInstalments ⟨True, True⟩ .school True True True True .quarterly 4 := by
  simp [mayRequireInstalments, InstalmentFrequency.count]
example : ¬ mayRequireInstalments ⟨True, True⟩ .municipal True True True True .semiAnnual 4 := by
  simp [mayRequireInstalments, InstalmentFrequency.count]
example : ¬ mayRequireInstalments ⟨True, False⟩ .municipal True True True True .semiAnnual 2 := by
  simp [mayRequireInstalments]

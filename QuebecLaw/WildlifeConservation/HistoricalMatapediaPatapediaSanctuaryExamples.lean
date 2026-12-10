import QuebecLaw.WildlifeConservation.HistoricalMatapediaPatapediaSanctuary

open QuebecLaw.WildlifeConservation.HistoricalMatapediaPatapediaSanctuary

example : inHistoricalSanctuary 20210316 True True := by
  simp [inHistoricalSanctuary, replacementYYYYMMDD]

example : ¬ inHistoricalSanctuary 20210317 True True := by
  simp [inHistoricalSanctuary, replacementYYYYMMDD]

example : ¬ inHistoricalSanctuary 20210316 False True := by
  simp [inHistoricalSanctuary]

example : ¬ inHistoricalSanctuary 20210316 True False := by
  simp [inHistoricalSanctuary]

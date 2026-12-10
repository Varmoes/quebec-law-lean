import QuebecLaw.WildlifeConservation.HistoricalLaurentidesSanctuary

open QuebecLaw.WildlifeConservation.HistoricalLaurentidesSanctuary

example : inHistoricalLaurentidesSanctuary 20171017 True True False False := by
  simp [inHistoricalLaurentidesSanctuary, historicalEditionApplies, replacementYYYYMMDD]

example : ¬ inHistoricalLaurentidesSanctuary 20171018 True True False False := by
  simp [inHistoricalLaurentidesSanctuary, historicalEditionApplies, replacementYYYYMMDD]

example : ¬ inHistoricalLaurentidesSanctuary 20171017 True True True False := by
  simp [inHistoricalLaurentidesSanctuary]

example : ¬ inHistoricalLaurentidesSanctuary 20171017 True True False True := by
  simp [inHistoricalLaurentidesSanctuary]

example : ¬ inHistoricalLaurentidesSanctuary 20171017 False True False False := by
  simp [inHistoricalLaurentidesSanctuary, historicalEditionApplies]

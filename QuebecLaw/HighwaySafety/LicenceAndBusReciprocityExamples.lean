import QuebecLaw.HighwaySafety.LicenceAndBusReciprocity

namespace QuebecLaw.HighwaySafety.LicenceAndBusReciprocity

example : ¬ GreatBritain.terminationEffective True True 89 := by
  simp [GreatBritain.terminationEffective]

example : ¬ GreatBritain.exchangeToGreatBritainAllowed True True True True True True True False := by
  simp [GreatBritain.exchangeToGreatBritainAllowed]

example : ¬ GreatBritain.quebecExchangeProbationaryRequired True 24 := by
  simp [GreatBritain.quebecExchangeProbationaryRequired]

example : ¬ NewYork.busDefinitionMet True True 9 := by simp [NewYork.busDefinitionMet]

example : NewYork.inspectionRecognized True True True True True True True True := by
  simp [NewYork.inspectionRecognized]

example : ¬ NewYork.inspectionRecognized True True True True True False True True := by
  simp [NewYork.inspectionRecognized]

end QuebecLaw.HighwaySafety.LicenceAndBusReciprocity

import QuebecLaw.IndustrialAccidents.BodilyInjuryAndDeathBenefits

namespace QuebecLaw.IndustrialAccidents.BodilyInjuryAndDeathBenefits

example : baseBodilyInjuryAmount 1000 90 10 15 = 1000 := by decide
example : excessImpairmentSupplement 1000 120 = 50 := by decide
example : bodilyInjuryMinimum true 100 = 500 := by decide
example : bodilyInjuryMinimum false 100 = 100 := by decide
example : sequelaeAssessment false 2 = .estimateMinimum := by decide
example : recurrenceBodilyInjuryAmount 1000 80 40 = 250 := by decide
example : capitalizeDaily 100 [1 / 10, 1 / 10] = 121 := by decide
example : postDeathBodilyInjuryShares true true true 2 300 = (100, 100) := by decide
example : postDeathBodilyInjuryShares true true false 2 300 = (0, 150) := by decide
example : invalidForDeathBenefits true false true = true := by decide
example : deathFromOccupationalDiseasePresumed true true false = false := by decide
example : spouseLumpSum true 40000 2 50000 94569 = 100000 := by decide
example : spousePensionAmount 1000 = 550 := by decide
example : childEligibleWithoutSpouse true true true true true = false := by decide
example : childEligibleWithoutSpouse false false false true true = true := by decide
example : qualifyingChildShare 20000 2 94569 2 = some (94569 / 2) := by decide

end QuebecLaw.IndustrialAccidents.BodilyInjuryAndDeathBenefits

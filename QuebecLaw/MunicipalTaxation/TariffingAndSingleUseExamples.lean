import QuebecLaw.MunicipalTaxation.TariffingAndSingleUse

open QuebecLaw.MunicipalTaxation.TariffingAndSingleUse

example : ¬ requestGate False True True := by simp [requestGate]
example : vehicleFireException .french True True False True := by simp [vehicleFireException]
example : ¬ vehicleFireException .english True True False True := by simp [vehicleFireException]
example : ¬ emergencyRestrictionSatisfied True False False := by simp [emergencyRestrictionSatisfied]
example : singleUseUnit 5000000 False False True False := by simp [singleUseUnit]
example : ¬ singleUseUnit 4999999 False False True False := by simp [singleUseUnit]
example : actualValueFromCost 100 30 15 = 85 := by decide
example : assessmentRollDateCovered 20010101 := by simp [assessmentRollDateCovered]
example : ¬ assessmentRollDateCovered 20001231 := by simp [assessmentRollDateCovered]

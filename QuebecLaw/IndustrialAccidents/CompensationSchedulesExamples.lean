import QuebecLaw.IndustrialAccidents.CompensationSchedules

namespace QuebecLaw.IndustrialAccidents.CompensationSchedules

example : bodilyInjuryAmountDollars 17 = 50000 := by decide
example : bodilyInjuryAmountDollars 42 = 37234 := by decide
example : bodilyInjuryAmountDollars 47 = 34754 := by decide
example : bodilyInjuryAmountDollars 80 = 25000 := by decide
example : nurseryAllowanceCents 2 200 = 2400 := by decide
example : homeChildCareHourlyRateCents 2 = 175 := by decide
example : homeChildCareDailyRateCents 4 = 2500 := by decide
example : redistributionFactorThousandths 64 .survivingSpouse = some 13971 := by decide
example : redistributionFactorThousandths 14 .survivingSpouse = none := by decide
example : smoothingFactorThousandths 10 .injuredWorker = some 52 := by decide
example : smoothingFactorThousandths 65 .injuredWorker = none := by decide
example : 594 ∈ originalRepealExceptedSections := by decide
example : 594 ∉ april2002RepealedSections := by decide
example : deathBenefitFactorHundredths 24 = 200 := by decide
example : deathBenefitFactorHundredths 29 = 225 := by decide
example : deathBenefitFactorHundredths 34 = 250 := by decide
example : deathBenefitFactorHundredths 39 = 275 := by decide
example : deathBenefitFactorHundredths 44 = 300 := by decide
example : deathBenefitFactorHundredths 49 = 275 := by decide
example : deathBenefitFactorHundredths 54 = 250 := by decide
example : deathBenefitFactorHundredths 59 = 225 := by decide
example : deathBenefitFactorHundredths 60 = 200 := by decide
example : deathBenefitFactorHundredths 61 = 180 := by decide
example : deathBenefitFactorHundredths 62 = 160 := by decide
example : deathBenefitFactorHundredths 63 = 140 := by decide
example : deathBenefitFactorHundredths 64 = 120 := by decide
example : deathBenefitFactorHundredths 65 = 100 := by decide
example : spousePensionYears 34 = 1 := by decide
example : spousePensionYears 44 = 2 := by decide
example : spousePensionYears 54 = 3 := by decide
example : spousePensionYears 55 = 2 := by decide

end QuebecLaw.IndustrialAccidents.CompensationSchedules

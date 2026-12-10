import QuebecLaw.FinancialSector.OriginalTribunalTariff

namespace QuebecLaw.FinancialSector.OriginalTribunalTariff

example : filingDutyCents .underFormerSection93 = 50000 := rfl
example : filingDutyCents .other = 10000 := rfl
example : serviceChargeCents (.byBailiff 8500) = 10500 := rfl
example : unitReproductionChargeCents .microfichePage = 30 := rfl
example : unitReproductionChargeCents .produceNegative = 595 := rfl
example : audioRecordingCentsPerHour = 3325 := rfl
example : originalTariffChargeAfterExemptionCents true 50000 = 0 := rfl
example : ¬ originalTariffMayBeApplied True 20040721 := by
  simp [originalTariffMayBeApplied, originalTariffCommencementDate]

end QuebecLaw.FinancialSector.OriginalTribunalTariff

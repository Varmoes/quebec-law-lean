import QuebecLaw.HistoricalTaxiServices.PrivateTaxiTariffs

open QuebecLaw.HistoricalTaxiServices.PrivateTaxiTariffs

example : ¬ tariffApplies True True True := by simp [tariffApplies]
example : distanceDeviceWithoutTaximeter = .odometer := rfl
example : ¬ claimedFareWithinLimit 1701 1700 := by simp [claimedFareWithinLimit]
example : countsAsWaiting 22381 := by simp [countsAsWaiting]
example : ¬ countsAsWaiting 22382 := by simp [countsAsWaiting]
example : ¬ generalTariffApplies True True := by simp [generalTariffApplies]
example : generalRate .taximeter = ⟨345, 170, 3805⟩ := rfl
example : generalRate .odometer = ⟨0, 170, 3805⟩ := rfl
example : montrealAirportMinimumCents 1699 = 1700 := by decide
example : montrealAirportMinimumCents 1701 = 1701 := by decide
example : replacesDecision "MPTC11-00085" := rfl

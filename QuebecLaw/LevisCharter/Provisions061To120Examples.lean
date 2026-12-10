import QuebecLaw.LevisCharter.Provisions061To120

namespace QuebecLaw.LevisCharter.Provisions061To120

example : ¬ LevisCityPowerDelegationToBoroughBylawGate True True True 9 9 := by
  simp [LevisCityPowerDelegationToBoroughBylawGate]

example : ¬ LevisBoroughTariffAmountNondiscriminationGate True 11 10 := by
  simp [LevisBoroughTariffAmountNondiscriminationGate]

example : LevisOrdinarySectorPropertyTaxBurdenCapSatisfied 100 105 := by
  simp [LevisOrdinarySectorPropertyTaxBurdenCapSatisfied]

example : ¬ LevisAlternativeSectorIncreaseCapAvailable True True 500 := by
  simp [LevisAlternativeSectorIncreaseCapAvailable]

end QuebecLaw.LevisCharter.Provisions061To120

import QuebecLaw.NorthernPlanFund.Provisions001To028

namespace QuebecLaw.NorthernPlanFund.Provisions001To028

example : ¬ northernPlanTerritory True True False := by simp [northernPlanTerritory]
example : annualTaxTransferCaps 75000000 75000000 20000000 := by simp [annualTaxTransferCaps]
example : ¬ annualTaxTransferCaps 75000001 0 0 := by simp [annualTaxTransferCaps]
example : ¬ hydroQuebecPaymentTimely 31 := by simp [hydroQuebecPaymentTimely]
example : initialTransitionalReadingApplies 20110613 := by simp [initialTransitionalReadingApplies]
example : initialTransitionalReadingApplies 20120331 := by simp [initialTransitionalReadingApplies]
example : ¬ initialTransitionalReadingApplies 20120401 := by simp [initialTransitionalReadingApplies]
example : initialFundPaymentRequired 2011 19000000 := by simp [initialFundPaymentRequired]
example : ¬ taxTransferOrderYearAllowed 2011 := by simp [taxTransferOrderYearAllowed]

end QuebecLaw.NorthernPlanFund.Provisions001To028

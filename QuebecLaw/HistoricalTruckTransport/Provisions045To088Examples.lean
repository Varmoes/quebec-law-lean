import QuebecLaw.HistoricalTruckTransport.Provisions045To088

namespace QuebecLaw.HistoricalTruckTransport.Provisions045To088

example : ¬ licenceReturnRequired ⟨False⟩ True False := by
  simp [licenceReturnRequired]

example : licenceObjectionTimelyAndSupported ⟨True⟩ 21 True True True := by
  simp [licenceObjectionTimelyAndSupported]

example : ¬ commissionDecisionTimely ⟨True⟩ true 20 91 := by
  simp [commissionDecisionTimely]

example : listedSectionDailyFineWithinBounds ⟨True⟩ True false 5000 := by
  simp [listedSectionDailyFineWithinBounds]

end QuebecLaw.HistoricalTruckTransport.Provisions045To088

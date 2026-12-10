import QuebecLaw.HistoricalTaxiTransport.Provisions067To132

namespace QuebecLaw.HistoricalTaxiTransport.Provisions067To132

example : ¬ sharedTaxiFareMatches ⟨False⟩ 200 200 := by
  simp [sharedTaxiFareMatches]

example : ¬ bylawWaitingPeriodDefaultSatisfied ⟨True⟩ 90 True := by
  simp [bylawWaitingPeriodDefaultSatisfied]

example : permitOverreachFineWithinBounds ⟨True⟩ True false 2000 := by
  simp [permitOverreachFineWithinBounds]

example : statementCeasesAfterTimelyProof ⟨True⟩ True True 48 := by
  simp [statementCeasesAfterTimelyProof]

end QuebecLaw.HistoricalTaxiTransport.Provisions067To132

import QuebecLaw.HistoricalExpropriation.Provisions001To073

namespace QuebecLaw.HistoricalExpropriation.Provisions001To073

example : appearanceAndDisclosureTimely ⟨True, False, True⟩ 15 15 True := by
  simp [appearanceAndDisclosureTimely, HistoricalContext.applies]

example : ¬ appearanceAndDisclosureTimely ⟨True, False, False⟩ 15 15 True := by
  simp [appearanceAndDisclosureTimely, HistoricalContext.applies]

example : ¬ rightToExpropriateContestFilingGate ⟨True, True, False⟩ 31 True True := by
  simp [rightToExpropriateContestFilingGate, HistoricalContext.applies]

example : titleTransferModeRecognized ⟨True, True, False⟩ False True False := by
  simp [titleTransferModeRecognized, HistoricalContext.applies]

end QuebecLaw.HistoricalExpropriation.Provisions001To073

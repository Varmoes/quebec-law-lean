import QuebecLaw.HistoricalGovernmentAirService.Provisions041To060

namespace QuebecLaw.HistoricalGovernmentAirService.Provisions041To060

example : historicalReferenceReadAs True True False True .communicationsMinister .treasuryBoardChair := by
  simp [historicalReferenceReadAs, referenceDestinationListed]

example : ¬ historicalReferenceReadAs True True False True
    .communicationsMinister .treasuryBoardSecretary := by
  simp [historicalReferenceReadAs, referenceDestinationListed]

example : ¬ historicalReferenceReadAs True True True True .communicationsMinister .treasuryBoardChair := by
  simp [historicalReferenceReadAs]

example : ¬ formerSupplyRegulationDeemedFinancialAdministrationRegulation True True False := by
  simp [formerSupplyRegulationDeemedFinancialAdministrationRegulation]

example : predecessorFundContinues True True False True := by
  simp [predecessorFundContinues]

example : ¬ firstLabourCodeOrderMayTakeEffectFrom1994January19 False True := by
  simp [firstLabourCodeOrderMayTakeEffectFrom1994January19]

end QuebecLaw.HistoricalGovernmentAirService.Provisions041To060

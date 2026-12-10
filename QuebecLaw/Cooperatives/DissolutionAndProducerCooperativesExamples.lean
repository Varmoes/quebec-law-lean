import QuebecLaw.Cooperatives.DissolutionAndProducerCooperatives

namespace QuebecLaw.Cooperatives.DissolutionAndProducerCooperatives

example : mayWindUpWithoutAppointedLiquidator 50000 := by simp [mayWindUpWithoutAppointedLiquidator]
example : ¬ mayWindUpWithoutAppointedLiquidator 50001 := by simp [mayWindUpWithoutAppointedLiquidator]
example : simplifiedWindingUpVotePasses 8 6 := by simp [simplifiedWindingUpVotePasses]
example : ¬ ordinaryDefaultDissolutionPermitted .complianceProgramDefaultUnderSection188 True True :=
  by simp [ordinaryDefaultDissolutionPermitted, ordinaryNoticeProcedureApplies]
example : housingOfferMeetsPriceAlternative 90 100 110 True := by
  simp [housingOfferMeetsPriceAlternative]
example : ¬ mayAcceptLowerHousingOffer True True True True True False := by
  simp [mayAcceptLowerHousingOffer]
example : ¬ producerTrialPeriodComplies 13 True True True := by simp [producerTrialPeriodComplies]
example : agriculturalMembershipComplies True True False True True False False := by
  simp [agriculturalMembershipComplies]

end QuebecLaw.Cooperatives.DissolutionAndProducerCooperatives

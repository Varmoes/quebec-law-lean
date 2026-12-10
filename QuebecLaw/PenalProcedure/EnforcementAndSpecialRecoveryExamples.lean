import QuebecLaw.PenalProcedure.EnforcementAndSpecialRecovery

namespace QuebecLaw.PenalProcedure.EnforcementAndSpecialRecovery

example : nonpaymentTermStarts 100 = 100 := rfl

example : ¬ committalWarrantMayBeRenewed False True := by
  unfold committalWarrantMayBeRenewed
  decide

example : custodyRecipient 17 = .youthProtectionDirector := rfl
example : custodyRecipient 18 = .correctionalFacilityDirector := rfl
example : balanceDuringImprisonment 500 8 2 = some 375 := by decide
example : balanceDuringImprisonment 500 0 0 = none := rfl
example : partialPaymentDayReduction 8 500 125 = some 2 := by decide
example : partialPaymentDayReduction 8 0 1 = none := rfl

example : ¬ releaseRequiredAfterPayment True True := by
  unfold releaseRequiredAfterPayment
  decide

example : specialRecoverySum 100 25 true = 125 := rfl
example : specialRecoverySum 100 25 false = 100 := rfl

example : collectorUpdateRequired True False True := by
  unfold collectorUpdateRequired
  decide

example : ¬ avoidanceProsecutionTimely True False := by
  unfold avoidanceProsecutionTimely
  decide

example : ¬ agePermitsAvoidanceProsecution 17 := by
  unfold agePermitsAvoidanceProsecution
  decide

example : youthTariffParagraphAuthorized 7 = false := rfl
example : youthTariffParagraphAuthorized 13 = true := rfl
example : courtRegulationCommencement 25 = 40 := rfl

example : ¬ labourCourtTransitionPower 3 False True := by
  unfold labourCourtTransitionPower
  decide

example : ¬ historicalInformationMayBeLaid True False True True True False False := by
  unfold historicalInformationMayBeLaid
  decide

end QuebecLaw.PenalProcedure.EnforcementAndSpecialRecovery

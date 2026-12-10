import QuebecLaw.EnvironmentQuality.ContaminatedSoilTraceability

open QuebecLaw.EnvironmentQuality.ContaminatedSoilTraceability

example : ¬ soilWithinTraceabilityScope True True True := by
  unfold soilWithinTraceabilityScope
  decide

example : ¬ quantityAbove200Tonnes 200000 ∧ quantityAbove200Tonnes 200001 := by
  unfold quantityAbove200Tonnes
  decide

example : ¬ siteManagerRegistrationTimely 71 ∧ siteManagerRegistrationTimely 72 := by
  unfold siteManagerRegistrationTimely
  decide

example : ¬ trackingSlipParagraphRequired 4 true false := by
  unfold trackingSlipParagraphRequired
  decide

example : attestorQualified False False False False True := by
  unfold attestorQualified
  decide

example : ¬ finalAttestationComplies 200001 16 True True True := by
  unfold finalAttestationComplies quantityAbove200Tonnes
  decide

example : ¬ outsideQuebecReceiptComplies 24 True True True True True True := by
  unfold outsideQuebecReceiptComplies
  decide

example : ¬ locationTrackingRequired 200001 True True False := by
  unfold locationTrackingRequired quantityAbove200Tonnes
  decide

example : offenceFineDollars .fourth false = (24000, 3000000) := rfl

example : administrativePenaltyDollars .third true = 1000 := rfl

example : initialOriginTransportPhase 20211231 20211101 5000000 True := by
  unfold initialOriginTransportPhase
  decide

example : ¬ fullTransportationPhase 20221231 ∧ fullTransportationPhase 20230101 := by
  unfold fullTransportationPhase
  decide

import QuebecLaw.MunicipalContracts.Provisions046To090

open QuebecLaw.MunicipalContracts.Provisions046To090

example : ordinaryPriceAmendmentExtensionDays 5 = 2 := rfl

example : qualifiedQuotePriceAmendmentExtension 5 = 5 := rfl

example : electronicTenderIntegrityCureTimely 2 True ∧ ¬ electronicTenderIntegrityCureTimely 3 True :=
  by
    unfold electronicTenderIntegrityCureTimely
    decide

example : ¬ selectionCommitteeFormationComplies 3 False True True := by
  unfold selectionCommitteeFormationComplies
  decide

example : ¬ tenderRejectedAtInterimStage 70 True ∧ tenderRejectedAtInterimStage 70 False := by
  unfold tenderRejectedAtInterimStage
  decide

example : finalTenderScoreFraction 80 20 50 = some (1000000, 50) := rfl

example : ¬ multipartTenderStageAdaptationComplies 6 3 True := by
  unfold multipartTenderStageAdaptationComplies
  decide

example : ¬ tenderPriceAbnormallyLow False True := by
  unfold tenderPriceAbnormallyLow
  decide

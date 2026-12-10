import QuebecLaw.StateDomainLands.Provisions027To052

open QuebecLaw.StateDomainLands.Provisions027To052

example : subsequentCadastralOperationNoticeComplies 30 True True True True ∧
    ¬ subsequentCadastralOperationNoticeComplies 29 True True True True := by
  unfold subsequentCadastralOperationNoticeComplies
  decide

example : ¬ coveredPlanningPlanSubmissionGate True True True False False True := by
  unfold coveredPlanningPlanSubmissionGate
  decide

example : regionalTerritoryPlanSubmissionGate True True True False True ∧
    ¬ regionalTerritoryPlanSubmissionGate True True True False False := by
  unfold regionalTerritoryPlanSubmissionGate
  decide

example : ¬ stateDomainImmediateRegistrationDue True True True := by
  unfold stateDomainImmediateRegistrationDue
  decide

example : ¬ miningLandSurfaceSaleGate True True True True := by
  unfold miningLandSurfaceSaleGate
  decide

example : saleRestrictionExpiresByTime 30 True False ∧ ¬ saleRestrictionExpiresByTime 29 True False :=
  by
    unfold saleRestrictionExpiresByTime
    decide

example : gratuitousTransferIrrevocable 0 True True True := by
  unfold gratuitousTransferIrrevocable
  decide

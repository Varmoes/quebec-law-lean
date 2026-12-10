import QuebecLaw.LandUsePlanning.Provisions676To720

open QuebecLaw.LandUsePlanning.Provisions676To720

example : ¬ commissionRecordSupplyRequired True True False True False := by
  unfold commissionRecordSupplyRequired
  decide

example : ¬ nonconformingSubdivisionAnnulmentGate True True True := by
  unfold nonconformingSubdivisionAnnulmentGate
  decide

example : ordinaryUnderHectareTreeFineAddonRange 40 = (15000, 15000) := rfl

example : protectedTreeFineHectareAddonRange true = (5000, 30000) := rfl

example : ¬ largeMunicipalityExecutiveDelegationAvailable 100000 True True True := by
  unfold largeMunicipalityExecutiveDelegationAvailable
  decide

example : ministerOwnExtensionPermitted 60 True ∧ ¬ ministerOwnExtensionPermitted 61 True := by
  unfold ministerOwnExtensionPermitted
  decide

example : ¬ ownershipInfringementDeemedJustified False True False False := by
  unfold ownershipInfringementDeemedJustified
  decide

example : indemnityJudgmentCessationPeriodComplies 9 ∧
    ¬ indemnityJudgmentCessationPeriodComplies 8 := by
  unfold indemnityJudgmentCessationPeriodComplies
  decide

example : ¬ formalityFailureDoesNotInvalidate True True False := by
  unfold formalityFailureDoesNotInvalidate
  decide

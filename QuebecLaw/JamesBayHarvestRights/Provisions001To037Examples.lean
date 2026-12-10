import QuebecLaw.JamesBayHarvestRights.Provisions001To037

namespace QuebecLaw.JamesBayHarvestRights.Provisions001To037

example : ¬ wildlifeLawApplies True True := by simp [wildlifeLawApplies]
example : southernZoneScope True False True := by simp [southernZoneScope]
example : ¬ northernZoneOutfittingExemption True True True True := by
  simp [northernZoneOutfittingExemption]
example : inuitNaskapiJointRights True True := by simp [inuitNaskapiJointRights]
example : ¬ naskapiSpecialSection12Eligibility True True True True := by
  simp [naskapiSpecialSection12Eligibility]
example : ¬ generalTerritorialExerciseGate True True True False := by
  simp [generalTerritorialExerciseGate]
example : ¬ sanctuaryRestrictionApplies True True False True := by
  simp [sanctuaryRestrictionApplies]
example : ¬ temporaryPermissionWithoutAgreementGate True True True True True 5 := by
  simp [temporaryPermissionWithoutAgreementGate]
example : ¬ reserveBoundaryModificationAuthorized True True False := by
  simp [reserveBoundaryModificationAuthorized]
example : ¬ rightsModificationEligible True True True False True True := by
  simp [rightsModificationEligible]
example : ¬ exclusiveCommercialFisheryScope False True False := by
  simp [exclusiveCommercialFisheryScope]
example : fisheryConsentAuthority .naskapiIAN = .naskapiBandCouncil := rfl

end QuebecLaw.JamesBayHarvestRights.Provisions001To037

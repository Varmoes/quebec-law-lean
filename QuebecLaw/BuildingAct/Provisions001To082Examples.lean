import QuebecLaw.BuildingAct.Provisions001To082

open QuebecLaw.BuildingAct.Provisions001To082

example : ¬ actAppliesWithinCoveredMine (archivedEditionApplies False) True True := by
  simp [actAppliesWithinCoveredMine, archivedEditionApplies]

example : ¬ agreementImplementingRegulationAvailable True True False := by
  simp [agreementImplementingRegulationAvailable]

example : agreementTablingTimely 30 := by simp [agreementTablingTimely]
example : ¬ agreementTablingTimely 31 := by simp [agreementTablingTimely]

example : smallEntirelyResidentialBuilding True 3 8 := by simp [smallEntirelyResidentialBuilding]
example : ¬ smallEntirelyResidentialBuilding True 3 9 := by simp [smallEntirelyResidentialBuilding]

example : ¬ buildingExcludedFromSafetyChapter True True True True True := by
  simp [buildingExcludedFromSafetyChapter]

example : ¬ changedBuildingUseRequiresConstructionCodeConformity True True True True True := by
  simp [changedBuildingUseRequiresConstructionCodeConformity]

example : ownerBuilderLicenceExceptionApplies True False True ∧
    personalInstallationWorkProhibited True True True False := by
  simp [ownerBuilderLicenceExceptionApplies, personalInstallationWorkProhibited]

example : ¬ recentCancellationBarsLicenceExamination True True False True := by
  simp [recentCancellationBarsLicenceExamination]

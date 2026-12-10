import QuebecLaw.AgriculturalLand.Provisions181To225

open QuebecLaw.AgriculturalLand.Provisions181To225

example : withinBreedingUnitDistance 149 ∧ ¬ withinBreedingUnitDistance 150 := by
  unfold withinBreedingUnitDistance
  decide

example : ¬ animalWelfareEnlargementException True True False False := by
  unfold animalWelfareEnlargementException
  decide

example : protectedBreedingExpansionGate 75 225 True True True True True ∧
    ¬ protectedBreedingExpansionGate 75 226 True True True True True := by
  unfold protectedBreedingExpansionGate
  decide

example : ¬ breedingUnitAffidavitComplies 20020621 True True := by
  unfold breedingUnitAffidavitComplies
  decide

example : ¬ mediatorMustRefuseOrCease True False True := by
  unfold mediatorMustRefuseOrCease
  decide

example : ¬ municipalMediationResponseComplies 60 True True True False := by
  unfold municipalMediationResponseComplies
  decide

example : ¬ thirdPartyNuisanceProtectionApplies True True True := by
  unfold thirdPartyNuisanceProtectionApplies
  decide

example : commissionMustBeImpleaded False := by
  unfold commissionMustBeImpleaded
  decide

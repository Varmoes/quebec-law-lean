import QuebecLaw.IndustrialAccidents.RehabilitationAndAdaptations

namespace QuebecLaw.IndustrialAccidents

example : ¬ section146_commissionPlanDuty True True True True False :=
  fun duty => (duty trivial).2.2 trivial

example : section146_planModificationAvailable True True False False :=
  ⟨trivial, trivial, id⟩

example : section147_constitutesCommissionDecision .authorizedSection146Modification := trivial

example : ¬ section151_socialRehabilitationPurposes True True False :=
  fun purposes => purposes.2.2

example : section152_measureMayBeIncluded False .childcareExpenses := trivial

example : ¬ section152_measureMayBeIncluded False .otherRegulatedMeasure := id

example : ¬ section153_residenceAdaptationRequirements True True True True False :=
  fun requirements => requirements.2.2.2 trivial

example : ¬ section154_movingReimbursementGround True True True True 1 :=
  fun ground => (by decide : ¬ 2 ≤ 1) ground.2.2.2.2

example : section154_maximumMovingReimbursementInDollars 3200 = 3000 := rfl

example : ¬ section155_principalVehicleAdaptationGround True False True :=
  fun ground => ground.2.1

example : section155_1_recreationEquipmentAdaptationGround True True := ⟨trivial, trivial⟩

end QuebecLaw.IndustrialAccidents

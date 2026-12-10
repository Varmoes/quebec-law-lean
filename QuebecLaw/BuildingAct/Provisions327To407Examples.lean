import QuebecLaw.BuildingAct.Provisions327To407

namespace QuebecLaw.BuildingAct.Provisions327To407

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : ¬ reviewerEligible verified True False := by simp [reviewerEligible]
example : tribunalMotionTimely verified True True 30 := by simp [tribunalMotionTimely, verified]
example : ¬ tribunalMotionTimely verified True True 31 := by simp [tribunalMotionTimely]
example : ¬ operativeBuildingOffenceEstablished verified True True := by
  simp [operativeBuildingOffenceEstablished]
example : ¬ operativeBuildingOffenceEstablished unverified True False := by
  simp [operativeBuildingOffenceEstablished, unverified]
example : ordinary194FineValid verified True False true .second 2820 := by
  unfold ordinary194FineValid verified fineInBounds ordinaryFineBounds
  decide
example : ¬ ordinary194FineValid verified True False true .second 2819 := by
  unfold ordinary194FineValid verified fineInBounds ordinaryFineBounds
  decide
example : cpiIndexedFineWithRounding verified True 10 100 105 11 := by
  simp [cpiIndexedFineWithRounding, verified]
example : ¬ cpiIndexedFineWithRounding verified True 10 100 104 11 := by
  simp [cpiIndexedFineWithRounding]
example : ¬ predecessorStatuteReplacementApplies verified .stationaryEnginemen 20260611 True False := by
  unfold predecessorStatuteReplacementApplies verified predecessorReplacementDateMet
  decide
example : predecessorStatuteReplacementApplies verified .buildingEnergyConservation 20120830 True False := by
  unfold predecessorStatuteReplacementApplies verified predecessorReplacementDateMet
  decide
example : ¬ predecessorStatuteReplacementApplies verified .buildingEnergyConservation 20120830 False False := by
  unfold predecessorStatuteReplacementApplies verified predecessorReplacementDateMet
  decide

end QuebecLaw.BuildingAct.Provisions327To407

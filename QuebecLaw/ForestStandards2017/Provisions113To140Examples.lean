import QuebecLaw.ForestStandards2017.Provisions113To140

namespace QuebecLaw.ForestStandards2017.Provisions113To140

example : ¬ loadedVehicleWithinPostedBridgeLimit ⟨False⟩ 3000 3000 := by
  simp [loadedVehicleWithinPostedBridgeLimit]

example : ¬ sandpitWetlandDistanceRequirementsSatisfied ⟨True⟩ 30 31 21 := by
  simp [sandpitWetlandDistanceRequirementsSatisfied]

example : forestCampProtectedSiteSetbacksSatisfied ⟨True⟩ 30 21 := by
  simp [forestCampProtectedSiteSetbacksSatisfied]

example : ¬ blockCuttingPlanAndReuseSatisfied ⟨True⟩ True True True False := by
  simp [blockCuttingPlanAndReuseSatisfied]

end QuebecLaw.ForestStandards2017.Provisions113To140

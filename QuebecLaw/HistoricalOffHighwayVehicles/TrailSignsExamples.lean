import QuebecLaw.HistoricalOffHighwayVehicles.TrailSigns

open QuebecLaw.HistoricalOffHighwayVehicles.TrailSigns

example : tabBackgroundComplies "white" "white" := rfl
example : eligibleTargetedVehicle .snowmobile := by simp [eligibleTargetedVehicle]
example : ¬ eligibleTargetedVehicle .trailBike := by simp [eligibleTargetedVehicle]
example : ¬ regulatorySignNonobservancePunishable True False True := by
  simp [regulatorySignNonobservancePunishable]
example : tabMessageMandatory True True True := by simp [tabMessageMandatory]
example : ¬ tabMessageMandatory False True True := by simp [tabMessageMandatory]
example : restrictionAppliesAtLocation True False False True := by
  simp [restrictionAppliesAtLocation]
example : ¬ restrictionAppliesAtLocation True True False True := by
  simp [restrictionAppliesAtLocation]

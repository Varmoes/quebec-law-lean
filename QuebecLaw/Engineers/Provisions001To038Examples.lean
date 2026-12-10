import QuebecLaw.Engineers.Provisions001To038

namespace QuebecLaw.Engineers.Provisions001To038

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : ¬ statutoryEngineerStatus verified True False True := by
  simp [statutoryEngineerStatus]
example : ¬ activityReservedToEngineer unverified .inspection True True := by
  simp [activityReservedToEngineer, unverified]
example : agriculturalOccupancyExcluded verified True False 1 3600 600 6000 := by
  simp [agriculturalOccupancyExcluded, verified]
example : ¬ agriculturalOccupancyExcluded verified True False 1 3601 600 6000 := by
  simp [agriculturalOccupancyExcluded]
example : agriculturalOccupancyExcluded verified True False 2 4000 150 6500 := by
  simp [agriculturalOccupancyExcluded, verified]
example : ¬ agriculturalOccupancyExcluded verified True True 2 4000 150 6500 := by
  simp [agriculturalOccupancyExcluded]
example : ¬ architectCollaborationRequired verified True True True True := by
  simp [architectCollaborationRequired]
example : plansOrSpecificationsMayBeUsed verified True False True True False := by
  simp [plansOrSpecificationsMayBeUsed, verified]
example : ¬ plansOrSpecificationsMayBeUsed verified True False True False False := by
  simp [plansOrSpecificationsMayBeUsed]
example : ¬ temporaryPermitMayIssue verified True False True True 13 := by
  simp [temporaryPermitMayIssue]

end QuebecLaw.Engineers.Provisions001To038

import QuebecLaw.WildlifeConservation.PreserveAccessAndDesignation

namespace QuebecLaw.WildlifeConservation.PreserveAccessAndDesignation

example : IleLavalSeasonalAccessAvailable True False False True 0415 := by
  simp [IleLavalSeasonalAccessAvailable]

example : ¬ IleLavalSeasonalAccessAvailable True False True True 0815 := by
  simp [IleLavalSeasonalAccessAvailable]

example : ¬ IleLavalSeasonalAccessAvailable True True False True 0816 := by
  simp [IleLavalSeasonalAccessAvailable]

example : PointeDeLEstPreserveEstablishedAt True (· = pointeDeLEstPlan) := by
  simp [PointeDeLEstPreserveEstablishedAt]

example : ¬ PointeDuLacPreserveEstablishedAt True (· = pointeDeLEstPlan) := by
  simp [PointeDuLacPreserveEstablishedAt]
  decide

end QuebecLaw.WildlifeConservation.PreserveAccessAndDesignation

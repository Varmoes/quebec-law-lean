import QuebecLaw.AgriculturalLand.TerritorialAndRepealSchedules

namespace QuebecLaw.AgriculturalLand.TerritorialAndRepealSchedules

example : designatedRegionMatch True .cityVC True False := by simp [designatedRegionMatch]
example : ¬ designatedRegionMatch True .noListedType True False := by simp [designatedRegionMatch]
example : listedInGroup "Ville de Gatineau" .b = true := by decide
example : listedInGroup "Ville de Gatineau" .c = false := by decide
example : listedInGroup "MRC de La Mitis" .f = true := by decide
example : ¬ originalRepealApplies 113 True True := by simp [originalRepealApplies]

end QuebecLaw.AgriculturalLand.TerritorialAndRepealSchedules

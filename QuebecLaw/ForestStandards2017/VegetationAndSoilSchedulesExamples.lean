import QuebecLaw.ForestStandards2017.VegetationAndSoilSchedules

open QuebecLaw.ForestStandards2017.VegetationAndSoilSchedules

example : BioclimaticDomain.forestTundra.zone = .boreal := rfl

example : ¬ scopeFromVerifiedMap True 20180401 True False := by
  simp [scopeFromVerifiedMap, QuebecLaw.ForestStandards2017.Provisions001To028.territorialScope]

example : listedSoilFertilitySite "2aT" "FC10" = true := rfl
example : listedSoilFertilitySite "2bT" "FC10" = false := rfl
example : listedSoilFertilitySite "6bT" "RE39" = true := rfl
example : listedSoilFertilitySite "6bT" "RS39" = false := rfl
example : listedSoilFertilitySite "5iT" "RS39" = true := rfl
example : listedSoilFertilitySite "5iT" "RE39" = false := rfl

example : branchesMustRemainNearStumps True 20180401 True "4dM" "MS11" := by
  simp [branchesMustRemainNearStumps,
    QuebecLaw.ForestStandards2017.Provisions029To056.branchRetentionRequired,
    QuebecLaw.ForestStandards2017.Provisions001To028.originalEditionApplies,
    show listedSoilFertilitySite "4dM" "MS11" = true from rfl]

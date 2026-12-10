import QuebecLaw.QuebecCityCharter.Provisions101To150

namespace QuebecLaw.QuebecCityCharter.Provisions101To150

example : ¬ wardConsultationExclusionBylawComplies 6 10 True := by
  simp [wardConsultationExclusionBylawComplies]

example : ¬ specialProjectBylawExemptFromReferendum True True := by
  simp [specialProjectBylawExemptFromReferendum]

example : residualMaterialsBylawFineCeilings .obstruction true = (600, 1000) := by
  decide

example : ¬ environmentalOfficerIdentificationComplies True True False := by
  simp [environmentalOfficerIdentificationComplies]

example : ¬ wastewaterBylawPenaltyCeilings false 25000 500001 18 := by
  simp [wastewaterBylawPenaltyCeilings]

end QuebecLaw.QuebecCityCharter.Provisions101To150

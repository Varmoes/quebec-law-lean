import QuebecLaw.FarmLandAcquisition.Provisions001To023

namespace QuebecLaw.FarmLandAcquisition.Provisions001To023

example : ¬ NaturalPersonResidentInQuebec True 1094 := by
  simp [NaturalPersonResidentInQuebec]

example : NaturalPersonResidentInQuebec True 1095 := by
  simp [NaturalPersonResidentInQuebec]

example : ¬ AnnualSuitableFarmLandCapSatisfied False 950 51 := by
  simp [AnnualSuitableFarmLandCapSatisfied]

example : AnnualSuitableFarmLandCapSatisfied True 950 51 := by
  simp [AnnualSuitableFarmLandCapSatisfied]

end QuebecLaw.FarmLandAcquisition.Provisions001To023

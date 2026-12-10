import QuebecLaw.MunicipalTerritorySpecial.Provisions001To022

namespace QuebecLaw.MunicipalTerritorySpecial.Provisions001To022

example : designatedAreaCommitteeMandatory True 19881231 True 100 := by
  simp [designatedAreaCommitteeMandatory, historicalScope]

example : ¬ designatedAreaCommitteeMandatory True 19881231 True 99 := by
  simp [designatedAreaCommitteeMandatory, historicalScope]

example : ¬ designatedAreaCommitteeMandatory True 19890101 True 100 := by
  simp [designatedAreaCommitteeMandatory, historicalScope]

example : ¬ annexationLettersPatentGate False 19881231 True True := by
  simp [annexationLettersPatentGate, historicalScope]

example : committeeQuorum True 19881231 3 5 := by
  simp [committeeQuorum, historicalScope]

example : ¬ committeeQuorum True 19881231 2 4 := by
  simp [committeeQuorum, historicalScope]

end QuebecLaw.MunicipalTerritorySpecial.Provisions001To022

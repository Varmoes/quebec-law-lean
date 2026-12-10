import QuebecLaw.MunicipalElections.Provisions441To480

namespace QuebecLaw.MunicipalElections.Provisions441To480

example : duringElectionPeriod (-44) False := by
  simp [duringElectionPeriod]

example : ¬ duringElectionPeriod 0 False := by
  simp [duringElectionPeriod]

example : ¬ delegatedCandidateAuthorizationAllowed True True False True False := by
  simp [delegatedCandidateAuthorizationAllowed]

example : ¬ deputyCapReductionAvailable True True 99 100 := by
  simp [deputyCapReductionAvailable]

example : partySupporterMinimum 4999 = none := by decide
example : partySupporterMinimum 5000 = some 25 := by decide
example : partySupporterMinimum 50000 = some 50 := by decide
example : partySupporterMinimum 100000 = some 100 := by decide

end QuebecLaw.MunicipalElections.Provisions441To480

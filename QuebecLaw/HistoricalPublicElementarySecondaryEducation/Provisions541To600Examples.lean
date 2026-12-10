import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions541To600

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions541To600

example : extendedCommissionerTermEnd 19850601 = 19860630 := by
  decide

example : extendedCommissionerTermEnd 19850531 = 19850531 := by
  decide

example : ¬ newCouncilApprovalRequired 19850701 False := by
  simp [newCouncilApprovalRequired]

example : newCouncilApprovalRequired 19860630 True := by
  simp [newCouncilApprovalRequired]

example : outaouaisTransportTerritorialGate true True False := by
  simp [outaouaisTransportTerritorialGate]

example : ¬ outaouaisTransportTerritorialGate false True False := by
  simp [outaouaisTransportTerritorialGate]

example : ¬ underHistoricalAct False (newCouncilApprovalRequired 19860630 True) := by
  simp [underHistoricalAct]

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions541To600

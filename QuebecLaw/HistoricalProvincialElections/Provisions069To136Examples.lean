import QuebecLaw.HistoricalProvincialElections.Provisions069To136

namespace QuebecLaw.HistoricalProvincialElections.Provisions069To136

private def verifiedHistory : Applicability := ⟨True, True⟩
private def unverifiedHistory : Applicability := ⟨False, True⟩

example : ballotSupplyCeiling verifiedHistory 125 100 := by simp [ballotSupplyCeiling, Applicability.verified, verifiedHistory, unverifiedHistory]
example : ¬ ballotSupplyCeiling verifiedHistory 126 100 := by simp [ballotSupplyCeiling, Applicability.verified, verifiedHistory, unverifiedHistory]
example : ¬ ordinaryPollingInterval unverifiedHistory 600 1200 := by simp [ordinaryPollingInterval, Applicability.verified, verifiedHistory, unverifiedHistory]
example : employeeVotingLeave verifiedHistory 240 True False False := by simp [employeeVotingLeave, Applicability.verified, verifiedHistory, unverifiedHistory]
example : ¬ employeeVotingLeave verifiedHistory 240 True True False := by simp [employeeVotingLeave, Applicability.verified, verifiedHistory, unverifiedHistory]
example : assistedVoting verifiedHistory True False True True True := by simp [assistedVoting, Applicability.verified, verifiedHistory, unverifiedHistory]
example : ¬ assistedVoting verifiedHistory True False True False True := by simp [assistedVoting, Applicability.verified, verifiedHistory, unverifiedHistory]
example : protectedSoleBallotReason verifiedHistory False True False := by simp [protectedSoleBallotReason, Applicability.verified, verifiedHistory, unverifiedHistory]
example : ¬ protectedSoleBallotReason verifiedHistory True False True := by simp [protectedSoleBallotReason, Applicability.verified, verifiedHistory, unverifiedHistory]
example : additionWithAdvanceResults verifiedHistory True True True False := by simp [additionWithAdvanceResults, Applicability.verified, verifiedHistory, unverifiedHistory]
example : ¬ additionWithAdvanceResults verifiedHistory True False True True := by simp [additionWithAdvanceResults, Applicability.verified, verifiedHistory, unverifiedHistory]
example : documentRetention verifiedHistory 2 0 True True := by simp [documentRetention, Applicability.verified, verifiedHistory, unverifiedHistory]
example : ¬ documentRetention verifiedHistory 2 1 True True := by simp [documentRetention, Applicability.verified, verifiedHistory, unverifiedHistory]

end QuebecLaw.HistoricalProvincialElections.Provisions069To136

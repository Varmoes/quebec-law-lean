import QuebecLaw.MunicipalCode.Provisions136To180

namespace QuebecLaw.MunicipalCode.Provisions136To180

example : ¬ ReturnOfExhibit90 True False True True := by simp [ReturnOfExhibit90]
example : ¬ ProtectedVoteOrAct107 True False True := by simp [ProtectedVoteOrAct107]
example : UnqualifiedVotingFine108 True True 10000 := by simp [UnqualifiedVotingFine108]
example : ¬ ExecutiveCommitteeQuorum123 3 6 := by simp [ExecutiveCommitteeQuorum123]
example : ContractAwardDelegation124 True True 99 300 := by simp [ContractAwardDelegation124]
example : ¬ ContractAwardDelegation124 True True 100 300 := by simp [ContractAwardDelegation124]
example : ¬ CoreCityDelegate129 True False True := by simp [CoreCityDelegate129]
example : AlternateDelegateActs131 True True := by simp [AlternateDelegateActs131]

end QuebecLaw.MunicipalCode.Provisions136To180

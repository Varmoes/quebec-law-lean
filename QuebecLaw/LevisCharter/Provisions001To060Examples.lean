import QuebecLaw.LevisCharter.Provisions001To060

namespace QuebecLaw.LevisCharter.Provisions001To060

example : CityName1 = "Ville de Lévis" := rfl
example : NonBoardAgreementTermination8_4 false true true = none := rfl
example : ¬ ExecutiveComposition20 True True False 5 := by simp [ExecutiveComposition20]
example : ¬ ExecutiveCommitteeContract31 100 100 := by simp [ExecutiveCommitteeContract31]
example : DelegationChangeVote34 10 15 := by simp [DelegationChangeVote34]
example : ¬ BoroughBargainingNotice44 True True 31 := by simp [BoroughBargainingNotice44]
example : ArbitrationRequest50 True True 60 := by simp [ArbitrationRequest50]

end QuebecLaw.LevisCharter.Provisions001To060

import QuebecLaw.MunicipalElections.Provisions041To080

namespace QuebecLaw.MunicipalElections.Provisions041To080

example : ¬ Delegation40 True True True 20000 := by simp [Delegation40]
example : MustRedivide40_5 10 10 := by simp [MustRedivide40_5]
example : ¬ MaintenanceEffective40_6 2 3 0 := by simp [MaintenanceEffective40_6]
example : ¬ FourCouncillorBylaw44_1 True True True 2000 := by simp [FourCouncillorBylaw44_1]
example : MunicipalElector47 True True False False False False True 45 := by
  simp [MunicipalElector47]
example : ¬ MunicipalElector47 True True False False False False True 44 := by
  simp [MunicipalElector47]
example : MayVote52 False True False True := by simp [MayVote52]
example : ¬ CoOwnerOrOccupantDesignation55 True True True 2 4 := by
  simp [CoOwnerOrOccupantDesignation55]
example : RegistrationCapacityRank58 false true false true false = some 2 := rfl

end QuebecLaw.MunicipalElections.Provisions041To080

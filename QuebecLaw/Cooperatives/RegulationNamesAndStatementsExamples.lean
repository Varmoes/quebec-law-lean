import QuebecLaw.Cooperatives.RegulationNamesAndStatements

namespace QuebecLaw.Cooperatives.RegulationNamesAndStatements

example : ¬ personalNamePermitted3 True False False True True := by simp [personalNamePermitted3]
example : personalNamePermitted3 False True False False True := by simp [personalNamePermitted3]
example : scheduleOneApplies4 True 24999999 := by simp [scheduleOneApplies4]
example : ¬ scheduleOneApplies4 True 25000000 := by simp [scheduleOneApplies4]
example : ¬ equityPresentation6 True False True True True := by simp [equityPresentation6]
example : ¬ surplusTerminology6 False True False False := by simp [surplusTerminology6]
example : ¬ enhancementReserveStatement6 True True True True True 101 100 := by
  simp [enhancementReserveStatement6]
example : allocationResult8 (-200) 30 = -230 := rfl
example : allocationResult8 200 30 = 170 := rfl
example : debtsForAct1469 [20, 5, 10] = 35 := rfl
example : ¬ formerMemberValueDisclosureRequired11 50 1000 := by
  simp [formerMemberValueDisclosureRequired11]
example : formerMemberValueDisclosureRequired11 51 1000 := by
  simp [formerMemberValueDisclosureRequired11]

end QuebecLaw.Cooperatives.RegulationNamesAndStatements

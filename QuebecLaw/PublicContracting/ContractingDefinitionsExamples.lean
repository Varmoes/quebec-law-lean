import QuebecLaw.PublicContracting.ContractingDefinitions

open QuebecLaw.PublicContracting.ContractingDefinitions

example : smallEnterprise True 99 2 := by simp [smallEnterprise]
example : ¬ smallEnterprise True 100 2 := by simp [smallEnterprise]
example : relatedEnterprises False True := by simp [relatedEnterprises]
example : goodsMeetOriginTest False False True := by simp [goodsMeetOriginTest]
example : preferentialMarginAllowed True 20 2 := by simp [preferentialMarginAllowed]
example : ¬ preferentialMarginAllowed True 21 2 := by simp [preferentialMarginAllowed]
example : residentExecutionShareMeetsThreshold 70 100 := by simp [residentExecutionShareMeetsThreshold]
example : ¬ residentExecutionShareMeetsThreshold 69 100 := by simp [residentExecutionShareMeetsThreshold]

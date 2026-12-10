import QuebecLaw.NaturalGasStorageAndPipelines.Provisions001To051

open QuebecLaw.NaturalGasStorageAndPipelines.Provisions001To051

example : ¬ pipelineDefinition True True True False := by simp [pipelineDefinition]

example : ¬ unlicensedGasStorageProhibited (archivedEditionApplies False) True False := by
  simp [unlicensedGasStorageProhibited, archivedEditionApplies]

example : ¬ gasFlowNoticeComplies True True True False True := by simp [gasFlowNoticeComplies]

example : watercourseExclusionApplies True True True 225 := by simp [watercourseExclusionApplies]
example : ¬ watercourseExclusionApplies True True True 224 := by simp [watercourseExclusionApplies]

example : preAuctionNoticeComplies True True 45 := by simp [preAuctionNoticeComplies]
example : ¬ preAuctionNoticeComplies True True 44 := by simp [preAuctionNoticeComplies]

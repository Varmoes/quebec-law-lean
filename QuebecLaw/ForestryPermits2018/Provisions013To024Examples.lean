import QuebecLaw.ForestryPermits2018.Provisions013To024

namespace QuebecLaw.ForestryPermits2018.Provisions013To024

private def applicable : OriginalEditionContext := ⟨20180816, True⟩

example : ¬ OriginalEditionContext.applies ⟨20180815, True⟩ := by
  simp [OriginalEditionContext.applies]

example : sugarBushHistoryEligible applicable [.nonrenewalForPublicUtility] := by
  simp [sugarBushHistoryEligible, applicable, OriginalEditionContext.applies, adverseDisposition]

example : ¬ sugarBushHistoryEligible applicable [.suspended] := by
  simp [sugarBushHistoryEligible, applicable, OriginalEditionContext.applies, adverseDisposition]

example : ministerialRefusalGround applicable True .otherNonrenewal := by
  simp [ministerialRefusalGround, applicable, OriginalEditionContext.applies, adverseDisposition]

example : annualBushDues applicable (3 / 2) 80 120 := by
  unfold annualBushDues OriginalEditionContext.applies applicable
  native_decide

example : ¬ infrastructureUseCompliant applicable True True True False := by
  simp [infrastructureUseCompliant]

example : ¬ mapleTappingQuantityCompliant ⟨20230101, True⟩ True True 230 1 := by
  simp [mapleTappingQuantityCompliant, applicable, OriginalEditionContext.applies]

example : ¬ mapleTappingQuantityCompliant ⟨20230101, True⟩ True True 390 2 := by
  simp [mapleTappingQuantityCompliant, applicable, OriginalEditionContext.applies]

example : mapleTappingQuantityCompliant ⟨20230101, True⟩ True True 391 2 := by
  simp [mapleTappingQuantityCompliant, applicable, OriginalEditionContext.applies]

example : mapleTappingQuantityCompliant ⟨20221231, True⟩ True True 191 1 := by
  simp [mapleTappingQuantityCompliant, OriginalEditionContext.applies]

example : mapleTappingQuantityCompliant ⟨20221231, True⟩ True True 791 4 := by
  simp [mapleTappingQuantityCompliant, OriginalEditionContext.applies]

example : ¬ mapleTappingQuantityCompliant ⟨20230101, True⟩ True True 791 4 := by
  simp [mapleTappingQuantityCompliant, OriginalEditionContext.applies]

end QuebecLaw.ForestryPermits2018.Provisions013To024

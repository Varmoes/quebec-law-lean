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

example : ¬ mapleTappingQuantityCompliant applicable True True 230 1 := by
  simp [mapleTappingQuantityCompliant, applicable, OriginalEditionContext.applies]

example : ¬ mapleTappingQuantityCompliant applicable True True 390 2 := by
  simp [mapleTappingQuantityCompliant, applicable, OriginalEditionContext.applies]

example : mapleTappingQuantityCompliant applicable True True 391 2 := by
  simp [mapleTappingQuantityCompliant, applicable, OriginalEditionContext.applies]

end QuebecLaw.ForestryPermits2018.Provisions013To024

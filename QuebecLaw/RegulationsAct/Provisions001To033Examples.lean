import QuebecLaw.RegulationsAct.Provisions001To033

namespace QuebecLaw.RegulationsAct.Provisions001To033

example : agencyWithinApplication True False False 50 100 :=
  ⟨trivial, Or.inr (Or.inr ⟨by decide, by decide⟩)⟩

example : ¬ ordinaryDraftWaitElapsed True 45 60 0 :=
  fun h => (by decide : ¬ max 45 (max 60 0) ≤ 45) h.2

example : ordinaryEffectiveOffset 0 0 = 15 := rfl
example : ordinaryEffectiveOffset 30 0 = 30 := rfl

example : ¬ earlierCommencementAvailable True True False True False False 1 15 :=
  fun h => h.2.2.2.1

example : incorporatedTextConvictionBar True True True True False :=
  ⟨trivial, trivial, trivial, fun h => h.2⟩

example : earlyCommencementConvictionBar True True True False :=
  ⟨trivial, trivial, trivial, fun h => h⟩

example : failureCanAffectValidity True True 18 True :=
  ⟨trivial, trivial, Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, trivial⟩)))⟩

example : ¬ failureCanAffectValidity True True 18 False := by
  unfold failureCanAffectValidity
  decide

example : transitionExcludesListedSections True False True :=
  ⟨trivial, Or.inr trivial⟩

end QuebecLaw.RegulationsAct.Provisions001To033

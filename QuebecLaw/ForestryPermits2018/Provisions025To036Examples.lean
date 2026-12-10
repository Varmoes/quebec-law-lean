import QuebecLaw.ForestryPermits2018.Provisions025To036

namespace QuebecLaw.ForestryPermits2018.Provisions025To036

example : ¬ originalForestryPermitRulesApply 20180815 True :=
  fun facts => (by decide : ¬ (20180816 ≤ 20180815)) facts.1

example : canadianYewBaseDuesRate 20180816 True 10095 True :=
  ⟨⟨by decide, True.intro⟩, True.intro, rfl⟩

example : forestBiomassBaseDuesRate 20180816 True 10 True :=
  ⟨⟨by decide, True.intro⟩, True.intro, rfl⟩

example : ¬ sugarBushTransferDiscretionaryRefusalAvailable 20180816 True
    True False False True True := by
  rintro ⟨_, _, h | h | ⟨_, h⟩⟩
  · exact h
  · exact h
  · exact h True.intro

example : ¬ sugarBushTransferApplicationCore 20180816 True
    True True True False False True False False := by
  intro facts
  exact (facts.2.2.2.2.2 True.intro).elim id id

example : ¬ woodProcessingHarvestDuesAdjustmentComplies 20180816 True True True False :=
  fun facts => (facts.2 True.intro).2

end QuebecLaw.ForestryPermits2018.Provisions025To036

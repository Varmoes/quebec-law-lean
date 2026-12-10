import QuebecLaw.WaterResourcesPreservation.Provisions001To006

namespace QuebecLaw.WaterResourcesPreservation.Provisions001To006

example : section2PurposeExempt (.humanConsumptionMarketing true 20000) :=
  ⟨rfl, by decide⟩

example : ¬ section2PurposeExempt (.humanConsumptionMarketing true 20001) :=
  fun h => (by decide : ¬ 20001 ≤ 20000) h.2

example : section2ProhibitionApplies ⟨True⟩ 19991021 True True False .other :=
  ⟨trivial, by decide, trivial, trivial, id, id⟩

example : ¬ section2ProhibitionApplies ⟨True⟩ 19991021 True True True .other :=
  fun h => h.2.2.2.2.2 trivial

example : governmentLiftingRequirements ⟨True⟩ True False True False True True :=
  ⟨trivial, trivial, Or.inr (Or.inl trivial), trivial, trivial⟩

example : scheduledReportDeadline 2 = 20161218 := rfl

example : ¬ governmentReportTimely ⟨False⟩ 0 20061218 := fun h => h.1

end QuebecLaw.WaterResourcesPreservation.Provisions001To006

import QuebecLaw.HistoricalForestAct.Provisions071To140

namespace QuebecLaw.HistoricalForestAct.Provisions071To140

example : ¬ salmonRiverAuthorizationRequired ⟨False⟩ True True := fun h => h.1
example : allocatedVolumeWithinAllowableCut ⟨True⟩ 1000 1000 :=
  ⟨trivial, by decide⟩
example : arbitrationMayBeRequired ⟨True⟩ True True False False 45 :=
  ⟨trivial, trivial, trivial, id, id, by decide⟩
example : ¬ controlChangeNoticeTimely ⟨True⟩ True True True 61 :=
  fun h => (by decide : ¬ 61 ≤ 60) h.2.2.2.2
example : consultationRequestQualifies ⟨True⟩ True 25 :=
  ⟨trivial, trivial, by decide, by decide⟩
example : annualPlanEffectiveOnLaterDate ⟨True⟩ 20080401 20080405 20080405 :=
  ⟨trivial, rfl⟩

end QuebecLaw.HistoricalForestAct.Provisions071To140

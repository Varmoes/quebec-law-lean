import QuebecLaw.MetropolitanTransportAuthority.RemDues

namespace QuebecLaw.MetropolitanTransportAuthority.RemDues

example : ownerNeedsBylawPermit True False := ⟨trivial, id⟩
example : ¬ ownerNeedsBylawPermit True True := fun h => h.2 trivial
example : coveredWorkKind (.redevelopment (some .housing) .parking) :=
  ⟨.housing, rfl, by decide⟩
example : ¬ coveredWorkKind (.redevelopment none .parking) := by
  intro h
  rcases h with ⟨_, h, _⟩
  cases h
example : ¬ workThresholdsMet 100 10 100 5 := fun h => (by decide : ¬ 100 < 100) h.1
example : assessableArea [100, 200, 50] = 350 := rfl
example : ¬ siteWithinAdjustedZone .mcGill 500 True False := fun h => h.2.1 trivial
example : siteWithinAdjustedZone .otherScheduleCStation 1000 False False :=
  ⟨by decide, id, id⟩
example : fineAmountWithinBounds .other true 2000 20000 22000 :=
  ⟨by decide, by decide, rfl⟩
example : ¬ transitionRefundApplicationTimely True True 20230827 :=
  fun h => (by decide : ¬ 20230827 ≤ 20230826) h.2.2
example : revocationTriggered False True := Or.inr trivial

end QuebecLaw.MetropolitanTransportAuthority.RemDues

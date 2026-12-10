import QuebecLaw.ElectoralLists.Provisions386To461

namespace QuebecLaw.ElectoralLists.Provisions386To461

private def verified : HistoricalApplicability := ⟨True⟩

example : ¬ lateListOperationDuty verified True True False :=
  fun h => h.2 ⟨trivial, trivial⟩

example : annualEnumeration (Division := Unit) (Person := Bool) verified
    (fun _ => True) (fun _ => True) (fun _ person => person = true)
    (fun _ person => person = true) :=
  ⟨trivial, fun _ _ => ⟨trivial, fun _ eligible => eligible⟩⟩

example : ¬ annualEnumeration (Division := Unit) (Person := Unit) verified
    (fun _ => True) (fun _ => True) (fun _ _ => True) (fun _ _ => False) :=
  fun h => (h.2 () trivial).2 () trivial

example : ¬ enumerationBoundaryVersion verified (1984 : Nat) 1983 :=
  fun h => (by decide : (1983 : Nat) ≠ 1984) h.2

example : delayedEnumerationAuthority verified False True True :=
  ⟨trivial, Or.inr trivial, trivial⟩

example : ¬ historicalCharterOverrideScope verified 6 :=
  fun h => (by decide : ¬ (6 = 2 ∨ (7 ≤ 6 ∧ 6 ≤ 15))) h.2

example : ¬ historicalCharterOverrideScope ⟨False⟩ 2 := fun h => h.1

end QuebecLaw.ElectoralLists.Provisions386To461

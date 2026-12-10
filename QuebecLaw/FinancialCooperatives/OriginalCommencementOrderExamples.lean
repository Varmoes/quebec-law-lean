import QuebecLaw.FinancialCooperatives.OriginalCommencementOrder

namespace QuebecLaw.FinancialCooperatives.OriginalCommencementOrder

example : earlierCommencement ⟨712, some 2⟩ = some .assent := rfl
example : earlierCommencement ⟨641, none⟩ = some .order1177_2000 := rfl
example : appointedByOrder ⟨712, some 1⟩ True := ⟨rfl, trivial⟩
example : ¬ appointedByOrder ⟨724, none⟩ True := by
  intro h
  have impossible : some EarlierCommencement.assent = none := h.1
  contradiction
example : priorActReplacementAppliesOn 20010701 .other := ⟨Nat.le_refl _, trivial⟩
example : ¬ priorActReplacementAppliesOn 20010701 .confederationPrivateAct1989 := And.right

end QuebecLaw.FinancialCooperatives.OriginalCommencementOrder

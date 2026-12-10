import QuebecLaw.QuebecSalesTax.BeerContainerIdentification

namespace QuebecLaw.QuebecSalesTax.BeerContainerIdentification

example : (caseMarking false 24).firstLinePoints = 60 := rfl
example : (caseMarking false 23).firstLinePoints = 40 := rfl
example : (caseMarking true 24).firstLinePoints = 24 := rfl
example : responsibleParty true = .saq := rfl

example : bottleGlassPlacement True True False 341 115 :=
  ⟨trivial, trivial, fun _ => Or.inr (by decide), fun h => by contradiction⟩

example : ¬ bottleGlassPlacement True True False 341 114 :=
  fun h => (h.2.2.1 rfl).elim id (fun inRange => (by decide : ¬ 115 ≤ 114) inRange.1)

example : ¬ normalPositionVisibilityRequired True True True :=
  fun h => h.2.2 trivial

end QuebecLaw.QuebecSalesTax.BeerContainerIdentification

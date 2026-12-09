import QuebecLaw.PublicProtector.AdministrationAndStaffTransitions

namespace QuebecLaw.PublicProtector.AdministrationAndStaffTransitions

example : excludedPublicAdministrationCitation (.decimalSubparagraph 24 2 1 1) :=
  Or.inr ⟨rfl, rfl, rfl, rfl⟩
example : contractRegulationForceDate (some 20261209) = some 20261209 := rfl
example : ¬ financialAdministrationRuleApplies 30 True True := fun applicable => applicable.2.2.1 rfl
example : transferOrPromotionAccess True 20240529 True False False :=
  ⟨trivial, Or.inl ⟨by decide, trivial⟩⟩
example : ¬ transferOrPromotionAccess True 20240530 True False False :=
  fun access => access.2.elim (fun path => (by decide : ¬ 20240530 < 20240530) path.1)
    (fun path => path.1)
example : transferOrPromotionAccess True 20240530 False True True :=
  ⟨trivial, Or.inr ⟨trivial, trivial⟩⟩
example : reservePlacementEntitled True False True := ⟨trivial, Or.inr trivial⟩
example : ¬ remainsWithPublicProtector True True := fun remains => remains.2 trivial

end QuebecLaw.PublicProtector.AdministrationAndStaffTransitions

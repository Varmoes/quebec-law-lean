import QuebecLaw.Insurers.ContinuanceAmalgamationAndLiquidation

namespace QuebecLaw.Insurers.ContinuanceAmalgamationAndLiquidation

example : ¬ continuancePermissionAvailable True False True := fun h => h.2.2 trivial
example : regulationCeasesByDiscontinuance True 9 9 := ⟨trivial, Nat.le_refl _⟩
example : ¬ mutualAmalgamationAllowed True True := fun h => h.2 trivial
example : ¬ authorityMustForwardAmalgamationReport True True := fun h => h.2 trivial
example : ¬ privateActDeparturePermitted True False := And.right
example : titleCessationGate True False := Or.inl trivial
example : ¬ mutualFullRevocationApplicationAllowed True False := And.right
example : mutualDissolutionGround False True := Or.inr trivial
example : ¬ mutualLiquidationMayBegin True False := And.right
example : ¬ propertyProceedingsStayed True True := fun h => h.2 trivial

end QuebecLaw.Insurers.ContinuanceAmalgamationAndLiquidation

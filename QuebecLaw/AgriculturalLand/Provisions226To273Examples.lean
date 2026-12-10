import QuebecLaw.AgriculturalLand.Provisions226To273

namespace QuebecLaw.AgriculturalLand.Provisions226To273

example : repeatHectareFineBounds 3 = (90000, 150000) := rfl
example : ordinaryRepeatFineMultiplier 1 = 2 := rfl
example : ordinaryRepeatFineMultiplier 2 = 3 := rfl
example : ¬ post1985DeclarationDeemedCompliant True True True False := fun h => h.2.2.1 trivial
example : additionalDwellingPermitted False True := Or.inr trivial
example : priorUseExpansionCeilingSquareMetres true = 5000 := rfl
example : servicedRoadRightWithinDistance True true 60 := ⟨trivial, by decide⟩
example : ¬ firstDecreeMunicipalTransition True True := fun h => h.1 trivial

end QuebecLaw.AgriculturalLand.Provisions226To273

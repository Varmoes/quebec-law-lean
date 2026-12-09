import QuebecLaw.FinalProvisions

namespace QuebecLaw.FinalProvisions

example : replacedCivilLegislation.length = 3 := rfl
example : PredecessorCivilLegislation.familyReformAct1980SectionOneAsAmended ∈
    replacedCivilLegislation := by decide

example : effectiveCommencementDay ⟨12, true, true⟩ = some 12 := rfl
example : effectiveCommencementDay ⟨12, false, true⟩ = none := rfl
example : effectiveCommencementDay ⟨12, true, false⟩ = none := rfl

end QuebecLaw.FinalProvisions

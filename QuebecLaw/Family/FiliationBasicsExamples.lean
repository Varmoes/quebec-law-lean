import QuebecLaw.Family.FiliationBasics

namespace QuebecLaw.Family

example : article522EqualRightsAndObligations true = true := rfl
example : article522_1ProvedByBirthAct true = true := rfl
example : article522_2RightToEstablishmentUnderChapter true = true := rfl
example : article523FiliationEstablished (.otherParent false true) = true := rfl
example : PossessionOfFiliationStatusFacts.article524Established
    ⟨true, true, 23, false, false⟩ = false := rfl
example : PossessionOfFiliationStatusFacts.article524Established
    ⟨true, true, 24, false, false⟩ = true := rfl
example : PossessionOfFiliationStatusFacts.article524Established
    ⟨true, true, 24, true, true⟩ = false := rfl
example : SpouseFiliationPresumptionFacts.article525PresumptionApplies
    ⟨.afterQualifyingEndOfUnion 300, false, false, false, false⟩ = true := rfl
example : SpouseFiliationPresumptionFacts.article525PresumptionApplies
    ⟨.afterQualifyingEndOfUnion 301, false, false, false, false⟩ = false := rfl
example : SpouseFiliationPresumptionFacts.article525PresumptionApplies
    ⟨.afterQualifyingEndOfUnion 150, true, false, false, false⟩ = false := rfl
example : SpouseFiliationPresumptionFacts.article525PresumptionApplies
    ⟨.duringMarriageCivilUnionOrDeFactoUnion, false, true, true, false⟩ = true := rfl
example : SpouseFiliationPresumptionFacts.article525PresumptionApplies
    ⟨.duringMarriageCivilUnionOrDeFactoUnion, false, false, false, true⟩ = false := rfl

end QuebecLaw.Family

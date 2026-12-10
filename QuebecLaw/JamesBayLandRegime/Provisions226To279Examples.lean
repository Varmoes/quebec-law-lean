import QuebecLaw.JamesBayLandRegime.Provisions226To279

namespace QuebecLaw.JamesBayLandRegime.Provisions226To279

example : replacementLandAreaProposal 75 = 150 := rfl

example : ¬ compensationIssueGoesToTribunal True False True := fun h => h.2 trivial

example : categoryIINStatutorySquareKilometres = 4144 := rfl

example : replacementDevelopmentLandSizesComply 5 10 5 := ⟨rfl, rfl⟩

example : ¬ categoryIINDevelopmentClass True True := fun h => h.2 trivial

example : traditionalPermitCancellationAvailable True True 30 := ⟨trivial, trivial, by decide⟩

example : agreementClausesWithPriority.length = 9 := rfl

end QuebecLaw.JamesBayLandRegime.Provisions226To279

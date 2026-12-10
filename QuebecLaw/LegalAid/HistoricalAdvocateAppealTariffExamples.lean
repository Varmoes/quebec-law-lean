import QuebecLaw.LegalAid.HistoricalAdvocateAppealTariff

namespace QuebecLaw.LegalAid.HistoricalAdvocateAppealTariff

example : appealFee ⟨true⟩ .juryVerdictAndSentence .appealHearing = some 1020 := rfl

example : appealFee ⟨false⟩ .juryVerdictAndSentence .appealHearing = none := rfl

example : pretrialFee ⟨true⟩ false (.hearingPeriods 2) = none := rfl

example : preparationLimit ⟨true⟩ true (.general 6) = some 18 := rfl

example : preparationLimit ⟨true⟩ true (.duringInterruption 3) = none := rfl

example : preparationLimit ⟨true⟩ true (.duringInterruption 4) = some 8 := rfl

example : ¬ reconsiderationGate ⟨true⟩ true True True 9 6 := by
  simp [reconsiderationGate, specialFeeDivisionApplies]

example : reconsiderationGate ⟨true⟩ true True True 10 6 := by
  simp [reconsiderationGate, specialFeeDivisionApplies]

example : jointRepresentationIncrease ⟨true⟩ true 5 = some 50 := rfl

end QuebecLaw.LegalAid.HistoricalAdvocateAppealTariff

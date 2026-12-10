import QuebecLaw.CreditAssessment.InitialDesignations

namespace QuebecLaw.CreditAssessment.InitialDesignations

example : originalDesignationRecorded .pdg0005 "Trans Union du Canada, inc." := rfl

example : originalDesignationRecorded .pdg0006 "Équifax Canada Co." := rfl

example : ¬ originalDesignationRecorded .pdg0005 "Équifax Canada Co." := by
  unfold originalDesignationRecorded bulletinRecord
  decide

example : (bulletinRecord .pdg0005).response = .observationsSubmitted := rfl

example : (bulletinRecord .pdg0006).response = .confirmedNoObservations := rfl

example : initialEffectReached 20210202 830 := Or.inr ⟨rfl, by decide⟩

example : ¬ initialEffectReached 20210202 829 := by
  intro reached
  rcases reached with later | same
  · exact (by decide : ¬ decisionDate < 20210202) later
  · exact (by decide : ¬ decisionTime ≤ 829) same.2

example : ¬ operativeAtTimeVerified .pdg0006 "Équifax Canada Co." 20261210 1200 False :=
  fun verified => verified.2.2

end QuebecLaw.CreditAssessment.InitialDesignations

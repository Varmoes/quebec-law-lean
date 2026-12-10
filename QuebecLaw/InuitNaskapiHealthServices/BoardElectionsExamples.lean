import QuebecLaw.InuitNaskapiHealthServices.BoardElections

namespace QuebecLaw.InuitNaskapiHealthServices.BoardElections

example (law : HistoricalApplicability) (h : law.verifiedHistoricalApplicability) :
    nominationPaperCore law 30 1019 2 True True :=
  ⟨h, by decide, by decide, by decide, trivial, trivial⟩

example (law : HistoricalApplicability) : ¬ nominationPaperCore law 30 1020 2 True True := by
  intro nomination
  exact (by decide : ¬ (30 < 30 ∨ 30 = 30 ∧ 1020 < 1020)) nomination.2.1

example (law : HistoricalApplicability) (h : law.verifiedHistoricalApplicability) :
    acclamationGate law 2 2 :=
  ⟨h, by decide, by decide⟩

example (law : HistoricalApplicability) :
    ¬ ballotRejectionGround law False True True False False False False False False := by
  intro rejected
  rcases rejected.2 with h | h | h | h | h | h | h | h
  all_goals first | exact h | exact h.2 trivial

example (law : HistoricalApplicability) (h : law.verifiedHistoricalApplicability) :
    voterDeclarationAttestation law 18 True False :=
  ⟨h, by decide, trivial, id⟩

example (law : HistoricalApplicability) (h : law.verifiedHistoricalApplicability) :
    compiledCountAndDrawForm law 77 3 80 True True :=
  ⟨h, by decide, id⟩

example : ¬ secretBallotRule ⟨False⟩ True := by
  intro election
  exact election.1

end QuebecLaw.InuitNaskapiHealthServices.BoardElections

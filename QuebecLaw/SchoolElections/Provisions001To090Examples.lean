import QuebecLaw.SchoolElections.Provisions001To090

namespace QuebecLaw.SchoolElections

private def applicable : Context := ⟨fun _ => True⟩
private def notVerified : Context := ⟨fun _ => False⟩

example : ordinaryDivisionCount applicable 29999 8 := by
  simp [ordinaryDivisionCount, applicable]

example : ordinaryDivisionCount applicable 30000 9 := by
  simp [ordinaryDivisionCount, applicable]

example : ¬ ordinaryDivisionCount notVerified 30000 9 := by
  simp [ordinaryDivisionCount, notVerified]

example : ordinaryDivisionNumericalBalance applicable 800 8 125 := by
  simp [ordinaryDivisionNumericalBalance, applicable]

example : ¬ ordinaryDivisionNumericalBalance applicable 800 8 126 := by
  simp [ordinaryDivisionNumericalBalance, applicable]

example : qualifyingBoardObjectionCount applicable 20999 100 := by
  exact ⟨trivial, by decide⟩

example : ¬ qualifyingBoardObjectionCount applicable 21000 104 := by
  intro h
  exact absurd h.2 (by decide)

example : divisionResolutionVote applicable 9 6 True True := by
  simp [divisionResolutionVote, applicable]

example : ¬ divisionResolutionVote applicable 9 5 True True := by
  simp [divisionResolutionVote, applicable]

example : communitySeatProfileIndex applicable 5 1 := by
  simp [communitySeatProfileIndex, applicable]

example : ¬ communityRepresentativeCandidacy applicable True True 5 := by
  simp [communityRepresentativeCandidacy, applicable]

example : ¬ pollRunnerDesignation applicable True True True True := by
  simp [pollRunnerDesignation, applicable]

end QuebecLaw.SchoolElections

import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions051To100

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions051To100

example : historicalApplicability True 19890630 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 19890701 False :=
  fun h => h.2.elim (by decide) False.elim

example : councilVotingCompositionCompliant True 15 8 :=
  ⟨trivial, by decide, by decide, by decide⟩

example : ¬ councilVotingCompositionCompliant True 15 7 :=
  fun h => (by decide : ¬ 15 < 2 * 7) h.2.2.2

example : councilQuorumMet True 3 5 :=
  ⟨trivial, by decide, by decide, by decide⟩

example : ¬ councilQuorumMet True 2 3 :=
  fun h => (by decide : ¬ 3 ≤ 2) h.2.1

example : ¬ delegationToSchoolCouncilAuthorized True True 4 6 2 4 :=
  fun h => (by decide : ¬ 4 < 2 * 2) h.2.2.2.2.2

example : parentsCommitteeFormationCompliant True True True True 15 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions051To100

import QuebecLaw.InuitNaskapiHealthServices.Provisions211To315

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions211To315

private def verifiedEdition : Applicability := ⟨True, True⟩

example : boardElectionContestationStanding verifiedEdition 150 210 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide, by decide⟩

example : ¬ boardElectionContestationStanding verifiedEdition 150 211 True True :=
  fun h => (by decide : ¬ (211 ≤ 150 + 60)) h.2.2.2.2

example : boardQuorum verifiedEdition 5 3 True False :=
  ⟨⟨trivial, trivial⟩, by decide, Or.inl trivial⟩

example : ¬ boardQuorum verifiedEdition 6 3 True False :=
  fun h => (by decide : ¬ (6 < 2 * 3)) h.2.1

example : ¬ boardConflictDisclosurePrerequisite verifiedEdition True True True True :=
  fun h => h.2.2.2.2 trivial

example : ordinaryWatchdogCommitteeComposition verifiedEdition 5 True True :=
  ⟨⟨trivial, trivial⟩, rfl, trivial, trivial⟩

example : executiveAppointmentOrDismissalVoteGate verifiedEdition 6 9 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide⟩

example : ¬ executiveAppointmentOrDismissalVoteGate verifiedEdition 5 9 True True :=
  fun h => (by decide : ¬ (2 * 9 ≤ 3 * 5)) h.2.2.2

end QuebecLaw.InuitNaskapiHealthServices.Provisions211To315

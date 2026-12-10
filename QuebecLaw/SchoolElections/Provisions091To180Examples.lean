import QuebecLaw.SchoolElections.Provisions091To180

namespace QuebecLaw.SchoolElections.Provisions091To180

example : electoralRepresentativeDisqualified True True 4 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ electoralRepresentativeDisqualified True True 5 :=
  fun h => (by decide : ¬ 5 < 5) h.2.2

example : revisionPublicNoticeTimely True True 29 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ returningOfficerRevisionFilingTimely True True True 18 :=
  fun h => (by decide : ¬ 19 ≤ 18) h.2.2.2.1

example : priorNoticeMayBeOmitted True False True False :=
  ⟨trivial, Or.inr (Or.inl trivial)⟩

example : ticketRecognitionApplicationMeetsSelectedRules True True True True 10 35 :=
  ⟨trivial, trivial, trivial, trivial, by decide, by decide, by decide⟩

example : ¬ nominationSignatureRequirements True True True True 9 :=
  fun h => (by decide : ¬ 10 ≤ 9) h.2.2.2.2

example : ¬ ticketRecognitionRequired True True True False :=
  fun h => h.2.2.1 trivial

example : ¬ pollingPlaceSelectionMeetsCoreRequirements True True True False False True False :=
  fun h => h.2.2.2.elim (fun a => a) (fun e => e.2)

end QuebecLaw.SchoolElections.Provisions091To180

import QuebecLaw.NationalStudentOmbudsman.Provisions027To052

namespace QuebecLaw.NationalStudentOmbudsman.Provisions027To052

example : regionalReferralAvailable True False True 15 :=
  ⟨trivial, Or.inr ⟨trivial, by decide⟩⟩

example : ¬ regionalReferralAvailable True False True 14 :=
  fun h => h.2.elim (fun d => d) (fun late => (by decide : ¬ 15 ≤ 14) late.2)

example : mayExamineDespiteSkippedSteps True True False False True :=
  ⟨trivial, trivial, Or.inr (Or.inr trivial)⟩

example : ¬ sexualViolenceComplaintMustBeSent True True False True :=
  fun h => h.2.2.2 trivial

example : legalServicesParentNoticePermittedForOlderStudent True True True 14 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ legalServicesParentNoticeRequired True True 14 :=
  fun h => (by decide : ¬ 14 < 14) h.2.2

example : ¬ processingDelayNoticeRequired True True 29 5 :=
  fun h => (by decide : ¬ 25 + 5 ≤ 29) h.2.2

example : processingDelayNoticeRequired True True 30 5 :=
  ⟨trivial, trivial, by decide⟩

example : institutionResponseTimely True True True True 10 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

end QuebecLaw.NationalStudentOmbudsman.Provisions027To052

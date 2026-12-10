import QuebecLaw.ProvincialElections.Provisions081To160

namespace QuebecLaw.ProvincialElections.Provisions081To160

example : ¬ requestedHearingNoticeTimely True True True 9 :=
  fun h => (by decide : ¬ 10 ≤ 9) h.2.2.2

example : ¬ permanentBoardSuspendedForByElection True True True True :=
  fun h => h.2.2.2 trivial

example : enumerationBasicQualificationsChecked True True 18 6 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ periodicListTransmissionAllowed True True True True False True :=
  fun h => h.2.2.2.2.2 trivial

example : supportDocumentDispositionCompliant True True True True False :=
  ⟨trivial, trivial, Or.inl ⟨trivial, trivial⟩⟩

example : partyAuthorizationApplicationEvidenceMet True True True 100 2 500 :=
  ⟨trivial, trivial, trivial, by decide, by decide, rfl⟩

example : ¬ partyAuthorizationMustBeGranted True True False True True :=
  fun h => h.2.2.2 ⟨trivial, trivial⟩

example : unelectedAuthorizationExpiryYear 2026 = 2027 := rfl

end QuebecLaw.ProvincialElections.Provisions081To160

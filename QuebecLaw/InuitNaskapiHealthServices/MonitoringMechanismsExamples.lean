import QuebecLaw.InuitNaskapiHealthServices.MonitoringMechanisms

namespace QuebecLaw.InuitNaskapiHealthServices.MonitoringMechanisms

private def applicableEdition : Applicability := ⟨True, True⟩

example : ¬ recordingNecessityGate ⟨False, True⟩ True :=
  fun h => h.1.1

example : authorizedInstaller applicableEdition False True False True :=
  ⟨⟨trivial, trivial⟩, Or.inr ⟨trivial, Or.inr trivial⟩⟩

example : ¬ sharedRoomMonitoringGate applicableEdition True False True True :=
  fun h => h.2.2.2 trivial

example : ¬ permittedCaptureScope applicableEdition True True True :=
  fun h => h.2.1 trivial

example : continuedRetentionGate applicableEdition 6 True True True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide, trivial, trivial⟩

example : ¬ continuedRetentionGate applicableEdition 7 True True True :=
  fun h => (by decide : ¬ 7 ≤ 6) h.2.2.1

example : communicationPrivacyGate applicableEdition False False True False True True False :=
  ⟨⟨trivial, trivial⟩, Or.inr ⟨trivial, Or.inr (Or.inl ⟨trivial, trivial⟩)⟩⟩

example : ¬ communicationPrivacyGate applicableEdition False False False True False False False := by
  intro h
  rcases h.2 with ordinary | exceptional
  · exact ordinary.1
  · exact exceptional.1

example : ¬ monitoringFacilityNotice applicableEdition True True True :=
  fun h => h.2.2.2 trivial

end QuebecLaw.InuitNaskapiHealthServices.MonitoringMechanisms

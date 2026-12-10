import QuebecLaw.HealthSystemGovernance.Provisions696To834

namespace QuebecLaw.HealthSystemGovernance.Provisions696To834

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    reviewApplicationTimeliness law 60 False :=
  ⟨h, Or.inl (by decide)⟩

example (law : Applicability) : ¬ reviewApplicationTimeliness law 61 False := by
  intro application
  rcases application.2 with timely | extended
  · exact (by decide : ¬ 61 ≤ 60) timely
  · exact extended

example (law : Applicability) : ¬ privateFacilityRemoteInsuredServiceGate law True False := by
  intro gate
  exact gate.2 trivial

example (law : Applicability) : ¬ verificationProductionGate law True True True := by
  intro demand
  exact demand.2.2.2 trivial

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    temporaryGovernmentAppointeeGate law 180 False True :=
  ⟨h, by decide, Or.inr trivial⟩

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    lowerAdministrativePenaltyAmount law true 500 :=
  ⟨h, rfl⟩

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    higherAdministrativePenaltyAmount law false 3750 :=
  ⟨h, rfl⟩

example (law : Applicability) : ¬ sameFactsOffencePrecludesPenalty law True True False True := by
  intro bar
  exact bar.2.2.2.1

end QuebecLaw.HealthSystemGovernance.Provisions696To834

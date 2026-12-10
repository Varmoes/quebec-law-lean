import QuebecLaw.HealthInsurance.HearingAidTariff

namespace QuebecLaw.HealthInsurance.HearingAidTariff

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    tariffApplies law True True :=
  ⟨h, trivial, trivial⟩

example (law : Applicability) : ¬ tariffApplies law True False := by
  intro coverage
  exact coverage.2.2

example : ¬ tariffApplies ⟨False⟩ True True := by
  intro coverage
  exact coverage.1

example : scheduleIExternalSource .french = "https://www.ramq.gouv.qc.ca/fr/media/35061" :=
  rfl

example : scheduleIExternalSource .english = "https://www.ramq.gouv.qc.ca/en/media/35061" :=
  rfl

end QuebecLaw.HealthInsurance.HearingAidTariff

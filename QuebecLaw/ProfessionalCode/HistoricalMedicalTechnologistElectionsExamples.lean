import QuebecLaw.ProfessionalCode.HistoricalMedicalTechnologistElections

namespace QuebecLaw.ProfessionalCode.HistoricalMedicalTechnologistElections

def archivedElection : HistoricalContext := ⟨20170101, True⟩

example : regionalDirectorsElectionDue archivedElection .montrealAndLaval 2017 := by
  simp [regionalDirectorsElectionDue, HistoricalContext.applies, archivedElection,
    ElectionRegion.cycleStart]

example : ¬ regionalDirectorsElectionDue archivedElection .outaouais 2017 := by
  simp [regionalDirectorsElectionDue, HistoricalContext.applies, archivedElection,
    ElectionRegion.cycleStart]

example : nominationTimely archivedElection 30 1080 True := by
  simp [nominationTimely, HistoricalContext.applies, archivedElection]

example : ¬ nominationTimely archivedElection 30 1081 True := by
  simp [nominationTimely, HistoricalContext.applies, archivedElection]

example : rejectOuterEnvelopeUnopened archivedElection False False := by
  simp [rejectOuterEnvelopeUnopened, HistoricalContext.applies, archivedElection]

example : ¬ votingCloses ⟨20190221, True⟩ 5 2 17 0 True := by
  simp [votingCloses, HistoricalContext.applies]

end QuebecLaw.ProfessionalCode.HistoricalMedicalTechnologistElections

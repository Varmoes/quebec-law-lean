import QuebecLaw.ProfessionalCode.HistoricalTranslatorOrderElections

namespace QuebecLaw.ProfessionalCode.HistoricalTranslatorOrderElections

def archivedElection : HistoricalContext := ⟨20140101, True⟩
example : memberElectionClose archivedElection 10 17 0 := by
  simp [memberElectionClose, HistoricalContext.applies, archivedElection]
example : ¬ nominationTimely archivedElection 30 1021 := by
  simp [nominationTimely, HistoricalContext.applies, archivedElection]
example : ¬ presidentialTerm ⟨20150312, True⟩ 1 := by
  simp [presidentialTerm, HistoricalContext.applies]

end QuebecLaw.ProfessionalCode.HistoricalTranslatorOrderElections

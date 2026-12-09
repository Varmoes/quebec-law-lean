import QuebecLaw.ProfessionalCode.HistoricalUrbanPlannerElectoralRegions

namespace QuebecLaw.ProfessionalCode.HistoricalUrbanPlannerElectoralRegions

def archivedElection : HistoricalContext := ⟨20170101, True⟩

example : administrativeRegionAssigned archivedElection 16 .centre := by
  simp [administrativeRegionAssigned, HistoricalContext.applies, archivedElection,
    ElectoralRegion.administrativeRegions]

example : regionalSeatsCompliant archivedElection .montreal 2 := by
  simp [regionalSeatsCompliant, HistoricalContext.applies, archivedElection, ElectoralRegion.seats]

example : boardSizeCompliant archivedElection .voteOfElectedDirectors 8 := by
  simp [boardSizeCompliant, HistoricalContext.applies, archivedElection]

example : ¬ boardSizeCompliant ⟨20230119, True⟩ .universalVote 9 := by
  simp [boardSizeCompliant, HistoricalContext.applies]

end QuebecLaw.ProfessionalCode.HistoricalUrbanPlannerElectoralRegions

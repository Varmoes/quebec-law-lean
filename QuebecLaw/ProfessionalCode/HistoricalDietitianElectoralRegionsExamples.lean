import QuebecLaw.ProfessionalCode.HistoricalDietitianElectoralRegions

namespace QuebecLaw.ProfessionalCode.HistoricalDietitianElectoralRegions

def archivedElection : HistoricalContext := ⟨20170101, True⟩

example : administrativeRegionAssigned archivedElection 11 .basSaintLaurentAndGaspesieIlesDeLaMadeleine := by
  simp [administrativeRegionAssigned, HistoricalContext.applies, archivedElection,
    ElectoralRegion.administrativeRegions]

example : regionalSeatsCompliant archivedElection .montreal 3 := by
  simp [regionalSeatsCompliant, HistoricalContext.applies, archivedElection, ElectoralRegion.seats]

example : ¬ regionalSeatsCompliant ⟨20181220, True⟩ .montreal 3 := by
  simp [regionalSeatsCompliant, HistoricalContext.applies]

example : ¬ continuesRepresentingOriginalRegion archivedElection 19950216 True True := by
  simp [continuesRepresentingOriginalRegion]

end QuebecLaw.ProfessionalCode.HistoricalDietitianElectoralRegions

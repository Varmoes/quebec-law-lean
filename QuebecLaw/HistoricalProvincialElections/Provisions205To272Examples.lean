import QuebecLaw.HistoricalProvincialElections.Provisions205To272

namespace QuebecLaw.HistoricalProvincialElections.Provisions205To272

example : advisoryCommitteeQuorum True True 10 6 := by
  simp [advisoryCommitteeQuorum]

example : ¬ advisoryCommitteeQuorum True True 10 5 := by
  simp [advisoryCommitteeQuorum]

example : ¬ advisoryCommitteeQuorum False True 10 6 := by
  simp [advisoryCommitteeQuorum]

example : advanceDirectiveSubmission True False True True False := by
  simp [advanceDirectiveSubmission]

example : ¬ advanceDirectiveSubmission True True False True False := by
  simp [advanceDirectiveSubmission]

example : listedCorruptElectoralPractice True 218 3 := by
  simp [listedCorruptElectoralPractice]

example : ¬ listedCorruptElectoralPractice True 218 2 := by
  simp [listedCorruptElectoralPractice]

example : electoralRegulationOrdinaryCommencement True True True 10 12 (some 12) := by
  simp [electoralRegulationOrdinaryCommencement]

example : ¬ electoralRegulationOrdinaryCommencement True True True 10 9 (some 9) := by
  simp [electoralRegulationOrdinaryCommencement]

end QuebecLaw.HistoricalProvincialElections.Provisions205To272

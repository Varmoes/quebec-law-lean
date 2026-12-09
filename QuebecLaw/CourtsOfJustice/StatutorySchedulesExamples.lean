import QuebecLaw.CourtsOfJustice.StatutorySchedules

namespace QuebecLaw.CourtsOfJustice.StatutorySchedules

example : ¬ oathOfDiscretionObserved True False := by simp [oathOfDiscretionObserved]

example : judicialOathObserved .municipalJudge True True True True := by
  simp [judicialOathObserved]

example : isListedInCoordinatingRegion 1 .city "Gatineau" := by
  unfold isListedInCoordinatingRegion
  decide

example : ¬ isListedInCoordinatingRegion 4 .city "Montréal" := by
  unfold isListedInCoordinatingRegion
  decide

example : ¬ historicalSectionRepealed "4a" True True := by
  simp [historicalSectionRepealed, historicalRepealExceptions]

end QuebecLaw.CourtsOfJustice.StatutorySchedules

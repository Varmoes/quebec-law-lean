import QuebecLaw.ProfessionalCode.HistoricalTranslatorRefresherTraining

namespace QuebecLaw.ProfessionalCode.HistoricalTranslatorRefresherTraining

example : ¬historicalApplicability True 20261102 := by simp [historicalApplicability]
example : ¬trainingMayBeRequired True True False 5 5 5 := by simp [trainingMayBeRequired]
example : trainingMayBeRequired True True True 0 0 0 := by simp [trainingMayBeRequired]
example : oralObservationNoticeTimely 10 15 := by simp [oralObservationNoticeTimely]
example : ¬writtenObservationsTimely 15 15 := by simp [writtenObservationsTimely]
example : ¬trainingOrderTimely 10 41 := by simp [trainingOrderTimely]
example : supervisorReportCompliant True True 10 25 := by simp [supervisorReportCompliant]

end QuebecLaw.ProfessionalCode.HistoricalTranslatorRefresherTraining

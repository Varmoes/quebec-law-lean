import QuebecLaw.ProfessionalCode.MedicalTechnologistRecords

namespace QuebecLaw.ProfessionalCode.MedicalTechnologistRecords

example : ¬ retainedForRequiredPeriod 4 := by simp [retainedForRequiredPeriod]
example : retainedForRequiredPeriod 5 := by simp [retainedForRequiredPeriod]
example : ¬ organizationalRecordConforms True False True := by
  simp [organizationalRecordConforms]
example : institutionalRecordConforms True True True := by
  simp [institutionalRecordConforms]

end QuebecLaw.ProfessionalCode.MedicalTechnologistRecords

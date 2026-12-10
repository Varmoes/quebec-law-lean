import QuebecLaw.PharmacyAct.RecordsRegulation

namespace QuebecLaw.PharmacyAct.RecordsRegulation

example : ¬ ordinaryPatientRecordRequired True True True := by
  simp [ordinaryPatientRecordRequired]

example : permanentClosureAllowed True True False := by
  simp [permanentClosureAllowed]

example : ¬ permanentClosureAllowed True False False := by
  simp [permanentClosureAllowed]

example : ¬ destructionAllowed True False := by
  simp [destructionAllowed]

example : institutionalRecordSuffices True True "S-5" := by
  simp [institutionalRecordSuffices]

example : ¬ institutionalRecordSuffices True False "G-1.021" := by
  simp [institutionalRecordSuffices]

example : ¬ employeeUsesPracticeRecords True True True False := by
  simp [employeeUsesPracticeRecords]

example : ¬ originalRetentionComplies True False := by
  simp [originalRetentionComplies]

private def minimumExampleFields : List RecordField :=
  coreFields ++ [.tradeName, .pharmacistInitials]

example : patientRecordFieldsComplete True minimumExampleFields False False False False False := by
  unfold patientRecordFieldsComplete minimumExampleFields coreFields
  decide

example : ¬ patientRecordFieldsComplete True minimumExampleFields False False True False False := by
  unfold patientRecordFieldsComplete minimumExampleFields coreFields
  decide

end QuebecLaw.PharmacyAct.RecordsRegulation

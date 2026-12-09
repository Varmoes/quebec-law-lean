import QuebecLaw.ProfessionalCode.HistoricalAccountantCessationRecords

namespace QuebecLaw.ProfessionalCode.HistoricalAccountantCessationRecords

example : custodyAfterStrikingOffDeadline .permanent 59 false = none := by decide

example : custodyAfterStrikingOffDeadline .permanent 60 false = some .secretary := by decide

example : custodyAfterStrikingOffDeadline .temporary 15 true = some .provisionalCustodian := by
  decide

example : temporaryNoticeRequired true 5 = false := by decide
example : temporaryNoticeRequired true 6 = true := by decide

example : ¬ secretaryRetentionConforms 4 False := by simp [secretaryRetentionConforms]

end QuebecLaw.ProfessionalCode.HistoricalAccountantCessationRecords

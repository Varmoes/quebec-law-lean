import QuebecLaw.HistoricalPublicBargaining.Provisions001To051

namespace QuebecLaw.HistoricalPublicBargaining.Provisions001To051

example : ¬ nationalClauseSubject True True := by
  simp [nationalClauseSubject]

example : ¬ ministerMustAppointMediator True True True := by
  simp [ministerMustAppointMediator]

example : ¬ mediatorReportRequired False 59 60 := by
  simp [mediatorReportRequired]

example : mediatorReportRequired False 60 60 := by
  simp [mediatorReportRequired]

example : expiredNationalTermsContinue True True False := by
  simp [expiredNationalTermsContinue]

example : ¬ underVerifiedHistoricalEdition False (expiredNationalTermsContinue True True False) := by
  simp [underVerifiedHistoricalEdition]

end QuebecLaw.HistoricalPublicBargaining.Provisions001To051

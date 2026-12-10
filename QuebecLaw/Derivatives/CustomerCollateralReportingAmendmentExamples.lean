import QuebecLaw.Derivatives.CustomerCollateralReportingAmendment

namespace QuebecLaw.Derivatives.CustomerCollateralReportingAmendment

example : section43ReportingInterval .original2017 = .calendarMonth := rfl
example : section43ReportingInterval .asAmended2022 = .calendarQuarter := rfl

example (text : ApplicableText) :
    formF3Footnote13ReportingPeriod text = section43ReportingInterval text := by
  cases text <;> rfl

example : section43ReportComplies .asAmended2022 .calendarQuarter 10 True True True := by
  simp [section43ReportComplies, section43ReportingInterval]

example : ¬ section43ReportComplies .asAmended2022 .calendarQuarter 11 True True True := by
  simp [section43ReportComplies, section43ReportingInterval]

example : ¬ section43ReportComplies .asAmended2022 .calendarMonth 10 True True True := by
  simp [section43ReportComplies, section43ReportingInterval]

example : amendmentCommencedBy 20220725 = false := by decide
example : amendmentCommencedBy 20220726 = true := by decide

end QuebecLaw.Derivatives.CustomerCollateralReportingAmendment

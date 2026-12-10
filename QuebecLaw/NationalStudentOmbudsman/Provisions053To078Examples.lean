import QuebecLaw.NationalStudentOmbudsman.Provisions053To078

namespace QuebecLaw.NationalStudentOmbudsman.Provisions053To078

private def applicable : Applicability := ⟨True⟩

example : ¬ civilPublicationBar applicable False True False := by
  simp [civilPublicationBar, applicable]

example : civilPublicationBar applicable True False False := by
  simp [civilPublicationBar, applicable]

example : ¬ reviewOrInjunctionBar applicable True True True True := by
  simp [reviewOrInjunctionBar, applicable]

example : reprisalProhibited applicable False False False True := by
  simp [reprisalProhibited, applicable]

example : ¬ officerReportComplies applicable True True True True True False := by
  simp [officerReportComplies, applicable]

example : nationalReportTablingTimely applicable false 100 30 := by
  simp [nationalReportTablingTimely, applicable]

example : ¬ nationalReportTablingTimely applicable true 31 30 := by
  simp [nationalReportTablingTimely, applicable]

example : fiscalYearEnd applicable 3 31 := by
  simp [fiscalYearEnd, applicable]

example : fineRange applicable .intimidationOrReprisal false true 500000 := by
  simp [fineRange, applicable]

example : ¬ fineRange applicable .inspectorHindrance true true 999 := by
  simp [fineRange, applicable]

example : ¬ officialActImmunity ⟨False⟩ True True True := by
  simp [officialActImmunity]

end QuebecLaw.NationalStudentOmbudsman.Provisions053To078

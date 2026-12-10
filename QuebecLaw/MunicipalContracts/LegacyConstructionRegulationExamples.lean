import QuebecLaw.MunicipalContracts.LegacyConstructionRegulation

namespace QuebecLaw.MunicipalContracts.LegacyConstructionRegulation

private def continuingExample : ContinuedApplicability := ⟨True, True, False⟩
private def inconsistentExample : ContinuedApplicability := ⟨True, False, False⟩

example : ContinuedConstructionCertificateRequired continuingExample True True False 25000 := by
  simp [ContinuedConstructionCertificateRequired, ArchivedRuleContinues,
    ConstructionCertificateSection2Exception, continuingExample]

example : ¬ ContinuedConstructionCertificateRequired inconsistentExample True True False 25000 := by
  simp [ContinuedConstructionCertificateRequired, ArchivedRuleContinues, inconsistentExample]

example : ¬ ContinuedConstructionCertificateRequired continuingExample True True True 25000 := by
  simp [ContinuedConstructionCertificateRequired, ConstructionCertificateSection2Exception]

example : ConstructionCertificateDateConditions 10 13 True := by
  simp [ConstructionCertificateDateConditions]

example : ¬ ConstructionCertificateDateConditions 10 14 True := by
  simp [ConstructionCertificateDateConditions]

example : HistoricalConstructionCertificateWarningDue True True 20120630 := by
  simp [HistoricalConstructionCertificateWarningDue]

example : ¬ HistoricalConstructionCertificateWarningDue True True 20120701 := by
  simp [HistoricalConstructionCertificateWarningDue]

end QuebecLaw.MunicipalContracts.LegacyConstructionRegulation

import QuebecLaw.InformationResourcesGovernance.Provisions035To067

namespace QuebecLaw.InformationResourcesGovernance.Provisions035To067

example : ¬ officialDataSourceUseRequired True True True True :=
  fun h => h.2.2.2 trivial

example : indirectIdentificationFormRequired True True True :=
  ⟨trivial, trivial, trivial⟩

example : officialSourceReportTimely True True True True 45 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ officialSourceReportTimely True True True True 46 :=
  fun h => (by decide : ¬ 46 ≤ 45) h.2.2.2.2

example : ¬ isInformationResourceProject True True True True :=
  fun h => h.2.2.2 trivial

example : projectOfGovernmentWideInterest True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩

example : isPeriodicComplianceAuditYear True 2028 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ isPeriodicComplianceAuditYear True 2027 :=
  fun h => (by decide : (2027 - 2023) % 5 ≠ 0) h.2.2

example : ¬ governmentMayRequireServiceOrTransfer True True True True True :=
  fun h => h.2.2.2.2 trivial

end QuebecLaw.InformationResourcesGovernance.Provisions035To067

import QuebecLaw.GovernmentProcurementCentre.Provisions034To066

namespace QuebecLaw.GovernmentProcurementCentre.Provisions034To066

example : governmentAuthorizationRequired True False False False True :=
  ⟨trivial, Or.inr (Or.inr (Or.inr trivial))⟩

example : ¬ centreRetainsSurplus True True True :=
  fun h => h.2.2 trivial

example : fiscalYearEnd True 3 31 :=
  ⟨trivial, rfl, rfl⟩

example : financialStatementTablingTimely True True False 40 15 :=
  ⟨trivial, trivial, Or.inr ⟨fun h => h, by decide⟩⟩

example : ¬ recordsRequiredForAudit True True False True :=
  fun h => h.2.2.1

example : sharedServicesEmployeeTransferred True True True True 20200831 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ sharedServicesEmployeeTransferred True True True True 20200901 :=
  fun h => (by decide : ¬ 20200901 ≤ 20200831) h.2.2.2.2

example : ¬ transitionalSupplyDuty True True True 20210131 20210131 :=
  fun h => (by decide : ¬ 20210131 < min 20210221 20210131) h.2.2.2

example : ¬ constitutingActAmendmentIneffective True True True 20190918 :=
  fun h => h.2.2.2 trivial

end QuebecLaw.GovernmentProcurementCentre.Provisions034To066

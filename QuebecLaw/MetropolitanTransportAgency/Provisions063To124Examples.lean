import QuebecLaw.MetropolitanTransportAgency.Provisions063To124

namespace QuebecLaw.MetropolitanTransportAgency.Provisions063To124

example : budgetCeilingSatisfied ⟨True⟩ 100 110 True True := by
  simp [budgetCeilingSatisfied]

example : ¬ budgetCeilingSatisfied ⟨False⟩ 100 90 True True := by
  simp [budgetCeilingSatisfied]

example : costApportionmentAtStatutoryRate ⟨True⟩ 150 60 := by
  simp [costApportionmentAtStatutoryRate]

example : ¬ planTransmissionDeadlineSatisfied ⟨True⟩ 31 True := by
  simp [planTransmissionDeadlineSatisfied]

example : annualReportTablingDeadlineSatisfied ⟨True⟩ false 50 15 := by
  simp [annualReportTablingDeadlineSatisfied]

example : listedBylawFineWithinBounds ⟨True⟩ True 150 := by
  simp [listedBylawFineWithinBounds]

end QuebecLaw.MetropolitanTransportAgency.Provisions063To124

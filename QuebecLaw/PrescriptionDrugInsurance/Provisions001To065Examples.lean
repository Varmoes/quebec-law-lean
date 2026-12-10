import QuebecLaw.PrescriptionDrugInsurance.Provisions001To065

namespace QuebecLaw.PrescriptionDrugInsurance.Provisions001To065

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    basicPlanEligibility law False False True :=
  ⟨h, Or.inr trivial⟩

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    annualAdultContributionCap law 126300 :=
  ⟨h, by decide⟩

example (law : Applicability) :
    ¬ annualAdultContributionCap law 126301 := by
  intro cap
  exact (by decide : ¬ 126301 ≤ 126300) cap.2

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    boardAnnualDeductible law 25500 2125 :=
  ⟨h, rfl, by decide⟩

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    boardMaximumContribution law 65 9399 10000 69700 :=
  ⟨h, by decide, by decide⟩

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    boardMaximumContribution law 65 9400 10000 126300 :=
  ⟨h, by decide, by decide⟩

example (law : Applicability) :
    ¬ insurerMembershipReportingIfCommenced law False True True := by
  intro reporting
  exact reporting.2.1

example (law : Applicability) :
    ¬ nonpaymentCancellationGate law 29 True True := by
  intro gate
  exact (by decide : ¬ 30 ≤ 29) gate.2.2.2

end QuebecLaw.PrescriptionDrugInsurance.Provisions001To065

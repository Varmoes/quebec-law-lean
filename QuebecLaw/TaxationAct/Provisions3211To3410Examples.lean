import QuebecLaw.TaxationAct.Provisions3211To3410

namespace QuebecLaw.TaxationAct.Provisions3211To3410

private def verified : Context := ⟨fun _ => True⟩

example : foreignFarmWorkerDeductionCap verified True 1000 100 450 :=
  ⟨trivial, trivial, by decide⟩

example : ordinaryOverseasRateSchedule verified False 2014 50 :=
  ⟨trivial, id, by decide, rfl⟩

example : qualifiedDividendOrdinaryException verified True True 365 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ qualifiedDividendOrdinaryException verified True True 364 := by
  intro h
  exact (by decide : ¬ 365 ≤ 364) h.2.2.2

example : unindexedIndividualTaxBrackets verified 49275 (13797 / 2) :=
  ⟨trivial, by decide, by decide⟩

example : fiveDollarNearestRounding verified (25 / 2) 15 3 :=
  ⟨trivial, by decide, by decide, by decide⟩

example : firefightingVolunteerCreditHoursAndRate verified True True 200 (14 / 100) 700 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ firefightingVolunteerCreditHoursAndRate verified True True 199 (14 / 100) 700 := by
  intro h
  exact (by decide : ¬ 200 ≤ 199) h.2.2.2.1

example : environmentValuationReviewDeadline verified True True 20 110 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ dwellingAcquisitionCredit ⟨fun _ => False⟩ False True True (14 / 100) 1400 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions3211To3410

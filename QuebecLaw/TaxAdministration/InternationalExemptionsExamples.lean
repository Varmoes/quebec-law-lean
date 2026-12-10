import QuebecLaw.TaxAdministration.InternationalExemptions

namespace QuebecLaw.TaxAdministration.InternationalExemptions

private def verified : Context := ⟨fun _ => True⟩

example : scheduleAEmployeeCoverage verified True True False True True False False :=
  ⟨trivial, trivial, trivial, id, trivial, trivial, id, id⟩

example : ¬ individualCitizenshipAndResidencyCriteria verified False True := by
  intro h
  exact h.2.2 trivial

example : laterFilingDeadline verified True 100 150 150 :=
  ⟨trivial, trivial, rfl⟩

example : partialYearTaxProration verified 3660 900 90 366 :=
  ⟨trivial, by decide, by decide, by decide⟩

example : domesticServiceIncomeRemission verified False False True 2000 1400 600 :=
  ⟨trivial, id, id, trivial, by decide, by decide⟩

example : ¬ scheduleBOrganizationIncomeTaxExemption ⟨fun _ => False⟩ True := by
  intro h
  exact h.1

end QuebecLaw.TaxAdministration.InternationalExemptions

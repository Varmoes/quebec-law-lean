import QuebecLaw.TaxAdministration.ConsolidationSchedules

namespace QuebecLaw.TaxAdministration.ConsolidationSchedules

private def verifiedSource : Applicability := ⟨True, True, True⟩

example : ¬ taxAdministrationRepeals verifiedSource 102 :=
  fun h => h.2 (by decide)

example : taxationRepeals verifiedSource 933 :=
  ⟨⟨trivial, trivial, trivial⟩, by decide⟩

example : applicationActRepeals verifiedSource .section141RemainingPart :=
  ⟨⟨trivial, trivial, trivial⟩, id⟩

example : ¬ applicationActRepeals verifiedSource .section141ExceptedPart :=
  fun h => h.2 trivial

example : ¬ salesTaxInitialRepeals verifiedSource (.subsection 554 3) :=
  fun h => h.2 (Or.inr (Or.inr ⟨rfl, rfl⟩))

example : salesTaxUpdateRepeals verifiedSource (.subsection 555 1) :=
  ⟨⟨trivial, trivial, trivial⟩, Or.inr ⟨rfl, rfl⟩⟩

end QuebecLaw.TaxAdministration.ConsolidationSchedules

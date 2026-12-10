import QuebecLaw.TaxationAct.Provisions6841To7040

namespace QuebecLaw.TaxationAct.Provisions6841To7040

example : caregiverAdvanceApplication ⟨True⟩ 2021 12 1 True := by
  exact ⟨trivial, by decide, by decide, trivial⟩

example (law : Applicability) : ¬ caregiverAdvanceApplication law 2021 12 2 True := by
  intro application
  exact (by decide : ¬ (12 < 12 ∨ 12 = 12 ∧ 2 ≤ 1)) application.2.2.1

example (law : Applicability) : ¬ caregiverRemunerationBar law False True := by
  intro gate
  exact gate.2 (Or.inr trivial)

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    newAdultCareCreditProration law 1200 500 5 :=
  ⟨h, by decide⟩

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    rehabilitationCreditAmount law 750 150 :=
  ⟨h, by decide⟩

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    independentLivingCreditAmount law 450 40 :=
  ⟨h, by decide⟩

example (law : Applicability) : ¬ adoptionClaimTaxExemptionBar law False True := by
  intro gate
  exact gate.2 (Or.inr trivial)

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    seniorAssistanceUnfiledAllocation law True False False :=
  ⟨h, trivial, id, id⟩

example (law : Applicability) : ¬ workPremiumConfinementBar law True 183 := by
  intro bar
  exact (by decide : ¬ 183 < 183) bar.2.2

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    workPremiumConfinementBar law True 184 :=
  ⟨h, trivial, by decide⟩

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    solidarityApplicationDeadlineYear law 2021 2025 :=
  ⟨h, by decide⟩

end QuebecLaw.TaxationAct.Provisions6841To7040

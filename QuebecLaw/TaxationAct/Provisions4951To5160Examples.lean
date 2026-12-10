import QuebecLaw.TaxationAct.Provisions4951To5160

namespace QuebecLaw.TaxationAct.Provisions4951To5160

private def verifiedEdition : Applicability := ⟨True, True⟩

example : cooperativeDeductionCarryforward verifiedEdition 2025 2020 2000 1000 1000 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide, by decide, by decide⟩

example :
    ¬ cooperativeDeductionCarryforward verifiedEdition 2026 2020 2000 1000 1000 True True := by
  intro h
  exact (by decide : ¬ (2026 ≤ 2020 + 5)) h.2.2.2.2.1

example : ¬ reductionExceptionPrerequisite verifiedEdition 50 1000 True := by
  intro h
  exact (by decide : ¬ ((50 : Std.Internal.Rat) < 1000 / 20)) h.2.2

example : qualifyingShareAdjustedCostHistorical verifiedEdition 120 180 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide⟩

example : originalPolicyAcquisitionDay verifiedEdition 10 12 12 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide⟩

example : funeralArrangementFullTransferException verifiedEdition True True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, trivial⟩

example : shipownerReserveFinalEndDate verifiedEdition 20331231 :=
  ⟨⟨trivial, trivial⟩, by decide⟩

example : ¬ shipownerReserveFinalEndDate verifiedEdition 20340101 :=
  fun h => (by decide : ¬ (20340101 ≤ 20331231)) h.2

example : ¬ redesignatedCategoryTaxYearApplicability verifiedEdition 123 123 True False False False :=
  fun h => (by decide : ¬ (123 < 123)) h.2.2.1

end QuebecLaw.TaxationAct.Provisions4951To5160

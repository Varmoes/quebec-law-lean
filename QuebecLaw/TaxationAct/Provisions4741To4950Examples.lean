import QuebecLaw.TaxationAct.Provisions4741To4950

namespace QuebecLaw.TaxationAct.Provisions4741To4950

private def verified : Context := ⟨fun _ => True⟩

example : unusedQualifiedInvestmentDeduction verified 2000 600 1400 :=
  ⟨trivial, by decide, by decide⟩

example : qualifiedIssueRenunciationCap verified True 19910503 200 1000 150 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩

example : ¬ qualifiedIssueRenunciationCap verified True 19910503 200 1000 151 := by
  intro h
  exact (by decide : ¬ (151 : Std.Internal.Rat) ≤ 1000 * 15 / 100) h.2.2.2.2

example : smallCooperativeRateIncrease verified True 20030613 (75 / 4) :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩

example : adjustedSecurityCost2025Boundary verified True 20250325 1000 1250 :=
  ⟨trivial, trivial, by decide⟩

example : adjustedSecurityCost2025Boundary verified True 20250326 1000 1000 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ adjustedSecurityCost2025Boundary ⟨fun _ => False⟩ True 20250326 1000 1000 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions4741To4950

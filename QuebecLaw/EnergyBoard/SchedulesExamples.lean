import QuebecLaw.EnergyBoard.Schedules

namespace QuebecLaw.EnergyBoard

example : "10.1" ∈ distributorReportItems := by decide
example : "14" ∉ distributorReportItems := by decide
example : ¬ investmentProjectReportComplete (· ≠ "f") := by
  intro h
  exact h "f" (by decide) rfl

example : ¬ formerProvisionListed .march1997 (.wholeSection 146) := by
  simp [formerProvisionListed]

example : formerProvisionListed .april1998 (.subparagraph 31 1 5) := by
  simp [formerProvisionListed]

example : formerProvisionListed .april1999 (.subparagraph 31 1 3) := by
  simp [formerProvisionListed]

example : ¬ formerProvisionListed .april1999 (.paragraph 31 1) := by
  change ¬ (31 ∈ ([72, 76, 119, 120, 121, 123, 124, 125, 133, 136, 164] : List Nat) ∨
    (31 = 114 ∧ 1 = 7))
  decide

end QuebecLaw.EnergyBoard

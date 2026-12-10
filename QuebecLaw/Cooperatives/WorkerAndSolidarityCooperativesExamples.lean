import QuebecLaw.Cooperatives.WorkerAndSolidarityCooperatives

open QuebecLaw.Cooperatives.WorkerAndSolidarityCooperatives

example : ¬ votingParticipatingCostThreshold 30 100 := by
  simp [votingParticipatingCostThreshold]

example : votingParticipatingCostThreshold 31 100 :=
  ⟨by decide, by decide, by decide⟩

example : ¬ post2005Constitution 20051117 := by simp [post2005Constitution]

example : solidarityComposition True False True := Or.inr (Or.inl ⟨trivial, trivial⟩)

example : ¬ supportingFoundersAllowed 6 3 True := by simp [supportingFoundersAllowed]

example : ¬ solidarityRebateAllowed True True True True False False True := fun h =>
  h.2.1 trivial

example : rebateFiscalPeriodAllowed 4 True := Or.inr ⟨by decide, by decide, trivial⟩

example : ¬ rebateFiscalPeriodAllowed 5 True := by simp [rebateFiscalPeriodAllowed]

example : ¬ ministerMayOrderWindingUp False True := fun h => h.1

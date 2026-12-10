import QuebecLaw.PenalProcedure.JudgmentAndSentence

namespace QuebecLaw.PenalProcedure.JudgmentAndSentence

example : ¬ defaultClericalCorrectionAllowed True True := by
  unfold defaultClericalCorrectionAllowed
  decide

example : ¬ dispositionOrderExecutable 29 False := by
  unfold dispositionOrderExecutable
  decide

example : dispositionOrderExecutable 29 True := by
  unfold dispositionOrderExecutable
  decide

example : costAwardAvailable (.prosecutor False True) := by
  unfold costAwardAvailable
  decide

example : laterSentenceJudgmentDate 4 (some 6) 6 := rfl

example : ¬ uncontestedConvictionRequired True True False True := by
  unfold uncontestedConvictionRequired
  decide

example : minorFineWithinCap True true 75000 := by
  unfold minorFineWithinCap
  decide

example : ¬ minorFineWithinCap True false 75000 := by
  unfold minorFineWithinCap
  decide

example : defaultMinimumFineCents 9999 4900 := rfl
example : defaultMinimumFineCents 10000 5000 := rfl

end QuebecLaw.PenalProcedure.JudgmentAndSentence

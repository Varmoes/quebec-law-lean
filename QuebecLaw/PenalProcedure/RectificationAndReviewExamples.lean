import QuebecLaw.PenalProcedure.RectificationAndReview

namespace QuebecLaw.PenalProcedure.RectificationAndReview

example : ¬ rectificationAllowed .clericalOrCalculationError True True := by
  simp [rectificationAllowed]

example : ¬ ownMotionRectificationAllowed True True := by
  simp [ownMotionRectificationAllowed]

example : ¬ writtenRevocationTimelyOrRelieved 16 True False True := by
  simp [writtenRevocationTimelyOrRelieved]

example : ¬ defendantRevocationStayCompliant True False True True False := by
  simp [defendantRevocationStayCompliant]

example : prosecutorRevocationAutomaticallyStays True := by
  simp [prosecutorRevocationAutomaticallyStays]

example : ¬ extraordinaryRemedyNotBarredByAppeal False True := by
  simp [extraordinaryRemedyNotBarredByAppeal]

example : ¬ intermittentSentenceMayBeOrdered 91 True := by
  simp [intermittentSentenceMayBeOrdered]

end QuebecLaw.PenalProcedure.RectificationAndReview

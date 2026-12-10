import QuebecLaw.NorthernVillages.Provisions145To180

open QuebecLaw.NorthernVillages.Provisions145To180

example : ¬ bylawNoticeAndSittingComply 10 10 True True := by
  unfold bylawNoticeAndSittingComply
  decide

example : ¬ approvalBeforePublicationAndCommencementComplies True True False := by
  unfold approvalBeforePublicationAndCommencementComplies
  decide

example : bylawFineWithinCap 300 none ∧ ¬ bylawFineWithinCap 301 none := by
  unfold bylawFineWithinCap
  decide

example : ¬ permitSanctionAvailable True True True := by
  unfold permitSanctionAvailable
  decide

example : afterInterventionServiceComplies 120 True True ∧
    ¬ afterInterventionServiceComplies 121 True True := by
  unfold afterInterventionServiceComplies
  decide

example : bylawPollOpeningAndNoticeComply 90 15 ∧ ¬ bylawPollOpeningAndNoticeComply 90 14 := by
  unfold bylawPollOpeningAndNoticeComply
  decide

example : ¬ electorQuashingNoticeComplies 4 True True True True True := by
  unfold electorQuashingNoticeComplies
  decide

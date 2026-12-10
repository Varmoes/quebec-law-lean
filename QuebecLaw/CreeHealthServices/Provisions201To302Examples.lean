import QuebecLaw.CreeHealthServices.Provisions201To302

namespace QuebecLaw.CreeHealthServices.Provisions201To302

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : permanentPermitPriorNoticeOpportunity applies True True 10 := by
  simp [permanentPermitPriorNoticeOpportunity, applies]

example : ¬ permanentPermitPriorNoticeOpportunity applies True True 9 := by
  simp [permanentPermitPriorNoticeOpportunity, applies]

example : permitDecisionContestationTimely applies True True 20 80 := by
  simp [permitDecisionContestationTimely, applies]

example : ¬ permitDecisionContestationTimely applies True True 20 81 := by
  simp [permitDecisionContestationTimely, applies]

example : ¬ governmentMayExtendAdministrationUpTo90Days applies True True 91 := by
  simp [governmentMayExtendAdministrationUpTo90Days, applies]

example : ordinaryContraventionFine applies True True True False 250 := by
  simp [ordinaryContraventionFine, applies]

example : ¬ ordinaryContraventionFine applies True True False True 250 := by
  simp [ordinaryContraventionFine, applies]

example : ¬ facilityDecisionContestationBeforeTribunal inapplicable True True := by
  simp [facilityDecisionContestationBeforeTribunal, inapplicable]

end QuebecLaw.CreeHealthServices.Provisions201To302

import QuebecLaw.QuebecPensionPlan.SwitzerlandProtocolArrangement

namespace QuebecLaw.QuebecPensionPlan.SwitzerlandProtocolArrangement

example : shortAbsenceArticle11Continuity True True True False 2 := by
  unfold shortAbsenceArticle11Continuity
  decide

example : ¬ shortAbsenceArticle11Continuity True True True True 2 := by
  unfold shortAbsenceArticle11Continuity
  decide

example : ¬ article13SwissResidence True True True False True True 3 := by
  unfold article13SwissResidence
  decide

example : refundDoesNotBarExtraordinaryPension True True True False 800 800 := by
  unfold refundDoesNotBarExtraordinaryPension
  decide

example : ¬ refundDoesNotBarExtraordinaryPension True True True False 800 799 := by
  unfold refundDoesNotBarExtraordinaryPension
  decide

example : certificateIssuer True false False True := by
  unfold certificateIssuer
  decide

example : ¬ certificateIssuer True false True False := by
  unfold certificateIssuer
  decide

example : arrangementEntryAndTerm True 100 100 True := by
  unfold arrangementEntryAndTerm
  decide

example : ¬ arrangementEntryAndTerm False 100 100 True := by
  unfold arrangementEntryAndTerm
  decide

end QuebecLaw.QuebecPensionPlan.SwitzerlandProtocolArrangement

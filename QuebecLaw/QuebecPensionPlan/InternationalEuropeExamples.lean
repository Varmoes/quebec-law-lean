import QuebecLaw.QuebecPensionPlan.InternationalEurope

namespace QuebecLaw.QuebecPensionPlan.InternationalEurope

example : appliesQuebecPensionLegislation .germany (· = .germany) (· = .germany) := by
  unfold appliesQuebecPensionLegislation
  decide

example : ¬ appliesQuebecPensionLegislation .switzerland (· = .switzerland) (· = .germany) := by
  unfold appliesQuebecPensionLegislation
  decide

example : appliesInPrescribedManner .austria (fun _ => True) True True False := by
  unfold appliesInPrescribedManner
  decide

example : ¬ appliesInPrescribedManner .switzerland (fun _ => True) True True False := by
  unfold appliesInPrescribedManner
  decide

example : replacesUnderSection3 .germany (fun _ => True) .germanyR7 := by
  unfold replacesUnderSection3
  decide

example : replacesUnderSection3 .austria (fun _ => True) .austriaR8 ∧
    replacesUnderSection3 .austria (fun _ => True) .austriaAmendmentR9 := by
  unfold replacesUnderSection3
  decide

example : ¬ replacesUnderSection3 .austria (fun _ => False) .austriaAmendmentR9 := by
  unfold replacesUnderSection3
  decide

end QuebecLaw.QuebecPensionPlan.InternationalEurope

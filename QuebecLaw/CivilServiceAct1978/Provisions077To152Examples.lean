import QuebecLaw.CivilServiceAct1978.Provisions077To152

namespace QuebecLaw.CivilServiceAct1978.Provisions077To152

private def established : Applicability := ⟨True, True⟩
private def unknownHistoricalEffect : Applicability := ⟨True, False⟩

example : continuePendingMatter established True True True False := by
  simp [continuePendingMatter, Applicability.verified, established]
example : ¬ continuePendingMatter established True True False True := by
  simp [continuePendingMatter, Applicability.verified, established]
example : oldSection61Reference established 87 True True := by
  simp [oldSection61Reference, Applicability.verified, established]
example : oldSection61Reference established 97 True True := by
  simp [oldSection61Reference, Applicability.verified, established]
example : ¬ oldSection61Reference unknownHistoricalEffect 97 True True := by
  simp [oldSection61Reference, Applicability.verified, unknownHistoricalEffect]
example : ¬ olderRulesPreserved established True True False True := by
  simp [olderRulesPreserved, Applicability.verified, established]
example : transitionFunding established True False True False := by
  simp [transitionFunding, Applicability.verified, established]
example : ¬ transitionFunding established False True True False := by
  simp [transitionFunding, Applicability.verified, established]

end QuebecLaw.CivilServiceAct1978.Provisions077To152

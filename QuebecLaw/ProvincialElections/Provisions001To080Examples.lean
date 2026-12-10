import QuebecLaw.ProvincialElections.Provisions001To080

namespace QuebecLaw.ProvincialElections.Provisions001To080

private def applicable : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : qualifiedElector applicable 18 6 True False False := by
  simp [qualifiedElector, applicable]

example : ¬ qualifiedElector applicable 18 6 True False True := by
  simp [qualifiedElector, applicable]

example : ordinaryDivisionSize applicable 800 8 125 := by
  simp [ordinaryDivisionSize, applicable]

example : ¬ ordinaryDivisionSize applicable 800 8 126 := by
  simp [ordinaryDivisionSize, applicable]

example : ¬ effectiveRepresentationDivisionCount unverified 127 True True := by
  simp [effectiveRepresentationDivisionCount, unverified]

example : ¬ newDivisionListAtLegislatureEnd applicable True True False := by
  simp [newDivisionListAtLegislatureEnd, applicable]

example : electorListRequestDocumentation applicable True True False 0 := by
  simp [electorListRequestDocumentation, applicable]

example : ¬ electorListRequestDocumentation applicable True False False 1 := by
  simp [electorListRequestDocumentation, applicable]

example : ¬ permanentRevisionRecusal applicable True True False := by
  simp [permanentRevisionRecusal, applicable]

end QuebecLaw.ProvincialElections.Provisions001To080

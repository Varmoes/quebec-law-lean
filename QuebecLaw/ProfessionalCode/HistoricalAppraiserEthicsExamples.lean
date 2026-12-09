import QuebecLaw.ProfessionalCode.HistoricalAppraiserEthics

namespace QuebecLaw.ProfessionalCode.HistoricalAppraiserEthics

def archivedCase : VersionContext := ⟨20260423, True⟩

example : recordResponseTimely archivedCase 20 := by
  simp [recordResponseTimely, VersionContext.applies, archivedCase]

example : ¬ recordResponseTimely archivedCase 21 := by simp [recordResponseTimely]

example : ¬ engagementDisclosureAllowedFrench archivedCase False True := by
  simp [engagementDisclosureAllowedFrench]

example : engagementDisclosureAllowedEnglish archivedCase False True := by
  simp [engagementDisclosureAllowedEnglish, VersionContext.applies, archivedCase]

example : ¬ advertisedFeeValidityCompliant archivedCase 89 True := by
  simp [advertisedFeeValidityCompliant]

end QuebecLaw.ProfessionalCode.HistoricalAppraiserEthics

import QuebecLaw.MunicipalCode.Provisions091To135

namespace QuebecLaw.MunicipalCode.Provisions091To135

example : committeeReportEffectiveGate False True True := ⟨Or.inr trivial, trivial⟩
example : ¬ committeeReportEffectiveGate True True False := fun h => h.2
example : rightToAppearBeforeCouncilOrCommittee True False True := ⟨trivial, Or.inr trivial⟩
example : ¬ municipalCouncilSummonsAvailable True False := fun h => h.2
example : ¬ municipalSummonsDefaultFineGate True True True True := fun h => h.2.2.1 trivial
example : municipalDocumentPublicationMethodComplies False False := id

end QuebecLaw.MunicipalCode.Provisions091To135

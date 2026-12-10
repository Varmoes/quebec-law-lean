import QuebecLaw.Cooperatives.ContinuanceAndMinisterialFilings

namespace QuebecLaw.Cooperatives.ContinuanceAndMinisterialFilings

example : outboundResolutionComplies .companiesActPartIIILegalPerson 9 6 3 := by
  simp [outboundResolutionComplies]
example : ¬ outboundResolutionComplies .companiesActPartIIILegalPerson 9 6 2 := by
  simp [outboundResolutionComplies]
example : inboundContinuanceEffectiveDate 20261210 (some 20261220) = 20261220 := by decide
example : ¬ partIIIDirectorsMayAnnul .french True False True := by simp [partIIIDirectorsMayAnnul]
example : partIIIDirectorsMayAnnul .english True False True := by simp [partIIIDirectorsMayAnnul]
example : accompanyingBundleDeemedReceipt [10, 13, 11] = some 13 := by decide
example : ¬ electronicFilerPresumedAuthorized True True False := by
  simp [electronicFilerPresumedAuthorized]

end QuebecLaw.Cooperatives.ContinuanceAndMinisterialFilings

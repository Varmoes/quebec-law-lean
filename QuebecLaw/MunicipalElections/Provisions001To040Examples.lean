import QuebecLaw.MunicipalElections.Provisions001To040

namespace QuebecLaw.MunicipalElections.Provisions001To040

example : districtCountBounds 19999 = (6, 8) := by decide

example : districtCountBounds 20000 = (8, 12) := by decide

example : ordinaryMunicipalElectorDeviationComplies 20000 6000 6 1150 := by
  unfold ordinaryMunicipalElectorDeviationComplies electorDeviationComplies
  decide

example : ¬ ordinaryMunicipalElectorDeviationComplies 20000 6000 6 1151 := by
  unfold ordinaryMunicipalElectorDeviationComplies electorDeviationComplies
  decide

example : districtObjectionThreshold 99999 = 495 := by decide

example : districtObjectionThreshold 100000 = 500 := by decide

example : ¬ districtBylawCorrectionAllowed True False True False False := by
  simp [districtBylawCorrectionAllowed]

end QuebecLaw.MunicipalElections.Provisions001To040

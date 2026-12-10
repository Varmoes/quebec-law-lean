import QuebecLaw.MetropolitanTransportAuthority.RemDuesSchedules

open QuebecLaw.MetropolitanTransportAuthority.RemDuesSchedules

example : scheduleCStations.length = 26 := by decide
example : scheduleCRateCentsPerSquareMetre "Deux-Montagnes" = some 13500 := by decide
example : scheduleCRateCentsPerSquareMetre "YUL-Aéroport-Montréal-Trudeau" = some 13500 := by decide
example : scheduleCRateCentsPerSquareMetre "Gare inconnue" = none := by decide
example : scheduleCRateApplies True True "McGill" 13500 := by
  have rate : scheduleCRateCentsPerSquareMetre "McGill" = some 13500 := by decide
  exact ⟨trivial, trivial, rate⟩
example : ¬ scheduleCRateApplies False True "McGill" 13500 := by
  simp [scheduleCRateApplies]

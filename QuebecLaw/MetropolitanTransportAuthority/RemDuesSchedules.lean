namespace QuebecLaw.MetropolitanTransportAuthority.RemDuesSchedules

/-- Schedule C, February 7, 2026 XML edition. These station labels match in both languages. -/
def scheduleCStations : List String :=
  [ "Deux-Montagnes",
    "Grand-Moulin",
    "Sainte-Dorothée",
    "Île-Bigras",
    "Pierrefonds-Roxboro",
    "Sunnybrooke",
    "Bois-Franc",
    "Du Ruisseau",
    "Montpellier",
    "Côte-de-Liesse",
    "Ville-de-Mont-Royal",
    "Canora",
    "Édouard-Montpetit",
    "McGill",
    "Gare Centrale",
    "Griffintown–Bernard-Landry",
    "Île-des-Sœurs",
    "Panama",
    "Du Quartier",
    "Brossard",
    "L’Anse-à-l’Orme",
    "Kirkland",
    "Fairview–Pointe-Claire",
    "Des Sources",
    "Marie-Curie",
    "YUL-Aéroport-Montréal-Trudeau" ]

/-- Schedule C publishes a uniform $135 per square metre. The applicable version
    and the property's location in the relevant zone require independent findings. -/
def scheduleCRateCentsPerSquareMetre (station : String) : Option Nat :=
  if scheduleCStations.contains station then some 13500 else none

/-- Schedule C rate lookup, conditional on version applicability and a verified zone. -/
def scheduleCRateApplies (versionApplies workInStationZone : Prop)
    (station : String) (rateCentsPerSquareMetre : Nat) : Prop :=
  versionApplies ∧ workInStationZone ∧
    scheduleCRateCentsPerSquareMetre station = some rateCentsPerSquareMetre

end QuebecLaw.MetropolitanTransportAuthority.RemDuesSchedules

namespace QuebecLaw.HistoricalTaxiServices.PrivateTaxiTariffs

/-- Historical rules require independent confirmation that this tariff applies to the trip. -/
def tariffApplies (editionGovernsTrip privateTaxiTransport specializedTaxiPermit : Prop) : Prop :=
  editionGovernsTrip ∧ privateTaxiTransport ∧ ¬ specializedTaxiPermit

inductive MeasuringDevice
  | taximeter
  | odometer
  deriving DecidableEq

/-- Section 2 requires odometer measurement of the customer's distance without a taximeter. -/
def distanceDeviceWithoutTaximeter : MeasuringDevice := .odometer

/-- Section 3 compares the claim with the price calculated under the applicable tariff. -/
def claimedFareWithinLimit (claimedCents tariffPriceCents : Nat) : Prop :=
  claimedCents ≤ tariffPriceCents

/-- Section 4's strict threshold is expressed in thousandths of a kilometre per hour. -/
def countsAsWaiting (speedMilliKilometresPerHour : Nat) : Prop :=
  speedMilliKilometresPerHour < 22382

/-- Section 5 leaves special tariffs to the separate provisions. -/
def generalTariffApplies (privateTransportUnderOwnerPermit specialTariffApplies : Prop) : Prop :=
  privateTransportUnderOwnerPermit ∧ ¬ specialTariffApplies

structure Rate where
  dropCents : Nat
  perKilometreCents : Nat
  perHourWaitingCents : Nat
  deriving DecidableEq

/-- Sections 6 and 7. These are the published total amounts including tax. -/
def generalRate : MeasuringDevice → Rate
  | .taximeter => ⟨345, 170, 3805⟩
  | .odometer => ⟨0, 170, 3805⟩

/-- Section 8. The airport endpoint is the main terminal in the French edition. -/
def montrealAirportDowntownFlatFareApplies
    (betweenMainTerminalAndDowntownMontreal : Prop) (pickupPoints dropoffPoints : Nat) : Prop :=
  betweenMainTerminalAndDowntownMontreal ∧ pickupPoints = 1 ∧ dropoffPoints = 1

/-- Section 8. Published tax-inclusive total in cents. -/
def montrealAirportDowntownFlatFareCents : Nat := 4000

/-- Sections 9 and 13. The French wording states the triggers disjunctively.
    The English text uses “and.” Preserve both literal readings. -/
inductive TaximeterTriggerReading
  | french
  | englishConjunctive

def airportTripTaximeterRequired
    (reading : TaximeterTriggerReading) (multiplePickupLocations firstDropoffMade : Prop) : Prop :=
  match reading with
  | .french => multiplePickupLocations ∨ firstDropoffMade
  | .englishConjunctive => multiplePickupLocations ∧ firstDropoffMade

/-- Section 10 deems a lower taximeter reading to be $17 at the main terminal. -/
def montrealAirportMinimumCents (taximeterReadingCents : Nat) : Nat :=
  max 1700 taximeterReadingCents

/-- Section 11. Both editions publish the same total, even though the QST rows differ. -/
def quebecAirportDowntownFlatFareCents : Nat := 3425

/-- Section 11. Archive readings of the QST line, left unreconciled. -/
structure PublishedQstLines where
  frenchCents : Nat
  englishCents : Nat
  deriving DecidableEq

def quebecAirportDowntownPublishedQst : PublishedQstLines := ⟨297, 997⟩

/-- Section 12. The trip is from the main terminal to Sainte-Foy. -/
def sainteFoyAirportFlatFareApplies
    (fromMainTerminalToSainteFoy : Prop) (pickupPoints dropoffPoints : Nat) : Prop :=
  fromMainTerminalToSainteFoy ∧ pickupPoints = 1 ∧ dropoffPoints = 1

def sainteFoyAirportFlatFareCents : Nat := 1500

/-- Section 14. Published tax-inclusive odometer amounts for Fermont and Radisson. -/
def fermontRadissonOdometerRate : Rate := ⟨0, 235, 3805⟩

/-- Section 15. Both headings identify the servicing areas to which the floor applies. -/
def fermontRadissonMinimumApplies (originInEitherArea destinationInEitherArea : Prop) : Prop :=
  originInEitherArea ∨ destinationInEitherArea

def fermontRadissonMinimumCents (readingCents : Nat) : Nat :=
  max 640 readingCents

/-- Section 16. Only the airport, not the pier, is paired with Pakuashipi. -/
def saintAugustinFareApplies
    (betweenAirportOrPierAndSaintAugustin betweenAirportAndPakuashipi : Prop) : Prop :=
  betweenAirportOrPierAndSaintAugustin ∨ betweenAirportAndPakuashipi

def saintAugustinFareCents (customers : Nat) : Nat :=
  800 * customers

/-- Section 17 identifies the tariff decision that this tariff replaced. -/
def replacesDecision (reference : String) : Prop :=
  reference = "MPTC11-00085"

end QuebecLaw.HistoricalTaxiServices.PrivateTaxiTariffs

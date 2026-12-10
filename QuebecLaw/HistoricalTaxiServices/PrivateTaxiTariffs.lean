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

/-- Section 10 deems a lower taximeter reading to be $17 at the main terminal. -/
def montrealAirportMinimumCents (taximeterReadingCents : Nat) : Nat :=
  max 1700 taximeterReadingCents

/-- Section 17 identifies the tariff decision that this tariff replaced. -/
def replacesDecision (reference : String) : Prop :=
  reference = "MPTC11-00085"

end QuebecLaw.HistoricalTaxiServices.PrivateTaxiTariffs

namespace QuebecLaw.EnvironmentQuality.IndustrialEstablishmentCompliance

/-- Q-2, r. 26.1, s. 0.1. Archived class and capacity gate for industrial establishments. -/
def coveredEstablishment (verifiedArchivedVersion listedPrimaryActivity applicableCapacityThresholdMet : Prop) : Prop :=
  verifiedArchivedVersion ∧ listedPrimaryActivity ∧ applicableCapacityThresholdMet

/-- Q-2, r. 26.1, s. 11.1. Actual or intended mine tailings accumulation area. -/
def tailingsAccumulationArea (parcelContainsTailings intendedToAccumulateTailings : Prop) : Prop :=
  parcelContainsTailings ∨ intendedToAccumulateTailings

/-- Q-2, r. 26.1, s. 12. Indexed fixed amount and aggregate cap on variable duties in the January 2026 snapshot. -/
def snapshotAnnualDutiesDollars (dischargeDuties tailingsDuties organicResidualMaterialsDuties : Nat) : Nat :=
  3786 + min 2000000 (dischargeDuties + tailingsDuties + organicResidualMaterialsDuties)

/-- Q-2, r. 26.1, s. 13. Annual adjustment, rounding and official publication for fees and rates. -/
def indexationProcessComplies (adjustedJanuaryFirst statutoryIndexing appliedRoundingRules publishedInGazettePartOne : Prop) : Prop :=
  adjustedJanuaryFirst ∧ statutoryIndexing ∧ appliedRoundingRules ∧ publishedInGazettePartOne

/-- Q-2, r. 26.1, s. 14. Record fields for each covered infringement and lifecycle duties. -/
def incidentRecordComplies (awareTime exactOccurrenceLocationAndTime causesAndCircumstances responsiveMeasures maintainedAndTransmitted : Prop) : Prop :=
  awareTime ∧ exactOccurrenceLocationAndTime ∧ causesAndCircumstances ∧ responsiveMeasures ∧ maintainedAndTransmitted

/-- Q-2, r. 26.1, s. 14.1. Duty and tonnage calculation data and minimum five-year retention. -/
def annualDutyInformationRetentionComplies (years : Nat) (containsDutyCalculationData containsApplicableTonnageData : Prop) : Prop :=
  containsDutyCalculationData ∧ containsApplicableTonnageData ∧ 5 ≤ years

/-- Q-2, r. 26.1, s. 15. Annual reporting deadline, update date, contents and recipient. -/
def annualIndustrialReportComplies (beforeJuneFirstNextYear reflectsDecember31 includesPrescribedContents sentToMinister : Prop) : Prop :=
  beforeJuneFirstNextYear ∧ reflectsDecember31 ∧ includesPrescribedContents ∧ sentToMinister

/-- Q-2, r. 26.1, s. 17. Coverage of other incidents departing from the authorization. -/
def incidentNoticeRequired (derogationFromAuthorization statutoryAccidentalRelease infringementEnteredInSection14Record : Prop) : Prop :=
  derogationFromAuthorization ∧ ¬ statutoryAccidentalRelease ∧ ¬ infringementEnteredInSection14Record

/-- Q-2, r. 26.1, s. 20. Notice within sixty days of partial or total cessation, with supporting material. -/
def cessationNoticeComplies (daysAfterCessation : Nat) (sentToMinister containsPrescribedInformationAndDocuments : Prop) : Prop :=
  daysAfterCessation ≤ 60 ∧ sentToMinister ∧ containsPrescribedInformationAndDocuments

/-- Q-2, r. 26.1, s. 20.1. Penalty amount for specified recordkeeping and reporting failures. -/
def recordkeepingPenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 250 else 1000

/-- Q-2, r. 26.1, s. 20.2. Penalty amount for missing or late prescribed incident notice. -/
def incidentNoticePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 350 else 1000

/-- Q-2, r. 26.1, s. 20.3. Administrative penalty amount for annual duty payment failures. -/
def lateAnnualDutiesPenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 500 else 2500

/-- Q-2, r. 26.1, s. 20.3.1. Administrative penalty amount for late or incomplete cessation notice. -/
def cessationNoticePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 1000 else 5000

/-- Q-2, r. 26.1, s. 20.4. Fine ranges for contraventions of sections 14, 14.1 and 15. -/
def recordkeepingFineDollars (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (1000, 100000) else (3000, 600000)

/-- Q-2, r. 26.1, s. 20.5. Fine ranges for section 17 contravention. -/
def incidentNoticeFineDollars (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (2000, 100000) else (6000, 600000)

/-- Q-2, r. 26.1, s. 20.6. Fine ranges for section 12 third or fourth paragraph contravention. -/
def annualDutiesFineDollars (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (2500, 250000) else (7500, 1500000)

/-- Q-2, r. 26.1, s. 20.7. Fine ranges for contravention of section 20. -/
def cessationNoticeFineDollars (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (5000, 500000) else (15000, 3000000)

/-- Q-2, r. 26.1, s. 20.8. Residual offence gate in absence of another prescribed sanction. -/
def residualOffenceApplies (otherRegulatoryObligationContravened otherPenaltyProvided : Prop) : Prop :=
  otherRegulatoryObligationContravened ∧ ¬ otherPenaltyProvided

/-- Q-2, r. 26.1, s. 22. Regulation applies to immovables in reserved or agricultural areas. -/
def agriculturalAreaDoesNotPrecludeApplication (immovableInReservedOrAgriculturalArea : Prop) : Prop :=
  immovableInReservedOrAgriculturalArea

end QuebecLaw.EnvironmentQuality.IndustrialEstablishmentCompliance

namespace QuebecLaw.AutomobileInsurance.LaterContributionScope

structure HistoricalContext where
  verifiedApplicableVersion : Bool

/-- Section 1 freezes incorporated legislation at June 19, 2014. -/
def incorporatedVersion (history : HistoricalContext) (versionDateYYYYMMDD : Nat) : Prop :=
  history.verifiedApplicableVersion = true ∧ versionDateYYYYMMDD = 20140619

inductive DefinitionSource where
  | vehicleRegistrationRegulation
  | highwaySafetyCode
  deriving DecidableEq

/-- Section 2. English labels for the terms assigned to the two incorporated sources. -/
def definitionSource (history : HistoricalContext) (englishLabel : String) :
    Option DefinitionSource :=
  if !history.verifiedApplicableVersion then none
  else if englishLabel ∈ [
    "antique motor vehicle", "bus engaged in the transportation of schoolchildren",
    "commercial vehicle", "farm motor vehicle", "farm tractor", "farm trailer",
    "legal person", "motor home", "net weight", "passenger vehicle", "private bus",
    "public bus", "snowblower", "snowmobile", "special mobile snow equipment",
    "trailer", "truck", "vehicle engaged in the transportation of schoolchildren"] then
    some .vehicleRegistrationRegulation
  else if englishLabel ∈ [
    "bus", "moped", "tow truck", "minibus", "motorcycle", "taxi", "tool vehicle",
    "road vehicle"] then
    some .highwaySafetyCode
  else none

/-- Section 3. A hybrid counts as a combustion-engine motorcycle. A fuel cell
alone does not make an electric motorcycle a combustion-engine motorcycle. -/
def combustionMotorcycle (history : HistoricalContext)
    (usesFuelOtherThanForFuelCell hybrid : Prop) : Prop :=
  history.verifiedApplicableVersion = true ∧ (usesFuelOtherThanForFuelCell ∨ hybrid)

def electricMotorcycle (history : HistoricalContext)
    (electricMotorOnly usesExternallyRechargeableBattery usesFuelCell : Prop) : Prop :=
  history.verifiedApplicableVersion = true ∧
    electricMotorOnly ∧ (usesExternallyRechargeableBattery ∨ usesFuelCell)

/-- Section 4. The caller establishes the statutory paragraph and table line.
For paragraph 4, lines 1–3 denote small, middle and large power bands.
For paragraphs 10 and 11 they denote 2, 3–4 and 5 or more axles.
For paragraph 15, lines 1 and 2 denote the lighter and heavier categories. -/
def vehicleAnnualContributionCents (history : HistoricalContext)
    (dueYear paragraph line : Nat) : Option Nat :=
  if !history.verifiedApplicableVersion then none
  else match dueYear, paragraph, line with
    | 2018, 1, 1 | 2018, 2, 1 | 2018, 14, 1 => some 6554
    | 2018, 3, 1 => some 118754
    | 2018, 4, 1 => some 18412
    | 2018, 4, 2 => some 34462
    | 2018, 4, 3 => some 48989
    | 2018, 5, 1 => some 25421
    | 2018, 6, 1 => some 8790
    | 2018, 7, 1 => some 73892
    | 2018, 8, 1 => some 8853
    | 2018, 9, 1 => some 1713
    | 2018, 10, 1 => some 10584
    | 2018, 10, 2 => some 17235
    | 2018, 10, 3 => some 29994
    | 2018, 11, 1 => some 8766
    | 2018, 11, 2 => some 11268
    | 2018, 11, 3 => some 17633
    | 2018, 12, 1 => some 168433
    | 2018, 13, 1 => some 15630
    | 2018, 15, 1 => some 16964
    | 2016, 15, 2 => some 76280
    | 2017, 15, 2 => some 87722
    | 2018, 15, 2 => some 100880
    | 2018, 16, 1 => some 7713
    | 2018, 17, 1 => some 3120
    | 2018, 18, 1 => some 8143
    | 2018, 19, 1 => some 12833
    | _, _, _ => none

/-- Section 5. Exemptions from the contribution to retain road-use rights. -/
def retentionContributionExempt (history : HistoricalContext)
    (listedRegistrationException isTrailer : Prop) : Prop :=
  history.verifiedApplicableVersion = true ∧ (listedRegistrationException ∨ isTrailer)

/-- Sections 6, 11 and 12. The corresponding frozen registration rules are
applied with annual and monthly insurance contributions in place of fees. -/
def registrationRulesApplied (history : HistoricalContext)
    (usesCorrespondingRegistrationRule substitutesAnnualAndMonthlyContributions : Prop) : Prop :=
  history.verifiedApplicableVersion = true ∧
    usesCorrespondingRegistrationRule ∧ substitutesAnnualAndMonthlyContributions

/-- Section 7. This representation keeps the monthly fraction exact. The
result is measured in twelfths of a cent, before any applicable rounding. -/
def monthlyContributionInTwelfthsOfCent (history : HistoricalContext) (annualCents : Nat) :
    Option Nat :=
  if history.verifiedApplicableVersion then some annualCents else none

/-- Section 8. Registration contribution for a trailer, with a farm-trailer exemption. -/
def trailerRegistrationContributionCents (history : HistoricalContext) (farmTrailer : Bool) :
    Option Nat :=
  if history.verifiedApplicableVersion then some (if farmTrailer then 0 else 1301) else none

/-- Sections 9 and 10. Listed temporary-registration rates. -/
def temporaryRegistrationContributionCents (history : HistoricalContext)
    (registrationSection : Nat) : Option Nat :=
  if !history.verifiedApplicableVersion then none
  else if registrationSection == 26 then some 400
  else if (30 ≤ registrationSection && registrationSection ≤ 41) ||
      registrationSection == 44 || registrationSection == 45 then some 200
  else none

inductive LicenceClassGroup where
  | classesOneToFive
  | motorcycle
  | combined
  deriving DecidableEq

private def indexedRateCents (motorcycle : Bool) (points : Nat) : Nat :=
  if points == 0 then if motorcycle then 6333 else 5687
  else if points ≤ 3 then if motorcycle then 10199 else 9266
  else if points ≤ 6 then if motorcycle then 13735 else 12778
  else if points ≤ 9 then if motorcycle then 18434 else 15552
  else if points ≤ 14 then if motorcycle then 21156 else 17399
  else if motorcycle then 43577 else 33378

/-- Section 13. Rates in the displayed index table. Count only points
registered in the prescribed two-year period. -/
def annualLicenceContributionCents (history : HistoricalContext)
    (classes : LicenceClassGroup) (points : Nat) : Option Nat :=
  if history.verifiedApplicableVersion then some
    (match classes with
    | .classesOneToFive => indexedRateCents false points
    | .motorcycle => indexedRateCents true points
    | .combined => indexedRateCents false points + indexedRateCents true (min points 3))
  else none

/-- Section 15. Percentage of the annual motorcycle contribution, in basis points. -/
def motorcycleMonthBasisPoints : Nat → Option Nat
  | 1 => some 66
  | 2 | 3 => some 67
  | 4 | 10 => some 800
  | 5 | 6 | 7 | 8 | 9 => some 1600
  | 11 | 12 => some 100
  | _ => none

/-- Sections 14–16 and 24–26. Include each month touched by the period in order,
including partial months, with the final month excluded here. Use the applicable
annual contributions as inputs. The combined-group motorcycle input must already
reflect the three-point cap. Result is in 1/30,000 cent units before rounding. -/
def proratedLicenceContribution (history : HistoricalContext)
    (classes : LicenceClassGroup) (regularAnnualCents motorcycleAnnualCents : Nat)
    (monthsIncludingLast : List Nat) : Option Nat := do
  if !history.verifiedApplicableVersion || monthsIncludingLast.isEmpty then none else
    let months := monthsIncludingLast.dropLast
    let regularPart := 2500 * regularAnnualCents * months.length
    match classes with
    | .classesOneToFive => some regularPart
    | .motorcycle =>
      let percentages ← months.mapM motorcycleMonthBasisPoints
      some (3 * motorcycleAnnualCents * percentages.sum)
    | .combined =>
      let percentages ← months.mapM motorcycleMonthBasisPoints
      some (regularPart + 3 * motorcycleAnnualCents * percentages.sum)

/-- Section 17. The displayed class-8-only issuance and retention amount. -/
def classEightOnlyContributionCents (history : HistoricalContext) : Option Nat :=
  if history.verifiedApplicableVersion then some 1101 else none

/-- Section 18. First licence after probationary expiry with no advance opt-out. -/
def firstLicenceContributionDue (history : HistoricalContext)
    (probationExpired unpaidByExpiry noTimelyOptOut requestedInPaymentPeriod : Prop) : Prop :=
  history.verifiedApplicableVersion = true ∧ probationExpired ∧ unpaidByExpiry ∧
    noTimelyOptOut ∧ requestedInPaymentPeriod

/-- Section 19. Among unpaid periods, the requested authorization period controls. -/
def overdueRenewalPeriod (history : HistoricalContext)
    (annualAmountUnpaid noTimelyCancellationOrNonRenewal periodWhenAuthorizationRequested : Prop) :
    Prop :=
  history.verifiedApplicableVersion = true ∧ annualAmountUnpaid ∧
    noTimelyCancellationOrNonRenewal ∧ periodWhenAuthorizationRequested

/-- Section 20. Contribution scope following cancellation or revocation. -/
def cancellationContributionPeriod (history : HistoricalContext)
    (section20Trigger partBeforeCancellationWithinAffectedAnnualPeriod : Prop) : Prop :=
  history.verifiedApplicableVersion = true ∧ section20Trigger ∧
    partBeforeCancellationWithinAffectedAnnualPeriod

/-- Sections 21 and 22. When the suspension is lifted in-period, exclude time
covered by the suspension. Section 21 additionally requires the nonpayment trigger. -/
def unsuspendedContributionPeriod (history : HistoricalContext)
    (coveredCase liftedInRelevantAnnualPeriod partOutsideSuspension : Prop) : Prop :=
  history.verifiedApplicableVersion = true ∧ coveredCase ∧
    liftedInRelevantAnnualPeriod ∧ partOutsideSuspension

/-- Section 23. After reimbursement, the post-lifting part is charged. -/
def postRefundContributionPeriod (history : HistoricalContext)
    (reimbursed liftedInRelevantAnnualPeriod partAfterLifting : Prop) : Prop :=
  history.verifiedApplicableVersion = true ∧ reimbursed ∧
    liftedInRelevantAnnualPeriod ∧ partAfterLifting

/-- Section 27. Add the five-year surcharge to the issuance contribution. -/
def revocationSurchargeCents (history : HistoricalContext) (countUnderSection180 : Nat) :
    Option Nat :=
  if !history.verifiedApplicableVersion then none
  else match countUnderSection180 with
    | 0 => none
    | 1 => some 30034
    | 2 => some 35040
    | _ => some 40046

end QuebecLaw.AutomobileInsurance.LaterContributionScope

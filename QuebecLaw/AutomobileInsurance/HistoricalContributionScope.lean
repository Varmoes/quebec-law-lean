namespace QuebecLaw.AutomobileInsurance.HistoricalContributionScope

/-- Dates are valid Gregorian YYYYMMDD values, verified against the applicable instrument. -/
def historicalApplies (verifiedVersion : Prop) (eventDate : Nat) : Prop :=
  verifiedVersion ∧ 20120901 ≤ eventDate ∧ eventDate < 20151001

/-- Gate a calculated amount on a caller-supplied, verified historical version. -/
def historicalAmount {α : Type} (verifiedVersion : Bool) (eventDate : Nat) (amount : α) :
    Option α :=
  if verifiedVersion && decide (20120901 ≤ eventDate ∧ eventDate < 20151001)
  then some amount
  else none

inductive DefinitionSource where
  | registrationRegulation
  | highwaySafetyCode

/-- Section 1. The two groups of defined terms incorporate different instruments. -/
def definitionSource (listedInRegistrationGroup : Bool) : DefinitionSource :=
  if listedInRegistrationGroup then .registrationRegulation else .highwaySafetyCode

/-- Section 2. Selected annual-retention category, in kilograms. -/
def personalVehicleCategory (motorHome personalPassengerVehicleOfNaturalPerson : Prop)
    (netMassKg : Nat) : Prop :=
  (motorHome ∧ netMassKg ≤ 3000) ∨ personalPassengerVehicleOfNaturalPerson

/-- Section 3. Trailer exemption concerns annual retention, not first registration. -/
def annualRetentionExempt (trailer registrationSections139To142 : Prop) : Prop :=
  trailer ∨ registrationSections139To142

/-- Section 5. Exact monthly cents as a numerator over denominator 12. -/
def monthlyVehicleContribution (annualCents : Nat) : Nat × Nat := (annualCents, 12)

/-- Sections 4, 9 and 10. Apply the imported rule with substituted annual and monthly amounts. -/
def withContributionBases {α : Type} (registrationRule : Nat → (Nat × Nat) → α)
    (annualCents : Nat) : α :=
  registrationRule annualCents (monthlyVehicleContribution annualCents)

def trailerRegistrationCents : Nat := 1248
def section26TemporaryRegistrationCents : Nat := 384
def otherSpecifiedTemporaryRegistrationCents : Nat := 192

/-- Section 11. Eligible classes for the ordinary annual licence contribution. -/
def ordinaryLicenceContributionApplies (section93Point1Licence onlyClass6DOr8 : Prop) : Prop :=
  section93Point1Licence ∧ ¬ onlyClass6DOr8

/-- Sections 12 and 22. Exact cents using denominator 120000 for common aggregation. -/
def classOneToFiveScaledCents (annualCents inclusiveMonthCount : Nat) : Nat :=
  annualCents * (inclusiveMonthCount - 1) * 10000

inductive Month where
  | jan | feb | mar | apr | may | jun | jul | aug | sep | oct | nov | dec

/-- Sections 13 and 23. Percentages represented in basis points. -/
def motorcycleMonthBasisPoints : Month → Nat
  | .jan => 66
  | .feb | .mar => 67
  | .apr | .oct => 800
  | .may | .jun | .jul | .aug | .sep => 1600
  | .nov | .dec => 100

def motorcycleScaledCents (annualCents : Nat) (monthsChronological : List Month) : Nat :=
  let chargedMonths := monthsChronological.take (monthsChronological.length - 1)
  let totalBasisPoints := chargedMonths.foldl (fun total month => total + motorcycleMonthBasisPoints month) 0
  annualCents * totalBasisPoints * 12

/-- Sections 14 and 24. Only the motorcycle component caps demerit points at three. -/
def combinedLicenceScaledCents (regularAnnualCents : Nat) (motorcycleAnnualForPoints : Nat → Nat)
    (demeritPoints : Nat) (monthsChronological : List Month) : Nat :=
  classOneToFiveScaledCents regularAnnualCents monthsChronological.length +
    motorcycleScaledCents (motorcycleAnnualForPoints (min 3 demeritPoints)) monthsChronological

def classEightContributionCents : Nat := 1056

/-- Section 16. On first issue after expiry, the unpaid contribution becomes payable. -/
def firstLicenceContributionDue (probationaryExpired unpaid noTimelyOptOut
    seeksFirstLicenceInPeriod : Prop) : Prop :=
  probationaryExpired ∧ unpaid ∧ noTimelyOptOut ∧ seeksFirstLicenceInPeriod

/-- Sections 17–19. Common precondition for overdue annual contribution cases. -/
def overdueRenewal (unpaidAtDueDate noCancellationRequest noNonrenewalNotice : Prop) : Prop :=
  unpaidAtDueDate ∧ noCancellationRequest ∧ noNonrenewalNotice

def reauthorizationContributionDue (overdue reauthorizationSought : Prop) : Prop :=
  overdue ∧ reauthorizationSought

def preCancellationContributionDue (overdue cancellationOrRevocationInPeriod
    cancelledNowOrNewLicenceIssuedInPeriod : Prop) : Prop :=
  overdue ∧ cancellationOrRevocationInPeriod ∧ cancelledNowOrNewLicenceIssuedInPeriod

def unsuspendedContributionDueAfterLift (overdue suspendedPartOfPeriod liftedInPeriod : Prop) :
    Prop :=
  overdue ∧ suspendedPartOfPeriod ∧ liftedInPeriod

/-- Section 20. A suspension in the payment period exempts only its covered interval. -/
def suspendedIntervalExempt (suspendedDuringPaymentPeriod intervalWithinSuspension : Prop) :
    Prop :=
  suspendedDuringPaymentPeriod ∧ intervalWithinSuspension

/-- Section 21. After reimbursement, a lift during the period triggers only the remainder. -/
def postSuspensionContributionDue (refunded suspendedPartOfPeriod liftedInPeriod
    intervalAfterSuspension : Prop) : Prop :=
  refunded ∧ suspendedPartOfPeriod ∧ liftedInPeriod ∧ intervalAfterSuspension

/-- Section 25. Add the verified surcharge-table amount to the issuance contribution. -/
def postRevocationCombinedScaledCents (issueScaledCents surchargeCents : Nat) : Nat :=
  issueScaledCents + surchargeCents * 120000

/-- Section 26. The credit consists only of contributions attributable to full months. -/
def revocationCreditAvailable (priorLicenceRevoked entitledButDidNotSeekRefund
    newLicenceIssuedWithinThreeYears : Prop) : Prop :=
  priorLicenceRevoked ∧ entitledButDidNotSeekRefund ∧ newLicenceIssuedWithinThreeYears

/-- Section 27. Archived adjusted or published cents for the two classified routes. -/
def learnerLicenceCents (year : Nat) (firstIssue bothClassGroups : Bool) : Option Nat :=
  match year, firstIssue, bothClassGroups with
  | 2012, true, false => some 3211
  | 2012, true, true => some 6422
  | 2012, false, false => some 2110
  | 2012, false, true => some 4311
  | 2013, true, false => some 3392
  | 2013, true, true => some 6784
  | 2013, false, false => some 2261
  | 2013, false, true => some 4522
  | 2014, true, false => some 3423
  | 2014, true, true => some 6845
  | 2014, false, false => some 2281
  | 2014, false, true => some 4563
  | 2015, true, false => some 3478
  | 2015, true, true => some 6955
  | 2015, false, false => some 2317
  | 2015, false, true => some 4636
  | _, _, _ => none

end QuebecLaw.AutomobileInsurance.HistoricalContributionScope

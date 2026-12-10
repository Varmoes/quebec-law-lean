namespace QuebecLaw.EnvironmentQuality.Provisions541To585

/-- Q-2, s. 115.1. Authority to address existing or likely releases based on necessity. -/
def ministerialResponseGrounds (actualOrLikelyContaminantRelease ministerConsidersNecessaryToAvertOrDiminishAdverseEffects : Prop) : Prop :=
  actualOrLikelyContaminantRelease ∧ ministerConsidersNecessaryToAvertOrDiminishAdverseEffects

/-- Q-2, s. 115.2. Scope of delegation and ninety-day validity cap. -/
def delegatedOrderWithinPower (daysValid : Nat) (ministerDesignatedIssuer orderUnder114FirstParagraphSubparagraph1 : Prop) : Prop :=
  ministerDesignatedIssuer ∧ orderUnder114FirstParagraphSubparagraph1 ∧ daysValid ≤ 90

/-- Q-2, s. 115.3.1. Restoration plan orders for covered operations begun before cutoff. -/
def quarryRestorationOrderGrounds (coveredQuarryOrSandPit beganBeforeAugust17_1977 : Prop) : Prop :=
  coveredQuarryOrSandPit ∧ beganBeforeAugust17_1977

/-- Q-2, s. 115.4. Reasons, service and later effective date if specified. -/
def orderEffective (reasonsStated notifiedToOffender anyLaterDateReached : Prop) : Prop :=
  reasonsStated ∧ notifiedToOffender ∧ anyLaterDateReached

/-- Q-2, s. 115.4.1. Prior notice and fifteen-day minimum for observations. -/
def priorOrderNoticeComplies (daysAllowed : Nat) (notifiedAdministrativeJusticeNotice : Prop) : Prop :=
  notifiedAdministrativeJusticeNotice ∧ 15 ≤ daysAllowed

/-- Q-2, s. 115.4.2. Two routes to issuing an order before ordinary prior notice. -/
def urgentOrderPriorNoticeException (urgent preventsSeriousOrIrreparableHarm : Prop) : Prop :=
  urgent ∨ preventsSeriousOrIrreparableHarm

/-- Q-2, s. 115.4.3. Registered order binding subsequently registered owner. -/
def orderBindsLaterAcquirer (orderIssuedToOwner registeredAgainstImmovable acquirerTitleSubsequentlyRegistered : Prop) : Prop :=
  orderIssuedToOwner ∧ registeredAgainstImmovable ∧ acquirerTitleSubsequentlyRegistered

/-- Q-2, s. 115.4.4. Two heads of prior claims on immovables. -/
def costsConstitutePriorClaim (costsFromEnforcingNoncompliedOrderUnder113 amountsUnder115_0_1Or115_1 : Prop) : Prop :=
  costsFromEnforcingNoncompliedOrderUnder113 ∨ amountsUnder115_0_1Or115_1

/-- Q-2, s. 115.4.5. Order after investigation requiring exercise of a relevant municipal power. -/
def municipalityExerciseOrderGrounds (investigationCompleted municipalPowerWithinListedPurposes : Prop) : Prop :=
  investigationCompleted ∧ municipalPowerWithinListedPurposes

/-- Q-2, s. 115.4.6. Consultation prerequisite when order entails municipal expenses. -/
def municipalExpenseOrderConsultationRequired (orderEntailsMunicipalExpenditures : Prop) : Prop :=
  orderEntailsMunicipalExpenditures

/-- Q-2, s. 115.23. Penalty amounts for specified reporting, records and publication violations. -/
def administrativeReportingPenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 250 else 1000

/-- Q-2, s. 115.24. Penalty amounts for specified approval terms, plans, guarantees and registration violations. -/
def administrativeCompliancePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 500 else 2500

/-- Q-2, s. 115.25. Penalty amounts for specified notification and authorization violations. -/
def administrativeAuthorizationPenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 1000 else 5000

/-- Q-2, s. 115.26. Penalty amounts for specified unlawful release and response violations. -/
def administrativeReleasePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 2000 else 10000

/-- Q-2, s. 115.27. Reference to M-11.6 Chapter III for imposition process. -/
def enforcementActPenaltyProcessApplies (failureUnderActOrRegulations monetaryAdministrativePenalty : Prop) : Prop :=
  failureUnderActOrRegulations ∧ monetaryAdministrativePenalty

/-- Q-2, s. 115.27.1. Regulatory exception to the M-11.6 ceiling. -/
def regulatoryPenaltyMayExceedGeneralMaximum (regulationMadeUnder46_15Paragraph2 : Prop) : Prop :=
  regulationMadeUnder46_15Paragraph2

/-- Q-2, s. 115.28. Jurisdiction and prohibition on duplicating specified ministerial penalty. -/
def municipalPenaltyAuthority (regulationEnforceableByMunicipality violationQualifies municipalityDesignated occurredOnItsTerritory duplicateMinisterialPenalty : Prop) : Prop :=
  regulationEnforceableByMunicipality ∧ violationQualifies ∧ municipalityDesignated ∧ occurredOnItsTerritory ∧ ¬ duplicateMinisterialPenalty

/-- Q-2, s. 115.29. Fine ranges for offences in section 115.29. -/
def reportingOffenceFineRange (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (1000, 100000) else (3000, 600000)

/-- Q-2, s. 115.30. Selected offence grounds involving listed provisions and authorization requirements. -/
def operationalOffenceSelectedGround (listedProvisionContravened specifiedAuthorizationRequirementBreached : Prop) : Prop :=
  listedProvisionContravened ∨ specifiedAuthorizationRequirementBreached

/-- Q-2, s. 115.31. Selected offence grounds on statutory duties and prompt notification. -/
def priorAuthorizationOffenceSelectedGround (listedProvisionContravened failureToNotifyAccidentalReleaseWithoutDelay : Prop) : Prop :=
  listedProvisionContravened ∨ failureToNotifyAccidentalReleaseWithoutDelay

/-- Q-2, s. 115.32. Selected listed-provision and order offences. -/
def seriousEnvironmentalOffenceSelectedGround (listedProvisionContravened ministerialOrderBreached : Prop) : Prop :=
  listedProvisionContravened ∨ ministerialOrderBreached

/-- Q-2, s. 115.33. Enhanced maximum on serious human-health or environmental harm. -/
def enhancedMaximumApplies (offenceUnder115_29Through115_31 sufficientlySeriousHarm : Prop) : Prop :=
  offenceUnder115_29Through115_31 ∧ sufficientlySeriousHarm

/-- Q-2, s. 115.33.1. Tenfold minimum fine for qualifying non-natural persons. -/
def corporateMinimumMultiplied (baseMinimum : Nat) : Nat :=
  10 * baseMinimum

end QuebecLaw.EnvironmentQuality.Provisions541To585

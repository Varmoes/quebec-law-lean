namespace QuebecLaw.MunicipalRemuneration.Provisions037To072

/-- T-11.001, s. 25.1. -/
def executiveOrBoroughAuthorizationExemptionGate
    (executiveMemberOrBoroughChair officialDuty bylawGrantsExemption : Prop) (annualLimitInDollars : Nat) : Prop :=
  executiveMemberOrBoroughChair ∧
    officialDuty ∧ bylawGrantsExemption ∧ annualLimitInDollars ≤ 1500

/-- T-11.001, s. 26. -/
def actualMunicipalExpenseReimbursementGate
    (councilMember officialDuty chargeableToMunicipality statementAndProperVouchers : Prop) : Prop :=
  councilMember ∧ officialDuty ∧ chargeableToMunicipality ∧ statementAndProperVouchers

/-- T-11.001, s. 27. -/
def municipalExpenseTariffReimbursementGate
    (validTariffBylaw officialDuty coveredQuebecAct notForTravelOutsideQuebec requiredStatementAndVouchers : Prop) : Prop :=
  validTariffBylaw ∧
    officialDuty ∧ coveredQuebecAct ∧ notForTravelOutsideQuebec ∧ requiredStatementAndVouchers

/-- T-11.001, s. 28. -/
def localExecutiveExpensePowerDelegationAvailable
    (localMunicipality executiveCommittee coveredSection25Or27Power : Prop) : Prop :=
  localMunicipality ∧ executiveCommittee ∧ coveredSection25Or27Power

/-- T-11.001, s. 29. -/
def remainingMunicipalExpenseAppropriation (appropriation priorReimbursements : Nat) : Nat :=
  appropriation - priorReimbursements

/-- T-11.001, s. 30. -/
def expressExpenseMaximumMayBeFixed
    (authorizedAct coveredByTariffOrBudgetClass competentCouncilOrCommittee : Prop) : Prop :=
  authorizedAct ∧ coveredByTariffOrBudgetClass ∧ competentCouncilOrCommittee

/-- T-11.001, s. 30.0.1. -/
def municipalAdvanceExcess (advance reimbursementEntitlement : Nat) : Nat :=
  advance - reimbursementEntitlement

/-- T-11.001, s. 30.0.2. -/
def trainingOrExternalRepresentationExpenseRegimeApplies
    (qualifyingExternalRepresentation relevantInformationOrTrainingEvent : Prop) : Prop :=
  qualifyingExternalRepresentation ∨ relevantInformationOrTrainingEvent

/-- T-11.001, s. 30.0.3. -/
def regionalCommitteeNonCouncillorEqualTermsRequired
    (mixedRegionalCommittee nonMemberOfRegionalCouncil : Prop) : Prop :=
  mixedRegionalCommittee ∧ nonMemberOfRegionalCouncil

/-- T-11.001, s. 30.0.4. -/
def exceptionalCouncilIncomeLossCompensationAvailable
    (bylawCoversExceptionalCase lostIncomeDuringDuties approvedIndividuallyByCouncil : Prop) : Prop :=
  bylawCoversExceptionalCase ∧ lostIncomeDuringDuties ∧ approvedIndividuallyByCouncil

/-- T-11.001, s. 30.0.5. -/
def incomeLossCompensationDeemedEmploymentCondition
    (section30point0point4Compensation paidDuringTerm requestedDiscussedOrVotedDuringTerm : Prop) : Prop :=
  section30point0point4Compensation ∧ (paidDuringTerm ∨ requestedDiscussedOrVotedDuringTerm)

/-- T-11.001, s. 30.1. -/
def ordinarySeveranceAllowanceEligibility
    (ceasedLocalCouncilMembership exceptionsDoNotApply : Prop) (creditedYears : Nat) : Prop :=
  ceasedLocalCouncilMembership ∧ exceptionsDoNotApply ∧ 2 ≤ creditedYears

/-- T-11.001, s. 31. -/
def ordinaryCouncilMemberTransitionAllowanceGate
    (localCouncilMembershipEnded adoptedTransitionBylaw exceptionsDoNotApply : Prop) (population priorServiceMonths : Nat) : Prop :=
  localCouncilMembershipEnded ∧
    adoptedTransitionBylaw ∧ exceptionsDoNotApply ∧ 20000 ≤ population ∧ 24 ≤ priorServiceMonths

/-- T-11.001, s. 31.0.1. -/
def resignationAllowanceApplicationGate
    (seriousFamilyMatter majorHealthIssueInCoveredFamily requestToCommission : Prop) (daysAfterResignation : Nat) : Prop :=
  (seriousFamilyMatter ∨ majorHealthIssueInCoveredFamily) ∧
    requestToCommission ∧ daysAfterResignation ≤ 30

/-- T-11.001, s. 31.0.2. -/
def resignationIncomeStatementTimely
    (favourableDecision qualifyingIncomeOrBenefits statementFiledWithMunicipality : Prop) (daysAfterReferencePeriod : Nat) : Prop :=
  (favourableDecision ∧
    qualifyingIncomeOrBenefits) → statementFiledWithMunicipality ∧ daysAfterReferencePeriod ≤ 60

/-- T-11.001, s. 31.0.3. -/
def fullAllowanceBylawIncomeShareGate
    (bylawProvides favourableCommissionDecision commissionSatisfied : Prop) (municipalRemuneration totalIncome : Nat) : Prop :=
  bylawProvides ∧
    favourableCommissionDecision ∧ commissionSatisfied ∧ 0 < totalIncome ∧ totalIncome < 5 * municipalRemuneration

/-- T-11.001, s. 31.0.4. -/
def nonattendanceEndTreatedAsResignation
    (termEndsUnderElectionsSection317 becauseOfNonattendance : Prop) : Prop :=
  termEndsUnderElectionsSection317 ∧ becauseOfNonattendance

/-- T-11.001, s. 31.1. -/
def allowanceMembershipContinuesAfterExpiry
    (reelectedImmediatelyBeforeExpiry timelyOath : Prop) : Prop :=
  reelectedImmediatelyBeforeExpiry ∧ timelyOath

/-- T-11.001, s. 31.1.0.1. -/
def allowancePaymentSuspensionRequired
    (termEnded qualifyingDisqualificationApplicationPending qualifyingChargesPending : Prop) : Prop :=
  termEnded ∧ (qualifyingDisqualificationApplicationPending ∨ qualifyingChargesPending)

/-- T-11.001, s. 31.1.1. -/
def allowancePaymentProhibited
    (termEndsUnderSection318Or319 disqualified ousted electionVoid : Prop) : Prop :=
  termEndsUnderSection318Or319 ∧ (disqualified ∨ ousted ∨ electionVoid)

/-- T-11.001, s. 31.1.2. -/
def allowanceRepaymentOnLaterDisqualificationRequired
    (allowanceAlreadyReceived finalDisqualification actInDutiesOfPayingMunicipality : Prop) : Prop :=
  allowanceAlreadyReceived ∧ finalDisqualification ∧ actInDutiesOfPayingMunicipality

/-- T-11.001, s. 31.2. -/
def formerMunicipalityClassification
    (coveredAmalgamationOrTotalAnnexation priorTerritorialJurisdiction : Prop) : Prop :=
  coveredAmalgamationOrTotalAnnexation ∧ priorTerritorialJurisdiction

/-- T-11.001, s. 31.3. -/
def compensationProgramDelaysCessation
    (eligibleHistoricalProgram programPeriodHasEnded : Prop) : Prop :=
  eligibleHistoricalProgram ∧ ¬ programPeriodHasEnded

/-- T-11.001, s. 31.4. -/
def formerMunicipalityAllowanceDeferred
    (formerlyOnPriorCouncil nowOnNewCouncil entitlementFromFormerService : Prop) : Prop :=
  formerlyOnPriorCouncil ∧ nowOnNewCouncil ∧ entitlementFromFormerService

/-- T-11.001, s. 31.5. -/
def combinedMunicipalityAllowanceWithinNewCap
    (newAllowance formerAllowancePortion newMunicipalMaximum : Nat) : Prop :=
  newAllowance + formerAllowancePortion ≤ newMunicipalMaximum

/-- T-11.001, s. 31.5.1. -/
def municipalResearchAppropriationFloorMet
    (isMontreal : Bool) (appropriation otherNonPowerAppropriations otherPowerAppropriations : Nat) : Prop :=
  2 * (if isMontreal then 3000 else 1500) * appropriation ≥ 2 * otherNonPowerAppropriations + otherPowerAppropriations

/-- T-11.001, s. 31.5.2. -/
def boroughMunicipalityResearchShareCount (cityCouncillors boroughCouncillors : Nat) : Nat :=
  2 * cityCouncillors + boroughCouncillors

/-- T-11.001, s. 31.5.3. -/
def montrealAgglomerationResearchAppropriationFloorMet
    (appropriation otherAppropriations : Nat) : Prop :=
  otherAppropriations ≤ 6000 * appropriation

/-- T-11.001, s. 31.5.4. -/
def byElectionResearchReimbursementFraction (ordinaryMaximum fullMonthsRemaining : Nat) : Nat × Nat :=
  (ordinaryMaximum * fullMonthsRemaining, 12)

/-- T-11.001, s. 31.5.5. -/
def researchReimbursementVoucherGate
    (applicationIncludesVouchers councilContentRulesSatisfied ministerialContentRulesSatisfied : Prop) : Prop :=
  applicationIncludesVouchers ∧ councilContentRulesSatisfied ∧ ministerialContentRulesSatisfied

/-- T-11.001, s. 31.5.5.1. -/
def researchReimbursementAdvanceExcess (advance entitlement : Nat) : Nat :=
  advance - entitlement

/-- T-11.001, s. 31.5.6. -/
def researchRegimeReappliesAtPopulationThreshold (population : Nat) : Prop :=
  20000 ≤ population

end QuebecLaw.MunicipalRemuneration.Provisions037To072

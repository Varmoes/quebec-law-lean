namespace QuebecLaw.DamSafety.Provisions037To072

/-- S-3.1.01, s. 32. -/
def environmentalEnforcementInspectionChapterApplies
    (inspectionInvestigationOrExecutionNotice forDamSafetyActOrRegulations : Prop) : Prop :=
  inspectionInvestigationOrExecutionNotice ∧ forDamSafetyActOrRegulations

/-- S-3.1.01, s. 33. -/
def ministerMayRequireSafetyAssessmentInformation (forAssessingDamSafety : Prop) : Prop :=
  forAssessingDamSafety

/-- S-3.1.01, s. 33.1. -/
def ministerMayOrderComplianceRemedy
    (violatesActOrRegulations violatesAuthorizationApprovalOrderOrSafetyProgram : Prop) : Prop :=
  violatesActOrRegulations ∨ violatesAuthorizationApprovalOrderOrSafetyProgram

/-- S-3.1.01, s. 34. -/
def ministerMayOrderSafetyRemedy
    (ministerConsidersSafetyOfPersonsOrPropertyInsufficientlyEnsured : Prop) : Prop :=
  ministerConsidersSafetyOfPersonsOrPropertyInsufficientlyEnsured

/-- S-3.1.01, s. 34.1. -/
def orderPriorNoticeOrUrgencyGate
    (notifiedUnderAdministrativeJusticeAct urgencyOrPreventionOfSeriousOrIrreparableHarm : Prop) (submissionDays : Nat) : Prop :=
  (notifiedUnderAdministrativeJusticeAct ∧
    15 ≤ submissionDays) ∨ urgencyOrPreventionOfSeriousOrIrreparableHarm

/-- S-3.1.01, s. 34.2. -/
def ministerialOrderContestTimely (daysAfterOrderNotification : Nat) : Prop :=
  daysAfterOrderNotification ≤ 30

/-- S-3.1.01, s. 34.3. -/
def delegatedInitialSafetyOrderGate
    (ministerDesignated delegateConsidersRiskOfSeriousOrIrreparableHarm : Prop) (demolitionOrFollowup : Bool) (validDays : Nat) : Prop :=
  ministerDesignated ∧
    delegateConsidersRiskOfSeriousOrIrreparableHarm ∧ demolitionOrFollowup = false ∧ validDays ≤ 90

/-- S-3.1.01, s. 34.4. -/
def orderIssuanceCostClaimSuspended
    (tribunalContestPendingAsToCostSuspension : Prop) (orderConfirmedInWholeOrPart : Bool) : Prop :=
  tribunalContestPendingAsToCostSuspension ∧ orderConfirmedInWholeOrPart = false

/-- S-3.1.01, s. 34.5. -/
def ministerMayArrangeRemedyAtOwnersExpense (orderNotCompliedWith : Prop) : Prop :=
  orderNotCompliedWith

/-- S-3.1.01, s. 34.6. -/
def orderRegisterPublicationDuty
    (registerContainsOrdersAndPriorNotices publiclyAvailableOnDepartmentWebsite : Prop) : Prop :=
  registerContainsOrdersAndPriorNotices ∧ publiclyAvailableOnDepartmentWebsite

/-- S-3.1.01, s. 35. -/
def courtApplicationWhereOwnerUnavailable
    (damLikelyCompromisesSafetyOfPersonsOrProperty ownerUnknownUnlocatableOrUnascertainable : Prop) : Prop :=
  damLikelyCompromisesSafetyOfPersonsOrProperty ∧ ownerUnknownUnlocatableOrUnascertainable

/-- S-3.1.01, s. 35.1. -/
def adverseAuthorizationGround
    (statutoryOrRegulatoryNoncompliance falseOrMisleadingStatementsToMinister : Prop) : Prop :=
  statutoryOrRegulatoryNoncompliance ∨ falseOrMisleadingStatementsToMinister

/-- S-3.1.01, s. 35.2. -/
def ministerMayActOnApprovalForSafety (purposeIsToEnsureDamSafety : Prop) : Prop :=
  purposeIsToEnsureDamSafety

/-- S-3.1.01, s. 35.3. -/
def approvalPriorNoticeOrExceptionalDecisionGate
    (notifiedUnderAdministrativeJusticeAct sectionThirtyFiveTwoUrgencyOrHarmGround : Prop) (submissionDays : Nat) : Prop :=
  (notifiedUnderAdministrativeJusticeAct ∧
    15 ≤ submissionDays) ∨ sectionThirtyFiveTwoUrgencyOrHarmGround

/-- S-3.1.01, s. 35.4. -/
def authorizationDecisionContestTimely
    (coveredDecisionOrTransferOpposition : Prop) (daysAfterNotification : Nat) : Prop :=
  coveredDecisionOrTransferOpposition ∧ daysAfterNotification ≤ 30

/-- S-3.1.01, s. 35.5. -/
def section355AdministrativePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 250 else 1000

/-- S-3.1.01, s. 35.6. -/
def section356AdministrativePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 500 else 2500

/-- S-3.1.01, s. 35.7. -/
def section357AdministrativePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 750 else 3500

/-- S-3.1.01, s. 35.8. -/
def section358AdministrativePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 1000 else 5000

/-- S-3.1.01, s. 35.9. -/
def section359AdministrativePenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 2000 else 10000

/-- S-3.1.01, s. 35.10. -/
def administrativePenaltyEnforcementChapterApplies
    (administrativePenaltyUnderActOrRegulations : Prop) : Prop :=
  administrativePenaltyUnderActOrRegulations

/-- S-3.1.01, s. 36. -/
def governmentDamSafetyRegulatoryAuthorityScope (subjectEnumeratedBySectionThirtySix : Prop) : Prop :=
  subjectEnumeratedBySectionThirtySix

/-- S-3.1.01, s. 37. -/
def damSafetyRegulationMayVaryByClass (damClassOrOtherStatutoryParameter : Prop) : Prop :=
  damClassOrOtherStatutoryParameter

/-- S-3.1.01, s. 38. -/
def section38FineWithinBaseRange (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 1000 ≤ dollars ∧ dollars ≤ 100000 else 3000 ≤ dollars ∧ dollars ≤ 600000

/-- S-3.1.01, s. 39. -/
def section39FineWithinBaseRange (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 2500 ≤ dollars ∧ dollars ≤ 250000 else 7500 ≤ dollars ∧ dollars ≤ 1500000

/-- S-3.1.01, s. 40. -/
def section40FineWithinBaseRange (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 4000 ≤ dollars ∧ dollars ≤ 250000 else 12000 ≤ dollars ∧ dollars ≤ 1500000

/-- S-3.1.01, s. 41. -/
def section41FineWithinBaseRange (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 5000 ≤ dollars ∧ dollars ≤ 500000 else 15000 ≤ dollars ∧ dollars ≤ 3000000

/-- S-3.1.01, s. 42. -/
def section42FineWithinBaseRange (naturalPerson : Bool) (dollars : Nat) : Prop :=
  if naturalPerson then 10000 ≤ dollars ∧
    dollars ≤ 1000000 else 30000 ≤ dollars ∧ dollars ≤ 6000000

/-- S-3.1.01, s. 43. -/
def maximumSectionFortyTwoPenaltiesApply
    (offenceUnderSectionThirtyEightThroughFortyTwo harmsSafetyOfPersonsOrPropertySeriouslyEnough : Prop) : Prop :=
  offenceUnderSectionThirtyEightThroughFortyTwo ∧ harmsSafetyOfPersonsOrPropertySeriouslyEnough

/-- S-3.1.01, s. 44. -/
def environmentalPenalEnforcementChapterApplies
    (damSafetyPenalChapterOrRegulatoryOffence : Prop) : Prop :=
  damSafetyPenalChapterOrRegulatoryOffence

/-- S-3.1.01, s. 46. -/
def environmentalClaimEnforcementChapterApplies (claimMadeUnderDamSafetyAct : Prop) : Prop :=
  claimMadeUnderDamSafetyAct

/-- S-3.1.01, s. 47. -/
def damSafetyActPrevailsOverConflict (specialActGovernsDam inconsistentProvision : Prop) : Prop :=
  specialActGovernsDam ∧ inconsistentProvision

/-- S-3.1.01, s. 49. -/
def damSafetyAdministrationAssigned (ministerNamedInSectionFortyNine : Prop) : Prop :=
  ministerNamedInSectionFortyNine

end QuebecLaw.DamSafety.Provisions037To072

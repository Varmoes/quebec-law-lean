namespace QuebecLaw.NaturalHeritage.Provisions109To161

/-- C-61.01 s. 69.1. Thirty-day administrative order, protected setting and opinion of threat. -/
def naturalHeritageThreatOrderCore (effectiveDays : Nat) (qualifyingAreaOrSetting
    ministerOfOpinionOfRealOrApprehendedIrreversibleDegradation permittedOrderType : Prop) : Prop :=
  qualifyingAreaOrSetting ∧ ministerOfOpinionOfRealOrApprehendedIrreversibleDegradation ∧
    permittedOrderType ∧ effectiveDays ≤ 30

/-- C-61.01 s. 69.2. Ministerial application notification and judicial waiver. -/
def naturalHeritageMinisterialApplicationNoticeComplies (notifiedPersonsConcerned
    judicialWaiverDueToRiskFromDelay : Prop) : Prop :=
  notifiedPersonsConcerned ∨ judicialWaiverDueToRiskFromDelay

/-- C-61.01 s. 69.3. Cost claim and suspension pending confirmation. -/
def naturalHeritageOrderCostClaimNotSuspended (personSubjectToOrder contestedBeforeSuperiorCourt
    courtConfirmedAllOrPart : Prop) : Prop :=
  personSubjectToOrder ∧ (¬ contestedBeforeSuperiorCourt ∨ courtConfirmedAllOrPart)

/-- C-61.01 s. 69.4. Ministerial enforcement at offender expense. -/
def naturalHeritageOrderEnforcementAtOffenderExpensePermitted (orderNotCompliedWith : Prop) : Prop :=
  orderNotCompliedWith

/-- C-61.01 s. 69.15. Three administrative grounds and separate 250/1,000 amount rule. -/
def naturalHeritageReportingPenaltyGround (naturalPerson failedRequiredTimelyTransmission
    failedOrderedNoticePost unauthorizedEcologicalReservePresence : Prop) : Prop :=
  failedRequiredTimelyTransmission ∨ failedOrderedNoticePost ∨ (naturalPerson ∧
    unauthorizedEcologicalReservePresence)

/-- C-61.01 s. 69.16. Administrative ground and separate 500/2,500 amount rule. -/
def naturalHeritageConditionPenaltyGround (failedConditionOfApplicableMinisterialAuthorization : Prop) :
    Prop :=
  failedConditionOfApplicableMinisterialAuthorization

/-- C-61.01 s. 69.17. Administrative grounds and separate 1,000/5,000 amount rule. -/
def naturalHeritageAuthorizationPenaltyGround (activityWithoutPriorRequiredAuthorization
    erroneousInformationOrIncompleteDocumentForAct : Prop) : Prop :=
  activityWithoutPriorRequiredAuthorization ∨ erroneousInformationOrIncompleteDocumentForAct

/-- C-61.01 s. 69.18. Administrative grounds and separate 2,000/10,000 amount rule. -/
def naturalHeritageProtectionPenaltyGround (prohibitedActivityInCoveredArea
    damageToCoveredSettingOrItsProperty noncomplianceWithOrder : Prop) : Prop :=
  prohibitedActivityInCoveredArea ∨ damageToCoveredSettingOrItsProperty ∨ noncomplianceWithOrder

/-- C-61.01 s. 69.19. Application of M-11.6 Chapter III. -/
def environmentalEnforcementChapterIIIReferenced (imposingMonetaryAdministrativePenalty
    forFailureToComplyWithActOrRegulations : Prop) : Prop :=
  imposingMonetaryAdministrativePenalty ∧ forFailureToComplyWithActOrRegulations

/-- C-61.01 s. 70. Three offence grounds and separate fine range. -/
def naturalHeritageReportingOffenceGround (naturalPerson refusesOrNeglectsRequiredTimelyTransmission
    refusesOrNeglectsOrderedNoticePost ecologicalReservePresenceInContraventionOfAct : Prop) : Prop :=
  refusesOrNeglectsRequiredTimelyTransmission ∨ refusesOrNeglectsOrderedNoticePost ∨ (naturalPerson ∧
    ecologicalReservePresenceInContraventionOfAct)

/-- C-61.01 s. 71. Offence ground and separate fine range. -/
def naturalHeritageConditionOffenceGround (failedConditionOfApplicableMinisterialAuthorization : Prop) :
    Prop :=
  failedConditionOfApplicableMinisterialAuthorization

/-- C-61.01 s. 72. Offence grounds and separate fine range. -/
def naturalHeritageAuthorizationOffenceGround (activityWithoutRequiredAuthorization
    falseOrMisleadingInformationForAct : Prop) : Prop :=
  activityWithoutRequiredAuthorization ∨ falseOrMisleadingInformationForAct

/-- C-61.01 s. 73. Offence grounds and separate fine range. -/
def naturalHeritageProtectionOffenceGround (prohibitedActivityInCoveredArea
    damageToCoveredSettingOrItsProperty noncomplianceWithOrder hindersEnforcementOfActOrder : Prop) :
    Prop :=
  prohibitedActivityInCoveredArea ∨ damageToCoveredSettingOrItsProperty ∨ noncomplianceWithOrder ∨
    hindersEnforcementOfActOrder

/-- C-61.01 s. 74. Application of M-11.6 Chapter V. -/
def environmentalEnforcementChapterVReferenced (naturalHeritagePenalChapterOrRegulatoryPenalProvision :
    Prop) : Prop :=
  naturalHeritagePenalChapterOrRegulatoryPenalProvision

/-- C-61.01 s. 88. Application of M-11.6 Chapter VI. -/
def environmentalEnforcementChapterVIReferenced (ministerialClaimForAmountsOwedUnderActOrRegulations :
    Prop) : Prop :=
  ministerialClaimForAmountsOwedUnderActOrRegulations

/-- C-61.01 s. 69.1. Prior process is excused when urgent action is required or serious or
irreparable harm or damage is to be prevented. The subsequent review route remains external. -/
def naturalHeritagePersonDirectedOrderPriorProcessComplies (observationDays : Nat)
    (priorWrittenNotice urgentActionRequired preventingSeriousOrIrreparableHarm : Prop) : Prop :=
  (priorWrittenNotice ∧ 15 ≤ observationDays) ∨
    urgentActionRequired ∨ preventingSeriousOrIrreparableHarm

/-- Identifies the linked statutory administrative and penal classes without merging their grounds. -/
inductive NaturalHeritageSanctionClass
  | reporting
  | authorizationCondition
  | requiredAuthorizationOrInformation
  | protectedAreaOrOrder

/-- C-61.01 ss. 69.15–69.18. Monetary administrative penalty in dollars. -/
def naturalHeritageAdministrativePenaltyDollars (sanctionClass : NaturalHeritageSanctionClass)
    (naturalPerson : Bool) : Nat :=
  match sanctionClass, naturalPerson with
  | .reporting, true => 250
  | .reporting, false => 1000
  | .authorizationCondition, true => 500
  | .authorizationCondition, false => 2500
  | .requiredAuthorizationOrInformation, true => 1000
  | .requiredAuthorizationOrInformation, false => 5000
  | .protectedAreaOrOrder, true => 2000
  | .protectedAreaOrOrder, false => 10000

/-- C-61.01 ss. 70–73. Ordinary penal fine bounds in dollars. -/
def naturalHeritageOrdinaryFineBounds (sanctionClass : NaturalHeritageSanctionClass)
    (naturalPerson : Bool) : Nat × Nat :=
  match sanctionClass, naturalPerson with
  | .reporting, true => (1000, 100000)
  | .reporting, false => (3000, 600000)
  | .authorizationCondition, true => (2500, 250000)
  | .authorizationCondition, false => (7500, 1500000)
  | .requiredAuthorizationOrInformation, true => (5000, 500000)
  | .requiredAuthorizationOrInformation, false => (15000, 3000000)
  | .protectedAreaOrOrder, true => (10000, 1000000)
  | .protectedAreaOrOrder, false => (30000, 6000000)

end QuebecLaw.NaturalHeritage.Provisions109To161

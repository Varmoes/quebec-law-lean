namespace QuebecLaw.EnvironmentQuality.Provisions631To675

/-- Section 118.5.0.1. Register duty with commencement gate for deferred document categories. -/
def AssessmentRegisterCoversDocument
    (coveredProject listedDocument deferred commencementVerified : Prop) : Prop :=
  coveredProject ∧ listedDocument ∧ (deferred → commencementVerified)

/-- Section 118.5.3. Public access subject to A-2.1 §§28, 28.1 and 29. -/
def RegisterAccessAvailable
    (heldInCoveredRegister accessRestrictedBySpecifiedA21Rules : Prop) : Prop :=
  heldInCoveredRegister ∧ ¬ accessRestrictedBySpecifiedA21Rules

/-- Section 118.6. Eligibility and fees required for accreditation or certification. -/
def AccreditationIssuanceEligible
    (regulatoryConditionsMet feesPaid : Prop) : Prop :=
  regulatoryConditionsMet ∧ feesPaid

/-- Section 118.6.1. Government may regulate credential holder operations. -/
def CredentialOperationRulemakingAvailable
    (regulationConcernsAccreditedOrCertifiedPersonOperation : Prop) : Prop :=
  regulationConcernsAccreditedOrCertifiedPersonOperation

/-- Section 118.7. Expired credential may be renewed if conditions and fees satisfied. -/
def CredentialRenewalEligible
    (expired regulatoryRenewalConditionsMet feesPaid : Prop) : Prop :=
  expired ∧ regulatoryRenewalConditionsMet ∧ feesPaid

/-- Section 118.7.1. Combining credentials cannot impose new obligations. -/
def CredentialCombinationAvailable
    (multipleCredentials qualifyingRequestOrInitiative imposesNewObligations : Prop) : Prop :=
  multipleCredentials ∧ qualifyingRequestOrInitiative ∧ ¬ imposesNewObligations

/-- Section 118.8. Immediate notice of changed contact information. -/
def CredentialContactUpdateSatisfied
    (contactDetailsChanged immediateMinisterNotice : Prop) : Prop :=
  contactDetailsChanged → immediateMinisterNotice

/-- Section 118.9. Thirty-day deemed completion for accreditation transfer, with certification excluded. -/
def AccreditationTransferDeemedComplete
    (accreditation priorNoticeAndPrescribedDocumentsReceived timelyOppositionNoticeSent : Prop) (daysSinceReceipt : Nat) : Prop :=
  accreditation ∧ priorNoticeAndPrescribedDocumentsReceived ∧ ¬ timelyOppositionNoticeSent ∧ 30 ≤ daysSinceReceipt

/-- Section 118.10. Ministerial power to establish advisory committees. -/
def AdvisoryCommitteePowerAvailable
    (adviceOnSubmittedCredentialQuestions : Prop) : Prop :=
  adviceOnSubmittedCredentialQuestions

/-- Section 118.11. Agreement-based delegation for listed responsibilities or chapter enforcement. -/
def CredentialDelegationAvailable
    (delegationAgreement coveredCredentialResponsibilitiesOrEnforcementPower : Prop) : Prop :=
  delegationAgreement ∧ coveredCredentialResponsibilitiesOrEnforcementPower

/-- Section 118.12. Tribunal contest gate and commenced-category requirement. -/
def EnvironmentalDecisionContestationAvailable
    (coveredPerson contestableOrderOrDecision deferredCategory commencementVerified : Prop) : Prop :=
  coveredPerson ∧ contestableOrderOrDecision ∧ (deferredCategory → commencementVerified)

/-- Section 118.14. Decision notice and challenge right information. -/
def EnvironmentalDecisionNoticeSatisfied
    (section118Point12Decision decisionNotified rightToContestCommunicated : Prop) : Prop :=
  section118Point12Decision → decisionNotified ∧ rightToContestCommunicated

/-- Section 118.15. Thirty-day proceeding deadline after notification. -/
def EnvironmentalContestTimely
    (daysSinceNotification : Nat) : Prop :=
  daysSinceNotification ≤ 30

/-- Section 118.16. Stay requires Tribunal order on qualifying grounds. -/
def EnvironmentalExecutionStayAvailable
    (motionHeardByPreference tribunalMemberOrdersStay urgencyOrSeriousIrreparableHarmRisk : Prop) : Prop :=
  motionHeardByPreference ∧ tribunalMemberOrdersStay ∧ urgencyOrSeriousIrreparableHarmRisk

/-- Section 118.17. Persons and groups may intervene before Tribunal. -/
def EnvironmentalTribunalInterventionAvailable
    (personOrGroup beforeTribunal : Prop) : Prop :=
  personOrGroup ∧ beforeTribunal

/-- Section 119. M-11.6 Chapter II applies to covered enforcement actions. -/
def EnvironmentalEnforcementChapterApplies
    (inspectionInvestigationOrExecutionNotice forActOrRegulations : Prop) : Prop :=
  inspectionInvestigationOrExecutionNotice ∧ forActOrRegulations

/-- Section 120. M-11.6 section 5 inspection powers attach under statutory conditions. -/
def MunicipalInspectorPowersApply
    (municipalityRequiredToApplyRegulation dulyAuthorizedInspector actionForRegulation : Prop) : Prop :=
  municipalityRequiredToApplyRegulation ∧ dulyAuthorizedInspector ∧ actionForRegulation

/-- Section 122.2. Issuing authority may suspend or cancel on holder application. -/
def VoluntaryAuthorizationSuspensionOrCancellationAvailable
    (holderApplied issuingAuthorityActs : Prop) : Prop :=
  holderApplied ∧ issuingAuthorityActs

/-- Section 123.1. Covered authorization holders must comply with authorization terms. -/
def AuthorizationComplianceSatisfied
    (authorizationIssuedSinceDecember21_1972 applicableStandardsRestrictionsAndTermsMet : Prop) : Prop :=
  authorizationIssuedSinceDecember21_1972 → applicableStandardsRestrictionsAndTermsMet

/-- Section 123.2. Covered water tax or rate decision remains executory pending Tribunal or final court decision. -/
def CoveredWaterDecisionRemainsExecutory
    (coveredDecision renderedOnOrAfterDecember21_1972 tribunalOrFinalCourtDecisionRendered : Prop) : Prop :=
  coveredDecision ∧ renderedOnOrAfterDecember21_1972 ∧ ¬ tribunalOrFinalCourtDecisionRendered

/-- Section 123.3. Environmental minister exercises specified legacy health powers. -/
def MinisterExercisesLegacyHealthPowers
    (powerVestedInCoveredLegacyAuthorityUnderSpecifiedLaw : Prop) : Prop :=
  powerVestedInCoveredLegacyAuthorityUnderSpecifiedLaw

end QuebecLaw.EnvironmentQuality.Provisions631To675

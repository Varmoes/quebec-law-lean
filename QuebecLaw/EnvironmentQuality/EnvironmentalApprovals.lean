namespace QuebecLaw.EnvironmentQuality.EnvironmentalApprovals

/-- Q-2, s. 31.3.6. Grounds to mandate a hearing or targeted consultation. -/
def postMediationConsultationGrounds (mediationFailed concernsWarrant couldProvideUsefulNewElements : Prop) : Prop :=
  mediationFailed ∧ (concernsWarrant ∨ couldProvideUsefulNewElements)

/-- Q-2, s. 31.3.7. Bureau reporting on mandate closure and regulated deadline. -/
def bureauMandateReportComplies (mandateClosed findingsAndAnalysis deliveredToMinisterWithinRegulatoryLimit : Prop) : Prop :=
  mandateClosed ∧ findingsAndAnalysis ∧ deliveredToMinisterWithinRegulatoryLimit

/-- Q-2, s. 31.4. Additional assessment information or studies requested from proponent. -/
def ministerAssessmentRequestGrounds (asksProjectProponent considersRequestNecessaryForAssessment : Prop) : Prop :=
  asksProjectProponent ∧ considersRequestNecessaryForAssessment

/-- Q-2, s. 31.4.2. Inactivity threshold and outstanding time-limit exception. -/
def procedureTerminatesForInactivity (consecutiveDays : Nat) (documentOrInformationTimeLimitRunning : Prop) : Prop :=
  365 ≤ consecutiveDays ∧ ¬ documentOrInformationTimeLimitRunning

/-- Q-2, s. 31.5. Ordinary and early government recommendation routes. -/
def assessmentRecommendationMayBeSent (completedAnalysisAndAssessment failedSection31_4Requests : Prop) : Prop :=
  completedAnalysisAndAssessment ∨ failedSection31_4Requests

/-- Q-2, s. 31.5.1. Adverse effect triggers decision on compensation and adapted wetland rules. -/
def wetlandAssessmentRequiresCompensationDecision (projectAdverselyAffectsWetlandsOrWater : Prop) : Prop :=
  projectAdverselyAffectsWetlandsOrWater

/-- Q-2, s. 31.6. Eligibility and two assurances in declaration. -/
def complianceDeclarationComplies (governmentMadeProjectEligible meetsGovernmentAuthorizationTerms meetsApplicableRegulatoryStandards : Prop) : Prop :=
  governmentMadeProjectEligible ∧ meetsGovernmentAuthorizationTerms ∧ meetsApplicableRegulatoryStandards

/-- Q-2, s. 31.7. Amendment triggers for an already authorized project. -/
def projectChangeNeedsAmendment (possibleNewContaminantRelease possibleIncrease possibleAlteration incompatibleActivity : Prop) : Prop :=
  possibleNewContaminantRelease ∨ possibleIncrease ∨ possibleAlteration ∨ incompatibleActivity

/-- Q-2, s. 31.7.0.1. Government amendment required for validity-period change. -/
def validityChangeNeedsAmendment (holderWishesToChangeValidityPeriod : Prop) : Prop :=
  holderWishesToChangeValidityPeriod

/-- Q-2, s. 31.7.1. Three prerequisites for ministerial recommendation. -/
def disasterExemptionRecommendationGrounds (publicSecurityAdvisesNecessity repairsOrPreventsDisasterDamage ministerFindsShorterTimeNeeded : Prop) : Prop :=
  publicSecurityAdvisesNecessity ∧ repairsOrPreventsDisasterDamage ∧ ministerFindsShorterTimeNeeded

/-- Q-2, s. 31.7.2. Covered municipal disposal and public-interest urgency grounds. -/
def landfillExemptionGrounds (establishesOrEnlargesCoveredMunicipalLandfill publicInterestRequiresShorterTime : Prop) : Prop :=
  establishesOrEnlargesCoveredMunicipalLandfill ∧ publicInterestRequiresShorterTime

/-- Q-2, s. 31.7.3. Listed government decision terms bind later ministerial exercise. -/
def decisionTermBindsMinister (coveredGovernmentDecision subsequentExerciseOfStatutoryPower listedTerm : Prop) : Prop :=
  coveredGovernmentDecision ∧ subsequentExerciseOfStatutoryPower ∧ listedTerm

/-- Q-2, s. 31.7.4. Special territorial exemption on qualifying public-interest grounds. -/
def territorialExceptionGrounds (withinSection31_9Territory exceptionalPublicInterestGround : Prop) : Prop :=
  withinSection31_9Territory ∧ exceptionalPublicInterestGround

/-- Q-2, s. 31.7.5. Mandatory opposition where partial-transfer terms cannot be determined. -/
def partialTransferOppositionMandatory (partialTransfer noticeDoesNotIdentifyApplicableConditions : Prop) : Prop :=
  partialTransfer ∧ noticeDoesNotIdentifyApplicableConditions

/-- Q-2, s. 31.8. Discretion to withdraw covered information from public consultation. -/
def consultationInformationMayBeWithdrawn (inConsultation protectedInformationCategory : Prop) : Prop :=
  inConsultation ∧ protectedInformationCategory

/-- Q-2, s. 31.8.1. Authority to coordinate overlapping assessment procedures. -/
def coordinationAgreementAvailable (coveredQuebecProject subjectToOtherLegislatureAssessment competentCounterparty : Prop) : Prop :=
  coveredQuebecProject ∧ subjectToOtherLegislatureAssessment ∧ competentCounterparty

/-- Q-2, s. 31.9. Government rulemaking within listed heads and territorial scope. -/
def assessmentRuleWithinScope (governmentRegulation enumeratedStatutoryHead coveredTerritory : Prop) : Prop :=
  governmentRegulation ∧ enumeratedStatutoryHead ∧ coveredTerritory

/-- Q-2, s. 31.10. Authorization requirement for operation in designated classes. -/
def industrialEstablishmentNeedsAuthorization (operates regulatedIndustrialClass : Prop) : Prop :=
  operates ∧ regulatedIndustrialClass

/-- Q-2, s. 31.11. Additional monitoring requirements where statutory standards are insufficient. -/
def additionalMonitoringRequirementGrounds (monitoringStandardsInsufficient ministerConsidersAdditionalRequirementNecessary : Prop) : Prop :=
  monitoringStandardsInsufficient ∧ ministerConsidersAdditionalRequirementNecessary

/-- Q-2, s. 31.12. Authority to prescribe studies in an authorization. -/
def industrialStudyRequirementWithinScope (authorizationToOperate coversStatutoryStudySubject : Prop) : Prop :=
  authorizationToOperate ∧ coversStatutoryStudySubject

/-- Q-2, s. 31.13. Ordinary and extended periods for written representations on proposed approval. -/
def approvalObservationWindow (daysAfterDispatch extraDaysGranted : Nat) : Prop :=
  extraDaysGranted ≤ 15 ∧ daysAfterDispatch ≤ 15 + extraDaysGranted

/-- Q-2, s. 31.14. Written reasons at issuance when an amendment is refused. -/
def writtenReasonsDueOnIssue (requestedAmendmentRefused authorizationIssued : Prop) : Prop :=
  requestedAmendmentRefused ∧ authorizationIssued

/-- Q-2, s. 31.15. Industrial authorization content beyond section 27. -/
def industrialAuthorizationCoreContent (includesReleaseStandards accidentPreventionMeasures correctiveProgramIfRequired additionalTermsAndRegulatedItems : Prop) : Prop :=
  includesReleaseStandards ∧ accidentPreventionMeasures ∧ correctiveProgramIfRequired ∧ additionalTermsAndRegulatedItems

/-- Q-2, s. 31.16. Notification trigger for incidents that breach authorization. -/
def industrialIncidentNoticeRequired (industrialAuthorizationHolder eventContravenesAuthorization : Prop) : Prop :=
  industrialAuthorizationHolder ∧ eventContravenesAuthorization

/-- Q-2, s. 31.17. Two discretionary own-initiative amendment grounds. -/
def industrialAuthorizationAmendmentGrounds (monitoringAdjustmentNeeded newOrModifiedActivityRequiresTerms : Prop) : Prop :=
  monitoringAdjustmentNeeded ∨ newOrModifiedActivityRequiresTerms

/-- Q-2, s. 31.18. Discretionary ten-year term eligibility. -/
def extendedAuthorizationPeriodGrounds (conformityAndPerformanceSatisfactoryUnderRegulatoryCriteria : Prop) : Prop :=
  conformityAndPerformanceSatisfactoryUnderRegulatoryCriteria

/-- Q-2, s. 31.19. Imported procedural rules for renewal and amendment. -/
def renewalReviewRulesApply (renewalApplication requestedAmendmentUnder30 appliesSections31_11To31_14 appliesSections31_13To31_14 : Prop) : Prop :=
  (renewalApplication → appliesSections31_11To31_14) ∧ (requestedAmendmentUnder30 → appliesSections31_13To31_14)

/-- Q-2, s. 31.20. Notice, municipal copy and minimum access to application record. -/
def firstRenewalConsultationComplies (availableDays : Nat) (publicNotice sentMunicipalCopy requiredApplicationRecord : Prop) : Prop :=
  publicNotice ∧ sentMunicipalCopy ∧ requiredApplicationRecord ∧ 30 ≤ availableDays

/-- Q-2, s. 31.21. Amended proposal following public consultation and procedural response. -/
def laterProposalNoticeComplies (newProposalSent reasonsSent observationOpportunity : Prop) : Prop :=
  newProposalSent ∧ reasonsSent ∧ observationOpportunity

/-- Q-2, s. 31.22. Extension of first-renewal consultation rules to prescribed cases. -/
def subsequentConsultationRulesApply (casePrescribed renewalAfterFirstOrSection30Amendment : Prop) : Prop :=
  casePrescribed ∧ renewalAfterFirstOrSection30Amendment

/-- Q-2, s. 31.23. Response failure, prior notice and minimum time for observations. -/
def industrialAuthorizationMayBeSuspendedOrRevoked (holderFailedRequiredIncidentResponse prescribedPriorNotice atLeastFifteenDaysForObservations : Prop) : Prop :=
  holderFailedRequiredIncidentResponse ∧ prescribedPriorNotice ∧ atLeastFifteenDaysForObservations

/-- Q-2, s. 31.24. Cancellation by operation of law after two consecutive years. -/
def cessationCancelsOrdinaryAuthorization (consecutiveYears : Nat) : Prop :=
  2 ≤ consecutiveYears

/-- Q-2, s. 31.25. Temporal classification for first authorization of existing establishment. -/
def existingIndustrialEstablishment (operatingOnApplicableRegulationStart regulatedClass : Prop) : Prop :=
  operatingOnApplicableRegulationStart ∧ regulatedClass

/-- Q-2, s. 31.26. Order following application failure and subsequent opportunities to cure. -/
def cessationOrderCanTakeEffect (failedRequiredApplication earlierCompliantApplication minimumEffectiveDateReached : Prop) : Prop :=
  failedRequiredApplication ∧ ¬ earlierCompliantApplication ∧ minimumEffectiveDateReached

/-- Q-2, s. 31.27. Ministerial power to require residual materials plan. -/
def mayRequireResidualMaterialsPlan (applicationForCoveredExistingEstablishment materialsProducedOrOnSite : Prop) : Prop :=
  applicationForCoveredExistingEstablishment ∧ materialsProducedOrOnSite

/-- Q-2, s. 31.28. Regulatory noncompliance and written notice for corrective program. -/
def correctiveProgramCanBeRequired (noncomplianceWithRegulatedReleaseStandard writtenNotice : Prop) : Prop :=
  noncomplianceWithRegulatedReleaseStandard ∧ writtenNotice

/-- Q-2, s. 31.29. Four regulatory heads for industrial authorizations. -/
def industrialAuthorizationRegulatoryHead (setsForm setsAnnualDuties setsPaymentTerms createsCoveredExemption : Prop) : Prop :=
  setsForm ∨ setsAnnualDuties ∨ setsPaymentTerms ∨ createsCoveredExemption

end QuebecLaw.EnvironmentQuality.EnvironmentalApprovals

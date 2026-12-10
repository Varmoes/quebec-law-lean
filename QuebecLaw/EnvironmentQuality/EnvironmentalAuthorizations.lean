namespace QuebecLaw.EnvironmentQuality.EnvironmentalAuthorizations

/-- Section 19.5. Service on Attorney General required. -/
def InjunctionApplicationServiceSatisfied
    (applicationUnderDivision attorneyGeneralServed : Prop) : Prop :=
  applicationUnderDivision → attorneyGeneralServed

/-- Section 19.6. Hearing and decision by preference. -/
def InjunctionApplicationPriorityRequired
    (injunctionApplicationUnderDivision : Prop) : Prop :=
  injunctionApplicationUnderDivision

/-- Section 19.7. Exclusion from §§19.2–19.6 with exception for contrary acts. -/
def InjunctionSubdivisionExclusionApplies
    (coveredAuthorizedOrApprovedProjectPlanOrAttestation actContraryToApplicableRequirements : Prop) : Prop :=
  coveredAuthorizedOrApprovedProjectPlanOrAttestation ∧ ¬ actContraryToApplicableRequirements

/-- Section 20. Three bases prohibiting release or allowing release. -/
def ContaminantReleaseProhibited
    (releasedOrAllowedRelease exceedsLegalQuantityOrConcentration prohibitedPresenceByRegulation likelyAdverseEffect : Prop) : Prop :=
  releasedOrAllowedRelease ∧ (exceedsLegalQuantityOrConcentration ∨ prohibitedPresenceByRegulation ∨ likelyAdverseEffect)

/-- Section 21. Immediate notification and stopping duties. -/
def AccidentalReleaseInitialDutySatisfied
    (responsibleForCoveredAccidentalRelease notifiedMinisterWithoutDelay stoppedReleaseWithoutDelay : Prop) : Prop :=
  responsibleForCoveredAccidentalRelease → notifiedMinisterWithoutDelay ∧ stoppedReleaseWithoutDelay

/-- Section 22. Prior authorization gate for listed project activities subject to statutory subdivisions. -/
def PriorProjectAuthorizationRequired
    (projectInvolvesListedActivity complianceDeclarationOrRegulatoryException : Prop) : Prop :=
  projectInvolvesListedActivity ∧ ¬ complianceDeclarationOrRegulatoryException

/-- Section 23. Core authorization application contents. -/
def AuthorizationApplicationCoreContentsSatisfied
    (activityAndLocationDescribed contaminantDetailsProvided otherRequiredDocumentsProvided : Prop) : Prop :=
  activityAndLocationDescribed ∧ contaminantDetailsProvided ∧ otherRequiredDocumentsProvided

/-- Section 23.1. Written notice and fifteen-day delay before disclosure decision enforceable. -/
def TradeSecretDisclosureDecisionEnforceable
    (writtenDecisionNotified : Prop) (daysSinceNoticeSent : Nat) : Prop :=
  writtenDecisionNotified ∧ 15 ≤ daysSinceNoticeSent

/-- Section 24. Common core Ministerial impact assessment factors. -/
def CoreImpactAssessmentFactorsSatisfied
    (projectNatureAndMethods consideredAffectedMilieu consideredContaminantDetails : Prop) : Prop :=
  projectNatureAndMethods ∧ consideredAffectedMilieu ∧ consideredContaminantDetails

/-- Section 25. Ministerial terms at issue to protect environment and prevent adverse effects. -/
def EnvironmentalAuthorizationTermsAvailable
    (whenIssuingAuthorization ministerDeemsAdvisableForStatutoryProtection : Prop) : Prop :=
  whenIssuingAuthorization ∧ ministerDeemsAdvisableForStatutoryProtection

/-- Section 26. Different regulatory terms gated by insufficiency, prior notice with criteria and observations. -/
def DifferentAuthorizationStandardsProceduralGate
    (ministerDeemsNecessary regulatoryProtectionInsufficient priorNoticeWithCriteria : Prop) (daysAllowedForObservations : Nat) : Prop :=
  ministerDeemsNecessary ∧ regulatoryProtectionInsufficient ∧ priorNoticeWithCriteria ∧ 15 ≤ daysAllowedForObservations

/-- Section 27. Four categories of information in its integrated documents. -/
def AuthorizationContentsSatisfied
    (activityAndLocation contaminantSourcesAndReleasePoints specificTerms monitoringAndReporting : Prop) : Prop :=
  activityAndLocation ∧ contaminantSourcesAndReleasePoints ∧ specificTerms ∧ monitoringAndReporting

/-- Section 28. Government regulatory authority to prescribe authorization term. -/
def AuthorizationTermRulemakingAvailable
    (activityOrClassDetermined : Prop) : Prop :=
  activityOrClassDetermined

/-- Section 29. Authority to issue experimental authorization under statutory conditions. -/
def ExperimentalAuthorizationAvailable
    (section22Project assessesNewTechnologyOrPracticePerformance relevantSubdivisionsSatisfied : Prop) : Prop :=
  section22Project ∧ assessesNewTechnologyOrPracticePerformance ∧ relevantSubdivisionsSatisfied

/-- Section 30. Prior amendment requirement for changes with listed impacts. -/
def AuthorizationAmendmentRequiredForChange
    (holderChangesAuthorizedProject changeCouldCauseListedImpact : Prop) : Prop :=
  holderChangesAuthorizedProject ∧ changeCouldCauseListedImpact

/-- Section 31. Adapted application of general authorization provisions. -/
def AuthorizationAmendmentReviewRulesApply
    (amendmentApplicationUnder30 : Prop) : Prop :=
  amendmentApplicationUnder30

/-- Section 31.0.1. Prompt contact update duty. -/
def AuthorizationContactUpdateSatisfied
    (contactInformationChanged ministerNotifiedAsSoonAsPossible : Prop) : Prop :=
  contactInformationChanged → ministerNotifiedAsSoonAsPossible

/-- Section 31.0.2. Deemed completion after applicable opposition period on complete filing and silence. -/
def AuthorizationTransferDeemedComplete
    (transferableAuthorization appropriateNoticeAndDocumentsReceived oppositionPeriodExpired noTimelyOppositionNotice : Prop) : Prop :=
  transferableAuthorization ∧ appropriateNoticeAndDocumentsReceived ∧ oppositionPeriodExpired ∧ noTimelyOppositionNotice

/-- Section 31.0.3. Failure to demonstrate compliance triggers mandatory refusal. -/
def AuthorizationRefusalRequired
    (projectComplianceDemonstrated : Prop) : Prop :=
  ¬ projectComplianceDemonstrated

/-- Section 31.0.4. Holder provides information to assess release compliance on request. -/
def AuthorizationReleaseInformationDutySatisfied
    (ministerRequestedComplianceInformation allNecessaryInformationProvided : Prop) : Prop :=
  ministerRequestedComplianceInformation → allNecessaryInformationProvided

/-- Section 31.0.5. Cessation notification duty for designated activities. -/
def AuthorizedActivityCessationNoticeSatisfied
    (prescribedAuthorizedActivity permanentCessation ministerInformedWithinPrescribedTime : Prop) : Prop :=
  prescribedAuthorizedActivity ∧ permanentCessation → ministerInformedWithinPrescribedTime

/-- Section 31.0.5.1. Discretionary general municipal authorization for covered works. -/
def MunicipalGeneralWaterWorkAuthorizationAvailable
    (municipality coveredWatercourseMaintenanceOrLakeWork subdivisionsTwoAndThreeAddressed : Prop) : Prop :=
  municipality ∧ coveredWatercourseMaintenanceOrLakeWork ∧ subdivisionsTwoAndThreeAddressed

/-- Section 31.0.6. Designation and prescribed conditions for compliance declaration route. -/
def ComplianceDeclarationActivityDesignationAvailable
    (activityUnder22Or30 legalRequirementsSetByRegulation : Prop) : Prop :=
  activityUnder22Or30 ∧ legalRequirementsSetByRegulation

/-- Section 31.0.7. Required content and form including qualified attestation when prescribed. -/
def ComplianceDeclarationContentsSatisfied
    (prescribedDocumentsAndInformationIncluded requiredFormatMet prescribedQualifiedSignatureIfApplicable : Prop) : Prop :=
  prescribedDocumentsAndInformationIncluded ∧ requiredFormatMet ∧ prescribedQualifiedSignatureIfApplicable

/-- Section 31.0.8. Regulatory filing after carrying out specified activity. -/
def PostActivityComplianceCertificateRequired
    (regulationRequiresCertificate classSpecified activityCarriedOut : Prop) : Prop :=
  regulationRequiresCertificate ∧ classSpecified ∧ activityCarriedOut

/-- Section 31.0.9. Continuation requires prompt notice, attestation and applicable guarantee. -/
def SuccessorDeclarantDutiesSatisfied
    (continuesDeclarantActivities promptMinisterNotice attestsConformingContinuation financialGuaranteeIfApplicable : Prop) : Prop :=
  continuesDeclarantActivities → promptMinisterNotice ∧ attestsConformingContinuation ∧ financialGuaranteeIfApplicable

/-- Section 31.0.10. Ministerial powers survive declaration for unlawful activities. -/
def ComplianceDeclarationDoesNotPrecludeIntervention
    (declarationFiled activityContravenesActOrRegulations : Prop) : Prop :=
  declarationFiled ∧ activityContravenesActOrRegulations

/-- Section 31.0.10.1. Information and documents on request to assess contaminant release. -/
def DeclarantReleaseInformationDutySatisfied
    (eligibleDeclarant ministerRequestedComplianceEvidence necessaryInformationAndDocumentsProvided : Prop) : Prop :=
  eligibleDeclarant ∧ ministerRequestedComplianceEvidence → necessaryInformationAndDocumentsProvided

/-- Section 31.0.11. Regulatory exemption subject to prescribed conditions and scope. -/
def RegulatoryExemptionApplies
    (coveredActivityOrPersonOrArea prescribedExemption operativeConditionsSatisfied : Prop) : Prop :=
  coveredActivityOrPersonOrArea ∧ prescribedExemption ∧ operativeConditionsSatisfied

/-- Section 31.0.12. Discretionary exemption for urgent disaster prevention or repair. -/
def UrgentDisasterExemptionAvailable
    (urgent repairOrPreventionOfDamageFromQualifyingDisaster : Prop) : Prop :=
  urgent ∧ repairOrPreventionOfDamageFromQualifyingDisaster

/-- Section 31.1. Environmental procedure and Government authorization before covered activity. -/
def ImpactAssessmentAndAuthorizationRequired
    (projectCasePrescribedByGovernmentRegulation : Prop) : Prop :=
  projectCasePrescribedByGovernmentRegulation

/-- Section 31.1.1. Exceptional review on Minister recommendation and statutory ground. -/
def ExceptionalImpactAssessmentAvailable
    (outsideOrdinary31Point1Cases ministerRecommended qualifyingExceptionalGround : Prop) : Prop :=
  outsideOrdinary31Point1Cases ∧ ministerRecommended ∧ qualifyingExceptionalGround

/-- Section 31.2. Written notice and municipal copy. -/
def ImpactAssessmentProjectNoticeSatisfied
    (writtenNoticeToMinister describingGeneralNature copySentToMunicipality : Prop) : Prop :=
  writtenNoticeToMinister ∧ describingGeneralNature ∧ copySentToMunicipality

/-- Section 31.3. Minister sends assessment directive on receipt. -/
def MinisterialAssessmentDirectiveRequired
    (projectNoticeUnder31Point2Received : Prop) : Prop :=
  projectNoticeUnder31Point2Received

/-- Section 31.3.1. Notice of assessment and register filings on receipt of directive. -/
def AssessmentCommencementPublicationSatisfied
    (ministerialDirectiveReceived publicationWithinPrescribedTime announcesAssessmentAndRequiredFiling : Prop) : Prop :=
  ministerialDirectiveReceived → publicationWithinPrescribedTime ∧ announcesAssessmentAndRequiredFiling

/-- Section 31.3.2. Minister must publish filed impact assessment statement in register. -/
def ImpactAssessmentStatementPublicationRequired
    (statementFiledWithMinister : Prop) : Prop :=
  statementFiledWithMinister

/-- Section 31.3.3. Findings sent to proponent when statement deficient in either respect. -/
def ImpactAssessmentDeficiencyFindingsRequired
    (ministerConsidersDirectiveSubjectsUnsatisfied ministerConsidersConsultationNotAdequatelyAddressed : Prop) : Prop :=
  ministerConsidersDirectiveSubjectsUnsatisfied ∨ ministerConsidersConsultationNotAdequatelyAddressed

/-- Section 31.3.4. Assessment ends on inadmissibility notice. -/
def InadmissibilityNoticeTerminatesAssessment
    (statementRemainsInadmissible ministerSentFinalInadmissibilityNotice : Prop) : Prop :=
  statementRemainsInadmissible ∧ ministerSentFinalInadmissibilityNotice

/-- Section 31.3.5. Written direction to hold public information period unless direct hearing route used. -/
def PublicInformationPeriodDirectionRequired
    (assessmentStatementAdmissible directHearingRouteUsed : Prop) : Prop :=
  assessmentStatementAdmissible ∧ ¬ directHearingRouteUsed

end QuebecLaw.EnvironmentQuality.EnvironmentalAuthorizations

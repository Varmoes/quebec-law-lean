namespace QuebecLaw.ProfessionalCode.TranslatorClientDuties

/-- Section 1. Support for improving professional service quality and availability. -/
def supportsServiceImprovement (supportedMeasuresLikelyToImproveServices : Prop) : Prop :=
  supportedMeasuresLikelyToImproveServices

/-- Section 2. Accurate public understanding of services. -/
def contributesToPublicUnderstanding (explainedNatureAndObjectivesAccurately : Prop) : Prop :=
  explainedNatureAndObjectivesAccurately

/-- Section 2.2. Duties in organizational practice. -/
def organizationalDutyContinues (practisesInOrganization reducedObligationsOnThatBasis : Prop) : Prop :=
  practisesInOrganization → ¬ reducedObligationsOnThatBasis

/-- Section 3. Preparation or assistance prerequisite. -/
def preparedOrAssisted (sufficientlyPrepared obtainedNecessaryAssistanceOrInformation : Prop) : Prop :=
  sufficientlyPrepared ∨ obtainedNecessaryAssistanceOrInformation

/-- Section 4. Service quality and professional dignity restrictions. -/
def practiceConditionsCompatible (risksServiceQuality risksProfessionalDignity : Prop) : Prop :=
  ¬ risksServiceQuality ∧ ¬ risksProfessionalDignity

/-- Section 5. Client consultation right. -/
def clientConsultationRight (recognizesClientRightToConsult : Prop) : Prop :=
  recognizesClientRightToConsult

/-- Section 6. Trust-building duty. -/
def mutualTrust (seeksMutualTrust : Prop) : Prop :=
  seeksMutualTrust

/-- Section 7. Objectivity, moderation and dignity. -/
def professionalConduct (objective moderate dignified : Prop) : Prop :=
  objective ∧ moderate ∧ dignified

/-- Section 8. Mandate standards and competence duties. -/
def mandateStandards (appliesProfessionalStandards updatesAndImprovesCompetence : Prop) : Prop :=
  appliesProfessionalStandards ∧ updatesAndImprovesCompetence

/-- Section 9. Integrity duty. -/
def professionalIntegrity (dischargedObligationsWithIntegrity : Prop) : Prop :=
  dischargedObligationsWithIntegrity

/-- Section 10. Misleading statement restriction. -/
def misleadingStatementBar (misleadingAboutCompetenceOrCoveredServiceEffectiveness : Prop) : Prop :=
  ¬ misleadingAboutCompetenceOrCoveredServiceEffectiveness

/-- Section 11. Notification of potentially harmful errors. -/
def harmfulErrorNotification (potentiallyHarmfulMandateError promptlyInformedClient : Prop) : Prop :=
  potentiallyHarmfulMandateError → promptlyInformedClient

/-- Section 12. Necessity and proportionality. -/
def appropriateProfessionalActs (unnecessary disproportionateToClientNeeds : Prop) : Prop :=
  ¬ unnecessary ∧ ¬ disproportionateToClientNeeds

/-- Section 13. Care, lending and use of entrusted property. -/
def entrustedProperty (reasonableCare lentProperty usedForOtherPurpose : Prop) : Prop :=
  reasonableCare ∧ ¬ lentProperty ∧ ¬ usedForOtherPurpose

/-- Section 14. Reasonable diligence and availability. -/
def availabilityAndDiligence (reasonableAvailability reasonableDiligence : Prop) : Prop :=
  reasonableAvailability ∧ reasonableDiligence

/-- Section 15. Necessary explanations of rendered services. -/
def serviceExplanations (providedNecessaryExplanations : Prop) : Prop :=
  providedNecessaryExplanations

/-- Section 16. Just and reasonable ground for unilateral termination. -/
def unilateralTerminationGate (justAndReasonableGround : Prop) : Prop :=
  justAndReasonableGround

/-- Section 17. Safeguards on unilateral termination. -/
def terminationInjuryAvoidance (unilateralTermination tookStepsToAvoidSeriousForeseeablePrejudice : Prop) : Prop :=
  unilateralTermination → tookStepsToAvoidSeriousForeseeablePrejudice

/-- Section 18. Personal civil liability clause prohibition. -/
def personalCivilLiabilityClauseBar (excludesPersonalCivilLiabilityDirectlyOrIndirectly : Prop) : Prop :=
  ¬ excludesPersonalCivilLiabilityDirectlyOrIndirectly

/-- Section 19. Independence on non-client information requests. -/
def independentResponseToThirdParty (nonClientInformationRequest independent disinterested : Prop) : Prop :=
  nonClientInformationRequest → independent ∧ disinterested

/-- Section 19.1. Conflict avoidance under the French wording. -/
def conflictAvoidance (conflictExists avoided : Prop) : Prop :=
  conflictExists → avoided

/-- Section 19.2. Notice and client protection under the French wording. -/
def conflictNotification (awareOfRealOrApparentConflict notifiedClient protectedClientFromPrejudice : Prop) : Prop :=
  awareOfRealOrApparentConflict → notifiedClient ∧ protectedClientFromPrejudice

/-- Section 20. Duty to disregard prejudicial external interference. -/
def thirdPartyInterference (interventionMayPrejudiceClient disregarded : Prop) : Prop :=
  interventionMayPrejudiceClient → disregarded

/-- Section 21. Information and client agreement on mandate terms. -/
def mandateScopeAgreement (promptlyInformedScopeAndTerms obtainedAgreement : Prop) : Prop :=
  promptlyInformedScopeAndTerms ∧ obtainedAgreement

/-- Section 22. Estimated cost notice and exception. -/
def estimatedCosts (reasonablyBelievesAlreadyInformed informedApproximateExpectedCost : Prop) : Prop :=
  reasonablyBelievesAlreadyInformed ∨ informedApproximateExpectedCost

/-- Section 23. General fee standard. -/
def fairAndReasonableFees (fair reasonable : Prop) : Prop :=
  fair ∧ reasonable

/-- Section 24. Fee justification and proportionality. -/
def feeJustification (warrantedByCircumstances proportionateToServices : Prop) : Prop :=
  warrantedByCircumstances ∧ proportionateToServices

/-- Section 24.1. Itemized invoices and written flat-fee exception. -/
def organizationalInvoice (writtenFlatFee feesAndExpensesSeparate servicesDescribed : Prop) : Prop :=
  (writtenFlatFee → servicesDescribed) ∧ (¬ writtenFlatFee → feesAndExpensesSeparate)

/-- Section 24.2. Fee sharing under the French wording. -/
def feeSharingGate (correspondsToAllocationOfResponsibilitiesAndServices : Prop) : Prop :=
  correspondsToAllocationOfResponsibilitiesAndServices

/-- Section 25. Prior notice and reasonable interest rate. -/
def arrearsInterest (clientDulyNotified reasonableRate : Prop) : Prop :=
  clientDulyNotified ∧ reasonableRate

/-- Section 26. Professional secrecy duty. -/
def confidentialInformationDuty (professionalConfidentialInformation preservedSecrecy : Prop) : Prop :=
  professionalConfidentialInformation → preservedSecrecy

end QuebecLaw.ProfessionalCode.TranslatorClientDuties

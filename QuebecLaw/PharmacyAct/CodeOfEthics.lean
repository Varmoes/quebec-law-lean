namespace QuebecLaw.PharmacyAct.CodeOfEthics

/-- Independently verify the archived edition and any applicable transition rules. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- P-10, r. 7, s. 1. Models membership-based scope of the code. -/
def pharmacistCodeScope (law : Applicability)
    (orderMember : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (orderMember)

/-- P-10, r. 7, s. 2. Models selected definition of pharmaceutical services. -/
def pharmaceuticalServiceDefinition (law : Applicability)
    (providedByPharmacist inPracticeOfPharmacy : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (providedByPharmacist ∧ inPracticeOfPharmacy)

/-- P-10, r. 7, s. 3. Models the ban on avoiding Code obligations directly or indirectly. -/
def indirectExemptionBar (law : Applicability)
    (attemptDirectExemption attemptIndirectExemption : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (attemptDirectExemption ∨ attemptIndirectExemption))

/-- P-10, r. 7, s. 4. Models reasonable oversight measures for non-pharmacist collaborators. -/
def nonPharmacistCollaboratorOversight (law : Applicability)
    (nonPharmacistCollaborator reasonableComplianceMeasuresTaken : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (nonPharmacistCollaborator → reasonableComplianceMeasuresTaken)

/-- P-10, r. 7, s. 5. Models prohibition on inducing conduct forbidden to the pharmacist. -/
def inducedViolationBar (law : Applicability)
    (inducedAnother actWouldBreachCodeIfOwn : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (inducedAnother ∧ actWouldBreachCodeIfOwn))

/-- P-10, r. 7, s. 6. Models two components of the primary patient duty. -/
def patientHealthPrimaryDuty (law : Applicability)
    (protectsPatientHealthAndWellbeing promotesPatientHealthAndWellbeing : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (protectsPatientHealthAndWellbeing ∧ promotesPatientHealthAndWellbeing)

/-- P-10, r. 7, s. 7. Models the legal prevention duty on classified facts. -/
def medicationMisusePreventionDuty (law : Applicability)
    (takesMeasuresToPreventMisuse : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (takesMeasuresToPreventMisuse)

/-- P-10, r. 7, s. 8. Models the rights obligation in professional practice. -/
def fundamentalRightsRespect (law : Applicability)
    (respectsFundamentalRightsAndFreedoms : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (respectsFundamentalRightsAndFreedoms)

/-- P-10, r. 7, s. 9. Models eligible collaborators on services to patients. -/
def collaborationEligibility (law : Applicability)
    (personReferredToIn39 personCoveredByPharmacyActRegulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (personReferredToIn39 ∨ personCoveredByPharmacyActRegulation)

/-- P-10, r. 7, s. 10. Models duty to disregard interference with professional independence. -/
def preserveIndependenceAgainstIntervention (law : Applicability)
    (interventionLikelyAffectsIndependence disregarded : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (interventionLikelyAffectsIndependence → disregarded)

/-- P-10, r. 7, s. 11. Models ban on attempting to exclude relevant civil liability. -/
def patientLiabilityExclusionBar (law : Applicability)
    (attemptsPersonalLiabilityExclusion attemptsEntityLiabilityExclusion : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (attemptsPersonalLiabilityExclusion ∨ attemptsEntityLiabilityExclusion))

/-- P-10, r. 7, s. 12. Models the scope of responsibility for ancillary activities. -/
def outsideActivitiesPracticeIntegrity (law : Applicability)
    (outsideProfessionalActivitiesComplyWithApplicableDuty : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (outsideProfessionalActivitiesComplyWithApplicableDuty)

/-- P-10, r. 7, s. 13. Models duty to contribute through sharing to the extent possible. -/
def professionalDevelopmentContribution (law : Applicability)
    (ableToContribute sharesKnowledgeAndExperience : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ableToContribute → sharesKnowledgeAndExperience)

/-- P-10, r. 7, s. 14. Models professional prohibition on immoderate use. -/
def immoderateUseBar (law : Applicability)
    (immoderateUseOfCoveredSubstances : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ immoderateUseOfCoveredSubstances)

/-- P-10, r. 7, s. 15. Models two statutory objects of pharmacy safety measures. -/
def pharmacySafeguards (law : Applicability)
    (protectsPersonalInformationConfidentiality protectsInventoriesAndMedicationsIntegrity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (protectsPersonalInformationConfidentiality ∧ protectsInventoriesAndMedicationsIntegrity)

/-- P-10, r. 7, s. 16. Models collaboration objectives for local services. -/
def localServiceContinuity (law : Applicability)
    (collaboratesWithPharmacistsForAvailability collaboratesWithPharmacistsForContinuity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (collaboratesWithPharmacistsForAvailability ∧ collaboratesWithPharmacistsForContinuity)

/-- P-10, r. 7, s. 17. Models who can trigger the legally required recovery of covered items. -/
def recoveryRequestDutyGate (law : Applicability)
    (personalRequest reasonable requestByNaturalPerson : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (personalRequest ∧ reasonable ∧ requestByNaturalPerson)

/-- P-10, r. 7, s. 18. Models foundations of public statements about pharmacy practice. -/
def publicStatementsStandards (law : Applicability)
    (scientificallyAcceptableData recognizedProfessionalStandards : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (scientificallyAcceptableData ∧ recognizedProfessionalStandards)

/-- P-10, r. 7, s. 19. Models resource stewardship obligations at a legal level. -/
def judiciousResources (law : Applicability)
    (judiciousUse encouragesOptimalUse : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (judiciousUse ∧ encouragesOptimalUse)

/-- P-10, r. 7, s. 20. Models the general information and public education duty. -/
def publicEducationDuty (law : Applicability)
    (promotesMeasuresToEducateAndInformPublic : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (promotesMeasuresToEducateAndInformPublic)

/-- P-10, r. 7, s. 21. Models professional conduct in covered relationships. -/
def professionalRelationshipsConduct (law : Applicability)
    (professionalRelationship conductBeyondReproach : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (professionalRelationship → conductBeyondReproach)

/-- P-10, r. 7, s. 22. Models prohibition on exploiting the patient relationship. -/
def patientRelationshipExploitationBar (law : Applicability)
    (takesAdvantageOfProfessionalRelationship : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ takesAdvantageOfProfessionalRelationship)

/-- P-10, r. 7, s. 23. Models relationship of trust and personalized practice duties. -/
def patientTrustRelationship (law : Applicability)
    (seeksTrust avoidsImpersonalPractice : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (seeksTrust ∧ avoidsImpersonalPractice)

/-- P-10, r. 7, s. 24. Models exploitation or attempted exploitation of dependence or vulnerability. -/
def vulnerabilityExploitationBar (law : Applicability)
    (takesAdvantageOrAttempts exploitingDependenceOrVulnerability : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (takesAdvantageOrAttempts ∧ exploitingDependenceOrVulnerability))

/-- P-10, r. 7, s. 25. Models scope of prohibition on interfering with personal affairs. -/
def unrelatedPersonalInterferenceBar (law : Applicability)
    (interferesInPersonalAffairs unrelatedToHealth : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (interferesInPersonalAffairs ∧ unrelatedToHealth))

/-- P-10, r. 7, s. 26. Models three duties triggered by convictions potentially preventing appropriate service. -/
def conscienceDisclosureAndHelp (law : Applicability)
    (convictionsMayPreventAppropriateService informedPatient explainedConsequences offeredHelpFindingAnotherPharmacist : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (convictionsMayPreventAppropriateService → informedPatient ∧ explainedConsequences ∧ offeredHelpFindingAnotherPharmacist)

/-- P-10, r. 7, s. 27. Models patient choice protections. -/
def patientProfessionalChoice (law : Applicability)
    (respectsChoiceOfPharmacist respectsRightToConsultAnotherProfessional : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (respectsChoiceOfPharmacist ∧ respectsRightToConsultAnotherProfessional)

/-- P-10, r. 7, s. 28. Models reasonable availability and diligence requirements. -/
def availabilityAndDiligence (law : Applicability)
    (reasonablyAvailable diligent : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (reasonablyAvailable ∧ diligent)

/-- P-10, r. 7, s. 29. Models bar on refusing care in either specified urgent circumstance. -/
def urgentRefusalBar (law : Applicability)
    (lifeInDanger refusalLikelyCausesSeriousHarm refused : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (lifeInDanger ∨ refusalLikelyCausesSeriousHarm → ¬ refused)

/-- P-10, r. 7, s. 30. Models ban on refusal on a classified protected ground. -/
def discriminatoryServiceRefusalBar (law : Applicability)
    (refused refusedOnProhibitedGround : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (refused ∧ refusedOnProhibitedGround))

/-- P-10, r. 7, s. 31. Models grounds requirement for ending services. -/
def serviceTerminationGround (law : Applicability)
    (terminatesServices soundAndReasonableGround : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (terminatesServices → soundAndReasonableGround)

/-- P-10, r. 7, s. 32. Models prior notice and continued service access conditions. -/
def serviceTerminationProcess (law : Applicability)
    (terminatesServices informedInAdvance ensuresContinuedAccess : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (terminatesServices → informedInAdvance ∧ ensuresContinuedAccess)

/-- P-10, r. 7, s. 33. Models legal oversight duty without specifying clinical steps. -/
def therapyOversightDuty (law : Applicability)
    (properMedicationUseDetermined properMedicationUseEnsured : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (properMedicationUseDetermined ∧ properMedicationUseEnsured)

/-- P-10, r. 7, s. 34. Combines competence, scientific data and professional standards duties. -/
def competenceStandards (law : Applicability)
    (competent usesAcceptableData followsRecognizedStandards : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (competent ∧ usesAcceptableData ∧ followsRecognizedStandards)

/-- P-10, r. 7, s. 35. Models bar on practising in compromising states or circumstances. -/
def practiceImpairmentBar (law : Applicability)
    (likelyCompromisesQualityOrProfessionalDignity practises : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (likelyCompromisesQualityOrProfessionalDignity → ¬ practises)

/-- P-10, r. 7, s. 36. Models professional follow-up responsibility subject to ensured colleague follow-up. -/
def patientFollowupDuty (law : Applicability)
    (providedService colleagueFollowupEnsured performsRequiredFollowup : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (providedService ∧ ¬ colleagueFollowupEnsured → performsRequiredFollowup)

/-- P-10, r. 7, s. 37. Models trigger for refusal in the patient’s interest. -/
def patientInterestRefusalDuty (law : Applicability)
    (reasonableGroundsToBelieveInterestRequiresRefusal refusedPrescriptionOrService : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (reasonableGroundsToBelieveInterestRequiresRefusal → refusedPrescriptionOrService)

/-- P-10, r. 7, s. 38. Models the explanation duty for pharmaceutical services. -/
def patientUnderstandingExplanations (law : Applicability)
    (providedExplanationsNecessaryForUnderstanding : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (providedExplanationsNecessaryForUnderstanding)

/-- P-10, r. 7, s. 39. Models professional consideration of capacity, limitations and means. -/
def professionalLimitations (law : Applicability)
    (considersCapacity considersLimitations considersAvailableResources : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (considersCapacity ∧ considersLimitations ∧ considersAvailableResources)

/-- P-10, r. 7, s. 40. Models the duty to give necessary information to a colleague at patient request. -/
def requestedColleagueInformation (law : Applicability)
    (patientRequested necessaryInformationPromptlyProvided : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (patientRequested → necessaryInformationPromptlyProvided)

/-- P-10, r. 7, s. 41. Models documentation of professional acts requiring follow-up. -/
def professionalActsRecord (law : Applicability)
    (professionalActRequiresFollowup enteredInPatientRecord : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (professionalActRequiresFollowup → enteredInPatientRecord)

/-- P-10, r. 7, s. 42. Models the pharmacist’s qualification oversight duty. -/
def personnelQualifications (law : Applicability)
    (assistantsQualifiedForAssignedTasks : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (assistantsQualifiedForAssignedTasks)

/-- P-10, r. 7, s. 43. Models alternatives to the avoidance duty for self or family services. -/
def selfAndFamilyServicesGate (law : Applicability)
    (selfOrFamily emergency manifestlyNotSerious : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (selfOrFamily → emergency ∨ manifestlyNotSerious)

/-- P-10, r. 7, s. 44. Models subordination of personal and firm interests. -/
def patientInterestPriority (law : Applicability)
    (patientInterestTakesPriorityOverPersonalAndFirmInterests : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (patientInterestTakesPriorityOverPersonalAndFirmInterests)

/-- P-10, r. 7, s. 45. Models independence in third-party employment. -/
def employeeIndependence (law : Applicability)
    (employedByThirdParty retainsProfessionalIndependence : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (employedByThirdParty → retainsProfessionalIndependence)

/-- P-10, r. 7, s. 46. Models prohibition on abuse of employer or officer position. -/
def employerInterferenceBar (law : Applicability)
    (usesEmployerOrOfficerPosition underminesPharmacistIndependence : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (usesEmployerOrOfficerPosition ∧ underminesPharmacistIndependence))

/-- P-10, r. 7, s. 47. Models both requirements for pharmaceutical fees. -/
def fairAndReasonableFees (law : Applicability)
    (feesFair feesReasonable : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (feesFair ∧ feesReasonable)

/-- P-10, r. 7, s. 48. Models conduct responding to non-patients’ information requests. -/
def thirdPartyInformationObjectivity (law : Applicability)
    (thirdPartyRequestedInformation actedObjectively actedImpartially : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (thirdPartyRequestedInformation → actedObjectively ∧ actedImpartially)

/-- P-10, r. 7, s. 49. Models the pharmacist-only condition for sharing specified profits. -/
def profitSharingProfessionalGate (law : Applicability)
    (sharesMedicationOrFeeProfits sharedWithAnotherPharmacist : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (sharesMedicationOrFeeProfits → sharedWithAnotherPharmacist)

/-- P-10, r. 7, s. 50. Models general benefit acceptance bar and customary or small gift exception. -/
def professionalBenefitAcceptanceBar (law : Applicability)
    (extraneousBenefit accepted customaryToken smallGift : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (extraneousBenefit ∧ accepted → customaryToken ∨ smallGift)

/-- P-10, r. 7, s. 51. Models one permitted provider discount route. -/
def promptPaymentDiscountException (law : Applicability)
    (promptRegularPayment discountOnInvoice conformsToMarketRules : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (promptRegularPayment ∧ discountOnInvoice ∧ conformsToMarketRules)

/-- P-10, r. 7, s. 52. Models avoidance when conflicting interests could influence judgment. -/
def conflictAvoidance (law : Applicability)
    (interestsLikelyToBiasProfessionalJudgment situationAvoided : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (interestsLikelyToBiasProfessionalJudgment → situationAvoided)

/-- P-10, r. 7, s. 53. Models two prohibited agreement effects. -/
def prescriberAgreementBar (law : Applicability)
    (agreementWithPrescriber likelyLimitsIndependence likelyInterferesWithPatientChoice : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (agreementWithPrescriber ∧ (likelyLimitsIndependence ∨ likelyInterferesWithPatientChoice)))

/-- P-10, r. 7, s. 54. Models restriction on prescription forms containing prohibited contact information. -/
def prescriberFormRestriction (law : Applicability)
    (providesFormsToAuthorizedPrescriber containsProhibitedContactInformation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (providesFormsToAuthorizedPrescriber ∧ containsProhibitedContactInformation))

/-- P-10, r. 7, s. 55. Models integrity duty. -/
def professionalIntegrity (law : Applicability)
    (dischargesProfessionalObligationsWithIntegrity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (dischargesProfessionalObligationsWithIntegrity)

/-- P-10, r. 7, s. 56. Models prohibition on disclosure of personal signature credentials. -/
def signatureCredentialConfidentiality (law : Applicability)
    (disclosedCodeOrMarkEnablingSignatureUse : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ disclosedCodeOrMarkEnablingSignatureUse)

/-- P-10, r. 7, s. 57. Models prohibition on redistribution of covered returned medication. -/
def returnedMedicationDistributionBar (law : Applicability)
    (returnedExpiredOrUnusedMedication sellsGivesOrDistributes : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (returnedExpiredOrUnusedMedication ∧ sellsGivesOrDistributes))

/-- P-10, r. 7, s. 58. Models permitted purpose of accepting returned unused medication. -/
def returnedMedicationAcceptanceGate (law : Applicability)
    (acceptsReturnedUnusedMedication acceptedForDestruction : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (acceptsReturnedUnusedMedication → acceptedForDestruction)

/-- P-10, r. 7, s. 59. Models notice, documentation and mitigation duties on awareness of error. -/
def professionalErrorResponse (law : Applicability)
    (awareOfError promptlyInformedPatient recordedError tookAppropriateMitigationMeasures : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (awareOfError → promptlyInformedPatient ∧ recordedError ∧ tookAppropriateMitigationMeasures)

/-- P-10, r. 7, s. 60. Models two types of prohibited misleading representation. -/
def misleadingProfessionalClaimsBar (law : Applicability)
    (misrepresentsCompetence misrepresentsEffectiveness : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (misrepresentsCompetence ∨ misrepresentsEffectiveness))

/-- P-10, r. 7, s. 61. Models one restriction on ownership and practice within a pharmacy entity. -/
def nonPharmacistOwnershipInterestBar (law : Applicability)
    (practisesInCoveredEntity holdsInterestInCoveredEntity nonPharmacistHasInterest : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ ((practisesInCoveredEntity ∨ holdsInterestInCoveredEntity) ∧ nonPharmacistHasInterest))

/-- P-10, r. 7, s. 62. Models the professional secrecy obligation. -/
def confidentialityDuty (law : Applicability)
    (confidentialInformationAcquiredInPractice keptSecret : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (confidentialInformationAcquiredInPractice → keptSecret)

/-- P-10, r. 7, s. 63. Models patient authorization and legal compulsion routes. -/
def professionalSecrecyOrdinaryRelease (law : Applicability)
    (patientAuthorized legallyRequired : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (patientAuthorized ∨ legallyRequired)

/-- P-10, r. 7, s. 64. Models prohibition on indiscreet conversation. -/
def indiscreetConversationBar (law : Applicability)
    (indiscreetConversationConcerningPatientOrServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ indiscreetConversationConcerningPatientOrServices)

/-- P-10, r. 7, s. 65. Models confidentiality timing before advice and services. -/
def preServiceConfidentiality (law : Applicability)
    (confidentialityRespectedBeforeAdviceOrServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (confidentialityRespectedBeforeAdviceOrServices)

/-- P-10, r. 7, s. 66. Models reasonable professional-secrecy safeguards for staff. -/
def staffProfessionalSecrecySafeguards (law : Applicability)
    (reasonableMeasuresTakenWithEmployeesAndPersonnel : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (reasonableMeasuresTakenWithEmployeesAndPersonnel)

/-- P-10, r. 7, s. 67. Models barred informational use to harm patient or secure benefit. -/
def confidentialInformationMisuseBar (law : Applicability)
    (usesConfidentialInformation patientDetriment benefitForSelfOrOther : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (usesConfidentialInformation ∧ (patientDetriment ∨ benefitForSelfOrOther)))

/-- P-10, r. 7, s. 68. Models reasonable grounds, preventative purpose, authorized recipient and minimal disclosure. -/
def protectiveSecrecyDisclosure (law : Applicability)
    (reasonableBeliefOfImminentSeriousDanger forPrevention eligibleRecipient necessaryInformationOnly : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (reasonableBeliefOfImminentSeriousDanger ∧ forPrevention ∧ eligibleRecipient ∧ necessaryInformationOnly)

/-- P-10, r. 7, s. 69. Models selected required entries for a protective disclosure. -/
def protectiveDisclosureRecord (law : Applicability)
    (disclosedUnder68 recordedPersonAtRisk recordedRecipient recordedTimeAndInformation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (disclosedUnder68 → recordedPersonAtRisk ∧ recordedRecipient ∧ recordedTimeAndInformation)

/-- P-10, r. 7, s. 70. Models outer reply deadline for records access or copy requests. -/
def accessRequestDeadline (law : Applicability)
    (daysAfterReceipt : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysAfterReceipt ≤ 15)

/-- P-10, r. 7, s. 71. Models grounds and notice requirements for temporary refusal. -/
def temporaryAccessRefusalGate (law : Applicability)
    (disclosureLikelyCausesSeriousHarm reasonsGiven reasonsRecorded remediesExplained : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (disclosureLikelyCausesSeriousHarm ∧ reasonsGiven ∧ reasonsRecorded ∧ remediesExplained)

/-- P-10, r. 7, s. 72. Models prior notice of approximate fee. -/
def recordCopyFeeNotice (law : Applicability)
    (chargesReproductionTranscriptionOrTransmission informedApproximateAmountFirst : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (chargesReproductionTranscriptionOrTransmission → informedApproximateAmountFirst)

/-- P-10, r. 7, s. 73. Models deemed refusal absent reply in 15 days. -/
def accessRequestDeemedRefusal (law : Applicability)
    (noReplyWithin15Days : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (noReplyWithin15Days)

/-- P-10, r. 7, s. 74. Models outer response deadline for record correction or deletion. -/
def recordCorrectionReplyDeadline (law : Applicability)
    (daysAfterReceipt : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysAfterReceipt ≤ 30)

/-- P-10, r. 7, s. 75. Models reasons, record and remedy disclosure on refusal. -/
def correctionRefusalRequirements (law : Applicability)
    (refusesCorrectionOrDeletion writtenJustification recordedReasons informedOfRemedies : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (refusesCorrectionOrDeletion → writtenJustification ∧ recordedReasons ∧ informedOfRemedies)

/-- P-10, r. 7, s. 76. Models general professional dignity duty. -/
def professionalDignity (law : Applicability)
    (dischargesProfessionalObligationsWithDignity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (dischargesProfessionalObligationsWithDignity)

/-- P-10, r. 7, s. 77. Models four enumerated classes of derogatory conduct. -/
def derogatoryConductSelectedGrounds (law : Applicability)
    (professionalNegligence unnecessaryOrDisproportionateAct insistsPersonUseServices obtainsClientsThroughIntermediary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (professionalNegligence ∨ unnecessaryOrDisproportionateAct ∨ insistsPersonUseServices ∨ obtainsClientsThroughIntermediary)

/-- P-10, r. 7, s. 78. Models incompatibility subject to express statutory exception. -/
def medicalPracticeIncompatibility (law : Applicability)
    (practisesMedicine pharmacyActException : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (practisesMedicine → pharmacyActException)

/-- P-10, r. 7, s. 79. Models four duties in dealings with the Order. -/
def dealingsWithOrder (law : Applicability)
    (dignity courtesy respect integrity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (dignity ∧ courtesy ∧ respect ∧ integrity)

/-- P-10, r. 7, s. 80. Models response requirements to authorized Order requests. -/
def responseToOrderRequests (law : Applicability)
    (validRequestByAuthorizedActor promptlyAnswered fullyAnswered truthfullyAnswered : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (validRequestByAuthorizedActor → promptlyAnswered ∧ fullyAnswered ∧ truthfullyAnswered)

/-- P-10, r. 7, s. 81. Models duty to comply with agreements made with covered Order actors. -/
def orderAgreementCompliance (law : Applicability)
    (agreementWithCoveredOrderActor respectsAgreement : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementWithCoveredOrderActor → respectsAgreement)

/-- P-10, r. 7, s. 82. Models protective restrictions during disciplinary inquiry. -/
def inquiryIntimidationBar (law : Applicability)
    (subjectToCoveredInquiry intimidatesOrHarassesRequester attemptsToInduceWithdrawal : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (subjectToCoveredInquiry → ¬ (intimidatesOrHarassesRequester ∨ attemptsToInduceWithdrawal))

/-- P-10, r. 7, s. 83. Models alternative reporting triggers to the Order. -/
def reportingProfessionalConcerns (law : Applicability)
    (coveredPractitioner beliefUnfitIncompetentOrDishonest considersActContraryToGoverningLaw : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPractitioner ∧ (beliefUnfitIncompetentOrDishonest ∨ considersActContraryToGoverningLaw))

/-- P-10, r. 7, s. 84. Models ban on undue pressure or consideration to influence decisions. -/
def undueInfluenceBar (law : Applicability)
    (unduePressure toInfluenceCoveredDecision offeredOrAcceptedConsideration : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (toInfluenceCoveredDecision → ¬ (unduePressure ∨ offeredOrAcceptedConsideration))

/-- P-10, r. 7, s. 85. Models request and ability gates for participation in Order functions. -/
def orderParticipationDuty (law : Applicability)
    (boardRequested ableToParticipate : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (boardRequested ∧ ableToParticipate)

/-- P-10, r. 7, s. 86. Models conduct obligations in covered professional relations. -/
def professionalColleagueRelations (law : Applicability)
    (coveredProfessionalRelationship actsWithDignityCourtesyRespectAndIntegrity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredProfessionalRelationship → actsWithDignityCourtesyRespectAndIntegrity)

/-- P-10, r. 7, s. 87. Models prior ethics approval and communication of duties. -/
def humanResearchEthicsApproval (law : Applicability)
    (undertakesHumanResearch priorCommitteeApproval ethicsDutiesSharedWithCollaborators : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (undertakesHumanResearch → priorCommitteeApproval ∧ ethicsDutiesSharedWithCollaborators)

/-- P-10, r. 7, s. 88. Models prior assessment of repercussions on participants. -/
def preResearchParticipantImpactAssessment (law : Applicability)
    (undertakesResearch evaluatedPotentialImpactsOnParticipantsBeforehand : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (undertakesResearch → evaluatedPotentialImpactsOnParticipantsBeforehand)

/-- P-10, r. 7, s. 89. Models prohibitions on coercive or insistent recruitment or retention. -/
def researchParticipationCoercionBar (law : Applicability)
    (forcedParticipation insistentlyUrgedParticipationOrContinuation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (forcedParticipation ∨ insistentlyUrgedParticipationOrContinuation))

/-- P-10, r. 7, s. 90. Models consent rule at participation and material changes. -/
def researchConsentAtEntryOrChange (law : Applicability)
    (participationBegins materialChange freeInformedWrittenRevocableConsentObtainedBeforehand : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (participationBegins ∨ materialChange → freeInformedWrittenRevocableConsentObtainedBeforehand)

/-- P-10, r. 7, s. 91. Models consideration of foreseeable social consequences of research and work. -/
def researchSocialConsequences (law : Applicability)
    (consideredForeseeableSocialConsequences : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (consideredForeseeableSocialConsequences)

/-- P-10, r. 7, s. 92. Models duty to refuse collaboration with disproportionate risk. -/
def disproportionateResearchRiskRefusal (law : Applicability)
    (risksAppearDisproportionate refusedCollaboration : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (risksAppearDisproportionate → refusedCollaboration)

/-- P-10, r. 7, s. 93. Models right of withdrawal at any time. -/
def researchWithdrawalRight (law : Applicability)
    (participantWishesToWithdraw withdrawalRespected : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (participantWishesToWithdraw → withdrawalRespected)

/-- P-10, r. 7, s. 94. Models three general advertising prohibitions. -/
def misleadingAdvertisingBar (law : Applicability)
    (falseAdvertising misleadingAdvertising liableToMislead : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (falseAdvertising ∨ misleadingAdvertising ∨ liableToMislead))

/-- P-10, r. 7, s. 95. Models the three incorporated schedule classes for the baseline advertising bar. -/
def scheduledMedicationAdvertisingBar (law : Applicability)
    (advertisesMedication listedInSaleScheduleI listedInSaleScheduleII listedInSaleScheduleIV : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (advertisesMedication → ¬ (listedInSaleScheduleI ∨ listedInSaleScheduleII ∨ listedInSaleScheduleIV))

/-- P-10, r. 7, s. 96. Models warning and medium-specific accessibility requirements. -/
def otherMedicationAdvertisingWarnings (law : Applicability)
    (advertisesCoveredOtherProduct requiredWarningsIncluded warningsLegibleOrAudible : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (advertisesCoveredOtherProduct → requiredWarningsIncluded ∧ warningsLegibleOrAudible)

/-- P-10, r. 7, s. 97. Models conditions for the in-pharmacy price sign exception. -/
def inPharmacyPriceSign (law : Applicability)
    (signInsidePharmacy determinedQuantity priceIncludesFees : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (signInsidePharmacy ∧ determinedQuantity ∧ priceIncludesFees)

/-- P-10, r. 7, s. 98. Models baseline prohibition on promotions encouraging consumption. -/
def medicationConsumptionPromotionBar (law : Applicability)
    (coveredAdvertising promotesMedicationConsumption : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredAdvertising → ¬ promotesMedicationConsumption)

/-- P-10, r. 7, s. 99. Models prohibited comparisons and disparagement in advertising. -/
def serviceComparisonAdvertisingBar (law : Applicability)
    (coveredAdvertising comparesServiceQuality discreditsAnotherPharmacist : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredAdvertising → ¬ (comparesServiceQuality ∨ discreditsAnotherPharmacist))

/-- P-10, r. 7, s. 100. Models public advertising endorsement and testimonial bar. -/
def publicAdvertisingTestimonialsBar (law : Applicability)
    (publicAdvertising usesEndorsement usesTestimonial : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (publicAdvertising → ¬ (usesEndorsement ∨ usesTestimonial))

/-- P-10, r. 7, s. 101. Models professional identification ban in third-party commercial ads. -/
def commercialEnterpriseNamingBar (law : Applicability)
    (permitsCommercialEnterpriseToNameAsPharmacistInPublicAdvertising : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ permitsCommercialEnterpriseToNameAsPharmacistInPublicAdvertising)

/-- P-10, r. 7, s. 102. Models generic firm pharmacist responsibility absent a clearly named responsible pharmacist. -/
def firmAdvertisementResponsibility (law : Applicability)
    (pharmacistPractisesInFirm advertisementOnBehalfOfFirmOrPharmacist namedResponsiblePharmacist : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (pharmacistPractisesInFirm ∧ advertisementOnBehalfOfFirmOrPharmacist ∧ ¬ namedResponsiblePharmacist)

/-- P-10, r. 7, s. 103. Models clear professional designation for advertising reserved services. -/
def reservedActivityAdvertisementIdentification (law : Applicability)
    (advertisementForReservedActivity identifiesPharmacistClearly : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (advertisementForReservedActivity → identifiesPharmacistClearly)

/-- P-10, r. 7, s. 104. Models four mandatory advertised-fee disclosures. -/
def advertisedFeeDisclosures (law : Applicability)
    (exactAmount effectivePeriod describesIncludedServices identifiesAdditionalExcludedServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (exactAmount ∧ effectivePeriod ∧ describesIncludedServices ∧ identifiesAdditionalExcludedServices)

/-- P-10, r. 7, s. 105. Models prohibition on professional title or other designation in covered advertising. -/
def outsidePharmacyGoodsTitleBar (law : Applicability)
    (advertisesGoodsOfferedOutsidePharmacy usesOrAllowsProfessionalDesignation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (advertisesGoodsOfferedOutsidePharmacy → ¬ usesOrAllowsProfessionalDesignation)

/-- P-10, r. 7, s. 106. Models authorized-context, identification and fidelity conditions for the symbol. -/
def orderSymbolUseGate (law : Applicability)
    (approvedContext identifiesNameAndTitle reproducesOriginal : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (approvedContext ∧ identifiesNameAndTitle ∧ reproducesOriginal)

/-- P-10, r. 7, s. 107. Models three-year minimum retention period for original advertising. -/
def advertisementRetentionPeriod (law : Applicability)
    (yearsRetainedAfterLastPublicationOrBroadcast : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (3 ≤ yearsRetainedAfterLastPublicationOrBroadcast)

/-- P-10, r. 7, s. 108. Identifies the predecessor this Code replaces. -/
def priorCodeReplacement (law : Applicability)
    (instrumentIsFormerP10Regulation5 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (instrumentIsFormerP10Regulation5)

end QuebecLaw.PharmacyAct.CodeOfEthics

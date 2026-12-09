namespace QuebecLaw.ProfessionalCode.CaregiverExceptionsAndProfessionalAdmission

/-- Section 39.6. Parent, childcare provider or statutorily defined informal caregiver. -/
def caregiverExceptionApplies
    (parent childcareProvider closeRelation careAndRegularSupport unpaid : Prop) : Prop :=
  parent ∨ childcareProvider ∨ (closeRelation ∧ careAndRegularSupport ∧ unpaid)

/-- Section 39.7. Sustained daily-living assistance exception within applicable resource or institutional home-care program. -/
def dailyLivingCareNotReserved
    (coveredCare sustainedNeedForHealthMaintenance
    coveredResourceOrLocalCommunityHomeCareProgram : Prop) : Prop :=
  coveredCare ∧ sustainedNeedForHealthMaintenance ∧
    coveredResourceOrLocalCommunityHomeCareProgram

/-- Section 39.8. Abstract statutory authorization for enumerated setting and medication or route combinations. -/
def medicationAuthorizationGate
    (coveredWorkerOrSetting legallySpecifiedMedicationAndRoute : Prop) : Prop :=
  coveredWorkerOrSetting ∧ legallySpecifiedMedicationAndRoute

/-- Section 39.9. Consultation and relevant professional availability and supervision considerations. -/
def officeRegulationPreconditions
    (consultedMinister consultedOrders considersAvailabilityAndSupervisionIfApplicable : Prop) :
    Prop :=
  consultedMinister ∧ consultedOrders ∧ considersAvailabilityAndSupervisionIfApplicable

/-- Section 39.9.1. Regulated exception for listed reserved activities and eligible persons and locations. -/
def culturallySafeReservedActivityGate
    (firstNationsOrInuit permitConditionsUnmet listedActivity eligibleLand
    regulationConditionsMet : Prop) : Prop :=
  firstNationsOrInuit ∧ permitConditionsUnmet ∧ listedActivity ∧ eligibleLand ∧
    regulationConditionsMet

/-- Section 39.10. Scope of Héma-Québec exception as legal categories. -/
def hemaQuebecCollectionAuthorized
    (actsForHemaQuebec usesStatutorilySpecifiedMeans : Prop) : Prop :=
  actsForHemaQuebec ∧ usesStatutorilySpecifiedMeans

/-- Section 39.11. Sale of mouth guards not requiring an impression for fabrication. -/
def mouthGuardSaleNotReserved
    (fabricationRequiresImpression : Prop) : Prop :=
  ¬ fabricationRequiresImpression

/-- Section 40. Mandatory permit or specialist certificate when requirements met. -/
def permitOrSpecialistCertificateRequired
    (codeConditions constitutingActConditions applicableRegulationConditions : Prop) : Prop :=
  codeConditions ∧ constitutingActConditions ∧ applicableRegulationConditions

/-- Section 41. Temporary renewable permit with one-year duration separately modeled. -/
def temporaryForeignPermitAvailable
    (legallyAuthorizedOutsideQuebec sameProfession boardConditionsMet : Prop) : Prop :=
  legallyAuthorizedOutsideQuebec ∧ sameProfession ∧ boardConditionsMet

/-- Section 42. Four general routes to permit or specialist certificate. -/
def permitQualification
    (recognizedDiploma recognizedEquivalence competenceAndConditions
    foreignAuthorizationAndConditions : Prop) : Prop :=
  recognizedDiploma ∨ recognizedEquivalence ∨ competenceAndConditions ∨
    foreignAuthorizationAndConditions

/-- Section 42.1. Four routes to temporary restrictive permit, one-year duration and activity scope. -/
def temporaryRestrictivePermitAvailable
    (equivalenceTrainingIdentified competenceWithConditionOutstanding
    foreignAuthorizationConditionOutstanding requiredTrainingPlacementOrExam : Prop) : Prop :=
  equivalenceTrainingIdentified ∨ competenceWithConditionOutstanding ∨
    foreignAuthorizationConditionOutstanding ∨ requiredTrainingPlacementOrExam

/-- Section 42.2. Foreign authorization and renounced-condition pathways, plus modification gate. -/
def specialActivitiesPermitAvailable
    (foreignAuthorizationAndRegulationCompliance coveredTemporaryOrCompetenceRoute
    renouncedCondition reasonAccepted : Prop) : Prop :=
  foreignAuthorizationAndRegulationCompliance ∨ (coveredTemporaryOrCompetenceRoute ∧
    renouncedCondition ∧ reasonAccepted)

/-- Section 42.3. Sections 40–42.2 subject to specified Charter provisions. -/
def languageRequirementsSatisfied
    (frenchCharter35_37_38Satisfied : Prop) : Prop :=
  frenchCharter35_37_38Satisfied

/-- Section 42.4. Foreign authorization, scope and one-year maximum. -/
def specialAuthorizationAvailable
    (legallyAuthorizedOutsideQuebec specifiedTitleOrActivity beneficiarySpecifiedWhereApplicable
    restrictionsSpecified : Prop) (durationYears : Nat) : Prop :=
  legallyAuthorizedOutsideQuebec ∧ specifiedTitleOrActivity ∧
    beneficiarySpecifiedWhereApplicable ∧ restrictionsSpecified ∧ durationYears ≤ 1

/-- Section 42.5. Ministerial authorization during statutorily defined emergency. -/
def emergencyAuthorizationOrderAvailable
    (seriousActualOrImminentEvent ordinaryStandardsInadequate exceptionalMeasureNeeded
    concernedMinisterRecommends withinEmergencyPeriod : Prop) : Prop :=
  seriousActualOrImminentEvent ∧ ordinaryStandardsInadequate ∧ exceptionalMeasureNeeded ∧
    concernedMinisterRecommends ∧ withinEmergencyPeriod

/-- Section 45. Six refusal grounds with prior opportunity to respond and separate reapplication rule. -/
def admissionRefusalAvailable
    (domesticRelatedCrime foreignEquivalentRelatedCrime pardoned domesticDiscipline
    foreignEquivalentDiscipline domesticPenalDecision foreignEquivalentPenalDecision
    opportunityForObservations : Prop) : Prop :=
  opportunityForObservations ∧ (((domesticRelatedCrime ∨ foreignEquivalentRelatedCrime) ∧ ¬
    pardoned) ∨ domesticDiscipline ∨ foreignEquivalentDiscipline ∨ domesticPenalDecision ∨
    foreignEquivalentPenalDecision)

/-- Section 45.1. Registration with restriction or suspension on specified decision after opportunity to respond. -/
def restrictedRegistrationAvailable
    (domesticDiscipline foreignEquivalentDiscipline section45Decision opportunityForObservations
    : Prop) : Prop :=
  opportunityForObservations ∧ (domesticDiscipline ∨ foreignEquivalentDiscipline ∨
    section45Decision)

/-- Section 45.2. Disclosure of decisions, separate Canadian certified decision proof and withholding for necessary material. -/
def admissionDisclosureRequired
    (qualifyingDecision admissionApplicationOrDocument : Prop) : Prop :=
  qualifyingDecision ∧ admissionApplicationOrDocument

/-- Section 45.3. Two assessment triggers, with separate refusal and conditional entry gates. -/
def competenceAssessmentAvailable
    (eligibleForPermitBeyondPrescribedPeriod unregisteredPermitBeyondPrescribedPeriod : Prop) :
    Prop :=
  eligibleForPermitBeyondPrescribedPeriod ∨ unregisteredPermitBeyondPrescribedPeriod

/-- Section 46. Application and required permit, financial, procedural and other qualifications. -/
def rollEntryRequired
    (appliedToSecretary permit timelyAssessmentsAndContribution timelySupervisionAmounts
    timelySecurityOrPayment costsAndPenaltiesPaidOrAgreement indemnityRepaidOrAgreement
    formalitiesAndFees otherConditions : Prop) : Prop :=
  appliedToSecretary ∧ permit ∧ timelyAssessmentsAndContribution ∧ timelySupervisionAmounts ∧
    timelySecurityOrPayment ∧ costsAndPenaltiesPaidOrAgreement ∧ indemnityRepaidOrAgreement ∧
    formalitiesAndFees ∧ otherConditions

/-- Section 46.0.1. Conditions after removal and default resumption of supervision. -/
def rollReentryComplies
    (struckOff section46Conditions applicableSection161_0_1Conditions : Prop) : Prop :=
  struckOff → section46Conditions ∧ applicableSection161_0_1Conditions

/-- Section 46.1. Secretary maintenance and applicable field groupings. -/
def rollMaintenanceComplies
    (updatedAsInformed applicableBaseFields applicableDecisionPeriods
    applicablePsychotherapyFields : Prop) : Prop :=
  updatedAsInformed ∧ applicableBaseFields ∧ applicableDecisionPeriods ∧
    applicablePsychotherapyFields

/-- Section 46.2. Former member directory retention and separate special authorization record requirements. -/
def formerMemberDirectoryRetentionRequired
    (ceasedMembership reentered died reached100 : Prop) : Prop :=
  ceasedMembership ∧ ¬ reentered ∧ ¬ died ∧ ¬ reached100

/-- Section 47. Bars on gazette notice, receiving and printing individual admission bill. -/
def individualAdmissionBillBarsApply
    (billWouldAuthorizeSpecificIndividualAdmissionToCoveredProfession : Prop) : Prop :=
  billWouldAuthorizeSpecificIndividualAdmissionToCoveredProfession

/-- Section 48. Covered persons and incompatibility threshold. -/
def medicalExaminationOrderAvailable
    (memberOrAdmissionApplicant reasonToBelieveConditionIncompatibleWithPractice : Prop) : Prop
    :=
  memberOrAdmissionApplicant ∧ reasonToBelieveConditionIncompatibleWithPractice

/-- Section 49. Three-physician report within 90 days, with timing and fee rules separately modeled. -/
def medicalPanelReportTimely
    (extensionGranted filedWithinExtension : Prop) (daysAfterLastDesignation : Nat) : Prop :=
  daysAfterLastDesignation ≤ 90 ∨ (extensionGranted ∧ filedWithinExtension)

/-- Section 49.1. Single physician with both consents and adapted report and equal fee rules. -/
def singlePhysicianProcedureAvailable
    (boardConsents personConsents : Prop) : Prop :=
  boardConsents ∧ personConsents

/-- Section 50. Service and required order contents. -/
def examOrderServiceComplies
    (servedUnderCCP reasons namedBoardPhysician requiresDesignationAndNotice : Prop) : Prop :=
  servedUnderCCP ∧ reasons ∧ namedBoardPhysician ∧ requiresDesignationAndNotice

/-- Section 51. Decision grounds, observation right and separate status-specific outcome classification. -/
def healthBasedDecisionAvailable
    (refusedExam reportFindsIncompatibility opportunityForObservations : Prop) : Prop :=
  opportunityForObservations ∧ (refusedExam ∨ reportFindsIncompatibility)

/-- Section 52. Reassessment on written application with medical report. -/
def healthDecisionReassessmentAvailable
    (section51Decision writtenApplication medicalReportFurnished : Prop) : Prop :=
  section51Decision ∧ writtenApplication ∧ medicalReportFurnished

/-- Section 52.1. Urgent measure and prior procedural rights, ending pending examination decision. -/
def provisionalHealthMeasureAvailable
    (professional immediateProtectionNeeded informedOfFacts opportunityForObservations : Prop) :
    Prop :=
  professional ∧ immediateProtectionNeeded ∧ informedOfFacts ∧ opportunityForObservations

/-- Section 52.2. Automatic accompanying delegation of powers under sections 48–50. -/
def examPowersDelegated
    (delegationUnder52_1 toCommitteeUnder62_1 : Prop) : Prop :=
  delegationUnder52_1 ∧ toCommitteeUnder62_1

/-- Section 53. Three appeal routes to Professions Tribunal. -/
def healthDecisionAppealable
    (decisionUnder51 decisionUnder52SecondParagraph decisionUnder52_1 : Prop) : Prop :=
  decisionUnder51 ∨ decisionUnder52SecondParagraph ∨ decisionUnder52_1

/-- Section 54. Duty to refrain to extent health obstructs practice or act. -/
def healthPracticeRestrictionApplies
    (healthObstructsProfessionalPracticeOrAct : Prop) : Prop :=
  healthObstructsProfessionalPracticeOrAct

/-- Section 55. Refresher requirements and separate restriction and repeated-failure consequences. -/
def refresherRequirementAvailable
    (orderMember inspectionRecommendation disciplinaryRecommendation prescribedCase : Prop) :
    Prop :=
  orderMember ∧ (inspectionRecommendation ∨ disciplinaryRecommendation ∨ prescribedCase)

/-- Section 55.0.1. Consensual restriction and written reassessment after inspection recommendations. -/
def consensualPracticeRestrictionAvailable
    (member consents : Prop) : Prop :=
  member ∧ consents

/-- Section 55.1. Specified judicial decision, opportunity for observations and separate termination events. -/
def judicialProvisionalMeasureAvailable
    (professional opportunityForObservations coveredJudicialDecision : Prop) : Prop :=
  professional ∧ opportunityForObservations ∧ coveredJudicialDecision

/-- Section 55.2. Reciprocal penalty and originating expiry. -/
def reciprocalDisciplineAvailable
    (opportunityForObservations domesticCoveredDiscipline foreignEquivalentDiscipline : Prop) :
    Prop :=
  opportunityForObservations ∧ (domesticCoveredDiscipline ∨ foreignEquivalentDiscipline)

/-- Section 55.3. Temporary removal pending requested material and certified-copy evidence. -/
def disciplinaryDocumentStrikeOffAvailable
    (requiredNecessaryInformationOrDocument provided : Prop) : Prop :=
  requiredNecessaryInformationOrDocument ∧ ¬ provided

/-- Section 55.4. Immediate service and appeal for decisions under sections 55.1–55.3. -/
def disciplinaryDecisionServiceAndAppealComply
    (coveredDecision immediatelyServedUnderCCP tribunalAppealAvailable : Prop) : Prop :=
  coveredDecision → immediatelyServedUnderCCP ∧ tribunalAppealAvailable

/-- Section 39.9.1. Government regulations require the listed consultations. -/
def culturallySafePracticeRegulationConsultationsComply
    (firstNationsConsulted inuitConsulted affectedOrdersConsulted : Prop) : Prop :=
  firstNationsConsulted ∧ inuitConsulted ∧ affectedOrdersConsulted

/-- Sections 41 and 42.1. The temporary permit is valid for one year and renewable. -/
def temporaryPermitDurationYears : Nat :=
  1

/-- Section 42.1. Authorized activities are within the profession and supported by skills
or required for the specified training or internship. -/
def restrictivePermitActivityComplies (boardDesignated memberActivity
    suitableSkills requiredTrainingOrPlacement compliesBoardConditions : Prop) : Prop :=
  boardDesignated ∧ memberActivity ∧ (suitableSkills ∨ requiredTrainingOrPlacement) ∧
    compliesBoardConditions

/-- Section 42.2. The second-paragraph permit holder may request modification on new skills or training. -/
def specialPermitModificationRequestAvailable (secondParagraphPermit relevantSkillsOrTrainingAcquired :
    Prop) : Prop :=
  secondParagraphPermit ∧ relevantSkillsOrTrainingAcquired

/-- Section 45. Reapplication to the same board within three years needs potentially decisive new facts. -/
def admissionReapplicationAllowed (sameBoard withinThreeYears newFactsMayWarrantDifferentDecision :
    Prop) : Prop :=
  sameBoard ∧ withinThreeYears → newFactsMayWarrantDifferentDecision

/-- Sections 45.2 and 55.3. The statutory proof rule applies to certified covered decisions made in Canada. -/
def certifiedDecisionProofApplies (coveredDecision certified renderedInCanada : Prop) : Prop :=
  coveredDecision ∧ certified ∧ renderedInCanada

/-- Section 45.2. Admission review can be deferred until necessary material is provided. -/
def admissionReviewMayBeDeferred (necessaryMaterialRequired provided : Prop) : Prop :=
  necessaryMaterialRequired ∧ ¬ provided

/-- Section 45.3. The board may refuse an assessed applicant for nonequivalent skills or knowledge. -/
def competenceBasedRefusalAvailable (authorizedAssessment skillsOrKnowledgeNotEquivalent
    opportunityForObservations : Prop) : Prop :=
  authorizedAssessment ∧ skillsOrKnowledgeNotEquivalent ∧ opportunityForObservations

/-- Section 45.3. The board may permit entry under limits until required remediation succeeds. -/
def assessedRestrictedEntryAvailable (authorizedAssessment opportunityForObservations
    limitsPendingRequiredRemediation : Prop) : Prop :=
  authorizedAssessment ∧ opportunityForObservations ∧ limitsPendingRequiredRemediation

/-- Section 46.0.1. Interrupted supervision ordinarily resumes on re-entry. -/
def supervisionResumesOnReentry (reentered interruptedSupervision boardDecidedOtherwise : Prop) :
    Prop :=
  reentered ∧ interruptedSupervision ∧ ¬ boardDecidedOtherwise

/-- Section 46.2. Special-authorization records remain off roll and outside the directory. -/
def specialAuthorizationRetentionComplies
    (authorizationIssued keptOutsideRollAndDirectory destroyed regulationPermitsDestruction :
      Prop) : Prop :=
  authorizationIssued → keptOutsideRollAndDirectory ∧ (destroyed → regulationPermitsDestruction)

/-- Section 49. The board substitutes on default after the corresponding 20-day trigger. -/
def medicalDesignationSubstitutionAvailable (failureToDesignateOrNotify : Prop)
    (daysSinceApplicableTrigger : Nat) : Prop :=
  failureToDesignateOrNotify ∧ 20 ≤ daysSinceApplicableTrigger

/-- Sections 49 and 49.1. Panel costs are allocated by designator, with shared third or sole-physician costs. -/
def examinationFeeAllocationComplies (solePhysician boardPaysOwnDesignate
    personPaysOwnDesignate sharedPhysicianCostSplitEqually : Prop) : Prop :=
  sharedPhysicianCostSplitEqually ∧ (¬ solePhysician → boardPaysOwnDesignate ∧ personPaysOwnDesignate)

inductive HealthDecision where
  | strikeOff | suspendOrRestrict | refuseRoll | enterWithRestriction | refusePriorApplication

/-- Section 51. Permissible outcomes differ by member status. -/
def healthDecisionMatchesStatus (isMember : Prop) : HealthDecision → Prop
  | .strikeOff | .suspendOrRestrict => isMember
  | .refuseRoll | .enterWithRestriction | .refusePriorApplication => ¬ isMember

/-- Section 52. The board may order a further examination after an insufficient report. -/
def repeatMedicalExamAvailable (establishedCompatibilityToBoardsSatisfaction : Prop) : Prop :=
  ¬ establishedCompatibilityToBoardsSatisfaction

/-- Section 52.1. A provisional measure continues until decision following the medical examination. -/
def provisionalHealthMeasureContinues (imposed decisionAfterExaminationRendered : Prop) : Prop :=
  imposed ∧ ¬ decisionAfterExaminationRendered

/-- Section 55. A covered restriction can continue pending satisfaction of refresher requirements. -/
def refresherRestrictionContinues (restrictionImposed requirementMet : Prop) : Prop :=
  restrictionImposed ∧ ¬ requirementMet

/-- Section 55. Repeated failure plus restriction or suspension and opportunity for observations
may support permanent restriction or striking off. -/
def refresherFinalMeasureAvailable (repeatedFailure currentRestrictionOrSuspension
    opportunityForObservations : Prop) : Prop :=
  repeatedFailure ∧ currentRestrictionOrSuspension ∧ opportunityForObservations

/-- Section 55.0.1. Reassessment requires written application and inspection recommendations. -/
def consensualRestrictionReassessmentAvailable (writtenApplication recommendationsObtained :
    Prop) : Prop :=
  writtenApplication ∧ recommendationsObtained

/-- Section 55.1. Any of the three specified events ends the provisional measure. -/
def judicialProvisionalMeasureContinues (imposed syndicDeclines finalEnforceableComplaintDecision
    originalDecisionQuashed : Prop) : Prop :=
  imposed ∧ ¬ syndicDeclines ∧ ¬ finalEnforceableComplaintDecision ∧ ¬ originalDecisionQuashed

/-- Section 55.2. Reciprocal penalty expires with the originating sanction. -/
def reciprocalPenaltyContinues (imposed originalPenaltyExpired : Prop) : Prop :=
  imposed ∧ ¬ originalPenaltyExpired

end QuebecLaw.ProfessionalCode.CaregiverExceptionsAndProfessionalAdmission

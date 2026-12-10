namespace QuebecLaw.EnvironmentQuality.Provisions451To495

def cessationNoticeDuty70_18 (authorizationHolder totalOrPartialCessation : Prop) : Prop :=
  authorizationHolder ∧ totalOrPartialCessation

def authorizationCancelled70_18 (totalCessation restorationOrPostClosureTerm
    maintainedByMinisterAtHoldersRequest : Prop) : Prop :=
  totalCessation ∧ ¬ restorationOrPostClosureTerm ∧ ¬ maintainedByMinisterAtHoldersRequest

def partialCessationDecision70_18_1 (partialCessationOfAuthorizedActivities priorNoticeUnderJ3 : Prop)
    (observationDays : Nat) : Prop :=
  partialCessationOfAuthorizedActivities ∧ priorNoticeUnderJ3 ∧ 15 ≤ observationDays

def hazardousMaterialsRegulationPower70_19 (governmentRegulation enumeratedSubject : Prop) : Prop :=
  governmentRegulation ∧ enumeratedSubject

def municipalityMustCloseBathingPlace83 (poolBeachOrOtherBathingPlace
    consideredHealthDangerAfterInquiry madeSanitary : Prop) : Prop :=
  poolBeachOrOtherBathingPlace ∧ consideredHealthDangerAfterInquiry ∧ ¬ madeSanitary

def sanitationRegulationPower87 (statutoryTopic workerProtectionStandardUnderS21 : Prop) : Prop :=
  statutoryTopic ∧ ¬ workerProtectionStandardUnderS21

def supervisionDuty90 (coveredEnergySource : Prop) : Prop := coveredEnergySource

def regulatedUse91 (ownsOrUsesCoveredSource applicableTermsConditionsAndStandardsMet : Prop) :
    Prop :=
  ownsOrUsesCoveredSource → applicableTermsConditionsAndStandardsMet

def energySourceRegulationPower92 (ministerRecommendation authorizedTopic : Prop) : Prop :=
  ministerRecommendation ∧ authorizedTopic

def energyDivisionExcluded93 (santeQuebec coveredHealthInstitution coveredMedicalLaboratory : Prop) :
    Prop :=
  santeQuebec ∨ coveredHealthInstitution ∨ coveredMedicalLaboratory

def municipalNoiseEquipmentPower94 (necessaryForNoiseSupervision inMunicipality : Prop) : Prop :=
  necessaryForNoiseSupervision ∧ inMunicipality

inductive NoiseRegulationTopic where
  | abusiveOrUselessNoise | noiseGeneratingEquipmentUse | noiseIntensity
  deriving DecidableEq

def noiseRegulationTopics95 : List NoiseRegulationTopic :=
  [.abusiveOrUselessNoise, .noiseGeneratingEquipmentUse, .noiseIntensity]

def generalRegulationAuthority95_1 (enumeratedTopic : Prop) : Prop := enumeratedTopic

def waterChargeReview95_1 (waterUseChargeUnderParagraph11Or12 : Prop)
    (yearsSinceReview : Nat) : Prop :=
  waterUseChargeUnderParagraph11Or12 → yearsSinceReview ≤ 5

def wasteFeeAllocation95_2 (regulationUnderParagraph11Or12 wasteDisposalOrEliminationFee
    paidToRecuperationAndRecyclingSociety forRecoveryAndReclamationFunctions : Prop) : Prop :=
  regulationUnderParagraph11Or12 ∧ wasteDisposalOrEliminationFee ∧
    paidToRecuperationAndRecyclingSociety ∧ forRecoveryAndReclamationFunctions

def ministerialFeeRegulation95_3 (coveredDocumentOrDeclaration basedOnProcessingCosts : Prop) :
    Prop :=
  coveredDocumentOrDeclaration ∧ basedOnProcessingCosts

def strategicAssessmentRequired95_10 (administrationProgramOrDraftAmendment regulationDesignates
    governmentSelectedOtherProgram : Prop) : Prop :=
  administrationProgramOrDraftAmendment ∧
    (regulationDesignates ∨ governmentSelectedOtherProgram)

def discretionaryAssessmentGate95_10 (likelySignificantEffects administrationRequested
    exceptionalGovernmentInitiative : Prop) : Prop :=
  likelySignificantEffects ∧ (administrationRequested ∨ exceptionalGovernmentInitiative)

def committeeComposition95_11 (ministerialRepresentatives civilSocietyMembers : Nat) : Prop :=
  ministerialRepresentatives = 5 ∧ civilSocietyMembers = 3

def initialAssessmentNotice95_12 (assessmentRequired administrationNotifiesMinisterFirst
    ministerThenNotifiesCommittee : Prop) : Prop :=
  assessmentRequired → administrationNotifiesMinisterFirst ∧ ministerThenNotifiesCommittee

def scopingReport95_13 (definedScopeNatureExtent prescribedInformation submittedForOpinion
    committeeTimelyWrittenComments reportUnsatisfactory amendedReflectingComments
    finalCopyToCommitteeAndMinister : Prop) : Prop :=
  definedScopeNatureExtent ∧ prescribedInformation ∧ submittedForOpinion ∧
    committeeTimelyWrittenComments ∧ (reportUnsatisfactory → amendedReflectingComments) ∧
    finalCopyToCommitteeAndMinister

def environmentalPreview95_14 (scopingReportSatisfactory takesCommitteeCommentsIntoAccount
    describesExpectedEffects includesOtherPrescribedInformation : Prop) : Prop :=
  scopingReportSatisfactory → takesCommitteeCommentsIntoAccount ∧ describesExpectedEffects ∧
    includesOtherPrescribedInformation

def previewConsultation95_15 (targetedOrBroad followsScopingReport compliesWithApplicableRegulation :
    Prop) : Prop :=
  targetedOrBroad ∧ followsScopingReport ∧ compliesWithApplicableRegulation

def finalReport95_16 (afterConsultation consultationAccountAndSummary adjustmentsAndJustification
    applicableMonitoringMeasuresAndReports prescribedInformation sentToCommittee timelyComments
    revisionNecessary revisedForComments : Prop) : Prop :=
  afterConsultation ∧ consultationAccountAndSummary ∧ adjustmentsAndJustification ∧
    applicableMonitoringMeasuresAndReports ∧ prescribedInformation ∧ sentToCommittee ∧
    timelyComments ∧ (revisionNecessary → revisedForComments)

end QuebecLaw.EnvironmentQuality.Provisions451To495

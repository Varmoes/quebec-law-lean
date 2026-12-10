namespace QuebecLaw.GuidedLandTransportSafety.Provisions047To091

/-- S-3.3, s. 47. -/
def operatorImplementsWorkPermitHolderStandards
    (applicableStandardsImplementedInEnterprise : Prop) : Prop :=
  applicableStandardsImplementedInEnterprise

/-- S-3.3, s. 48. -/
def permanentGuidewayAbandonmentNoticeSatisfied
    (railway dailyNoticePublished : Prop) (monthsOfMinisterNotice : Nat) : Prop :=
  3 ≤ monthsOfMinisterNotice ∧ (railway → dailyNoticePublished)

/-- S-3.3, s. 49. -/
def guidedTransportTrafficMaintenanceReportSatisfied
    (sentToMinister compliesWithPrescribedFrequencyFormAndContent : Prop) : Prop :=
  sentToMinister ∧ compliesWithPrescribedFrequencyFormAndContent

/-- S-3.3, s. 50. -/
def guidedTransportSafetyCodeRegulationAuthority
    (regulationAdoptsCode forGuidedLandTransportSystems : Prop) : Prop :=
  regulationAdoptsCode ∧ forGuidedLandTransportSystems

/-- S-3.3, s. 51. -/
def guidedTransportManufacturerInstructionsBindingGate
    (manufacturerInstructionsWithinScope safetyCodeMakesBinding : Prop) : Prop :=
  manufacturerInstructionsWithinScope ∧ safetyCodeMakesBinding

/-- S-3.3, s. 52. -/
def guidedTransportExternalStandardBindingGate
    (recognizedExternalStandard safetyCodeMakesBinding : Prop) : Prop :=
  recognizedExternalStandard ∧ safetyCodeMakesBinding

/-- S-3.3, s. 53. -/
def guidedTransportSafetyCodeDifferentiationAllowed
    (variationByGuidedTransportSystemClass : Prop) : Prop :=
  variationByGuidedTransportSystemClass

/-- S-3.3, s. 54. -/
def governmentGuidedTransportRegulationSubjectAuthorized
    (matterWithinEnumeratedStatutoryAuthority : Prop) : Prop :=
  matterWithinEnumeratedStatutoryAuthority

/-- S-3.3, s. 54.1. -/
def exceptionalEquivalentSafetyRuleAuthorizationGate
    (ministerAuthorizes exceptionalMeasure ministerFindsEquivalentSafety authorizedExtentRespected : Prop) : Prop :=
  ministerAuthorizes ∧
    exceptionalMeasure ∧ ministerFindsEquivalentSafety ∧ authorizedExtentRespected

/-- S-3.3, s. 55. -/
def operatorSafetyRuleImplementationAuthorized
    (withinSafetyCodeSubject compliesWithCodeAndDivision ministerApproved : Prop) : Prop :=
  withinSafetyCodeSubject ∧ compliesWithCodeAndDivision ∧ ministerApproved

/-- S-3.3, s. 56. -/
def operatorSafetyRuleConsultationSatisfied
    (madeCopiesAvailable notifiedIntentionToSubmit affordedOpportunityForViews : Prop) : Prop :=
  madeCopiesAvailable ∧ notifiedIntentionToSubmit ∧ affordedOpportunityForViews

/-- S-3.3, s. 57. -/
def ministerialSafetyRuleApplicationDocumentsSatisfied
    (copyOfProposedRules consultationAndResponseRecord departuresApplicable departureReasonsAndNatureIncluded : Prop) : Prop :=
  copyOfProposedRules ∧
    consultationAndResponseRecord ∧ (departuresApplicable → departureReasonsAndNatureIncluded)

/-- S-3.3, s. 58. -/
def ministerSafetyRuleConsultationSatisfied
    (solicitedExpertAdvice informedOperatorForthwithInWriting operatorWithinMetropolitanJurisdiction consultedAuthority : Prop) : Prop :=
  (solicitedExpertAdvice → informedOperatorForthwithInWriting) ∧
    (operatorWithinMetropolitanJurisdiction → consultedAuthority)

/-- S-3.3, s. 59. -/
def ministerSafetyRulePartialApprovalAvailable (proposedSafetyRulesSubmitted : Prop) : Prop :=
  proposedSafetyRulesSubmitted

/-- S-3.3, s. 60. -/
def ministerSafetyRuleDecisionTransmissionTimely
    (written reasoned transmittedToOperator : Prop) (countableDaysAfterApplication : Nat) : Prop :=
  written ∧ reasoned ∧ transmittedToOperator ∧ countableDaysAfterApplication ≤ 60

/-- S-3.3, s. 61. -/
def approvedSafetyRulesPublicationSatisfied
    (publishedRules publishedApprovingDecision compliedWithMinisterialPlaceMannerAndTime : Prop) : Prop :=
  publishedRules ∧ publishedApprovingDecision ∧ compliedWithMinisterialPlaceMannerAndTime

/-- S-3.3, s. 62. -/
def approvedSafetyRulesInForce (dateKey specifiedEffectiveDate : Nat) : Prop :=
  specifiedEffectiveDate ≤ dateKey

/-- S-3.3, s. 63. -/
def metroSafetyRuleOrdinarySubdivisionException
    (metroOperatedUnderTransitAuthoritiesAct section64RequiresApplication : Prop) : Prop :=
  metroOperatedUnderTransitAuthoritiesAct ∧ ¬ section64RequiresApplication

/-- S-3.3, s. 63, para. 2. The source carries a deferred commencement marker. -/
def metroSafetyRuleTransmissionRequired
    (paragraphCommencementVerified metroSafetyRule : Prop) : Prop :=
  paragraphCommencementVerified ∧ metroSafetyRule

/-- S-3.3, s. 64. -/
def ministerMayRequireGuidedTransportSafetyRules
    (concernsSubjectPermittedInSafetyCode : Prop) : Prop :=
  concernsSubjectPermittedInSafetyCode

/-- S-3.3, s. 65. -/
def ministerMayImposeGuidedTransportSafetyRules
    (missedSubmissionPeriod rejectedForSafety emergencyDuringSubmissionWindow : Prop) : Prop :=
  missedSubmissionPeriod ∨ rejectedForSafety ∨ emergencyDuringSubmissionWindow

/-- S-3.3, s. 66. -/
def ministerSafetyRuleConsultationRequired (emergency : Prop) : Prop :=
  ¬ emergency

/-- S-3.3, s. 67. -/
def imposedSafetyRulesDecisionTransmissionSatisfied
    (written reasoned transmittedToOperator : Prop) (daysElapsed : Nat) : Prop :=
  written ∧ reasoned ∧ transmittedToOperator ∧ daysElapsed ≤ 10

/-- S-3.3, s. 68. -/
def imposedSafetyRulesPublicationSatisfied
    (rulesAndDecisionPublished inMinisterialManner : Prop) : Prop :=
  rulesAndDecisionPublished ∧ inMinisterialManner

/-- S-3.3, s. 69. -/
def guidedTransportInspectorDocumentDemandGate
    (authorizedInspector reasonableGroundsOfRelevantInformation : Prop) : Prop :=
  authorizedInspector ∧ reasonableGroundsOfRelevantInformation

/-- S-3.3, s. 70. -/
def guidedTransportInspectorMustAlertMinister
    (inspectorJudgesGuidewayTrafficPresentsSafetyRisk : Prop) : Prop :=
  inspectorJudgesGuidewayTrafficPresentsSafetyRisk

/-- S-3.3, s. 71. -/
def ministerMayLiftGuidedTransportTrafficRestriction
    (ministerJudgesTrafficNoLongerSafetyRisk : Prop) : Prop :=
  ministerJudgesTrafficNoLongerSafetyRisk

/-- S-3.3, s. 72. -/
def guidedTransportInspectionObstructionProhibited
    (coveredHindranceMisleadingOrRefusalOfRelevantMaterial : Prop) : Prop :=
  coveredHindranceMisleadingOrRefusalOfRelevantMaterial

/-- S-3.3, s. 73. -/
def guidedTransportInspectorCertificateDutySatisfied
    (certificateRequested showedCertificateOfCapacity : Prop) : Prop :=
  certificateRequested → showedCertificateOfCapacity

/-- S-3.3, s. 74. -/
def guidedTransportEnforcementInquiryAvailable
    (ministerOrAuthorizedPerson matterRelevantToEnforcement : Prop) : Prop :=
  ministerOrAuthorizedPerson ∧ matterRelevantToEnforcement

/-- S-3.3, s. 75. -/
def guidedTransportAccidentOrDefectInquiryAvailable
    (ministerOrAuthorizedActor qualifyingAccident qualifyingComplaint : Prop) : Prop :=
  ministerOrAuthorizedActor ∧ (qualifyingAccident ∨ qualifyingComplaint)

/-- S-3.3, s. 76. -/
def guidedTransportInterimInquiryOrderAvailable
    (ministerOrAuthorizedActor inquiryInProgress considersSituationUnsafe : Prop) : Prop :=
  ministerOrAuthorizedActor ∧ inquiryInProgress ∧ considersSituationUnsafe

/-- S-3.3, s. 77. -/
def guidedTransportInquiryCorrectionDuty
    (conclusionsFindDefect specifyCorrections personResponsible : Prop) : Prop :=
  conclusionsFindDefect ∧ specifyCorrections ∧ personResponsible

/-- S-3.3, s. 78. -/
def guidedTransportInquiryCommissionerPowerAvailable
    (ministerOrDelegate actingForInquiry incorporatedCommissionerPower imprisonmentPower : Prop) : Prop :=
  ministerOrDelegate ∧ actingForInquiry ∧ incorporatedCommissionerPower ∧ ¬ imprisonmentPower

/-- S-3.3, s. 79. -/
def guidedTransportDelegationEffectiveDay
    (gazettePublicationDay : Nat) (specifiedLaterDay : Option Nat) : Nat :=
  specifiedLaterDay.elim gazettePublicationDay (max gazettePublicationDay)

/-- S-3.3, s. 80. -/
def guidedTransportMinisterMayCommissionPublicHearing
    (ministerCommissionedPersonOrBody publicHearingInMinisterName : Prop) : Prop :=
  ministerCommissionedPersonOrBody ∧ publicHearingInMinisterName

/-- S-3.3, s. 81. -/
def guidedTransportHigherFineRange (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (1000, 2000) else (5000, 10000)

/-- S-3.3, s. 82. -/
def guidedTransportLowerFineRange (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (200, 500) else (400, 1000)

/-- S-3.3, s. 83. -/
def guidedTransportAidingOffenceGate
    (aidedByActOrOmission knewOrShouldKnowOfProbableAssistance : Prop) : Prop :=
  aidedByActOrOmission ∧ knewOrShouldKnowOfProbableAssistance

/-- S-3.3, s. 84. -/
def guidedTransportInducementOffenceGate
    (abettedCounselledOrCommanded knewOrShouldKnowOfProbableOffence : Prop) : Prop :=
  abettedCounselledOrCommanded ∧ knewOrShouldKnowOfProbableOffence

/-- S-3.3, s. 85.1. -/
def guidedTransportSafetyInstrumentsOutsideRegulationsAct
    (instrumentWithinStatutoryException : Prop) : Prop :=
  instrumentWithinStatutoryException

/-- S-3.3, s. 88. -/
def guidedLandTransportSafetyAdministrator : String :=
  "Minister of Transport"

end QuebecLaw.GuidedLandTransportSafety.Provisions047To091

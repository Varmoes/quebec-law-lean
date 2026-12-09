namespace QuebecLaw.LabourCode

def section100_1ProceedingsBarred (actWithinArbitratorDuties goodFaith : Bool) : Bool :=
  actWithinArbitratorDuties && goodFaith

def section100_1_1AssessorsRequired (partiesAgree : Bool) (daysAfterAppointment : Nat) : Bool :=
  partiesAgree && decide (daysAfterAppointment ≤ 15)

def section100_1_1DesignationTimely (daysAfterArbitratorAppointment : Nat) : Bool :=
  decide (daysAfterArbitratorAppointment ≤ 15)

def section100_1_1MayProceedWithoutAssessor
    (partyRefusedToImplementAgreementInTime dulyConvenedAssessorAbsent : Bool) : Bool :=
  partyRefusedToImplementAgreementInTime || dulyConvenedAssessorAbsent

inductive ArbitrationReplacement
  | originalAppointmentProcedure
  | designationByOriginallyDesignatingParty
  deriving DecidableEq

def section100_1_2ReplacementProcedure (replacingArbitrator : Bool) : ArbitrationReplacement :=
  if replacingArbitrator then .originalAppointmentProcedure else .designationByOriginallyDesignatingParty

def section100_1_2MayContinueWithoutReplacement (partyMissedArbitratorsDeadline : Bool) : Bool :=
  partyMissedArbitratorsDeadline

def section100_2InquiryComplies
    (proceededDiligently collectiveAgreementPrescribesOtherwise followedAgreement
      followedArbitratorsChosenProcedureAndModeOfProof : Bool) : Bool :=
  proceededDiligently &&
    (if collectiveAgreementPrescribesOtherwise then followedAgreement
     else followedArbitratorsChosenProcedureAndModeOfProof)

def section100_2OwnMotionHearingCallPermitted : Bool := true

def section100_2PrehearingConferencePermitted (forStatutoryPurposes : Bool) : Bool :=
  forStatutoryPurposes

def section100_2PrehearingConferenceRequired (partyApplied : Bool) : Bool :=
  partyApplied

def section100_2_1RejectionOnFormOrProcedureBarred
    (rejectionOnGroundOfFormDefectOrProcedureIrregularity : Bool) : Bool :=
  rejectionOnGroundOfFormDefectOrProcedureIrregularity

def section100_3AcknowledgmentAndFilingRequired
    (writtenNoticeOfFullOrPartialSettlementOrDiscontinuance seizedOfGrievance : Bool) : Bool :=
  writtenNoticeOfFullOrPartialSettlementOrDiscontinuance && seizedOfGrievance

def section100_3_1DefaultTimingComplies (daysBeforeHearing : Nat) : Bool :=
  decide (30 ≤ daysBeforeHearing)

def section100_3_1TimingComplies (prehearingDeadlineAgreed metAgreedDeadline urgent
    alternativeOrderedForProperAdministrationOfJustice : Bool) (daysBeforeHearing : Nat) : Bool :=
  urgent || alternativeOrderedForProperAdministrationOfJustice ||
    (if prehearingDeadlineAgreed then metAgreedDeadline
     else section100_3_1DefaultTimingComplies daysBeforeHearing)

def section100_3_1DisclosureComplies
    (intendsToProduceEvidence copiesProvidedToOtherPartiesAndArbitrator proofFiledWithArbitrator
      witnessAndAffidavitListsCommunicatedExceptIdentitiesWithValidCause timingComplies : Bool) :
    Bool :=
  (!intendsToProduceEvidence || (copiesProvidedToOtherPartiesAndArbitrator && proofFiledWithArbitrator)) &&
    witnessAndAffidavitListsCommunicatedExceptIdentitiesWithValidCause && timingComplies

def section100_4SittingMustBePublic (arbitratorOrderedInCamera : Bool) : Bool :=
  !arbitratorOrderedInCamera

def section100_5HearingOpportunityComplies (association employer employee : Bool) : Bool :=
  association && employer && employee

def section100_5MayProceedWithoutInterestedParty
    (writtenNoticeOfDateTimeAndPlace failedToAppearOrRefusedToBeHeard : Bool)
    (clearDaysNotice : Nat) : Bool :=
  writtenNoticeOfDateTimeAndPlace && failedToAppearOrRefusedToBeHeard &&
    decide (5 ≤ clearDaysNotice)

def section100_5RecourseOnAbsenceGroundBarred (dulyProceededWithoutInterestedParty : Bool) : Bool :=
  dulyProceededWithoutInterestedParty

def section100_6SummonsPermitted (partyRequestedOrArbitratorInitiated faciallyFrivolous : Bool) :
    Bool :=
  partyRequestedOrArbitratorInitiated && !faciallyFrivolous

def section100_6SummonsServiceTimely (clearDaysBeforeAppearance : Nat) : Bool :=
  decide (5 ≤ clearDaysBeforeAppearance)

def section100_6CompulsionAvailable (dulySummoned refusedAppearanceTestimonyOrProduction : Bool) :
    Bool :=
  dulySummoned && refusedAppearanceTestimonyOrProduction

def section100_6OathMayBeRequiredAndAdministered (witness : Bool) : Bool :=
  witness

def section100_6SuperiorCourtWitnessIndemnityPayable (summoned receivesSalaryDuringPeriod : Bool) :
    Bool :=
  summoned && !receivesSalaryDuringPeriod

def section100_6TravelAndLivingExpensesPayable (summoned : Bool) : Bool :=
  summoned

inductive ArbitrationWitnessExpenseAllocation
  | proposingParty
  | equalSharesByParties
  deriving DecidableEq

def section100_6WitnessExpenseAllocation (onArbitratorsInitiative : Bool) :
    ArbitrationWitnessExpenseAllocation :=
  if onArbitratorsInitiative then .equalSharesByParties else .proposingParty

def section100_7WitnessQuestionPermitted (arbitratorDeemsQuestionUseful : Bool) : Bool :=
  arbitratorDeemsQuestionUseful

def section100_8RefusalOnIncriminationOrExposureGroundPermitted : Bool := false

def section100_8AnswerUseBarred
    (objectedOnIncriminationOrExposureGround againstWitness inQuebecStatutoryPenalProceeding : Bool) :
    Bool :=
  objectedOnIncriminationOrExposureGround && againstWitness && inQuebecStatutoryPenalProceeding

def section100_9VisitPermitted (requestedOrInitiated placeRelatesToReferredGrievance : Bool) : Bool :=
  requestedOrInitiated && placeRelatesToReferredGrievance

def section100_9PartiesMustBeInvited (visitOccurs : Bool) : Bool :=
  visitOccurs

inductive Section100_9Text
  | french
  | english
  deriving DecidableEq

def section100_9PropertyExaminationPermitted (version : Section100_9Text)
    (coveredVisit workplaceVisit propertyRelatesToGrievance : Bool) : Bool :=
  coveredVisit && propertyRelatesToGrievance && (decide (version = .french) || workplaceVisit)

def section100_9QuestioningPermitted (coveredVisit personPresent : Bool) : Bool :=
  coveredVisit && personPresent

inductive AllegedViolenceEvidence
  | reputation
  | sexualBehaviour (factOfProceeding invokedToAttackCredibility : Bool)
  | didNotAskForConductToCease
  | didNotComplainOrSeekRecourse
  | reportingDelay (usedForDeadlineReliefReasonableGrounds : Bool)
  | maintainedRelationsWithAllegedPerpetrator
  | other

def section100_9_1IrrelevancePresumed (allegesSexualOrSpousalViolence : Bool)
    (evidence : AllegedViolenceEvidence) : Bool :=
  allegesSexualOrSpousalViolence &&
    match evidence with
    | .sexualBehaviour factOfProceeding attacksCredibility => !factOfProceeding && attacksCredibility
    | .reportingDelay usedForDeadlineRelief => !usedForDeadlineRelief
    | .other => false
    | _ => true

def section100_9_1InCameraArticle209DebateRequired
    (admissibilityDebateAboutCoveredFact : Bool) : Bool :=
  admissibilityDebateAboutCoveredFact

def section100_10ArbitrationReferralRequired (disagreementAboutConditionsUnder59Or93_5 : Bool) :
    Bool :=
  disagreementAboutConditionsUnder59Or93_5

def section100_11AwardComplies (basedOnEvidenceCollectedAtInquiry : Bool) : Bool :=
  basedOnEvidenceCollectedAtInquiry

inductive GrievanceArbitratorPower
  | interpretAndApplyLaw (necessaryToSettleGrievance : Bool)
  | setEmployerOverpaymentReimbursementTerms
  | orderLegalRateInterestFromGrievanceFiling
  | fixAwardAmount (partyRequested : Bool)
  | correctDecision (writingCalculationOrOtherClericalError : Bool)
  | protectPartyRightsIncludingByProvisionalOrder

def section100_12PowerAvailable : GrievanceArbitratorPower → Bool
  | .interpretAndApplyLaw necessary => necessary
  | .fixAwardAmount requested => requested
  | .correctDecision clerical => clerical
  | _ => true

def section100_12AdditionalInterestIndemnityRate (taxAdministrationRate legalRate : Nat) : Nat :=
  taxAdministrationRate - legalRate

inductive GrievanceDisciplinaryDecision
  | confirm
  | setAside
  | amend (conformsToSpecificAgreementSanction fairAndReasonableInCircumstances : Bool)
  | substitute (fairAndReasonableInCircumstances : Bool)

def section100_12DisciplinaryDecisionPermitted
    (specificAgreementSanction : Bool) (decision : GrievanceDisciplinaryDecision) : Bool :=
  match decision with
  | .amend conforms fair => if specificAgreementSanction then conforms else fair
  | .substitute fair => !specificAgreementSanction && fair
  | _ => true

def section100_16ArbitratorMayReopenInquiryOnOwnMotion : Bool := true

end QuebecLaw.LabourCode

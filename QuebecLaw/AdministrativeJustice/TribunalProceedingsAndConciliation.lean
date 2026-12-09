namespace QuebecLaw.AdministrativeJustice

def section103TribunalMustVerifyOpportunityToRetainCounsel
    (proceedingUnderProtectionActSection21 : Bool) : Bool :=
  proceedingUnderProtectionActSection21

def section104StaffMustAssistWithWrittenProceeding (assistanceRequested : Bool) : Bool :=
  assistanceRequested

def section105TribunalMayAcceptDespiteDefect (writtenProceedingHasDefectOrIrregularity : Bool) :
    Bool :=
  writtenProceedingHasDefectOrIrregularity

def section106TribunalMayRelieveFromDefault
    (statutoryDeadlineMissed establishedValidReasonsUnableToActSooner
      tribunalConsidersNoSeriousHarmToAnotherParty : Bool) : Bool :=
  statutoryDeadlineMissed && establishedValidReasonsUnableToActSooner &&
    tribunalConsidersNoSeriousHarmToAnotherParty

def section107MemberMayOrderStay (motionHeardAndDecidedByPreference urgency
    riskOfSeriousAndIrreparableHarm : Bool) : Bool :=
  motionHeardAndDecidedByPreference && (urgency || riskOfSeriousAndIrreparableHarm)

def section107ExecutionSuspendedAndProceedingHasPriority
    (statutoryStay memberStayOrdered : Bool) : Bool :=
  statutoryStay || memberStayOrdered

def section108TribunalMaySupplyProcedure
    (noApplicableProvision consistentWithLaw consistentWithTribunalRules : Bool) : Bool :=
  noApplicableProvision && (consistentWithLaw || consistentWithTribunalRules)

def section109RuleAdoptionComplies (memberCount approvingMembers : Nat)
    (governmentApproved rulesSpecifyApplicationOfChapterOrSpecialAct : Bool) : Bool :=
  governmentApproved && rulesSpecifyApplicationOfChapterOrSpecialAct &&
    decide (memberCount < 2 * approvingMembers ∧ approvingMembers ≤ memberCount)

inductive TribunalRuleVariation where
  | byDivision
  | bySubjectWithinSocialAffairs

def section109RuleVariationPermitted (_variation : TribunalRuleVariation) : Bool := true

inductive TribunalOriginatingTimeClass where
  | ordinary
  | socialAffairs
  | administrativeReviewUndisposedByStatutoryDeadline

def section110MotionFilingDeadlineDays (timeClass : TribunalOriginatingTimeClass) : Option Nat :=
  match timeClass with
  | .ordinary => some 30
  | .socialAffairs => some 60
  | .administrativeReviewUndisposedByStatutoryDeadline => none

inductive TribunalMotionFilingOffice where
  | tribunalSecretariat
  | courtOfQuebecOffice

def section110MotionFiledInTime (_office : TribunalMotionFilingOffice)
    (timeClass : TribunalOriginatingTimeClass) (daysSinceApplicableTrigger : Nat) : Bool :=
  match section110MotionFilingDeadlineDays timeClass with
  | some days => decide (daysSinceApplicableTrigger ≤ days)
  | none => true

def section110ClerkMustForwardMotionForthwith (office : TribunalMotionFilingOffice) : Bool :=
  match office with
  | .tribunalSecretariat => false
  | .courtOfQuebecOffice => true

def section111MotionContentsComply (statesContestedDecisionOrOriginatingFacts statesBriefGrounds
    statesConclusionsSought meetsTribunalRules hasRepresentative providesRepresentativeContactDetails :
      Bool) : Bool :=
  statesContestedDecisionOrOriginatingFacts && statesBriefGrounds && statesConclusionsSought &&
    meetsTribunalRules && (!hasRepresentative || providesRepresentativeContactDetails)

def section112AdaptedCivilProcedureArticles76And77NoticeRulesApply : Bool := true

def section113SecretaryMustSendMotionCopyToRespondentAndStatutoryRecipients
    (receivedMotion : Bool) : Bool :=
  receivedMotion

def section114AuthorityTransmissionComplies
    (includesRelevantRecord includesRepresentativeContactDetails
      sentToTribunalSecretaryAndApplicant : Bool) (daysAfterReceiptOfMotionCopy : Nat) : Bool :=
  includesRelevantRecord && includesRepresentativeContactDetails &&
    sentToTribunalSecretaryAndApplicant && decide (daysAfterReceiptOfMotionCopy ≤ 30)

structure MunicipalAssessmentRecordTransmission where
  reviewApplicationAndAssessorsProposalOrDecision : Bool
  documentsReceivedForReviewAndReferenced : Bool
  certificatesIssuedSinceMotionIfAny : Bool

def section114MunicipalTransmissionComplies (record : MunicipalAssessmentRecordTransmission)
    (daysAfterReceiptOfMotionCopy : Nat) : Bool :=
  record.reviewApplicationAndAssessorsProposalOrDecision &&
    record.documentsReceivedForReviewAndReferenced && record.certificatesIssuedSinceMotionIfAny &&
    decide (daysAfterReceiptOfMotionCopy ≤ 30)

def section114AccessRemainsGovernedBySendingAuthorityAct : Bool := true

def section114_1TribunalMayFixFairAndReasonableIndemnity
    (recordNotSentWithinSection114Time applicantRequested : Bool) : Bool :=
  recordNotSentWithinSection114Time && applicantRequested

def section115MayDismissOrConditionProceeding (motionMade proceedingDeemedImproperOrDilatory :
    Bool) : Bool :=
  motionMade && proceedingDeemedImproperOrDilatory

def section116MaySuspendForAuthorityToRule (authorityOmittedRequiredRuling hearingDateFixed :
    Bool) : Bool :=
  authorityOmittedRequiredRuling && !hearingDateFixed

def section116HearAsProceedingAgainstOriginalDecision
    (allottedSuspensionTimeExpired proceedingMaintained : Bool) : Bool :=
  allottedSuspensionTimeExpired && proceedingMaintained

inductive AdministrativeReferralSubject where
  | parentalInsuranceChapterFour (section49Exception : Bool)
  | quebecPensionPlanTitleThree (section76Exception : Bool)
  | other

def section117MustReferQuestionToCourtOfQuebecAndNotifyRevenueMinister
    (socialAffairsProceeding : Bool) (subject : AdministrativeReferralSubject) : Bool :=
  socialAffairsProceeding && match subject with
  | .parentalInsuranceChapterFour exception | .quebecPensionPlanTitleThree exception => !exception
  | .other => false

def section117MustReturnToTribunal (courtRulingEndsDispute : Bool) : Bool := !courtRulingEndsDispute

def section118MayJoinCases (orderedByPresidentOrResponsibleVicePresident substantiallySameQuestions
    subjectMattersSuitablyCombined _sameParties : Bool) : Bool :=
  orderedByPresidentOrResponsibleVicePresident &&
    (substantiallySameQuestions || subjectMattersSuitablyCombined)

def section118TribunalMayRevokeJoinder (hearingMatter betterServesJustice : Bool) : Bool :=
  hearingMatter && betterServesJustice

/-- Each constructor represents the specific, qualifying application under its source provision. -/
inductive AdministrativePriorityProceeding where
  | prescriptionDrugManufacturerOrWholesalerRecognitionWithdrawal
  | expropriationSection11MarketValueOfTransferredRight
  | expropriationSection30RemainderOfImmovable
  | expropriationSection35Discontinuance
  | expropriationSection52ParagraphOneDetailedDeclaration
  | expropriationSection64ExtendsPreHearingExamination
  | expropriationSection65TerminatesPreHearingExamination
  | expropriationSection71ParagraphOneSupplementalProvisionalIndemnity
  | expropriationSection74ExpenditureBudgetDisagreement
  | expropriationSection78ParagraphTwoDisplacesStructure
  | protectionActSection21InstitutionalConfinement
  | agriculturalLandActSection21_1CommissionOrder
  | enterprisePublicitySection139ParagraphOneEnumeratedRegistryProceeding
  | enterprisePublicitySection139ParagraphTwoEnumeratedRegistryProceeding
  | childcareSection105_1HealthOrSafetyOrder
  | preHospitalEmergencySection57SpecifiedAmbulancePermitOrShareDecision
  | inuitAndNaskapiHealthSection346_0_16SpecifiedComplianceCertificateDecision
  | healthGovernanceSections601Or634SpecifiedAuthorizationDecision
  | evacuationAndRelocationFromUnauthorizedOrUnlicensedPlace
  | healthGovernanceSection667_20AuthorizationRevokedOrNotRenewed
  | highwaySafetySection202_6_11SpeedingSuspension30Or60Days
  | highwaySafetySection202_6_11AlcoholOrDrugsSuspension90Days
  | highwaySafetySection209_14VehicleRecoveryDenied

def section119HasHearingAndDecisionPriority (specifiedProceeding : Option AdministrativePriorityProceeding) :
    Bool :=
  specifiedProceeding.isSome

inductive CaseManagementConvenor where
  | tribunalPresident
  | responsibleVicePresident
  | memberDesignatedByEither

def section119_1MayConveneConference (_official : CaseManagementConvenor)
    (circumstancesWarrant ownInitiativeOrPartyRequest : Bool) : Bool :=
  circumstancesWarrant && ownInitiativeOrPartyRequest

def section119_1AgreedConductRequirementsMet
    (specifiesUndertakings setsTimetableWithinPrescribedTime
      specifiesMannerAndTimingForExhibitsWrittenTestimonyDetailedAffidavitsAndExpertAppraisals :
      Bool) : Bool :=
  specifiesUndertakings && setsTimetableWithinPrescribedTime &&
    specifiesMannerAndTimingForExhibitsWrittenTestimonyDetailedAffidavitsAndExpertAppraisals

def section119_1MaySetBindingTimetable (partiesFailedToAgree : Bool) : Bool := partiesFailedToAgree

def section119_1MayStreamlineHearingOrInviteConciliation : Bool := true

def section119_2MinutesComply (drawnAndSignedByMemberWhoConductedConference : Bool) : Bool :=
  drawnAndSignedByMemberWhoConductedConference

def section119_3TribunalMustRecordDefaultAndMakeAppropriateDecisions
    (partyFailedToAttend : Bool) : Bool :=
  partyFailedToAttend

inductive AdministrativeTimetableContext where
  | municipalTaxation (rollValue regulatoryThreshold : Nat)
  | expropriation

/-- The archive marks section 119.4 not in force. Confirm commencement
before applying the prospective timetable rule. -/
def section119_4TimetableRequired (commencementVerified : Bool)
    (context : AdministrativeTimetableContext) : Bool :=
  commencementVerified &&
    (match context with
    | .municipalTaxation value threshold => decide (threshold ≤ value)
    | .expropriation => true)

def section119_4TimetableFiledWithinThreeMonths (withinThreeMonthsFromApplicableTrigger : Bool) :
    Bool :=
  withinThreeMonthsFromApplicableTrigger

def section119_4AssessorReportRequired (commencementVerified : Bool)
    (rollValue regulatoryThreshold : Nat) : Bool :=
  commencementVerified && decide (rollValue < regulatoryThreshold)

def section119_4BelowThresholdReportRequirementsMet
    (assessorReportFiledAndSentWithinThreeMonthsOfMotion otherPartyHasExpertReport
      otherPartyFiledWithinFollowingTwoMonths : Bool) : Bool :=
  assessorReportFiledAndSentWithinThreeMonthsOfMotion &&
    (!otherPartyHasExpertReport || otherPartyFiledWithinFollowingTwoMonths)

def section119_5MayMakeDeterminationsIncludingForeclosure (partiesMissedTimetable : Bool) : Bool :=
  partiesMissedTimetable

def section119_5MayRelieveDefault (requested interestOfJusticeRequires : Bool) : Bool :=
  requested && interestOfJusticeRequires

def section119_6MustOfferConciliation
    (receivedIndemnityOrBenefitsCaseRecord subjectAndCircumstancesPermit : Bool) : Bool :=
  receivedIndemnityOrBenefitsCaseRecord && subjectAndCircumstancesPermit

def section119_6ConciliatorSelectionComplies
    (memberOrStaff selectedByPresidentOrPresidentsDesignee : Bool) : Bool :=
  memberOrStaff && selectedByPresidentOrPresidentsDesignee

inductive DiscretionaryConciliationOfficial where
  | president
  | responsibleVicePresident
  | memberDesignatedByEither
  | memberAssignedToHearCase

def section120ConsensualConciliationPermitted (_official : DiscretionaryConciliationOfficial)
    (expedient subjectAndCircumstancesPermit partiesConsent beforeCaseTakenUnderAdvisement : Bool) :
    Bool :=
  expedient && subjectAndCircumstancesPermit && partiesConsent && beforeCaseTakenUnderAdvisement

inductive RequiredInitialConciliationMatter where
  | incomeSecurityOverpaymentClaim
  | pensionDisabilityDecision
  | automobileInsuranceCompensation

def section120MayConveneInitialConciliation (_subject : RequiredInitialConciliationMatter)
    (presidentOrResponsibleVicePresident : Bool) : Bool :=
  presidentOrResponsibleVicePresident

def section120PartiesMustAttend (qualifyingInitialSessionConvened : Bool) : Bool :=
  qualifyingInitialSessionConvened

inductive AdministrativeConciliationPurpose where
  | facilitateDialogue
  | identifyInterests
  | assessPositions
  | negotiate
  | exploreMutuallySatisfactorySolutions

def section121ConciliationHasPurpose (_purpose : AdministrativeConciliationPurpose) : Bool := true

def section121ConciliationSuspendsProceeding : Bool := false

def section121_1ConciliatorSetsRulesMeasuresAndScheduleAfterConsultation (partiesConsulted : Bool) :
    Bool :=
  partiesConsulted

def section121_1SessionConditionsMet (privateSession noCharge noFormality noPriorWritingRequired :
    Bool) : Bool :=
  privateSession && noCharge && noFormality && noPriorWritingRequired

def section121_1SeparateMeetingsPermitted (partiesConsent : Bool) : Bool := partiesConsent

def section121_1OthersMayParticipate (consideredHelpfulByConciliatorOrParties : Bool) : Bool :=
  consideredHelpfulByConciliatorOrParties

def section121_2MayModifyTimetable (tribunalMemberPresides necessary : Bool) : Bool :=
  tribunalMemberPresides && necessary

def section121_2MemberBarredFromHearingApplication
    (memberPresidedConciliation noSettlement applicationConcernsSameDispute : Bool) : Bool :=
  memberPresidedConciliation && noSettlement && applicationConcernsSameDispute

end QuebecLaw.AdministrativeJustice

namespace QuebecLaw.CivilProcedure

def article495JudgmentWithoutNotificationCertificateAvailable
    (applicationSentByMethodRecognizedInForeignState sixMonthPeriodElapsed
      noCertificateWithinSixMonths reasonableEffortsThroughCompetentForeignAuthorities : Bool) :
    Bool :=
  applicationSentByMethodRecognizedInForeignState && sixMonthPeriodElapsed &&
    noCertificateWithinSixMonths && reasonableEffortsThroughCompetentForeignAuthorities

def article495RevocationApplicationAvailable
    (defaultJudgmentUnderArticle495 withinOneYearOfJudgment
      noFaultLackOfTimelyKnowledgeForDefenceOrRecourse
      proposedDefenceNotCompletelyUnfounded : Bool) : Bool :=
  defaultJudgmentUnderArticle495 && withinOneYearOfJudgment &&
    noFaultLackOfTimelyKnowledgeForDefenceOrRecourse && proposedDefenceNotCompletelyUnfounded

def article496MinisterMayDirectBailiff
    (governmentReceivedDiplomaticOrConsularRequest foreignPleading recipientInQuebec : Bool) :
    Bool :=
  governmentReceivedDiplomaticOrConsularRequest && foreignPleading && recipientInQuebec

def article496ForeignPleadingNotificationRequirements
    (certifiedByIssuingCourtsOfficer inFrench certifiedTranslationAttached
      notificationCertificateRecordsTranslation : Bool) : Bool :=
  certifiedByIssuingCourtsOfficer &&
    (inFrench || (certifiedTranslationAttached && notificationCertificateRecordsTranslation))

def article496NotificationCostRequirements
    (notifyingPartyPrepaidOrUndertookReimbursement bindingInternationalCommitmentProvidesOtherwise :
      Bool) : Bool :=
  notifyingPartyPrepaidOrUndertookReimbursement || bindingInternationalCommitmentProvidesOtherwise

inductive InterprovincialTestimonyMode where
  | atDistance
  | inPersonPermitted
  deriving DecidableEq

def article497TestimonyMode
    (courtSatisfiedPhysicalAttendanceNecessaryOrWithoutMajorInconvenience : Bool) :
    InterprovincialTestimonyMode :=
  if courtSatisfiedPhysicalAttendanceNecessaryOrWithoutMajorInconvenience then .inPersonPermitted
  else .atDistance

def article497CourtCertificateRequirements
    (attendanceNecessaryToResolveMatter conformsToMinisterialModel
      meetsWitnessResidenceLaw : Bool) : Bool :=
  attendanceNecessaryToResolveMatter && conformsToMinisterialModel && meetsWitnessResidenceLaw

def article497OutgoingSubpoenaRequirements
    (residentOfAnotherCanadianProvinceOrTerritory advanceOnWitnessIndemnity courtCertificateAttached
      homologatedAndNotifiedUnderWitnessResidenceLaw : Bool) : Bool :=
  residentOfAnotherCanadianProvinceOrTerritory && advanceOnWitnessIndemnity &&
    courtCertificateAttached && homologatedAndNotifiedUnderWitnessResidenceLaw

def article497QuebecJurisdictionLimitedToWitnessRole (presentToAttendAsWitness : Bool) : Bool :=
  presentToAttendAsWitness

inductive VisitingWitnessMeasure where
  | notifyPleading
  | undertakeExecution
  | compel
  | imprison

def article497WitnessImmune (_measure : VisitingWitnessMeasure)
    (presentToAttendAsWitness measureArisesFromFactDuringAttendancePeriod : Bool) : Bool :=
  presentToAttendAsWitness && !measureArisesFromFactDuringAttendancePeriod

def article497DefaultPunishableOnlyByResidenceCourt
    (outsideQuebecResident defaulted inQuebecAtDefault : Bool) : Bool :=
  outsideQuebecResident && defaulted && !inQuebecAtDefault

def article497ResidenceCourtMayPunishDefault
    (defaultForResidenceCourt certificateOfDefaultFromCourtSeized : Bool) : Bool :=
  defaultForResidenceCourt && certificateOfDefaultFromCourtSeized

def article498IncomingSubpoenaHomologationRequirements
    (issuedByAuthorityOfAnotherCanadianProvinceOrTerritory indemnityAdvance
      certificateOfIssuingAuthorityAsToNecessity physicalAttendanceRequired
      comparableImmunityUnderApplicableLaw : Bool) : Bool :=
  issuedByAuthorityOfAnotherCanadianProvinceOrTerritory && indemnityAdvance &&
    certificateOfIssuingAuthorityAsToNecessity &&
    (!physicalAttendanceRequired || comparableImmunityUnderApplicableLaw)

def article498IncomingSubpoenaNotificationTimely (homologated : Bool)
    (notificationLeadDays : Nat) : Bool :=
  homologated && decide (10 ≤ notificationLeadDays)

def article499CommissionerMayBeAppointed
    (partiesApplied foreignExaminationOrEvidence courtSatisfiedTechnologyInsufficient : Bool) :
    Bool :=
  partiesApplied && foreignExaminationOrEvidence && courtSatisfiedTechnologyInsufficient

inductive ForeignRogatoryRecipient where
  | competentForeignAuthority
  | canadianDiplomaticOrConsularAuthority

def article499RogatoryCommissionMayIssue (_recipient : ForeignRogatoryRecipient)
    (personDomiciledOrResidentInForeignState : Bool) : Bool :=
  personDomiciledOrResidentInForeignState

def article499TranslationRequirements
    (foreignStateRequiresTranslation translationAttached paidByPartySeekingExamination : Bool) :
    Bool :=
  !foreignStateRequiresTranslation || (translationAttached && paidByPartySeekingExamination)

def article499MilitaryExaminationRequirements (activeServiceOutsideQuebec
    sentToJudgeAdvocateGeneral executedByDesignatedPerson : Bool) : Bool :=
  !activeServiceOutsideQuebec || (sentToJudgeAdvocateGeneral && executedByDesignatedPerson)

def article500AppointmentDecisionRequirements
    (examineesNamed oathMethodSpecified instructionsProvided reportFilingTimeSet : Bool) : Bool :=
  examineesNamed && oathMethodSpecified && instructionsProvided && reportFilingTimeSet

def article500ExpenseDepositMayBeOrdered (amountSetByCourt depositByApplyingParty : Bool) : Bool :=
  amountSetByCourt && depositByApplyingParty

def article500PromptDeliveryAndExecutionDuty
    (isApplicant applicantFailedToAct joinedInObtainingCommission : Bool) : Bool :=
  isApplicant || (applicantFailedToAct && joinedInObtainingCommission)

def article501RepresentationRequestComplete
    (commissionerAdvisedInTime representativeNameAndAddressProvided : Bool) : Bool :=
  commissionerAdvisedInTime && representativeNameAndAddressProvided

def article501RepresentativeNoticeSufficient (dateTimeAndPlaceProvided : Bool)
    (noticeLeadDays : Nat) : Bool :=
  dateTimeAndPlaceProvided && decide (5 ≤ noticeLeadDays)

def article502PartyMayRequestWrittenExaminationsAttached : Bool := true

def article502CommissionerMayAskOrAllowQuestion (relevant _formulatedInAdvance : Bool) : Bool :=
  relevant

def article502ObjectionReservedForCourt (evidentiaryObjectionRaised : Bool) : Bool :=
  evidentiaryObjectionRaised

structure CommissionReportDelivery where
  reportNotifiedToClerkWithinTime : Bool
  attestedTranscriptsOrRecordingsAttached : Bool
  producedExhibitsAttached : Bool
  sealedEnvelope : Bool
  contentsAndCaseNameOnEnvelope : Bool

def article503CommissionReportComplies (delivery : CommissionReportDelivery) : Bool :=
  delivery.reportNotifiedToClerkWithinTime && delivery.attestedTranscriptsOrRecordingsAttached &&
    delivery.producedExhibitsAttached && delivery.sealedEnvelope &&
    delivery.contentsAndCaseNameOnEnvelope

def article503UnjustifiedFailureCannotPreventHearing (unjustifiedFailureToFileReport : Bool) :
    Bool :=
  unjustifiedFailureToFileReport

inductive IncomingCommissionApplicant where
  | foreignParty
  | foreignAuthority
  | commissionOfInquiryEstablishedByGovernorGeneralOrLieutenantGovernorInCouncil

def article504ApplicationRouteRecognized (_applicant : IncomingCommissionApplicant) : Bool := true

def article504CourtMayAppointCommissioner
    (qualifyingIncomingCommission noCommissionerDesignated : Bool) : Bool :=
  qualifyingIncomingCommission && noCommissionerDesignated

inductive IncomingCommissionProcedure where
  | quebecCode
  | differentProcedureRequested
  deriving DecidableEq

def article505Procedure (foreignAuthorityRequestsDifferentProcedure : Bool) :
    IncomingCommissionProcedure :=
  if foreignAuthorityRequestsDifferentProcedure then .differentProcedureRequested else .quebecCode

def article505ExecutionRequirements
    (foreignAuthorityUndertakesToGuaranteeCosts applicantInformsAuthorityOfWhenAndWhere : Bool) :
    Bool :=
  foreignAuthorityUndertakesToGuaranteeCosts && applicantInformsAuthorityOfWhenAndWhere

inductive IncomingCommissionResponse where
  | executionDocuments
  | courtRefusalDecision

def article506ResponseTransmissionComplies (_response : IncomingCommissionResponse)
    (sentToForeignAuthorityThroughOriginalRequestChannels : Bool) : Bool :=
  sentToForeignAuthorityThroughOriginalRequestChannels

inductive ForeignDecisionApplicationRoute where
  | originating
  | incidental (applicantIsPartyToProceeding : Bool)

def article507ApplicationRouteAvailable (decisionRenderedOutsideQuebec : Bool)
    (route : ForeignDecisionApplicationRoute) : Bool :=
  decisionRenderedOutsideQuebec &&
    match route with
    | .originating => true
    | .incidental applicantIsParty => applicantIsParty

def article508AttachmentsComplete
    (decisionAttached competentForeignOfficialCertifiedNoAppealOrFinalOrEnforceable
      renderedByDefault certifiedProperNotificationDocumentsAttached : Bool) : Bool :=
  decisionAttached && competentForeignOfficialCertifiedNoAppealOrFinalOrEnforceable &&
    (!renderedByDefault || certifiedProperNotificationDocumentsAttached)

def article508TranslationRequirements
    (originalInFrenchOrEnglish translationCertifiedInQuebec applicantIsLegalPerson
      translationInFrench : Bool) : Bool :=
  originalInFrenchOrEnglish ||
    (translationCertifiedInQuebec && (!applicantIsLegalPerson || translationInFrench))

end QuebecLaw.CivilProcedure

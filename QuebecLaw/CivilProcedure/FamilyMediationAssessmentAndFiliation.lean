import QuebecLaw.CivilProcedure.PublicProceedingsTimeAndRepresentation

namespace QuebecLaw.CivilProcedure

inductive Article420MediationRoute where
  | startOrContinueWithChosenCertifiedMediator
  | requestFamilyMediationService
  deriving Repr, DecidableEq

structure Article420MediationConsiderations where
  priorContactWithCertifiedMediatorConsidered : Bool
  balanceOfPowerConsidered : Bool
  familyOrSpousalViolenceConsidered : Bool
  interestsOfPartiesAndChildrenConsidered : Bool
  deriving Repr

/-- Assumes a proceeding within the family mediation provisions. This checks
the stated pre-decision considerations rather than adjudicating suitability. -/
def Article420MediationConsiderations.requirementsMet
    (facts : Article420MediationConsiderations) (_route : Article420MediationRoute) : Bool :=
  facts.priorContactWithCertifiedMediatorConsidered && facts.balanceOfPowerConsidered &&
    facts.familyOrSpousalViolenceConsidered && facts.interestsOfPartiesAndChildrenConsidered

def article420MediationProcedureComplies
    (respectsCodesGeneralPrinciples followsCodesProcess : Bool) : Bool :=
  respectsCodesGeneralPrinciples && followsCodesProcess

/-- Tests the nominal three-month statutory cap from the start date. -/
def article421InitialStayOrAdjournmentWithinCap (startDate endDate : Std.Time.PlainDate) :
    Bool :=
  compare endDate startDate != .lt &&
    compare endDate (article83NominalLastDay startDate (.calendarMonths 3)) != .gt

def article421ProceedingContinues
    (relevantTimeReached mediationUnstartedOrEnded partiesConsentToExtension
      courtGrantedExtension : Bool) : Bool :=
  relevantTimeReached && mediationUnstartedOrEnded &&
    !(partiesConsentToExtension && courtGrantedExtension)

def article421OriginalJudgeRemainsSeized
    (judgeStayedProceedingOrAdjournedTrial chiefJusticeOrChiefJudgeDecidedOtherwise : Bool) :
    Bool :=
  judgeStayedProceedingOrAdjournedTrial && !chiefJusticeOrChiefJudgeDecidedOtherwise

def article422FirstMeetingOrChosenMediatorStartTimely (elapsedDaysFromCourtDecision : Nat) :
    Bool :=
  decide (elapsedDaysFromCourtDecision ≤ 20)

def article422ServiceDesignationAndSchedulingMet
    (courtRequestedService mediatorDesignated firstMeetingScheduled : Bool)
    (meetingDaysAfterDecision : Nat) : Bool :=
  !courtRequestedService ||
    (mediatorDesignated && firstMeetingScheduled &&
      article422FirstMeetingOrChosenMediatorStartTimely meetingDaysAfterDecision)

def article423MediatorReportRequired
    (didNotEnterMediationWithinAllottedTime endedBeforeDisputeResolved : Bool) : Bool :=
  didNotEnterMediationWithinAllottedTime || endedBeforeDisputeResolved

def article423ReportDistributionRequirementsMet
    (filedWithCourtOffice sentToFamilyMediationService sentToEachParty
      sentToLawyersForRepresentedParties : Bool) : Bool :=
  filedWithCourtOffice && sentToFamilyMediationService && sentToEachParty &&
    sentToLawyersForRepresentedParties

def article423ClerkDutiesMet
    (reportFilingDateRecorded judgeInformed caseRecordDeliveredToJudge : Bool) : Bool :=
  reportFilingDateRecorded && judgeInformed && caseRecordDeliveredToJudge

/-- Models the register entry of the filing date as the operative act, as
explicitly stated in French. -/
def article423StayOrAdjournmentEnds (reportFilingDateRecordedInRegister : Bool) : Bool :=
  reportFilingDateRecordedInRegister

inductive Article424FeeApportionmentSource where
  | courtOrder
  | partiesAgreement
  | respectiveIncome
  deriving Repr, DecidableEq

def article424FeeApportionmentSource
    (courtOrderedDifferentAllocation partiesAgreedOnAllocation : Bool) :
    Article424FeeApportionmentSource :=
  if courtOrderedDifferentAllocation then .courtOrder
  else if partiesAgreedOnAllocation then .partiesAgreement
  else .respectiveIncome

structure FamilyMediationFeeFraction where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- Only the residual fee is allocated. The result is an exact fraction
under the income allocation branch, with assessments already supplied. -/
def article424FeeShareByIncome (totalFee borneByService partyIncome otherPartyIncome : Nat) :
    Option FamilyMediationFeeFraction :=
  let totalIncome := partyIncome + otherPartyIncome
  if totalIncome == 0 then none
  else some ⟨(totalFee - borneByService) * partyIncome, totalIncome⟩

def article425CourtMayOrderPsychosocialExpertAppointment
    (familyCaseMinorChildsInterestsAtStake : Bool) : Bool :=
  familyCaseMinorChildsInterestsAtStake

def article425AppointmentDecisionRequirementsMet (expertMissionDefined : Bool)
    (appointmentDate reportDeadline : Std.Time.PlainDate) : Bool :=
  expertMissionDefined && compare reportDeadline appointmentDate != .lt &&
    compare reportDeadline (article83NominalLastDay appointmentDate (.calendarMonths 3)) != .gt

def article426TransmissionAndAppointmentRequirementsMet
    (clerkImmediatelyNotifiedServiceOfDecisionAndRelevantDocuments expertAppointedByService
      serviceCommunicatedNameToDecidingJudgeOrChief : Bool) : Bool :=
  clerkImmediatelyNotifiedServiceOfDecisionAndRelevantDocuments && expertAppointedByService &&
    serviceCommunicatedNameToDecidingJudgeOrChief

def article427ServiceDeadlineOversightMet (necessaryMeasuresToEnsureTimelySubmission : Bool) :
    Bool :=
  necessaryMeasuresToEnsureTimelySubmission

def article427ExpertMayApplyForExtension
    (provedTimelySubmissionImpossibleInFact informedPsychosocialAssessmentService : Bool) :
    Bool :=
  provedTimelySubmissionImpossibleInFact && informedPsychosocialAssessmentService

def article427ClerkMustInformService (extensionGranted : Bool) : Bool :=
  extensionGranted

inductive Article428JudicialReportRecipient where
  | judgeWhoOrderedAssessment
  | chiefJusticeOrChiefJudge
  | judgeDesignatedByChief
  deriving Repr, DecidableEq

def article428JudicialRecipientCorrect (orderingJudgeStillSeized : Bool)
    (recipient : Article428JudicialReportRecipient) : Bool :=
  match recipient with
  | .judgeWhoOrderedAssessment => orderingJudgeStillSeized
  | .chiefJusticeOrChiefJudge | .judgeDesignatedByChief => !orderingJudgeStillSeized

def article428ReportTransmissionRequirementsMet
    (expertSubmittedToService serviceForwardedToClerk clerkSentToParties
      orderingJudgeStillSeized : Bool) (judicialRecipient : Article428JudicialReportRecipient) :
    Bool :=
  expertSubmittedToService && serviceForwardedToClerk && clerkSentToParties &&
    article428JudicialRecipientCorrect orderingJudgeStillSeized judicialRecipient

inductive Article429RecordsCustodian where
  | santeQuebec
  | healthOrSocialServicesInstitution
  deriving Repr, DecidableEq

/-- Scope of a permissible order for an appointed expert, limited to
information needed for the assessment. -/
def article429CourtMayOrderAccess (expertAppointed informationInUserRecord
    informationNecessaryForAssessment : Bool) (_applicableCustodian : Article429RecordsCustodian) :
    Bool :=
  expertAppointed && informationInUserRecord && informationNecessaryForAssessment

structure Article430JointDraftAgreementFacts where
  jointSeparationDivorceOrCivilUnionDissolutionApplication : Bool
  submittedTogetherForCourtApproval : Bool
  draftDatedAndSignedBySpouses : Bool
  completelySettlesConsequences : Bool
  requiredLiquidatorIdentified : Bool
  deriving Repr

def Article430JointDraftAgreementFacts.requirementsMet
    (facts : Article430JointDraftAgreementFacts) : Bool :=
  facts.jointSeparationDivorceOrCivilUnionDissolutionApplication &&
    facts.submittedTogetherForCourtApproval && facts.draftDatedAndSignedBySpouses &&
    facts.completelySettlesConsequences && facts.requiredLiquidatorIdentified

def article430DraftAppliesSubjectToProvisionalMeasures
    (fromApplicationThroughJudgment : Bool) : Bool :=
  fromApplicationThroughJudgment

def article431JointApplicationLapses
    (adjournmentOrdered amendmentDeadlineExpired amendedDraftAgreementPresentedTimely
      spouseDiscontinued threeMonthsSinceDiscontinuanceExpired
      eitherSpouseAmendedAndContinuedWithinThreeMonths : Bool) : Bool :=
  (adjournmentOrdered && amendmentDeadlineExpired && !amendedDraftAgreementPresentedTimely) ||
    (spouseDiscontinued && threeMonthsSinceDiscontinuanceExpired &&
      !eitherSpouseAmendedAndContinuedWithinThreeMonths)

inductive Article431_0_1FiliationApplicant where
  | partiesToSurrogacyAgreementJointly
  | onePartyToSurrogacyAgreement
  | other
  deriving Repr, DecidableEq

structure Article431_0_1FiliationApplicationFacts where
  applicant : Article431_0_1FiliationApplicant
  childNameDateAndPlaceOfBirthStated : Bool
  childResidenceDomicileNationalityAndCanadianStatusStated : Bool
  birthPersonsNameResidenceDomicileNationalityAndApplicableCanadianStatusStated : Bool
  correspondingParticularsForIntendedPersonOrSpousesStated : Bool
  deriving Repr

def Article431_0_1FiliationApplicationFacts.requirementsMet
    (facts : Article431_0_1FiliationApplicationFacts) : Bool :=
  facts.applicant != .other && facts.childNameDateAndPlaceOfBirthStated &&
    facts.childResidenceDomicileNationalityAndCanadianStatusStated &&
    facts.birthPersonsNameResidenceDomicileNationalityAndApplicableCanadianStatusStated &&
    facts.correspondingParticularsForIntendedPersonOrSpousesStated

/-- Both notification to the Minister and intervention as of right apply on this route. -/
def article431_0_2MinisterNotificationAndInterventionRoute
    (filiationApplicationConcerningSurrogacyProject birthPersonDomiciledOutsideQuebec : Bool) :
    Bool :=
  filiationApplicationConcerningSurrogacyProject && birthPersonDomiciledOutsideQuebec

def article431_0_3RegulatoryProfileRequirementsMet
    (allPartiesDomiciledInQuebec birthPersonsRequiredProfileFiled
      requiredProfilesOfOtherContributingAgreementPartiesFiled : Bool) : Bool :=
  !allPartiesDomiciledInQuebec ||
    (birthPersonsRequiredProfileFiled && requiredProfilesOfOtherContributingAgreementPartiesFiled)

def article431_0_4ForeignFiliationRecognitionAttachmentsMet
    (childsForeignBirthActOrFiliationDecisionAttached foreignLegislationAttached
      applicableComplianceCertificateAttached applicableClaimOfStatusApplicationAttached :
      Bool) : Bool :=
  childsForeignBirthActOrFiliationDecisionAttached && foreignLegislationAttached &&
    applicableComplianceCertificateAttached && applicableClaimOfStatusApplicationAttached

structure Article431_1AdoptionApplicationFacts where
  childNameDateAndPlaceOfBirthStated : Bool
  childResidenceDomicileNationalityAndCanadianStatusStated : Bool
  originParentsKnown : Bool
  originParentsNamesResidenceAndDomicileStated : Bool
  originParentsOutsideQuebec : Bool
  foreignOriginParentsNationalityAndApplicableCanadianStatusStated : Bool
  deriving Repr

def Article431_1AdoptionApplicationFacts.requirementsMet
    (facts : Article431_1AdoptionApplicationFacts) : Bool :=
  facts.childNameDateAndPlaceOfBirthStated &&
    facts.childResidenceDomicileNationalityAndCanadianStatusStated &&
    (!facts.originParentsKnown ||
      (facts.originParentsNamesResidenceAndDomicileStated &&
        (!facts.originParentsOutsideQuebec ||
          facts.foreignOriginParentsNationalityAndApplicableCanadianStatusStated)))

inductive Article432MinorAdoptionBasis where
  | generalConsent
  | specialConsent (childSubjectOfReport : Bool)
  | declarationOfEligibility
  | other
  deriving Repr, DecidableEq

inductive Article432NotificationRoute where
  | youthProtectionDirectorForChildsResidence
  | youthProtectionDirectorForAdoptersDomicileAndMinister
  deriving Repr, DecidableEq

def article432NotificationRoute (basis : Article432MinorAdoptionBasis)
    (childDomiciledOutsideQuebec : Bool) : Option Article432NotificationRoute :=
  let qualifies := match basis with
    | .generalConsent | .declarationOfEligibility => true
    | .specialConsent report => report
    | .other => false
  if qualifies then
    some (if childDomiciledOutsideQuebec then .youthProtectionDirectorForAdoptersDomicileAndMinister
          else .youthProtectionDirectorForChildsResidence)
  else none

def article432DirectorOrMinisterMayInterveneAsOfRight (withinApplicableNotificationRoute : Bool) :
    Bool :=
  withinApplicableNotificationRoute

def article432NoticeToPartyOrInterestedPersonRequirementsMet
    (notifiedByYouthProtectionDirector ensuresMutualAnonymity statesSubjectGroundsAndConclusions :
      Bool) : Bool :=
  notifiedByYouthProtectionDirector && ensuresMutualAnonymity && statesSubjectGroundsAndConclusions

def article433AdmitCommissionMemberOrAuthorizedPerson
    (generalAdoptionConsentOrDeclarationOfEligibility
      commissionMemberOrPersonExpresslyAuthorizedByCommission : Bool) : Bool :=
  generalAdoptionConsentOrDeclarationOfEligibility &&
    commissionMemberOrPersonExpresslyAuthorizedByCommission

def article433HearingInformationProtectedFromDisclosureAndCompulsion
    (commissionMemberOrAuthorizedPersonAdmitted underArticle433HearingInformation : Bool) : Bool :=
  commissionMemberOrAuthorizedPersonAdmitted && underArticle433HearingInformation

inductive Article434ChildReturnServiceRoute where
  | servePersonEntrustedWithChild
  | notifyYouthProtectionDirector
  deriving Repr, DecidableEq

def article434ChildReturnServiceRoute
    (gaveAdoptionConsentAndFailedToWithdrawTimely generalConsent : Bool) :
    Option Article434ChildReturnServiceRoute :=
  if gaveAdoptionConsentAndFailedToWithdrawTimely then
    some (if generalConsent then .notifyYouthProtectionDirector else .servePersonEntrustedWithChild)
  else none

def article434DirectorNoticeRequirementsMet
    (notifiedParentalAuthorityHolderOrExerciser notifiedApplicableParentWithoutAuthority
      notifiedTutorIfApplicable : Bool) : Bool :=
  notifiedParentalAuthorityHolderOrExerciser && notifiedApplicableParentWithoutAuthority &&
    notifiedTutorIfApplicable

structure Article434HearingProtection where
  courtPreventsFaceToFaceEncounter : Bool
  courtPreventsMutualIdentification : Bool
  deriving Repr, DecidableEq

def article434HearingProtection (generalConsent allPartiesAgreeOtherwise : Bool) :
    Article434HearingProtection :=
  ⟨!allPartiesAgreeOtherwise, !allPartiesAgreeOtherwise && generalConsent⟩

end QuebecLaw.CivilProcedure

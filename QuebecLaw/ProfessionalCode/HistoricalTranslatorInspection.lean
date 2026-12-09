namespace QuebecLaw.ProfessionalCode.HistoricalTranslatorInspection

/-- Verify the applicable historical version independently. Replacement took effect March 28, 2019. -/
def historicalRegulationApplies (verifiedVersion : Prop) (date : Nat) : Prop :=
  verifiedVersion ∧ date < 20190328

def committeeCompositionCompliant (appointedMembersOfOrder translator conferenceInterpreter
    courtInterpreter terminologist : Prop) (memberCount : Nat) : Prop :=
  appointedMembersOfOrder ∧ memberCount = 5 ∧ translator ∧ conferenceInterpreter ∧
    courtInterpreter ∧ terminologist

def memberContinues (successionOrTerminationEvent : Prop) : Prop := ¬successionOrTerminationEvent

def recordsRegisterCompliant (boardDesignatedSecretary completedRegisterEntry : Prop) : Prop :=
  boardDesignatedSecretary ∧ completedRegisterEntry

def committeeSittingCompliant (committeeOrChairFixedDateTimeAndPlace : Prop) : Prop :=
  committeeOrChairFixedDateTimeAndPlace

def chairDutiesMet (coordinatedWork keptBoardInformed : Prop) : Prop :=
  coordinatedWork ∧ keptBoardInformed

def recordCustodyCompliant (secretariatAtOrderHeadquarters recordsKeptThere : Prop) : Prop :=
  secretariatAtOrderHeadquarters ∧ recordsKeptThere

def internalAccessPermitted (secretarySecretariatStaffOrOrderPresident : Prop) : Prop :=
  secretarySecretariatStaffOrOrderPresident

def professionalFileDutyMet (memberInspected fileCreatedAndUpdated
    includesReportsAndRecommendations : Prop) : Prop :=
  memberInspected → fileCreatedAndUpdated ∧ includesReportsAndRecommendations

def subjectMemberFileAccess (memberOwnFile : Prop) : Prop := memberOwnFile

def consultationCompliant (atSecretariat presentStaff : Prop) : Prop :=
  atSecretariat ∧ presentStaff

def inspectionProgramCompliant (followsBoardProgram : Prop) : Prop := followsBoardProgram

def generalProgramDistributionCompliant (boardForwardedToMembersThisYear : Prop) : Prop :=
  boardForwardedToMembersThisYear

structure InspectionNotice (Date Time Name Place Signature : Type) where
  scheduledDate : Date
  scheduledTime : Time
  inspectingOfficial : Name
  inspectionPlace : Place
  noticePlace : Place
  noticeDate : Date
  secretarySignature : Signature

/-- Schedule II names one of two origins for the committee's designation. -/
inductive InquiryOrigin where
  | boardRequest
  | committeeInitiative
  deriving DecidableEq

structure SpecialInquiryNotice (Date Time Name Place Signature : Type) where
  origin : InquiryOrigin
  notice : InspectionNotice Date Time Name Place Signature

def routineInspectionNoticeCompliant (secretarySentScheduleOneByRegisteredMail
    memberOrQualifyingPrincipalEstablishment : Prop) (notice inspection : Int) : Prop :=
  secretarySentScheduleOneByRegisteredMail ∧ memberOrQualifyingPrincipalEstablishment ∧
    notice + 15 ≤ inspection

/-- §§14 and 20 apply to an inspector or investigator's certificate. -/
def credentialsMustBeProduced (qualifiedInspectorOrInvestigator requested : Prop) : Prop :=
  qualifiedInspectorOrInvestigator ∧ requested

def rescheduledInspectionCompliant (unableToAttend immediatelyNotifiedSecretary : Prop)
    (original revised : Int) : Prop :=
  unableToAttend ∧ immediatelyNotifiedSecretary ∧ original ≤ revised ∧ revised ≤ original + 60

def inspectionAttendanceCompliant (personallyPresent practicesInFirm representedByPartner :
    Prop) : Prop :=
  personallyPresent ∨ (practicesInFirm ∧ representedByPartner)

/-- §§17 and 25. The interval starts on completion of the inspection or inquiry. -/
def inspectionReportCompliant (sentToCommitteeWithRecommendations : Prop)
    (completed sent : Int) : Prop :=
  sentToCommitteeWithRecommendations ∧ completed ≤ sent ∧ sent ≤ completed + 30

def specialInquiryInitiationCompliant (reasonsEnteredInFile investigatorDesignated : Prop) : Prop :=
  reasonsEnteredInFile ∧ investigatorDesignated

def specialInquiryNoticeCompliant (noticeCouldCompromiseInquiry
    secretarySentScheduleTwoByRegisteredMail : Prop) (clearDays : Nat) : Prop :=
  noticeCouldCompromiseInquiry ∨ (secretarySentScheduleTwoByRegisteredMail ∧ 5 ≤ clearDays)

def committeeMayRequireDocumentAccess (addressedToListedPerson documentsWithinInquiry : Prop) :
    Prop :=
  addressedToListedPerson ∧ documentsWithinInquiry

def refusalMustBeReportedImmediately (memberRefusedInvestigator : Prop) : Prop :=
  memberRefusedInvestigator

def thirdPartyDocumentAuthorizationRequired (heldByThirdParty investigatorRequested : Prop) :
    Prop :=
  heldByThirdParty ∧ investigatorRequested

def swornDeclarationMayBeRequested (statementRelatesToInquiry : Prop) : Prop :=
  statementRelatesToInquiry

def reviewedReportResponseCompliant (notifiedBoardAndMemberPromptly recommendsSection113Measures
    memberOfferedHearing : Prop) : Prop :=
  notifiedBoardAndMemberPromptly ∧ (recommendsSection113Measures → memberOfferedHearing)

def hearingDisclosureCompliant (noticeDetailsAndReportSentByRegisteredMail : Prop)
    (sent hearing : Int) : Prop :=
  noticeDetailsAndReportSentByRegisteredMail ∧ sent + 15 ≤ hearing

def mayHoldPublicHearing (memberRequested committeeFindsPublicInterest : Prop) : Prop :=
  memberRequested ∧ committeeFindsPublicInterest

def mayProceedByDefault (memberAbsentAtScheduledHearing : Prop) : Prop :=
  memberAbsentAtScheduledHearing

def recommendationsCompliant (reasonsGiven concurringMembersSigned
    promptlyForwardedToBoardAndMember : Prop) (votes total : Nat) (hearingEnd issued : Int) :
    Prop :=
  reasonsGiven ∧ concurringMembersSigned ∧ promptlyForwardedToBoardAndMember ∧
    votes ≤ total ∧ total < 2 * votes ∧ hearingEnd ≤ issued ∧ issued ≤ hearingEnd + 60

end QuebecLaw.ProfessionalCode.HistoricalTranslatorInspection

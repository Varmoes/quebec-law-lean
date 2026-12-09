namespace QuebecLaw.CivilProcedure.QuebecDistrictCivilPractice

/-- Section 1, the Québec district scope. -/
def quebecDistrictPracticeScope (civilPracticeInQuebecDistrict : Prop) : Prop :=
  civilPracticeInQuebecDistrict

/-- Section 1.1, the pilot and proceeding category gates. -/
def lexiusScheduleApplies (pilotInEffect coveredByPilot qualifiedProceedingCategory : Prop) : Prop :=
  pilotInEffect ∧ coveredByPilot ∧ qualifiedProceedingCategory

/-- Section 2, the four chambers. -/
def civilChambers  : List String :=
  ["civil", "family", "administrative", "commercial"]

/-- Section 3, judicial coordination duties. -/
def associateChiefJusticeCoordinates (coordinates apportions supervises : Prop) : Prop :=
  coordinates ∧ apportions ∧ supervises

/-- Section 4, designation and delegation. -/
def assignedJudgeScope (designatedByAssociateChiefJustice delegatedRole : Prop) : Prop :=
  designatedByAssociateChiefJustice ∧ delegatedRole

/-- Section 5, directive application duty. -/
def directivesApplied (coordinatingOrResponsibleJudge appliesDirectives : Prop) : Prop :=
  coordinatingOrResponsibleJudge → appliesDirectives

/-- Section 6, additional designation. -/
def additionalDesignationGate (associateChiefJusticeDesignates deemedNecessaryForOperation : Prop) : Prop :=
  associateChiefJusticeDesignates ∧ deemedNecessaryForOperation

/-- Section 7, base sealed filing requirements. -/
def baseRestrictedFiling (sealedEnvelope backingIdentification restrictedAccessMark : Prop) : Prop :=
  sealedEnvelope ∧ backingIdentification ∧ restrictedAccessMark

inductive OralDefenceSupplement where
  | conference (daysAfterProtocolFiling : Nat)
  | briefStatement (daysAfterProtocolAcceptedOrEstablished : Nat)

/-- Section 8. Each method uses a distinct triggering event and deadline. -/
def oralDefenceSupplementTiming : OralDefenceSupplement → Prop
  | .conference daysAfterProtocolFiling => daysAfterProtocolFiling ≤ 50
  | .briefStatement daysAfterProtocolAcceptedOrEstablished =>
    daysAfterProtocolAcceptedOrEstablished ≤ 30

/-- Section 9, prompt completion. -/
def completeTrialPromptly (trialBegan terminatedWithoutDelay : Prop) : Prop :=
  trialBegan → terminatedWithoutDelay

/-- Section 10, notice coverage. -/
def joinderNotification (allPartiesInAllProceedingsNotified : Prop) : Prop :=
  allPartiesInAllProceedingsNotified

/-- Section 11, certificate trigger. -/
def joinderCertificateDuty (joinderGranted clerkIssuedCertificate : Prop) : Prop :=
  joinderGranted → clerkIssuedCertificate

/-- Section 12, strict five-day threshold. -/
def lengthyCase (expectedTrialDays : Nat) : Prop :=
  5 < expectedTrialDays

/-- Section 13, notification recipient by assignment stage. -/
def incidentalApplicationNotice (readinessCertificateIssued preTrialAssignment
    notifiedLengthyCaseJudge notifiedTrialJudge : Prop) : Prop :=
  readinessCertificateIssued →
    (preTrialAssignment → notifiedLengthyCaseJudge) ∧ (¬ preTrialAssignment → notifiedTrialJudge)

/-- Section 14, immediate clerk contact. -/
def jointApplicationHearingContact (qualifyingJointApplication promptlyContactedClerk : Prop) : Prop :=
  qualifyingJointApplication → promptlyContactedClerk

/-- Section 15, base discretionary decision gate. -/
def jointDecisionWithoutTrialBase (jointApplicationOnDraftAgreement evidenceByAffidavit : Prop) :
    Prop :=
  jointApplicationOnDraftAgreement ∧ evidenceByAffidavit

/-- Section 16, administrative scheduling. -/
def administrativeTrialDateGate (readyForTrial requestToAssociateChiefJusticesStaff : Prop) : Prop :=
  readyForTrial ∧ requestToAssociateChiefJusticesStaff

/-- Section 17, classification alternatives. -/
def commercialProceedingGate (listedStatutoryProceeding designatedCommercialByAuthorizedJudge : Prop) : Prop :=
  listedStatutoryProceeding ∨ designatedCommercialByAuthorizedJudge

/-- Section 18, base commercial jurisdiction number. -/
def commercialJurisdictionNumber  : Nat :=
  11

/-- Section 19, base pleading markings. -/
def baseCommercialPleadingMarkings (frontPageMarked backingMarked lawReferenceIncluded : Prop) : Prop :=
  frontPageMarked ∧ backingMarked ∧ lawReferenceIncluded

/-- Section 20, application route. -/
def associateChiefJusticeApplicationRequired (preferenceOrJoinderApplication oneMatterAlreadyOnRoll : Prop) : Prop :=
  preferenceOrJoinderApplication ∧ oneMatterAlreadyOnRoll

/-- Section 21, authorization alternatives. -/
def postponementAuthorization (associateChiefJusticeAuthorizes lengthyCase responsibleJudgeAuthorizes : Prop) : Prop :=
  associateChiefJusticeAuthorizes ∨ lengthyCase ∧ responsibleJudgeAuthorizes

/-- Section 22, prehearing communications. -/
def hearingAdvanceInformation (wishesToAttend officeNotified otherPartyInformed : Prop) : Prop :=
  wishesToAttend → officeNotified ∧ otherPartyInformed

/-- Section 23, suggested form. -/
def suggestedSettlementForm  : String :=
  "Form A"

/-- Section 24, 30-day timing or authorization. -/
def jointSettlementTiming (daysBeforeTrial : Nat) (courtAuthorization : Prop) : Prop :=
  30 ≤ daysBeforeTrial ∨ courtAuthorization

/-- Section 25, remote hearing gate. -/
def remoteDutyJudgeApplication (advanceHours : Nat) (needsWitnesses noticedPartyAndJudge : Prop) : Prop :=
  24 ≤ advanceHours ∧ ¬ needsWitnesses ∧ noticedPartyAndJudge

/-- Section 26, remote application gate. -/
def remoteChamberApplication (advanceHours : Nat) (courtAuthorization partiesAgree noticeGiven : Prop) : Prop :=
  48 ≤ advanceHours ∧ courtAuthorization ∧ partiesAgree ∧ noticeGiven

/-- Section 27, remote witness gate. -/
def videoOriginatingWitnesses (advanceDays : Nat) (courtAuthorization judgeNotified : Prop) : Prop :=
  5 ≤ advanceDays ∧ courtAuthorization ∧ judgeNotified

/-- Section 28, remote examination gate. -/
def remoteExaminationGate (advanceHours : Nat)
    (coveredExamination courtAuthorizedOrOrdered reliable proportional judgeNotified : Prop) :
    Prop :=
  coveredExamination ∧ courtAuthorizedOrOrdered ∧
    48 ≤ advanceHours ∧ reliable ∧ proportional ∧ judgeNotified

/-- Section 29, former regulation. -/
def predecessor  : String :=
  "C-25.01, r. 5"

/-- Schedule 1, paragraph 2. Covered reports require independent classification. -/
def lexiusConfidentiality (identifiedAsConfidential keptConfidential requestAuthorized
    courtOrJudgePermitted accessGiven : Prop) : Prop :=
  identifiedAsConfidential ∧ keptConfidential ∧ (accessGiven → requestAuthorized ∨ courtOrJudgePermitted)

/-- Schedule 1, paragraph 3 adds statements deemed sworn. -/
def lexiusJointDecisionWithoutTrial (jointApplicationOnDraftAgreement affidavit deemedSworn :
    Prop) : Prop :=
  jointApplicationOnDraftAgreement ∧ (affidavit ∨ deemedSworn)

/-- Schedule 1, paragraph 4 adds Business Corporations Act proceedings. -/
def lexiusCommercialProceeding (baseCommercial underQuebecBusinessCorporationsAct : Prop) : Prop :=
  baseCommercial ∨ underQuebecBusinessCorporationsAct

/-- Schedule 1, paragraph 5 disapplies section 18 within pilot scope. -/
def section18Applies (coveredLexiusApplication : Prop) : Prop := ¬ coveredLexiusApplication

/-- Schedule 1, paragraph 6 requires backing markings for an originating application. -/
def lexiusCommercialMarkings (pleadingMarkedWithChamberAndGoverningLaw originatingApplication
    backingMarkedWithSameInformation : Prop) : Prop :=
  pleadingMarkedWithChamberAndGoverningLaw ∧
    (originatingApplication → backingMarkedWithSameInformation)

/-- Schedule 1, paragraph 7, given a verified calendar day number. -/
def lexiusSchedulePublicationOffset (publicationDay : Nat) : Nat := publicationDay + 15

end QuebecLaw.CivilProcedure.QuebecDistrictCivilPractice

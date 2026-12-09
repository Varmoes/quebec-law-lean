namespace QuebecLaw.ProfessionalCode.DisciplinaryComplaintsAndCaseManagement

/-- Section 123.9. Discretionary complaint immunity concerning offence facts for a participating professional informer, with separately represented considerations. -/
def disciplinaryImmunityAvailable
    (professionalInformer participatedInOffence syndicConsidersWarranted
    consideredStatutoryFactors : Prop) : Prop :=
  professionalInformer ∧ participatedInOffence ∧ syndicConsidersWarranted ∧
    consideredStatutoryFactors

/-- Section 124. Schedule II oath and separate sharing and secrecy rules. -/
def disciplinaryOathRequired
    (listedDisciplinaryOrReviewActor : Prop) : Prop :=
  listedDisciplinaryOrReviewActor

/-- Section 125.1. Annual report to board and additional reports on request. -/
def syndicReportingComplies
    (annualActivitiesReportSubmitted boardRequestedOtherReport otherReportSubmitted : Prop) :
    Prop :=
  annualActivitiesReportSubmitted ∧ (boardRequestedOtherReport → otherReportSubmitted)

/-- Section 126. Seisin at receipt and separate prompt dispatch to senior chair. -/
def councilSeized
    (disciplinarySecretaryReceivedComplaint : Prop) : Prop :=
  disciplinarySecretaryReceivedComplaint

/-- Section 127. Written sworn complaint. Omission of proposed form alone does not allow refusal. -/
def complaintFormComplies
    (written supportedByComplainantsOath : Prop) : Prop :=
  written ∧ supportedByComplainantsOath

/-- Section 128. Syndic's required filing on board request for apparently justified complaint. Other filing rights and good-faith protection separately modeled. -/
def boardRequestedComplaintDuty
    (boardRequested apparentlyJustifiedComplaint : Prop) : Prop :=
  boardRequested ∧ apparentlyJustifiedComplaint

/-- Section 129. Summary of nature, time and place. -/
def complaintParticularsComply
    (summarilyStatesNatureTimeAndPlaceOfOffence : Prop) : Prop :=
  summarilyStatesNatureTimeAndPlaceOfOffence

/-- Section 130. Four grounds for including an immediate provisional request in complaint. -/
def immediateProvisionalReliefRequestAvailable
    (chargedSpecifiedDerogatoryAct chargedMisuseOfEntrustedProperty
    chargedPublicProtectionThreat chargedSpecifiedObstructionOrBreach : Prop) : Prop :=
  chargedSpecifiedDerogatoryAct ∨ chargedMisuseOfEntrustedProperty ∨
    chargedPublicProtectionThreat ∨ chargedSpecifiedObstructionOrBreach

/-- Section 131. Chair exercises specified CCP service powers in covered subdivisions. -/
def disciplinaryChairExercisesServicePowers
    (coveredProvisionAuthorizesCCPService listedCCPPower : Prop) : Prop :=
  coveredProvisionAuthorizesCCPService ∧ listedCCPPower

/-- Section 132. Secretary causes service under CCP on professional. -/
def complaintServiceComplies
    (secretaryCausedService professionalRespondentServed underCCP : Prop) : Prop :=
  secretaryCausedService ∧ professionalRespondentServed ∧ underCCP

/-- Section 132.1. Conditions for joinder even with different parties, and separate revocation standard. -/
def disciplinaryJoinderAvailable
    (seniorOrDeputyChair suitableCommonSubject sameProfessionalOrderCouncil : Prop) : Prop :=
  seniorOrDeputyChair ∧ suitableCommonSubject ∧ sameProfessionalOrderCouncil

/-- Section 133. Priority and service timing, with separate public-protection order, duration and execution rules. -/
def provisionalReliefHearingTimingComplies
    (preferential hearingNoticeServedUnderCCP : Prop) (clearWorkingDaysBeforeHearing
    daysSinceComplaintService : Nat) : Prop :=
  preferential ∧ hearingNoticeServedUnderCCP ∧ 2 ≤ clearWorkingDaysBeforeHearing ∧
    daysSinceComplaintService ≤ 10

/-- Section 134. Written appearance within ten days; absence of acknowledgment and contestation timing tracked separately. -/
def disciplinaryAppearanceComplies
    (written personallyOrThroughAdvocate atOrderHeadOffice : Prop) (daysFromService : Nat) :
    Prop :=
  written ∧ personallyOrThroughAdvocate ∧ atOrderHeadOffice ∧ daysFromService ≤ 10

/-- Section 135. Counsel assistance or representation and deemed delivery except sections 132 and 139. -/
def disciplinaryCounselRight
    (partyOrSummonedWitness : Prop) : Prop :=
  partyOrSummonedWitness

/-- Section 137. Disciplinary council may sit anywhere in Québec. -/
def disciplinarySittingLocationAvailable
    (locationInQuebec : Prop) : Prop :=
  locationInQuebec

/-- Section 138. Three-member division and designation of chair and members. -/
def disciplinaryDivisionComposition
    (seniorChairDesignatedChair secretaryPromptlyChoseTwoBoardAppointedMembers : Prop)
    (memberCount : Nat) : Prop :=
  seniorChairDesignatedChair ∧ secretaryPromptlyChoseTwoBoardAppointedMembers ∧ memberCount = 3

/-- Section 139. Reasonable scheduling, ordinary 120-day period and three clear days of notice. -/
def ordinaryHearingTimingComplies
    (reasonableTime particularCircumstances hearingNoticeServedUnderCCP
    toRespondentAndCounselIfApplicable : Prop) (daysSinceService clearNoticeDays : Nat) : Prop
    :=
  reasonableTime ∧ (particularCircumstances ∨ daysSinceService ≤ 120) ∧
    hearingNoticeServedUnderCCP ∧ toRespondentAndCounselIfApplicable ∧ 3 ≤ clearNoticeDays

/-- Section 139.1. Discretionary adjournment on terms by assigned chair or senior chair if needed. -/
def disciplinaryAdjournmentAvailable
    (circumstancesWarrant chairOrSeniorChairIfUndesignated : Prop) : Prop :=
  circumstancesWarrant ∧ chairOrSeniorChairIfUndesignated

/-- Section 139.2. Notification withdraws covered complaint and makes notice public, with prompt forwarding. -/
def prosecutorNoticeWithdrawsComplaint
    (notifiedToSecretaryUnderD9_1_1Section24_2 : Prop) : Prop :=
  notifiedToSecretaryUnderD9_1_1Section24_2

/-- Section 140. CCP grounds except paragraph 5 and adapted related procedure. -/
def disciplinaryRecusalAvailable
    (ccp202Ground groundIsParagraph5 : Prop) : Prop :=
  ccp202Ground ∧ ¬ groundIsParagraph5

/-- Section 141. Recording required unless everyone waives. -/
def hearingRecordingRequired
    (allPartiesWaived : Prop) : Prop :=
  ¬ allPartiesWaived

/-- Section 142. Public default and restricted-order exception, with breach constituting contempt separately. -/
def closedHearingOrPublicationBanAvailable
    (permittedGroundUnderApplicableText : Prop) : Prop :=
  permittedGroundUnderApplicableText

/-- Section 143. Decide necessary fact or law and use legal means to ascertain alleged facts. -/
def disciplinaryFactOrLawDeterminationAvailable
    (necessaryForExerciseOfJurisdiction : Prop) : Prop :=
  necessaryForExerciseOfJurisdiction

/-- Section 143.1. Chair may dismiss or attach conditions on qualifying motion. -/
def dismissalOrConditionsAvailable
    (motion excessiveFrivolousOrClearlyUnfounded : Prop) : Prop :=
  motion ∧ excessiveFrivolousOrClearlyUnfounded

/-- Section 143.2. Conference gate and separate timetable authority. -/
def caseManagementConferenceAvailable
    (circumstancesWarrant ownInitiativeOrPartyRequest : Prop) : Prop :=
  circumstancesWarrant ∧ ownInitiativeOrPartyRequest

/-- Section 143.3. Secretary prepares minutes and chair signs. -/
def caseManagementMinutesComply
    (drawnBySecretary signedByChair : Prop) : Prop :=
  drawnBySecretary ∧ signedByChair

/-- Section 143.4. Chair responses to default and separate interest-of-justice relief on request. -/
def caseManagementDefaultMeasureAvailable
    (failedToComplyWithAgreementOrTimetable : Prop) : Prop :=
  failedToComplyWithAgreementOrTimetable

/-- Section 143.5. Council may make case-management determinations after minute records absence. -/
def absentPartyCaseManagementAvailable
    (failureToParticipateRecordedInMinutes : Prop) : Prop :=
  failureToParticipateRecordedInMinutes

/-- Section 123.9. Non-exhaustive considerations before granting immunity. -/
def immunityConsiderationsMet (publicProtection publicTrust natureAndSeriousness
    importanceAndReliability collaboration participationExtent : Prop) : Prop :=
  publicProtection ∧ publicTrust ∧ natureAndSeriousness ∧ importanceAndReliability ∧
    collaboration ∧ participationExtent

/-- Section 124. The oath does not prevent the listed forms of useful information sharing.
Any separate statutory disclosure authority must be established independently. -/
def oathDoesNotBarSharing (usefulInformation publicProtection
    internalOrderSharing protectedAdvocateOrNotaryClientInformation
    betweenSyndics betweenSyndicAndProsecutor withinProsecutorPowers : Prop) : Prop :=
  usefulInformation ∧ ((publicProtection ∧
    ((internalOrderSharing ∧ ¬ protectedAdvocateOrNotaryClientInformation) ∨ betweenSyndics)) ∨
    (betweenSyndicAndProsecutor ∧ withinProsecutorPowers))

/-- Section 126. After receipt, the secretary promptly sends a copy to the senior chair. -/
def complaintForwardingComplies (secretaryReceived promptlySentCopyToSeniorChair : Prop) : Prop :=
  secretaryReceived → promptlySentCopyToSeniorChair

/-- Section 127. Departing from a proposed form alone cannot justify refusal to receive. -/
def proposedFormDepartureAllowsRefusal (otherIndependentGround : Prop) : Prop :=
  otherIndependentGround

/-- Section 128. The syndic may act on initiative; any other person can lodge a complaint. -/
def voluntaryComplaintCanBeFiled (syndicOwnInitiative otherPersonFiles : Prop) : Prop :=
  syndicOwnInitiative ∨ otherPersonFiles

/-- Section 128. Good-faith acts by a person exercising their right to complain are protected. -/
def complainantGoodFaithProtectionApplies (privateComplaintPowerAct goodFaith : Prop) : Prop :=
  privateComplaintPowerAct ∧ goodFaith

/-- Section 132.1. The presiding chair may undo joinder in the interests of justice. -/
def disciplinaryJoinderRevocationAvailable (chairDesignated coordinationOrderExists
    interestsOfJusticeBetterServed : Prop) : Prop :=
  chairDesignated ∧ coordinationOrderExists ∧ interestsOfJusticeBetterServed

/-- Section 133. After hearing, relief may be ordered for public protection. -/
def provisionalReliefOrderAvailable (heard publicProtectionRequires : Prop) : Prop :=
  heard ∧ publicProtectionRequires

/-- Section 133. Presence at rendition can amount to service on the respondent. -/
def provisionalOrderEnforceable (servedOnRespondentUnderCCP respondentPresentAtRendition : Prop) :
    Prop :=
  servedOnRespondentUnderCCP ∨ respondentPresentAtRendition

/-- Section 133. The ordinary end is service of the dismissal or sanction; for a listed sanction,
the end is enforceability of that sanction or of the final appeal decision as applicable. -/
def provisionalOrderContinues (listedSanction coveredAppeal dismissalOrPenaltyServed
    penaltyEnforceable appealDecisionEnforceable competentBodyOrdersOtherwise : Prop) : Prop :=
  ¬ competentBodyOrdersOtherwise ∧
    (¬ listedSanction → ¬ dismissalOrPenaltyServed) ∧
    (listedSanction → (coveredAppeal → ¬ appealDecisionEnforceable) ∧
      (¬ coveredAppeal → ¬ penaltyEnforceable))

/-- Section 134. Silence about acknowledgment is treated as non-acknowledgment. -/
def presumedNoAcknowledgment (appearanceSilentOnFault : Prop) : Prop :=
  appearanceSilentOnFault

/-- Section 134. A written contestation may accompany the appearance or follow in ten days. -/
def disciplinaryContestationTimely (written : Prop) (daysAfterAppearance : Nat) : Prop :=
  written ∧ daysAfterAppearance ≤ 10

/-- Section 135. Counsel delivery suffices subject to the two statutory exceptions. -/
def disciplinaryDocumentSentViaCounsel (coveredDocument section132Or139 sentToPartysAdvocate :
    Prop) : Prop :=
  coveredDocument ∧ ¬ section132Or139 ∧ sentToPartysAdvocate

/-- Section 139.2. The withdrawal notice is public when notified and promptly forwarded. -/
def prosecutorWithdrawalNoticeComplies (qualifyingNoticeNotified publiclyAvailableFromNotification
    promptlySentToChairOrSeniorChair : Prop) : Prop :=
  qualifyingNoticeNotified → publiclyAvailableFromNotification ∧ promptlySentToChairOrSeniorChair

/-- Section 142. Breach by act or omission of a covered order constitutes contempt. -/
def coveredPublicationOrderContempt (breachByActOrOmission : Prop) : Prop :=
  breachByActOrOmission

/-- Section 143.2. If the parties do not agree, the chair may set a binding timetable. -/
def bindingCaseManagementTimetableAvailable (partiesFailedToAgree : Prop) : Prop :=
  partiesFailedToAgree

/-- Section 143.4. The chair may relieve default on request in the interests of justice. -/
def caseManagementDefaultReliefAvailable (requested interestsOfJusticeRequire : Prop) : Prop :=
  requested ∧ interestsOfJusticeRequire

end QuebecLaw.ProfessionalCode.DisciplinaryComplaintsAndCaseManagement

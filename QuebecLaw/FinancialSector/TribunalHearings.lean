/-! Partial E-6.1 model of Financial Markets Administrative Tribunal procedure. -/
namespace QuebecLaw.FinancialSector.TribunalHearings

def joinderMayBeRevoked (tribunalHearingMatter justiceBetterServed : Prop) : Prop :=
  tribunalHearingMatter ∧ justiceBetterServed

def severanceMayBeOrdered (advisableToProtectPartiesRights : Prop) : Prop :=
  advisableToProtectPartiesRights

def physicalAppearanceMayBeRequired (tribunalConsidersNecessary _partiesAgreedOtherwise : Prop) :
    Prop :=
  tribunalConsidersNecessary

inductive ConferenceActivity where
  | defineIssues | clarifyContentionsAndConclusions | exchangeEvidence | planHearing
  | admissionsOrSwornStatements | simplifyOrAccelerate | reachSettlement

def ConferenceActivity.withinScope (_ : ConferenceActivity) : Prop := True

def conferenceTermsGovern (applicable termsRecorded tribunalPermittedDepartureToPreventInjustice :
    Prop) : Prop :=
  applicable ∧ termsRecorded ∧ ¬ tribunalPermittedDepartureToPreventInjustice

def timetableDefaultReliefPermitted (requested requiredInInterestsOfJustice : Prop) : Prop :=
  requested ∧ requiredInInterestsOfJustice

def interimApplicationMayBeDecidedAlone (presidentOrDesigneePresiding : Prop) : Prop :=
  presidentOrDesigneePresiding

inductive Edition
  | fr | en

def Edition.expeditedMode (edition : Edition) (urgency preference priority : Prop) : Prop :=
  priority ∨ match edition with
    | .fr => urgency
    | .en => preference

def recusalRequiresDecisionByPresidentOrDesignee (memberSelfRecused : Prop) : Prop :=
  ¬ memberSelfRecused

inductive DecisionRoute where
  | heardParties (authorizedMeans : Prop)
  | onRecord (partiesConsent tribunalConsidersAppropriate : Prop)
  | adverseWithoutPriorHearing (urgentOrPreventsIrreparableInjury : Prop)

def DecisionRoute.authorized : DecisionRoute → Prop
  | .heardParties authorized => authorized
  | .onRecord consent appropriate => consent ∧ appropriate
  | .adverseWithoutPriorHearing exceptionApplies => exceptionApplies

def contestationFiledInTime (adverseDecisionWithoutPriorHearing : Prop)
    (daysFollowingDecision : Nat) : Prop :=
  adverseDecisionWithoutPriorHearing ∧ daysFollowingDecision ≤ 15

def courtClerkMustAllowPremises (tribunalHearingInCourthouseLocality occupiedByCourtSitting : Prop) :
    Prop :=
  tribunalHearingInCourthouseLocality ∧ ¬ occupiedByCourtSitting

def remainingPanelContinues (originallyMultipleMembers : Prop) : Prop := originallyMultipleMembers

def testimonialRecordRelianceCompliant
    (partiesConsented recordSufficient witnessRecalledOrFurtherEvidenceRequired : Prop) : Prop :=
  partiesConsented ∧ (recordSufficient ∨ witnessRecalledOrFurtherEvidenceRequired)

inductive HearingDecisionRoute where
  | single (decidedByMemberWhoHeardMatter : Prop)
  | panel (decidedByMajority : Prop)
  | tie (referredToPresidentOrDesignee issueDecidedAccordingToLaw : Prop)

def HearingDecisionRoute.compliant : HearingDecisionRoute → Prop
  | .single sameMember | .panel sameMember => sameMember
  | .tie referred accordingToLaw => referred ∧ accordingToLaw

def extensionMayBeGranted (presidentActs circumstancesAndPartiesInterestsConsidered : Prop) :
    Prop :=
  presidentActs ∧ circumstancesAndPartiesInterestsConsidered

def timingAloneLeavesMemberSeized (stillSeizedApartFromDelay _timeLimitMissed : Prop) : Prop :=
  stillSeizedApartFromDelay

def timingAloneLeavesDecisionValid (validApartFromDelay _timeLimitMissed : Prop) : Prop :=
  validApartFromDelay

/-- Section 105. Pleading notification follows Tribunal rules. -/
def pleadingNotificationCompliant
    (followsTribunalRules : Prop) : Prop :=
  followsTribunalRules

/-- Section 106. Joinder irrespective of identity of parties, with separate revocation and severance tests. -/
def joinderMayBeOrdered
    (substantiallySameIssues orSuitableForCombination presidentOrDesignee : Prop) : Prop :=
  presidentOrDesignee ∧ (substantiallySameIssues ∨ orSuitableForCombination)

/-- Section 106.1. Appropriate shared technology, and separate necessary physical appearance power. -/
def technologyOrderPermitted
    (appropriateMeansAvailableToBoth circumstancesMakeUseAppropriate : Prop) : Prop :=
  appropriateMeansAvailableToBoth ∧ circumstancesMakeUseAppropriate

/-- Section 107. Tribunal may call the parties to conference. -/
def mayCallPreHearingConference
    (tribunalActs : Prop) : Prop :=
  tribunalActs

/-- Section 108. Statutory purposes, including possible settlement of matter. -/
def preHearingConferenceProper
    (conductedByMember : Prop) (activity : ConferenceActivity) : Prop :=
  conductedByMember ∧ activity.withinScope

/-- Section 109. Minutes recorded, filed and transmitted, with binding effect and injustice exception separately. -/
def conferenceMinutesCompliant
    (followsRules recordsAgreementsAdmissionsAndDecisions filedAndCopiedToParties : Prop) : Prop :=
  followsRules ∧ recordsAgreementsAdmissionsAndDecisions ∧ filedAndCopiedToParties

/-- Section 110. Determinations including foreclosure with separate requested relief. -/
def timetableDeterminationPermitted
    (partiesFailedToComply determinationAppropriate : Prop) : Prop :=
  partiesFailedToComply ∧ determinationAppropriate

/-- Section 111. One member ordinarily, or assigned panel up to three. Presiding member may decide interim applications alone. -/
def hearingCompositionCompliant
    (members : Nat) (presidentAssignedPanel considersAppropriate : Prop) : Prop :=
  members = 1 ∨ (2 ≤ members ∧ members ≤ 3 ∧ presidentAssignedPanel ∧ considersAppropriate)

/-- Section 112. Two assessors for proceedings solely to sanction prescribed mortgage-broker ethics violations. -/
def mortgageEthicsAssessorsCompliant
    (soleObjectSanctionOfPrescribedMortgageEthicsViolation appointedUnder115Point15Point42 adviseOnProfessionalIssues : Prop) (assessors : Nat) : Prop :=
  soleObjectSanctionOfPrescribedMortgageEthicsViolation → assessors = 2 ∧ appointedUnder115Point15Point42 ∧ adviseOnProfessionalIssues

/-- Section 113. President may order urgent or priority handling in French and by preference or priority in English. -/
def expeditedHearingDesignationPermitted
    (presidentActs soundAdministrationOfJustice : Prop) (edition : Edition) (urgency preference priority : Prop) : Prop :=
  presidentActs ∧ soundAdministrationOfJustice ∧ edition.expeditedMode urgency preference priority

/-- Section 114. Member discloses known valid recusal ground in filed writing and advises parties. -/
def memberDisclosureCompliant
    (knowsValidCauseForRecusal writtenDeclarationFiled partiesAdvised : Prop) : Prop :=
  knowsValidCauseForRecusal → writtenDeclarationFiled ∧ partiesAdvised

/-- Section 115. Party recusal procedure and separate decision rule. -/
def recusalApplicationCompliant
    (beforeDecision prompt seriousReasons addressedToPresident : Prop) : Prop :=
  beforeDecision ∧ prompt ∧ seriousReasons ∧ addressedToPresident

/-- Section 115.1. Hearing opportunity, consensual record procedure, or urgent decision with separate 15-day contestation. -/
def decisionProcedureAuthorized
    (route : DecisionRoute) : Prop :=
  route.authorized

/-- Section 115.2. Head-office default and separate courthouse accommodation. -/
def hearingLocationCompliant
    (atHeadOffice exceptionUnderRules : Prop) : Prop :=
  atHeadOffice ∨ exceptionUnderRules

/-- Section 115.3. Reasonable advance notice detailing hearing, assistance and default. -/
def hearingNoticeCompliant
    (rulesFollowed reasonableAdvanceNotice purposeDateTimeAndPlace assistanceOrRepresentationRight warnedMayProceedAbsentValidExcuse : Prop) : Prop :=
  rulesFollowed ∧ reasonableAdvanceNotice ∧ purposeDateTimeAndPlace ∧ assistanceOrRepresentationRight ∧ warnedMayProceedAbsentValidExcuse

/-- Section 115.4. Proceed after notice when unexcused absence or party declines to be heard. -/
def mayProceedWithoutParty
    (dulyNotified failedToAppear validExcuse declinedToBeHeard : Prop) : Prop :=
  dulyNotified ∧ ((failedToAppear ∧ ¬ validExcuse) ∨ declinedToBeHeard)

/-- Section 115.5. Party follows rules to present witnesses and documents. -/
def witnessAndDocumentProcedureCompliant
    (compliantWithRulesOfEvidenceAndProcedure : Prop) : Prop :=
  compliantWithRulesOfEvidenceAndProcedure

/-- Section 115.6. Irrelevance or rights breach coupled with disrepute. -/
def mayRejectEvidence
    (irrelevant obtainedInBreachOfFundamentalRights useCouldDiscreditJustice : Prop) : Prop :=
  irrelevant ∨ (obtainedInBreachOfFundamentalRights ∧ useCouldDiscreditJustice)

/-- Section 115.7. Public hearing default, exception for morality or public order. -/
def closedHearingMayBeOrdered
    (tribunalInitiativeOrPartyRequest interestsOfGoodMoralsOrPublicOrder : Prop) : Prop :=
  tribunalInitiativeOrPartyRequest ∧ interestsOfGoodMoralsOrPublicOrder

/-- Section 115.8. Prohibit or restrict specified disclosure, publication or release. -/
def publicationRestrictionMayBeOrdered
    (tribunalInitiativeOrPartyRequest informationSpecified necessaryForGoodMoralsOrPublicOrder : Prop) : Prop :=
  tribunalInitiativeOrPartyRequest ∧ informationSpecified ∧ necessaryForGoodMoralsOrPublicOrder

/-- Section 115.9. Qualified expert, defined mission, instructions, deadline, fee ruling and prompt notice. -/
def expertAppointmentCompliant
    (qualifiedExpertDesignated missionAndInstructionsGiven deadlineAndFeesSet notifiedWithoutDelay : Prop) : Prop :=
  qualifiedExpertDesignated ∧ missionAndInstructionsGiven ∧ deadlineAndFeesSet ∧ notifiedWithoutDelay

/-- Section 115.10. Expert mission supersedes party interests and requires independent diligence. -/
def expertDutySatisfied
    (enlightensTribunalAbovePartiesInterests objective impartial thorough : Prop) : Prop :=
  enlightensTribunalAbovePartiesInterests ∧ objective ∧ impartial ∧ thorough

/-- Section 115.11. Substitution after incapacity, departure or removal, with testimonial record and remaining panel routes separately. -/
def substituteMemberMayContinue
    (qualifyingInabilityDepartureOrRemoval presidentDesignated partiesConsented : Prop) : Prop :=
  qualifyingInabilityDepartureOrRemoval ∧ presidentDesignated ∧ partiesConsented

/-- Section 115.12. Gap-filling consistent with Act and rules. -/
def gapFillingProcedureAllowed
    (noApplicableProvision consistentWithAct consistentWithTribunalRules : Prop) : Prop :=
  noApplicableProvision ∧ consistentWithAct ∧ consistentWithTribunalRules

/-- Section 115.13. Single member, panel majority, or tied issue referred to president or designee. -/
def hearingDecisionRouteCompliant
    (route : HearingDecisionRoute) : Prop :=
  route.compliant

/-- Section 115.14. Six months from advisement with qualifying extension separately. -/
def decisionTimely
    (monthsAfterAdvisement : Nat) (validExtension : Option Nat) : Prop :=
  monthsAfterAdvisement ≤ validExtension.getD 6

/-- Section 115.15. Delay alone leaves decision valid and member seized, subject to separate presidential removal. -/
def presidentMayRemoveOverdueMember
    (decisionNotRenderedWithinApplicableTime circumstancesAndPartiesInterestsConsidered : Prop) : Prop :=
  decisionNotRenderedWithinApplicableTime ∧ circumstancesAndPartiesInterestsConsidered

end QuebecLaw.FinancialSector.TribunalHearings

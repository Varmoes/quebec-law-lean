namespace QuebecLaw.CharterRights

def section70CommissionMayMakeBylaws (forInternalManagement : Bool) : Bool :=
  forInternalManagement

inductive Section71InvestigationSubject where
  | apparentDiscriminationUnder10To19Including86
  | apparentExploitationUnder48FirstParagraph
  | other
  deriving Repr, DecidableEq

def section71NonAdversaryInvestigationAvailable (onOwnInitiativeOrComplaint section49_1Applies : Bool)
    (subject : Section71InvestigationSubject) : Bool :=
  onOwnInitiativeOrComplaint && !section49_1Applies && subject != .other

inductive Section71Responsibility where
  | promoteAndUpholdCharterPrinciples
  | nonAdversaryInvestigation
  | fosterSettlement
  | reportProtectionNeedsToPublicCurator
  | informationAndEducation
  | encourageResearchAndPublications
  | identifyPotentiallyContraryQuebecLawsAndRecommendChanges
  | examineSubmissionsAndRecommendMeasures
  | cooperateWithRightsOrganizations
  | investigateReprisalsAndOtherOffencesAndReportFindings
  deriving Repr, DecidableEq

def section71Responsibilities : List Section71Responsibility :=
  [.promoteAndUpholdCharterPrinciples, .nonAdversaryInvestigation, .fosterSettlement,
    .reportProtectionNeedsToPublicCurator, .informationAndEducation, .encourageResearchAndPublications,
    .identifyPotentiallyContraryQuebecLawsAndRecommendChanges, .examineSubmissionsAndRecommendMeasures,
    .cooperateWithRightsOrganizations, .investigateReprisalsAndOtherOffencesAndReportFindings]

def section71MustReportToPublicCurator (learnedInExerciseOfFunctions
    commissionConsidersProtectionWithinCuratorsJurisdictionRequired : Bool) : Bool :=
  learnedInExerciseOfFunctions && commissionConsidersProtectionWithinCuratorsJurisdictionRequired

def section71MayInviteViews (commissionConsidersPublicOrGroupInterestRequires : Bool) : Bool :=
  commissionConsidersPublicOrGroupInterestRequires

def section71MustInvestigateAndReportToAttorneyGeneralAndDPCP (reprisalAttemptAct
    orActOrOmissionCommissionConsidersCharterOffence : Bool) : Bool :=
  reprisalAttemptAct || orActOrOmissionCommissionConsidersCharterOffence

inductive Section72DraftingMatter where
  | complaint
  | settlement
  | requiredWrittenCommissionApplication
  deriving Repr, DecidableEq

def section72AssistanceRequired (requestedByPersonGroupOrOrganization
    objectWithinSpecifiedCommissionJurisdiction : Bool) : Bool :=
  requestedByPersonGroupOrOrganization && objectWithinSpecifiedCommissionJurisdiction

def section72DraftingAssistanceRequired (_matter : Section72DraftingMatter) : Bool :=
  true

structure Section73AnnualReport where
  sentToAssemblyPresidentByJune30 : Bool
  priorFiscalYearActivitiesReported : Bool
  recommendationsOnHumanRightsChildRightsAndChildInterests : Bool
  publishedAndDistributedByQuebecOfficialPublisherAsCommissionDeemsAppropriate : Bool
  deriving Repr

def section73AnnualReportCompliant (facts : Section73AnnualReport) : Bool :=
  facts.sentToAssemblyPresidentByJune30 && facts.priorFiscalYearActivitiesReported &&
    facts.recommendationsOnHumanRightsChildRightsAndChildInterests &&
    facts.publishedAndDistributedByQuebecOfficialPublisherAsCommissionDeemsAppropriate

def section73TablingCompliant (assemblyInSession tabledInSession
    tabledWithinThirtyDaysOfNextOpening : Bool) : Bool :=
  if assemblyInSession then tabledInSession else tabledWithinThirtyDaysOfNextOpening

inductive Section74Complainant where
  | individual (believesVictim : Bool)
  | group (eachBelievesVictim similarCircumstances : Bool)
  | representativeOrganization (eligibleRightsOrWelfareOrganization
      consentOfVictimsInWriting exploitationUnder48FirstParagraph : Bool)
  deriving Repr, DecidableEq

def section74ComplaintEligible (withinCommissionInvestigationSphere madeInWriting : Bool)
    (complainant : Section74Complainant) : Bool :=
  withinCommissionInvestigationSphere && madeInWriting &&
    match complainant with
    | .individual victim => victim
    | .group victims similar => victims && similar
    | .representativeOrganization organization consent exception => organization && (consent || exception)

inductive Section75ReferralOffice where
  | publicProtector
  | regionalStudentOmbudsman
  deriving Repr, DecidableEq

def section75MustTransmit (_office : Section75ReferralOffice)
    (complaintWithinInvestigationSphere complainantObjects : Bool) : Bool :=
  complaintWithinInvestigationSphere && !complainantObjects

def section75DeemedReceiptDate (_office : Section75ReferralOffice) (filingDate : Date)
    (transmitted : Bool) : Option Date :=
  if transmitted then some filingDate else none

inductive Section76SuspensionStart where
  | complaintFiledWithCommission
  | ownInitiativeInvestigationBegan
  deriving Repr, DecidableEq

inductive Section76SuspensionEnd where
  | settlement
  | noticeToVictimAndComplainantOfTribunalReferral
  | victimOrComplainantPersonallyInstitutes49Or80Proceeding
  | noticeToVictimAndComplainantOfRefusalOrCessation
  deriving Repr, DecidableEq

def section76SuspensionInterval (civilActionConcernsFactsAllegedOrRevealed : Bool)
    (_start : Section76SuspensionStart) (startDay : Nat)
    (events : List (Section76SuspensionEnd × Nat)) : Option (Nat × Option Nat) :=
  if civilActionConcernsFactsAllegedOrRevealed then
    some (startDay, (events.map Prod.snd).min?)
  else none

inductive Section77Ground where
  | freelyAndVoluntarilyRequestedByVictimOrComplainant
  | sameFactsPersonal49Or80Remedy
  | lastRelevantActOrOmissionMoreThanTwoYearsBeforeComplaint
  | insufficientInterest
  | frivolousVexatiousOrBadFaithComplaint
  | sameFactsOtherPersonalRemedy
  | none
  deriving Repr, DecidableEq

inductive Section77DecisionEffect where
  | mustRefuseOrCease
  | mayRefuseOrCease
  | noGround
  deriving Repr, DecidableEq

def section77DecisionEffect : Section77Ground → Section77DecisionEffect
  | .freelyAndVoluntarilyRequestedByVictimOrComplainant | .sameFactsPersonal49Or80Remedy =>
      .mustRefuseOrCease
  | .none => .noGround
  | _ => .mayRefuseOrCease

def section77DecisionNoticeCompliant (writtenReasons appropriateRemediesIndicatedIfAny
    victimAndComplainantNotified : Bool) : Bool :=
  writtenReasons && appropriateRemediesIndicatedIfAny && victimAndComplainantNotified

def section78MustSeekEvidence (situationReportedOrRevealed : Bool) : Bool :=
  situationReportedOrRevealed

def section78MayCease (furtherEvidenceFutile evidenceInsufficient : Bool) : Bool :=
  furtherEvidenceFutile || evidenceInsufficient

def section78CessationNoticeCompliant (writtenReasons appropriateRemediesIndicatedIfAny
    victimAndComplainantNotified allPersonsToWhomViolationAttributedNotified : Bool) : Bool :=
  section77DecisionNoticeCompliant writtenReasons appropriateRemediesIndicatedIfAny
    victimAndComplainantNotified && allPersonsToWhomViolationAttributedNotified

def section79SettlementFormCompliant (settlementReached evidencedInWriting : Bool) : Bool :=
  !settlementReached || evidencedInWriting

def section79MustProposeArbitrationAgain (settlementImpossible : Bool) : Bool :=
  settlementImpossible

def section79MayProposeRedress (settlementImpossible publicAndVictimInterestsConsidered timeFixed :
    Bool) : Bool :=
  settlementImpossible && publicAndVictimInterestsConsidered && timeFixed

inductive Section80Remedy where
  | measureAgainstPersonAtFault (consistentWithPublicInterest : Bool)
  | redressForVictim (consideredAppropriate : Bool)
  deriving Repr, DecidableEq

def section80CommissionMayApply (negotiationOrArbitrationRefused
    proposalNotImplementedSatisfactorilyWithinTime : Bool) (remedy : Section80Remedy) : Bool :=
  (negotiationOrArbitrationRefused || proposalNotImplementedSatisfactorilyWithinTime) &&
    match remedy with
    | .measureAgainstPersonAtFault appropriate | .redressForVictim appropriate => appropriate

def section81EmergencyApplicationAvailable (discriminationOrExploitationCase
    reasonToBelieveLifeHealthOrSafetyThreatenedOrEvidenceAtRisk
    measureCanEndThreatOrLossRisk : Bool) : Bool :=
  discriminationOrExploitationCase && reasonToBelieveLifeHealthOrSafetyThreatenedOrEvidenceAtRisk &&
    measureCanEndThreatOrLossRisk

def section82ApplicationAgainstReprisalsAvailable (actualOrAttemptedReprisals
    targetInterestedInOrParticipatedInDiscriminationOrExploitationCase : Bool) : Bool :=
  actualOrAttemptedReprisals && targetInterestedInOrParticipatedInDiscriminationOrExploitationCase

def section82MaySeekReinstatement (eligibleReprisalsApplication
    positionOrDwellingWouldHaveBeenOccupiedButForViolation : Bool) : Bool :=
  eligibleReprisalsApplication && positionOrDwellingWouldHaveBeenOccupiedButForViolation

def section83WrittenConsentCondition (forPersonsBenefitUnder80To82
    section48FirstParagraphApplies writtenConsentObtained : Bool) : Bool :=
  !forPersonsBenefitUnder80To82 || section48FirstParagraphApplies || writtenConsentObtained

def section84DiscretionaryRefusalNoticeCompliant (afterComplaintDiscretionaryRefusalUnder80To82
    complainantNotifiedWithReasons : Bool) : Bool :=
  !afterComplaintDiscretionaryRefusalUnder80To82 || complainantNotifiedWithReasons

def section84SubstitutionAvailable (afterComplaintDiscretionaryRefusalUnder80To82
    complainantAppliesToHumanRightsTribunalForRemedyAtOwnExpense : Bool)
    (daysAfterReceivingNotice : Nat) : Bool :=
  afterComplaintDiscretionaryRefusalUnder80To82 &&
    complainantAppliesToHumanRightsTribunalForRemedyAtOwnExpense &&
    decide (daysAfterReceivingNotice ≤ 90)

def section85VictimMayIntervene (interestedInCommissionProceedingUnder80To82 : Bool) : Bool :=
  interestedInCommissionProceedingUnder80To82

def section85CommissionMayAppealAlone (victimIntervened victimConsents : Bool) : Bool :=
  !victimIntervened || victimConsents

def section85VictimMayPersonallyProceed (_victimPartyAtFirstInstance : Bool)
    (personalRemedyUnder80To82OrAppeal conditionsUnder111SecondParagraphSatisfied : Bool) : Bool :=
  personalRemedyUnder80To82OrAppeal && conditionsUnder111SecondParagraphSatisfied

def section85VictimMustReceiveFileAccess (withinSection85Cases : Bool) : Bool :=
  withinSection85Cases

inductive Section86Sector where
  | employment
  | education
  | healthServices
  | otherGenerallyAvailablePublicService
  deriving Repr, DecidableEq

def section86AffirmativeProgramPurpose (_sector : Section86Sector)
    (remediesSituationOfDiscriminatedGroup : Bool) : Bool :=
  remediesSituationOfDiscriminatedGroup

inductive Section86NonDiscriminationBasis where
  | charterAffirmativeActionProgram (charterConforming : Bool)
  | employmentProgramForRaceColourSexOrEthnicOrigin (A_2_01Conforming : Bool)
  | employmentProgramForPersonWithDisabilityUnderE_20_1 (A_2_01Conforming : Bool)
  deriving Repr, DecidableEq

def section86DeemedNonDiscriminatory : Section86NonDiscriminationBasis → Bool
  | .charterAffirmativeActionProgram conforms | .employmentProgramForRaceColourSexOrEthnicOrigin conforms
  | .employmentProgramForPersonWithDisabilityUnderE_20_1 conforms => conforms

def section87ApprovalCondition (commissionApproved tribunalImposed : Bool) : Bool :=
  commissionApproved || tribunalImposed

def section87DesignAssistanceRequired (requested : Bool) : Bool :=
  requested

def section88CommissionMayProposeImplementation (afterInvestigation confirmsDiscriminationUnder86 :
    Bool) : Bool :=
  afterInvestigation && confirmsDiscriminationUnder86

def section88TribunalOrderAvailable (proposalNotFollowed discriminationUnder86Proved : Bool) : Bool :=
  proposalNotFollowed && discriminationUnder86Proved

def section88TribunalMayModify (programFiledWithTribunal modificationsConformToCharter : Bool) :
    Bool :=
  programFiledWithTribunal && modificationsConformToCharter

inductive Section89Oversight where
  | superviseAdministration
  | investigate
  | requireReports
  deriving Repr, DecidableEq

def section89OversightMeasures (affirmativeActionProgram : Bool) : List Section89Oversight :=
  if affirmativeActionProgram then [.superviseAdministration, .investigate, .requireReports] else []

end QuebecLaw.CharterRights

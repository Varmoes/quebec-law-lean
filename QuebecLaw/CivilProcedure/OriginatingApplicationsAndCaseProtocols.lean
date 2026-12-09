namespace QuebecLaw.CivilProcedure

/-- Article 140. The certifier may be the serving party, its lawyer or the bailiff. -/
def originatingApplicationServiceMeetsArticle140
    (servedOnDefendantAndOtherParties certifiedTrueCopyOfFiledDocumentByAuthorizedPerson : Bool) :
    Bool :=
  servedOnDefendantAndOtherParties && certifiedTrueCopyOfFiledDocumentByAuthorizedPerson

def otherPleadingNotifiedToProperRecipient
    (representedByLawyerOrNotary notifiedRepresentative notifiedParty : Bool) : Bool :=
  if representedByLawyerOrNotary then notifiedRepresentative else notifiedParty

def incorrectPleadingCopyMayBeReplaced
    (notifiedCopyDiffersFromFiled recipientReplied courtGrantedLeave : Bool) : Bool :=
  notifiedCopyDiffersFromFiled && (!recipientReplied || courtGrantedLeave)

/-- Article 141. Special rules of Books V and VI may supplement or displace the general rule. -/
def ordinaryContentiousApplicationProcedureApplies
    (contentiousOriginatingApplication applicableSpecialDeparture : Bool) : Bool :=
  contentiousOriginatingApplication && !applicableSpecialDeparture

inductive DeclaratoryApplicationMatter where
  | status
  | rightPowerOrObligationArisingFromJuridicalAct
  | other

/-- Article 142. An existing dispute is not required. -/
def declaratoryApplicationMayResolveGenuineProblem
    (matter : DeclaratoryApplicationMatter) (genuineProblemConcernsPlaintiff : Bool) : Bool :=
  genuineProblemConcernsPlaintiff && match matter with
    | .other => false
    | _ => true

/-- Article 143. -/
def claimsMayBeJoinedInApplication (compatibleConclusions : Bool) : Bool :=
  compatibleConclusions

inductive FamilyApplicationConclusion where
  | provisionalMeasure
  | custody
  | support
  | principalApplication

def familyApplicationMayContainConclusion (_conclusion : FamilyApplicationConclusion) : Bool :=
  true

def plaintiffsMayJoinClaims
    (sameJuridicalBasis sameFacts samePointsOfLaw circumstancesPermit : Bool) : Bool :=
  sameJuridicalBasis || sameFacts || samePointsOfLaw || circumstancesPermit

def plaintiffsMayLimitApplicationToQuestionOfLaw
    (agreedOnFacts questionOfLawLikelyToCauseDispute : Bool) : Bool :=
  agreedOnFacts && questionOfLawLikelyToCauseDispute

/-- Article 144. -/
def splittingDebtClaimProhibited
    (debtDue splitToSeekPaymentThroughMultipleApplications : Bool) : Bool :=
  debtDue && splitToSeekPaymentThroughMultipleApplications

/-- Article 145. Exhibits are sent promptly in the manner the parties agree on. -/
def plaintiffMeetsSummonsAndExhibitRequirements
    (summonsAttached includesExhibitsList exhibitsSentPromptlyByAgreedMeans : Bool) : Bool :=
  summonsAttached && includesExhibitsList && exhibitsSentPromptlyByAgreedMeans

def defendantAnswerWithinOrdinaryTimeLimit (daysAfterService : Nat) : Bool :=
  decide (daysAfterService ≤ 15)

def courtMayRenderDefaultJudgmentAndAwardCosts
    (answerPeriodExpired timelyAnswerSubmitted : Bool) : Bool :=
  answerPeriodExpired && !timelyAnswerSubmitted

structure OriginatingSummonsContents where
  conformsToMinisterialModel : Bool
  explainsCaseProtocolCooperation : Bool
  statesSanctionForFailureToAnswerWithinFifteenDaysOfService : Bool
  statesAnswerOptions : Bool
  explainsArticle43ReferralAndPriorNotification : Bool
  explainsSmallClaimsEligibilityAndRequestProcedure : Bool
  statesPlaintiffsCostsCapUponSmallClaimsRequest : Bool

/-- Article 146. -/
def OriginatingSummonsContents.meetsArticle146 (summons : OriginatingSummonsContents) : Bool :=
  summons.conformsToMinisterialModel && summons.explainsCaseProtocolCooperation &&
    summons.statesSanctionForFailureToAnswerWithinFifteenDaysOfService &&
    summons.statesAnswerOptions && summons.explainsArticle43ReferralAndPriorNotification &&
    summons.explainsSmallClaimsEligibilityAndRequestProcedure &&
    summons.statesPlaintiffsCostsCapUponSmallClaimsRequest

structure AnswerToOriginatingSummons where
  statesSettlementOrDefenceAndProtocolIntention : Bool
  includesDefendantsContactInformation : Bool
  includesApplicableLawyerNameAndContactInformation : Bool
  notifiedPlaintiffOrPlaintiffsLawyerAsApplicable : Bool
  filedAtCourtOfficeIndicatedInSummons : Bool

/-- Article 147. Mediation and settlement conference proposals remain optional. -/
def AnswerToOriginatingSummons.meetsArticle147 (answer : AnswerToOriginatingSummons) : Bool :=
  answer.statesSettlementOrDefenceAndProtocolIntention &&
    answer.includesDefendantsContactInformation &&
    answer.includesApplicableLawyerNameAndContactInformation &&
    answer.notifiedPlaintiffOrPlaintiffsLawyerAsApplicable &&
    answer.filedAtCourtOfficeIndicatedInSummons

def plaintiffMustInformPartiesOfAnswersAndDefenceLawyers
    (numberOfDefendantsSummoned : Nat) : Bool :=
  decide (2 ≤ numberOfDefendantsSummoned)

inductive CaseProtocolSubject where
  | preliminaryExceptionsAndSafeguards
  | settlementConference
  | pretrialExaminations
  | expertOpinions
  | defenceFormAndTiming
  | pretrialDiscoveryAndDisclosure
  | foreseeableIncidentalApplications
  | applicableTrialReadinessExtension
  | notificationMethods

structure CaseProtocolPreparation where
  setsOutAgreementsUndertakingsAndDisputedIssues : Bool
  describesConsiderationOfPrivateDisputeProcesses : Bool
  describesStepsForOrderlyProceeding : Bool
  assessesTimeAndForeseeableCosts : Bool
  setsDeadlinesWithinStrictTrialReadinessLimit : Bool
  addressesApplicableProtocolSubjects : CaseProtocolSubject → Bool

/-- Article 148. The subject check covers the nine enumerated categories. -/
def CaseProtocolPreparation.meetsArticle148 (facts : CaseProtocolPreparation) : Bool :=
  facts.setsOutAgreementsUndertakingsAndDisputedIssues &&
    facts.describesConsiderationOfPrivateDisputeProcesses &&
    facts.describesStepsForOrderlyProceeding && facts.assessesTimeAndForeseeableCosts &&
    facts.setsDeadlinesWithinStrictTrialReadinessLimit &&
    [.preliminaryExceptionsAndSafeguards, .settlementConference, .pretrialExaminations,
      .expertOpinions, .defenceFormAndTiming, .pretrialDiscoveryAndDisclosure,
      .foreseeableIncidentalApplications, .applicableTrialReadinessExtension,
      .notificationMethods].all facts.addressesApplicableProtocolSubjects

def partiesMustCooperateForSettlementOrProtocol : Bool := true

def partiesMayAgreeToComplementaryProtocol
    (complexityOrSpecialCircumstancesWarrant unresolvedOrUndeterminedPoints : Bool) : Bool :=
  complexityOrSpecialCircumstancesWarrant && unresolvedOrUndeterminedPoints

/-- Article 149. The family deadline uses calendar months, not a fixed day count. -/
def caseProtocolFiledWithinArticle149Deadline
    (familyMatter withinThreeCalendarMonthsOfService : Bool) (daysAfterService : Nat) : Bool :=
  if familyMatter then withinThreeCalendarMonthsOfService else decide (daysAfterService ≤ 45)

def lawyerAgreedProtocolMustBeNotifiedToParties
    (lawyersAgreed partiesSigned : Bool) : Bool :=
  lawyersAgreed && !partiesSigned

/-- Article 150. The court examines the protocol within 20 days of filing. -/
def protocolExaminationWithinDeadline (daysAfterFiling : Nat) : Bool :=
  decide (daysAfterFiling ≤ 20)

def filedProtocolPresumedAccepted
    (twentyDayPeriodExpired conferenceNoticeIssuedWithinPeriod : Bool) : Bool :=
  twentyDayPeriodExpired && !conferenceNoticeIssuedWithinPeriod

def caseManagementConferenceWithinDeadline (daysAfterNotice : Nat) : Bool :=
  decide (daysAfterNotice ≤ 30)

def acceptedOrCourtEstablishedProtocolBindsParties
    (acceptedByCourt establishedWithCourt : Bool) : Bool :=
  acceptedByCourt || establishedWithCourt

def caseProtocolAmendmentMeetsArticle150
    (courtApproved adjustsAgreedLimitsOrFacilitatesProceeding
      consistentWithSpecificCourtDecisions filedWithCourtOffice : Bool) : Bool :=
  filedWithCourtOffice &&
    (courtApproved || (adjustsAgreedLimitsOrFacilitatesProceeding &&
      consistentWithSpecificCourtDecisions))

/-- Article 151. -/
def impleadedPersonTimelyNotifiesParticipation (daysAfterNotification : Nat) : Bool :=
  decide (daysAfterNotification ≤ 15)

def impleadedPersonPresumedToAcceptProtocol
    (notificationPeriodExpired partiesInformedInTime : Bool) : Bool :=
  notificationPeriodExpired && !partiesInformedInTime

def newlyJoinedPartyTimelyProposesParticipationTerms
    (daysAfterJoining : Nat) (accountsForExistingProtocol : Bool) : Bool :=
  decide (daysAfterJoining ≤ 15) && accountsForExistingProtocol

def newlyJoinedPartyMayAskCourtToSetTermsAndAmendProtocol
    (newParty noAgreementOnTerms : Bool) : Bool :=
  newParty && noAgreementOnTerms

/-- Article 152. A qualifying proposal takes effect on expiry but is deemed filed
    on the original proposal date. -/
def unopposedProposalServesAsCaseProtocol
    (otherPartyFailedToCooperate timelyProposalFiled tenDaysAfterFilingExpired
      noncooperatingPartyStatedDifferences : Bool) : Bool :=
  otherPartyFailedToCooperate && timelyProposalFiled && tenDaysAfterFilingExpired &&
    !noncooperatingPartyStatedDifferences

def disputedProtocolProposalMeetsFilingRequirements
    (differencesPreventAgreement timelyProposalFiled identifiesDifferences : Bool) : Bool :=
  differencesPreventAgreement && timelyProposalFiled && identifiesDifferences

def courtMayConvenePartiesOrSetProtocol (differencesRemain : Bool) : Bool :=
  differencesRemain

/-- Article 153. -/
def courtMayRequireUndertakingsOrImposeConditionsAtConference (considersUseful : Bool) : Bool :=
  considersUseful

def courtMayHearPresentPartyOnManagementMeasures
    (otherPartyAbsentWithoutValidReason presentPartyReady : Bool) : Bool :=
  otherPartyAbsentWithoutValidReason && presentPartyReady

def courtMayScheduleFurtherConference (complementaryProtocolAgreed : Bool) : Bool :=
  complementaryProtocolAgreed

/-- Article 154. -/
def courtMayTryCaseImmediatelyAtConference (oralDefence allPartiesReady : Bool) : Bool :=
  oralDefence && allPartiesReady

def preliminaryExceptionsPresentedAndContestedOrally : Bool := true

def partiesMaySubmitEvidenceOnPreliminaryExceptions (courtAuthorized : Bool) : Bool :=
  courtAuthorized

/-- Article 155. Testimonial and documentary evidence may also be presented. -/
def affidavitEvidenceRouteAppliesAtSameDayTrial
    (trialSameDayAsConference affidavitsRequiredOrPermittedByLaw : Bool) : Bool :=
  trialSameDayAsConference && affidavitsRequiredOrPermittedByLaw

/-- Article 156. -/
def courtMayStayConservatoryProceeding
    (applicationConservatory settlementPossible trialPreparationWastefulOrDisproportionate
      courtConvincedStepsSerious : Bool) : Bool :=
  applicationConservatory && settlementPossible && trialPreparationWastefulOrDisproportionate &&
    courtConvincedStepsSerious

def courtMayLiftConservatoryStay (partyRequested courtConsidersGroundsEnded : Bool) : Bool :=
  partyRequested && courtConsidersGroundsEnded

end QuebecLaw.CivilProcedure

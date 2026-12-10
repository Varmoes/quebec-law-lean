namespace QuebecLaw.HealthInformation.ApplicationSafeguards

structure TechnologyRegisterEntry where
  typeRecorded : Bool
  descriptionAndPurposesRecorded : Bool
  supplierNamed : Bool
  ministerCertified : Bool
  certificationRecorded : Bool
  usedForExclusivelyAutomatedDecisions : Bool
  automatedDecisionUseRecorded : Bool

def technologyEntryComplete10 (f : TechnologyRegisterEntry) : Bool :=
  f.typeRecorded && f.descriptionAndPurposesRecorded && f.supplierNamed &&
    (!f.ministerCertified || f.certificationRecorded) &&
    (!f.usedForExclusivelyAutomatedDecisions || f.automatedDecisionUseRecorded)

structure IncidentDescription where
  descriptionKnown : Bool
  informationDescribed : Bool
  reasonUnavailableGiven : Bool
  circumstancesSummarized : Bool
  occurrenceDateOrPeriodKnown : Bool
  occurrenceDateOrPeriodRecorded : Bool
  occurrencePeriodEstimated : Bool

private def coreIncidentDetails (f : IncidentDescription) : Bool :=
  (if f.descriptionKnown then f.informationDescribed else f.reasonUnavailableGiven) &&
    f.circumstancesSummarized &&
    (if f.occurrenceDateOrPeriodKnown then f.occurrenceDateOrPeriodRecorded
      else f.occurrencePeriodEstimated)

structure AuthorityNotice where
  written : Bool
  ministerAndCommissionNotified : Bool
  bodyNamed : Bool
  contactNamedAndDetailsGiven : Bool
  incident : IncidentDescription
  causeKnown : Bool
  causeIncluded : Bool
  awarenessDateOrPeriodRecorded : Bool
  affectedAndQuebecResidentCountsOrEstimatesRecorded : Bool
  seriousInjuryRiskFactorsDescribed : Bool
  individualNotificationMeasuresAndTimingGiven : Bool
  responseMeasuresAndTimingGiven : Bool
  outsideQuebecEquivalentAuthorityNotified : Bool
  outsideQuebecNotificationMentioned : Bool

def authorityNoticeSufficient11 (f : AuthorityNotice) : Bool :=
  f.written && f.ministerAndCommissionNotified && f.bodyNamed &&
    f.contactNamedAndDetailsGiven && coreIncidentDetails f.incident &&
    (!f.causeKnown || f.causeIncluded) && f.awarenessDateOrPeriodRecorded &&
    f.affectedAndQuebecResidentCountsOrEstimatesRecorded && f.seriousInjuryRiskFactorsDescribed &&
    f.individualNotificationMeasuresAndTimingGiven && f.responseMeasuresAndTimingGiven &&
    (!f.outsideQuebecEquivalentAuthorityNotified || f.outsideQuebecNotificationMentioned)

def supplementRequired12 (priorAuthorityNoticeSent laterLearnedSection11Information : Bool) :
    Bool :=
  priorAuthorityNoticeSent && laterLearnedSection11Information

def supplementSufficient12 (allNewInformationSentToMinister allNewInformationSentToCommission
    promptlyAfterAwareness : Bool) : Bool :=
  allNewInformationSentToMinister && allNewInformationSentToCommission && promptlyAfterAwareness

structure AffectedPersonNotice where
  incident : IncidentDescription
  bodyHarmReductionMeasuresDescribed : Bool
  suggestedProtectiveOrMitigatingMeasuresGiven : Bool
  furtherInformationContactGiven : Bool

def affectedPersonNoticeSufficient13 (f : AffectedPersonNotice) : Bool :=
  coreIncidentDetails f.incident && f.bodyHarmReductionMeasuresDescribed &&
    f.suggestedProtectiveOrMitigatingMeasuresGiven && f.furtherInformationContactGiven

inductive NoticeRoute where
  | direct
  | publicOnly
  | urgentPublicThenDirect
  deriving DecidableEq

/-- Missing contact details are an example of undue hardship. -/
def noticeRoute14 (directNoticeLikelyToIncreaseInjury directNoticeLikelyUndueHardship
    urgentPublicNoticeChosenForReductionOrMitigation : Bool) : NoticeRoute :=
  if directNoticeLikelyToIncreaseInjury || directNoticeLikelyUndueHardship then .publicOnly
  else if urgentPublicNoticeChosenForReductionOrMitigation then .urgentPublicThenDirect
  else .direct

def noticeDeliverySufficient14 (route : NoticeRoute) (directNoticeSent promptDirectFollowup
    publicNoticeReasonablyExpectedToReachPerson : Bool) : Bool :=
  match route with
  | .direct => directNoticeSent
  | .publicOnly => publicNoticeReasonablyExpectedToReachPerson
  | .urgentPublicThenDirect =>
    publicNoticeReasonablyExpectedToReachPerson && directNoticeSent && promptDirectFollowup

structure IncidentRegisterEntry where
  incident : IncidentDescription
  awarenessDateOrPeriodRecorded : Bool
  affectedCountOrEstimateRecorded : Bool
  injuryRiskAssessmentFactorsDescribed : Bool
  seriousInjuryRisk : Bool
  requiredNoticeDatesRecorded : Bool
  publicNoticeStatusAndApplicableReasonRecorded : Bool
  harmReductionMeasuresTakenDescribed : Bool

def incidentEntryComplete15 (f : IncidentRegisterEntry) : Bool :=
  coreIncidentDetails f.incident && f.awarenessDateOrPeriodRecorded &&
    f.affectedCountOrEstimateRecorded && f.injuryRiskAssessmentFactorsDescribed &&
    (!f.seriousInjuryRisk ||
      (f.requiredNoticeDatesRecorded && f.publicNoticeStatusAndApplicableReasonRecorded)) &&
    f.harmReductionMeasuresTakenDescribed

def minimumRetentionYears16 : Nat := 5

def registerMaintenanceSufficient16 (keptCurrent retainedThroughFiveYearsFromAwareness : Bool) :
    Bool :=
  keptCurrent && retainedThroughFiveYearsFromAwareness

def commencementDate19 : Nat := 20240701

/-- Supply a valid civil date in YYYYMMDD order and the applicable external commencement fact. -/
def transitionalScheduleIStatus17 (date : Nat) (section10_3_4InForce donationCoordinator
    designatedUnderR5_2_0_11 : Bool) : Bool :=
  date >= commencementDate19 && !section10_3_4InForce && donationCoordinator &&
    designatedUnderR5_2_0_11

def temporaryPersonnelRuleApplies18 (date : Nat) : Bool :=
  date >= commencementDate19 && date < 20241201

def temporaryPersonnelCategory18 (date : Nat) (workerFromAgencyRequiredToHoldLicence
    independentLabourUnderS4_2_338_2 : Bool) : Bool :=
  temporaryPersonnelRuleApplies18 date &&
    (workerFromAgencyRequiredToHoldLicence || independentLabourUnderS4_2_338_2)

end QuebecLaw.HealthInformation.ApplicationSafeguards

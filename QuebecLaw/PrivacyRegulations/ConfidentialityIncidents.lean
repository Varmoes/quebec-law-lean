namespace QuebecLaw.PrivacyRegulations.ConfidentialityIncidents

inductive OrganizationKind where
  | publicBody
  | enterpriseOperator
  | professionalOrder
  | politicalParty
  | independentMember
  | independentCandidate
  | other

/-- The caller supplies coverage under the Act referred to for the particular kind. -/
def withinScope1 (kind : OrganizationKind) (coveredByApplicableAct : Bool) : Bool :=
  match kind with
  | .other => false
  | _ => coveredByApplicableAct

structure Organization where
  kind : OrganizationKind
  coveredByApplicableAct : Bool

def organizationWithinDefinition2 (o : Organization) : Bool :=
  withinScope1 o.kind o.coveredByApplicableAct

structure IncidentDescription where
  informationDescriptionKnown : Bool
  personalInformationDescribed : Bool
  reasonDescriptionUnavailableGiven : Bool
  circumstancesSummarized : Bool
  occurrenceDateOrPeriodKnown : Bool
  occurrenceDateOrPeriodProvided : Bool
  occurrencePeriodEstimated : Bool

private def incidentDescriptionSufficient (f : IncidentDescription) : Bool :=
  (if f.informationDescriptionKnown then f.personalInformationDescribed
    else f.reasonDescriptionUnavailableGiven) &&
  f.circumstancesSummarized &&
  (if f.occurrenceDateOrPeriodKnown then f.occurrenceDateOrPeriodProvided
    else f.occurrencePeriodEstimated)

structure CommissionNotice where
  written : Bool
  organizationNamedAndApplicableEnterpriseNumberProvided : Bool
  organizationalContactNamedAndContactDetailsProvided : Bool
  incident : IncidentDescription
  knownCauseProvided : Bool
  awarenessDateOrPeriodProvided : Bool
  affectedAndQuebecResidentCountsOrEstimatesProvided : Bool
  seriousHarmRiskFactorsDescribed : Bool
  affectedPersonNotificationMeasuresAndTimingProvided : Bool
  incidentResponseMeasuresAndTimingProvided : Bool
  applicableOutsideQuebecAuthorityNotificationMentioned : Bool

def commissionNoticeSufficient3 (f : CommissionNotice) : Bool :=
  f.written && f.organizationNamedAndApplicableEnterpriseNumberProvided &&
    f.organizationalContactNamedAndContactDetailsProvided &&
    incidentDescriptionSufficient f.incident && f.knownCauseProvided &&
    f.awarenessDateOrPeriodProvided && f.affectedAndQuebecResidentCountsOrEstimatesProvided &&
    f.seriousHarmRiskFactorsDescribed && f.affectedPersonNotificationMeasuresAndTimingProvided &&
    f.incidentResponseMeasuresAndTimingProvided &&
    f.applicableOutsideQuebecAuthorityNotificationMentioned

def supplementRequired4 (section3NoticeSent laterLearnsSection3Information : Bool) : Bool :=
  section3NoticeSent && laterLearnsSection3Information

def supplementSufficient4 (forwardedToCommission diligentlyAfterLearning : Bool) : Bool :=
  forwardedToCommission && diligentlyAfterLearning

structure PersonNotice where
  incident : IncidentDescription
  organizationHarmReductionMeasuresDescribed : Bool
  suggestedRecipientHarmReductionOrMitigationMeasuresGiven : Bool
  contactDetailsForMoreInformationProvided : Bool

def personNoticeSufficient5 (f : PersonNotice) : Bool :=
  incidentDescriptionSufficient f.incident && f.organizationHarmReductionMeasuresDescribed &&
    f.suggestedRecipientHarmReductionOrMitigationMeasuresGiven &&
    f.contactDetailsForMoreInformationProvided

inductive NoticeRoute where
  | direct
  | publicInsteadOfDirect
  | publicForUrgentHarmReductionThenDirect
  deriving DecidableEq

def noticeRoute6 (directCouldIncreaseHarm directCouldBeExcessivelyDifficult
    lacksContactDetails urgentPublicNoticeChosenForHarmReductionOrMitigation : Bool) :
    NoticeRoute :=
  if directCouldIncreaseHarm || directCouldBeExcessivelyDifficult || lacksContactDetails then
    .publicInsteadOfDirect
  else if urgentPublicNoticeChosenForHarmReductionOrMitigation then
    .publicForUrgentHarmReductionThenDirect
  else .direct

def noticeDeliverySufficient6 (route : NoticeRoute)
    (directNoticeTransmitted diligentDirectFollowup publicMeansReasonablyExpectedToReach :
      Bool) : Bool :=
  match route with
  | .direct => directNoticeTransmitted
  | .publicInsteadOfDirect => publicMeansReasonablyExpectedToReach
  | .publicForUrgentHarmReductionThenDirect =>
    publicMeansReasonablyExpectedToReach && directNoticeTransmitted && diligentDirectFollowup

structure IncidentRegisterEntry where
  incident : IncidentDescription
  awarenessDateOrPeriodProvided : Bool
  affectedCountOrEstimateProvided : Bool
  riskAssessmentFactorsDescribed : Bool
  seriousHarmRisk : Bool
  datesOfCommissionAndAffectedPersonNoticesGiven : Bool
  publicNoticeStatusAndApplicableReasonGiven : Bool
  harmReductionMeasuresTakenDescribed : Bool

def registerEntrySufficient7 (f : IncidentRegisterEntry) : Bool :=
  incidentDescriptionSufficient f.incident && f.awarenessDateOrPeriodProvided &&
    f.affectedCountOrEstimateProvided && f.riskAssessmentFactorsDescribed &&
    (!f.seriousHarmRisk || (f.datesOfCommissionAndAffectedPersonNoticesGiven &&
      f.publicNoticeStatusAndApplicableReasonGiven)) &&
    f.harmReductionMeasuresTakenDescribed

def registerMinimumYears8 : Nat := 5

def registerMaintenanceSufficient8 (keptUpToDate keptThroughFiveYearMinimum : Bool) : Bool :=
  keptUpToDate && keptThroughFiveYearMinimum

/-- Dates are supplied as an ordered YYYYMMDD encoding of a valid civil date. -/
def commencementDate9 : OrganizationKind → Nat
  | .politicalParty | .independentMember | .independentCandidate => 20230922
  | _ => 20221229

def appliesOn (organization : Organization) (date : Nat) : Bool :=
  organizationWithinDefinition2 organization && date >= commencementDate9 organization.kind

end QuebecLaw.PrivacyRegulations.ConfidentialityIncidents

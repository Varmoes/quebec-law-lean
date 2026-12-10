namespace QuebecLaw.CitiesAndTowns.Provisions491To525

-- Sections 324–333
def specialSittingRequiredMemberCountMet (members requesters : Nat) : Prop :=
  requesters ≤ members ∧
    ((members = 3 ∧ 2 ≤ requesters) ∨
      (4 ≤ members ∧ members ≤ 7 ∧ 3 ≤ requesters) ∨
      (8 ≤ members ∧ 40 * members ≤ 100 * requesters))

def specialSittingRequisitionAvailable (mayorRefuses signedRequisitionSpecifiesBusiness
    thresholdMet : Prop) : Prop :=
  mayorRefuses ∧ signedRequisitionSpecifiesBusiness ∧ thresholdMet

def specialSittingBusinessAllowed (specifiedInNotice allMembersPresent allConsent : Prop) : Prop :=
  specifiedInNotice ∨ (allMembersPresent ∧ allConsent)

def specialSittingMustClose (appearsAbsentMemberNotGivenNotice : Prop) : Prop :=
  appearsAbsentMemberNotGivenNotice

def specialSittingWaiverPermitted (memberPresent writtenWaiver : Prop) : Prop :=
  memberPresent ∧ writtenWaiver

def adjournmentAvailable (unfinishedBusiness : Prop) : Prop := unfinishedBusiness

def specialSittingAdjournmentNewBusinessAllowed (allMembersPresent allConsent : Prop) : Prop :=
  allMembersPresent ∧ allConsent

def ordinaryLackOfQuorumAdjournmentGate (minutesSinceEstablished : Nat)
    (noQuorum twoMembersAct : Prop) : Prop :=
  noQuorum ∧ twoMembersAct ∧ 30 ≤ minutesSinceEstablished

def boroughLackOfQuorumImmediateAdjournmentDue (boroughQuorumIsTwo noQuorum : Prop) : Prop :=
  boroughQuorumIsTwo ∧ noQuorum

def cityMayActForBoroughCouncil (boroughCannotCurrentlySitValidly : Prop) : Prop :=
  boroughCannotCurrentlySitValidly

def chairAndViceChairChoiceRequired (population : Nat) (mayorRequests : Prop) : Prop :=
  50000 ≤ population ∧ mayorRequests

def boroughTieBreakGate (boroughCouncillors : Nat) (tie nonMontrealBorough : Prop) : Prop :=
  tie ∧ nonMontrealBorough ∧ boroughCouncillors % 2 = 0

def boroughTieBreakDecisionTimely (daysAfterMayorReceivedCopy : Nat) (writtenDecision : Prop) :
    Prop :=
  daysAfterMayorReceivedCopy ≤ 15 ∧ writtenDecision

def councilOrdinaryMajority (present votesSupporting : Nat) : Prop :=
  votesSupporting ≤ present ∧ present < 2 * votesSupporting

def councilInternalBylawComplies (adopted standardsOfOrderRespectAndCivility : Prop) : Prop :=
  adopted ∧ standardsOfOrderRespectAndCivility

def presidingOfficerMayOrderRemoval (personDisturbsCouncilSitting : Prop) : Prop :=
  personDisturbsCouncilSitting

/-- The French version of subparagraph 4(b) subtracts prior weeks of
    qualifying absence from 50. The English archive reverses the operands. -/
def remoteFamilyParticipationMaximumWeeks (priorQualifyingAbsenceWeeks : Nat) : Nat :=
  50 - priorQualifyingAbsenceWeeks

def remoteHealthParticipationGate (regularSittingsIncludingPresent : Nat)
    (withinMedicalCertificateDuration : Prop) : Prop :=
  regularSittingsIncludingPresent ≤ 3 ∨ withinMedicalCertificateDuration

def remoteCouncilParticipationGate (realTimeMutualSightAndSound inQuebecOrBorderingProvince
    specialSitting qualifyingSafetyOrHealthReason qualifyingPersistentDisability
    qualifyingFamilyReasonWithinLimit : Prop) : Prop :=
  realTimeMutualSightAndSound ∧ inQuebecOrBorderingProvince ∧
    (specialSitting ∨ qualifyingSafetyOrHealthReason ∨ qualifyingPersistentDisability ∨
      qualifyingFamilyReasonWithinLimit)

def majorityRemoteVideoDutyComplies (councilMembers remoteMembers : Nat)
    (recorded madePublicFromNextWorkingDayOnApprovedWebsite : Prop) : Prop :=
  councilMembers < 2 * remoteMembers → recorded ∧ madePublicFromNextWorkingDayOnApprovedWebsite

def councilMinutesComply (clerkRecords confirmedAtFollowingSitting clerkAndPresiderSign
    availableForInspection : Prop) : Prop :=
  clerkRecords ∧ confirmedAtFollowingSitting ∧ clerkAndPresiderSign ∧ availableForInspection

-- Sections 334–348
def municipalNoticeFormalitiesApply (statutoryOrOrderedMunicipalPurposeNotice statutoryException :
    Prop) : Prop :=
  statutoryOrOrderedMunicipalPurposeNotice ∧ ¬ statutoryException

def municipalNoticeFormComplies (publicNotice : Bool) (written published notified : Prop) : Prop :=
  written ∧ (if publicNotice then published else notified)

def noticeCopyAttestationComplies (giverAttested clerkAttested accessOfficerAttested : Prop) : Prop :=
  giverAttested ∨ clerkAttested ∨ accessOfficerAttested

def originalNoticeFilingComplies (certificateByPublisherOrNotifier originalAndCertificateFiled :
    Prop) : Prop :=
  certificateByPublisherOrNotifier ∧ originalAndCertificateFiled

def ordinarySpecialNoticeDeliveryComplies (statuteAllowsOtherMode qualifiedDeliverer
    personallyDelivered deliveredToReasonablePersonAtDomicileOrBusiness : Prop) : Prop :=
  ¬ statuteAllowsOtherMode →
    qualifiedDeliverer ∧ (personallyDelivered ∨ deliveredToReasonablePersonAtDomicileOrBusiness)

def nonResidentNoticeAgentAppointmentAvailable (ownerOrTaxpayer domiciledOutsideMunicipality
    specialNoticeFiledAtCouncil : Prop) : Prop :=
  ownerOrTaxpayer ∧ domiciledOutsideMunicipality ∧ specialNoticeFiledAtCouncil

def absenteeSpecialNoticeRouteComplies (residentAgentAppointed : Bool)
    (servedAgentAsResident mailedRegisteredCopyAtLocalPostOffice : Prop) : Prop :=
  if residentAgentAppointed then servedAgentAsResident else mailedRegisteredCopyAtLocalPostOffice

def specialNoticeAbsentOwnerException (absentPropertyOwner noAgent noWrittenAddressFiled : Prop) :
    Prop :=
  absentPropertyOwner ∧ noAgent ∧ noWrittenAddressFiled

/-- Hour and minute are represented as minutes elapsed since midnight. -/
def specialNoticeServiceTimeAllowed (minuteOfDay : Nat) (workingDay specialSittingCall : Prop) :
    Prop :=
  specialSittingCall ∨ (workingDay ∧ 420 ≤ minuteOfDay ∧ minuteOfDay ≤ 1140)

def specialNoticeDoorPostingComplies (doorsClosed noReasonablePersonFound copyAffixedToDoor : Prop) :
    Prop :=
  (doorsClosed ∨ noReasonablePersonFound) → copyAffixedToDoor

def specialNoticeElapsedDays (notificationDay currentDay : Nat) : Nat := currentDay - notificationDay

def ordinaryMunicipalPublicNoticeComplies (boroughMatter : Bool)
    (postedAndPublishedInMunicipality postedAndPublishedInBorough : Prop) : Prop :=
  if boroughMatter then postedAndPublishedInBorough else postedAndPublishedInMunicipality

def internetPublicationBylawPriority (bylawInForce prescribesInternetPublication
    section3453LimitApplies : Prop) : Prop :=
  bylawInForce ∧ prescribesInternetPublication ∧ ¬ section3453LimitApplies

def internetPublicationBylawChangeAllowed (amendment repeal : Prop) : Prop :=
  amendment ∧ ¬ repeal

def minimumPublicationStandardsComply (governmentRegulation promotesCompleteCoherentAdaptedInformation :
    Prop) : Prop :=
  governmentRegulation ∧ promotesCompleteCoherentAdaptedInformation

def ministerMaySubstitutePublicationRule (municipalityMissesSection3453Deadline : Prop) : Prop :=
  municipalityMissesSection3453Deadline

def ordinaryPublicNoticeClearDaysComply (clearDays : Nat) (statutoryException : Prop) : Prop :=
  ¬ statutoryException → 7 ≤ clearDays

def bulletinSubstitutionAvailable (newspaperPublicationRequired specificallyExcludedNotice : Prop) :
    Prop :=
  newspaperPublicationRequired ∧ ¬ specificallyExcludedNotice

def municipalBulletinComplies (issuesPerYear : Nat) (frequencyBylawExists freeDeliveryByDate
    requestsHonoured prescribedIntervalsMet : Prop) : Prop :=
  freeDeliveryByDate ∧ requestsHonoured ∧
    (frequencyBylawExists → prescribedIntervalsMet) ∧
    (¬ frequencyBylawExists → 8 ≤ issuesPerYear)

def publicNoticeBindsNonresidentOwnerOrTaxpayer (affectedOwnerOrTaxpayer : Prop) : Prop :=
  affectedOwnerOrTaxpayer

def noticeDefectObjectionBarred (acquiesced sufficientlyAwareOfTenorOrObject : Prop) : Prop :=
  acquiesced ∨ sufficientlyAwareOfTenorOrObject

-- Sections 348.1–348.3
def publicImmovableAccessProhibitionGate (days : Nat)
    (publiclyAccessible authorizationRequiredAndAbsent graveRiskCategory : Prop) : Prop :=
  days ≤ 90 ∧ publiclyAccessible ∧ authorizationRequiredAndAbsent ∧ graveRiskCategory

def accessDecisionTakesEffect (ownerOrOperatorNotified : Prop) : Prop :=
  ownerOrOperatorNotified

def councilMustLiftPublicAccessProhibition (municipalityGrantsAuthorization
    councilConsidersAuthorizationNoLongerNeededAfterChange : Prop) : Prop :=
  municipalityGrantsAuthorization ∨ councilConsidersAuthorizationNoLongerNeededAfterChange

def accessDecisionContestGate (daysAfterNotification : Nat) (aggrievedEligibleParty : Prop) : Prop :=
  daysAfterNotification ≤ 10 ∧ aggrievedEligibleParty

def accessOrderExecutionSuspended (judgeOrdersSuspension : Prop) : Prop := judgeOrdersSuspension

def councilPermitCancellationApplicationGate (municipalAuthorizationForPublicPremises
    graveRiskCategory publicTranquilityDisturbed liquorAuthorityApplicationAvailable : Prop) : Prop :=
  municipalAuthorizationForPublicPremises ∧ (graveRiskCategory ∨ publicTranquilityDisturbed) ∧
    ¬ liquorAuthorityApplicationAvailable

end QuebecLaw.CitiesAndTowns.Provisions491To525

namespace QuebecLaw.Police

/-- Section 103. An order may transfer command immediately for up to 30 days at a time. -/
def emergencyMunicipalCommandAllowed (days : Nat) (byGovernment publicHealthOrSafetyEndangered
    designatedMunicipalForce directorGeneralUnderMinister : Prop) : Prop :=
  days ≤ 30 ∧ byGovernment ∧ publicHealthOrSafetyEndangered ∧ designatedMunicipalForce ∧
    directorGeneralUnderMinister

def emergencyTransferEffectiveTime (orderMadeTime : Nat) : Nat := orderMadeTime

def emergencyCommandPublicationComplies (publishedInGazetteWithoutDelay : Prop) : Prop :=
  publishedInGazetteWithoutDelay

def emergencyCommandResignationAllowed (reachedRetirementAge directorGeneralConsented : Prop) :
    Prop :=
  reachedRetirementAge ∨ directorGeneralConsented

def emergencyAlternativeCommandAllowed (necessary governmentDesignatedPerson
    underMinisterAuthority : Prop) : Prop :=
  necessary ∧ governmentDesignatedPerson ∧ underMinisterAuthority

/-- Section 104. The third sitting day is supplied from the Assembly calendar. -/
inductive EmergencyTablingCalendar where
  | sitting (thirdSittingDayAfterOrder : Nat)
  | notInSession (resumptionDay : Nat)

def emergencyOrderTablingDeadline (calendar : EmergencyTablingCalendar) : Nat :=
  match calendar with
  | .sitting thirdSittingDay => thirdSittingDay
  | .notInSession resumption => resumption + 15

/-- Sections 104.1–104.2 distinguish eligibility and request content. -/
def incomingPoliceAuthorizationActor (officerOfAnotherCanadianProvinceOrTerritory
    officialDesignatedByMinister : Prop) : Prop :=
  officerOfAnotherCanadianProvinceOrTerritory ∧ officialDesignatedByMinister

structure IncomingPoliceRequestContent where
  officerDetails : Prop
  requesterDetails : Prop
  requestedDuration : Prop
  reasonsDutiesAndArea : Prop
  riskAssessmentIncludingPossibleFirearmsUse : Prop

def IncomingPoliceRequestContent.complete (c : IncomingPoliceRequestContent) : Prop :=
  c.officerDetails ∧ c.requesterDetails ∧ c.requestedDuration ∧ c.reasonsDutiesAndArea ∧
    c.riskAssessmentIncludingPossibleFirearmsUse

def incomingPoliceRequestComplies (content : IncomingPoliceRequestContent)
    (byHomeDirectorOrDelegate written oral urgent specifiesWhyWritingNotPossible : Prop) :
    Prop :=
  content.complete ∧ byHomeDirectorOrDelegate ∧
    (written ∨ (oral ∧ urgent ∧ specifiesWhyWritingNotPossible))

/-- Sections 104.3–104.4. The urgency standard is supplied independently of elapsed days. -/
def incomingPoliceRequestReview (requestReviewed consultedLocalDirectorOrSureteStationChief :
    Prop) : Prop :=
  requestReviewed ∧ consultedLocalDirectorOrSureteStationChief

def incomingPoliceDecisionTimely (received decision : Nat) (urgent asSoonAsPossible : Prop) :
    Prop :=
  received ≤ decision ∧
    ((urgent ∧ asSoonAsPossible) ∨ (¬ urgent ∧ decision ≤ received + 10))

def incomingPoliceDecisionCommunication (appropriateToGrant writtenAuthorization
    advisedRequesterOfRefusal : Prop) : Prop :=
  (appropriateToGrant → writtenAuthorization) ∧
    (¬ appropriateToGrant → advisedRequesterOfRefusal)

/-- Section 104.5. The ordinary limit uses a supplied third-anniversary boundary.
The urgent case uses hours and a separate 72-hour maximum. -/
def incomingPoliceOrdinaryEndAllowed (endTime thirdAnniversaryTime : Nat) : Prop :=
  endTime ≤ thirdAnniversaryTime

def incomingPoliceUrgentDurationAllowed (hours : Nat) : Prop :=
  hours ≤ 72

def incomingPoliceRenewalAllowed (priorRenewals : Nat) (priorWrittenRequest : Prop) : Prop :=
  priorRenewals = 0 ∧ priorWrittenRequest

/-- Sections 104.6–104.7. Written authorization contents and notice are distinct. -/
structure IncomingPoliceAuthorizationContent where
  ministerForm : Prop
  officerAndHomeForceDetails : Prop
  effectiveDateTimeAndDuration : Prop
  duties : Prop
  area : Prop
  conditionsIncludingSupervisingForce : Prop

def IncomingPoliceAuthorizationContent.complete (c : IncomingPoliceAuthorizationContent) :
    Prop :=
  c.ministerForm ∧ c.officerAndHomeForceDetails ∧ c.effectiveDateTimeAndDuration ∧ c.duties ∧
    c.area ∧ c.conditionsIncludingSupervisingForce

def incomingPoliceDistributionTimely (preparedDay sentDay sentTime effectiveTime : Nat) : Prop :=
  preparedDay ≤ sentDay ∧ sentDay ≤ preparedDay + 5 ∧ sentTime < effectiveTime

def incomingPoliceDistributionComplies (twoCopiesSentToRequester requesterProvidedCopyToOfficer
    proofIssuedToOfficer copyToMinister copyToSupervisingForce : Prop) : Prop :=
  twoCopiesSentToRequester ∧ requesterProvidedCopyToOfficer ∧ proofIssuedToOfficer ∧
    copyToMinister ∧ copyToSupervisingForce

def incomingPoliceOralNoticeRequired (urgent effectiveBeforeRequesterOrOfficerReceivesCopy :
    Prop) : Prop :=
  urgent ∧ effectiveBeforeRequesterOrOfficerReceivesCopy

/-- Sections 104.8–104.10. The federal deeming is confined to the statutory justification
provisions and does not change actual police-force membership. -/
def incomingPolicePowersAndProtectionsApply (authorized performingDutiesInQuebec
    withinWrittenLimits : Prop) : Prop :=
  authorized ∧ performingDutiesInQuebec ∧ withinWrittenLimits

inductive IncomingPoliceFederalDeemingProvision where
  | criminalCodeSection25_1
  | controlledDrugsAndSubstancesActSection55
  deriving DecidableEq, Repr

def incomingPoliceDeemedHostForceMember (_provision : IncomingPoliceFederalDeemingProvision)
    (authorized actingUnderHostForceAuthority forStatutoryJustification : Prop) : Prop :=
  authorized ∧ actingUnderHostForceAuthority ∧ forStatutoryJustification

def incomingPoliceProofObligations (authorizedPerformingQuebecDuties exempted
    carriesProof requested showsProof : Prop) : Prop :=
  (authorizedPerformingQuebecDuties ∧ ¬ exempted) →
    carriesProof ∧ (requested → showsProof)

/-- Section 104.11. Requirements come from the supervisor named by the Act or their representative. -/
def incomingPoliceSupervisionComplies (providesRequestedInformation providesOtherRelevantInformation
    followsSupervisorDirections : Prop) : Prop :=
  providesRequestedInformation ∧ providesOtherRelevantInformation ∧ followsSupervisorDirections

/-- Sections 104.12–104.13. Home-force request makes termination mandatory.
Noncompliance and unprofessional performance are illustrative grounds. -/
def incomingPoliceDiscretionaryTerminationAvailable (byAuthorizingOfficial : Prop) : Prop :=
  byAuthorizingOfficial

def incomingPoliceTerminationRequired (requestReceivedFromHomeDirectorOrDelegate : Prop) : Prop :=
  requestReceivedFromHomeDirectorOrDelegate

def incomingPoliceTerminationNotice (written toOfficer toHomeDirector copyToMinister
    copyToSupervisingForce : Prop) : Prop :=
  written ∧ toOfficer ∧ toHomeDirector ∧ copyToMinister ∧ copyToSupervisingForce

def incomingPoliceTerminationEffective (specifiedNoticeTime currentTime : Nat) : Prop :=
  specifiedNoticeTime ≤ currentTime

/-- Sections 104.14–104.16. Rights and privileges in the host jurisdiction remain
applicable to the cooperation and disclosure duties. -/
def outgoingPoliceRemainsSubjectToQuebecAct (authorizedByCompetentHostAuthority
    performingHostDuties specialProvisionApplies : Prop) : Prop :=
  authorizedByCompetentHostAuthority ∧ performingHostDuties ∧ ¬ specialProvisionApplies

def outgoingPoliceMustCooperate (authorized hostProceedingConcernsConductOrOperatedActivity
    hostOfficerRightsAndPrivilegesPermit : Prop) : Prop :=
  authorized ∧ hostProceedingConcernsConductOrOperatedActivity ∧ hostOfficerRightsAndPrivilegesPermit

def outgoingPoliceRecordsMustBeProvided (officerSubjectToHostProceeding requestedByCompetentPerson
    relevantRecordsInPossession hostForceRightsAndPrivilegesPermit : Prop) : Prop :=
  officerSubjectToHostProceeding ∧ requestedByCompetentPerson ∧ relevantRecordsInPossession ∧
    hostForceRightsAndPrivilegesPermit

def outgoingPoliceStatementUseProhibited (statementOrDepositionInSection104_15Proceeding
    ethicsOrDisciplineUnderQuebecAct officerConsented : Prop) : Prop :=
  statementOrDepositionInSection104_15Proceeding ∧ ethicsOrDisciplineUnderQuebecAct ∧ ¬ officerConsented

/-- Section 104.17. An agreement may govern costs in either direction. The default
indemnity concerns the host force's proceedings arising from work by a Québec officer. -/
def interjurisdictionalPoliceIndemnityAgreementAllowed (competentQuebecAndOtherCanadianAuthorities
    costsAriseFromCrossBorderAuthorization : Prop) : Prop :=
  competentQuebecAndOtherCanadianAuthorities ∧ costsAriseFromCrossBorderAuthorization

def outgoingPoliceDefaultIndemnityDue (subjectToAgreementTerms qualifyingProceeding hostForceParty
    arisesFromAuthorizedQuebecOfficerDutiesInHostJurisdiction costsReasonablyIncurred : Prop) : Prop :=
  subjectToAgreementTerms ∧ qualifyingProceeding ∧ hostForceParty ∧
    arisesFromAuthorizedQuebecOfficerDutiesInHostJurisdiction ∧ costsReasonablyIncurred

end QuebecLaw.Police

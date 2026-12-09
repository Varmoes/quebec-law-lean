namespace QuebecLaw.AdministrativeJustice.ConciliationEvidenceAndHearings

/-- Section 122. Conciliation material is excluded in the stated forums absent consent. -/
def conciliationEvidenceBar (saidOrWrittenDuringConciliation adjudicativeForum
    partiesConsent : Bool) : Bool :=
  saidOrWrittenDuringConciliation && adjudicativeForum && !partiesConsent

/-- Section 123. This is the immunity from compelled disclosure or production. -/
def conciliatorCannotBeCompelled (learnedOrPreparedOrObtainedInFunctions adjudicativeForum :
    Bool) : Bool :=
  learnedOrPreparedOrObtainedInFunctions && adjudicativeForum

def accessBarredForConciliationRecord (containedInConciliationRecord : Bool) : Bool :=
  containedInConciliationRecord

inductive AgreementEffect where
  | requirementsUnmet | binding | bindingAndEnforceable
  deriving DecidableEq

/-- Section 124. For a staff-led session, homologation terminates the proceeding and
makes the otherwise binding agreement enforceable as a Tribunal decision. -/
def conciliationAgreementEffect (written signedByConciliator signedByParties
    allApplicableRepresentativesSigned tribunalMemberPresided homologated : Bool) :
    AgreementEffect :=
  if written && signedByConciliator && signedByParties && allApplicableRepresentativesSigned then
    if tribunalMemberPresided || homologated then .bindingAndEnforceable else .binding
  else .requirementsUnmet

/-- Section 125. The caller must hold one of the specified offices or a designation. -/
def prehearingConferencePermitted (authorizedCaller considersUseful circumstancesAllow : Bool) :
    Bool :=
  authorizedCaller && considersUseful && circumstancesAllow

inductive ConferencePurpose where
  | defineQuestions | clarifyClaimsAndConclusions | exchangeDocuments | planProcedureAndProof
  | considerAdmissionsOrSwornStatements | simplifyOrAccelerateHearing

/-- Section 126. The purposes guide the preparation of the hearing. -/
def conferencePurposes : List ConferencePurpose :=
  [.defineQuestions, .clarifyClaimsAndConclusions, .exchangeDocuments, .planProcedureAndProof,
    .considerAdmissionsOrSwornStatements, .simplifyOrAccelerateHearing]

/-- Section 127. Only applicable recorded terms govern, subject to a permitted derogation. -/
def conferenceMinutesGovern (drawnUp signedByParties signedByCallingMember applicable
    tribunalPermittedDerogationToPreventInjustice : Bool) : Bool :=
  drawnUp && signedByParties && signedByCallingMember && applicable &&
    !tribunalPermittedDerogationToPreventInjustice

/-- Section 128. Convenience is required as far as possible. -/
def schedulingFacilitationComplies (attendanceWithoutUndueDisruptionPossible
    tribunalFacilitatesSuchAttendance : Bool) : Bool :=
  !attendanceWithoutUndueDisruptionPossible || tribunalFacilitatesSuchAttendance

/-- Section 129. The timing fact uses the statutory period where one applies. -/
def hearingNoticeComplies (sentInApplicableTime statesPurposeDateTimeAndPlace
    statesRepresentationAndAuthorizedClasses statesPowerToProceedInAbsence : Bool) : Bool :=
  sentInApplicableTime && statesPurposeDateTimeAndPlace &&
    statesRepresentationAndAuthorizedClasses && statesPowerToProceedInAbsence

/-- Section 130. Proof of journalist status generally suffices, subject to prejudice. -/
def journalistAdmittedInCamera (provedStatus tribunalFindsPotentialPrejudice : Bool) : Bool :=
  provedStatus && !tribunalFindsPotentialPrejudice

def journalistMayIdentifyPerson (authorizedByLaw authorizedByTribunal : Bool) : Bool :=
  authorizedByLaw || authorizedByTribunal

/-- Section 131. The Tribunal may restrict disclosure or dissemination on either ground. -/
def tribunalMayRestrictDissemination (necessaryForPublicOrder
    confidentialityRequiresForProperAdministration : Bool) : Bool :=
  necessaryForPublicOrder || confidentialityRequiresForProperAdministration

/-- Section 132. A member or the party's advocate may issue the subpoena. -/
def witnessSummonsComplies (issuedByMember issuedByRepresentingAdvocate servedUnderRules : Bool) :
    Bool :=
  (issuedByMember || issuedByRepresentingAdvocate) && servedUnderRules

/-- Section 133. Apply the statutory witness protections as a separate gate. -/
def witnessMustAnswer (questionLegallyPut validReasonToRefuse civilProcedureCompulsionException :
    Bool) : Bool :=
  questionLegallyPut && !validReasonToRefuse && !civilProcedureCompulsionException

/-- Section 134. The Tribunal must be satisfied on both grounds. -/
def adjournmentPermitted (wouldCauseUnreasonableDelay wouldDenyJustice : Bool) : Bool :=
  !wouldCauseUnreasonableDelay && !wouldDenyJustice

inductive DepositionProceeding where
  | expropriation | municipalTaxation (valueAtOrAboveThreshold : Bool)
  | otherImmovableMatter | agriculturalLandPreservation | other

/-- Section 135. The appeal waiver must be written or recorded in the minutes. -/
def mustPreserveDepositions (proceeding : DepositionProceeding)
    (validAppealWaiver applicantRequestedInWriting : Bool) : Bool :=
  match proceeding with
  | .expropriation | .municipalTaxation true => !validAppealWaiver
  | .municipalTaxation false | .otherImmovableMatter | .agriculturalLandPreservation =>
    applicantRequestedInWriting
  | .other => false

/-- Section 136. Designation and the parties' consent are both required. -/
def substituteMemberMayContinue (originalMemberUnableOrCeasedOffice
    designatedByAuthorizedOfficer partiesConsent : Bool) : Bool :=
  originalMemberUnableOrCeasedOffice && designatedByAuthorizedOfficer && partiesConsent

inductive AllegedViolenceFact where
  | reputation | sexualBehaviour (outsideProceeding usedToAttackCredibility : Bool)
  | didNotAskToStop | didNotComplainOrSeekRecourse | reportingDelay
  | maintainedRelationship | other

/-- Section 137. These facts are presumed irrelevant in the specified matters. -/
def presumedIrrelevant (allegesSexualOrSpousalViolence : Bool) (fact : AllegedViolenceFact) :
    Bool :=
  allegesSexualOrSpousalViolence &&
    match fact with
    | .sexualBehaviour outsideProceeding usedToAttackCredibility =>
      outsideProceeding && usedToAttackCredibility
    | .other => false
    | _ => true

def admissibilityDebateMustBeInCamera (debateConcernsFactUnderSection137 : Bool) : Bool :=
  debateConcernsFactUnderSection137

end QuebecLaw.AdministrativeJustice.ConciliationEvidenceAndHearings

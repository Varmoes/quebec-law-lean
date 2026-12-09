namespace QuebecLaw.CivilProcedure

inductive CivilJusticeCourt where
  | quebecCourtOfAppeal
  | superiorCourt
  | courtOfQuebec
  | municipal
  | supremeCourtOfCanada
  | federalCourtOfAppeal
  | federalCourt
  | other
  deriving Repr, DecidableEq

/-- The territorial rule for the province-wide courts does not confer subject-matter jurisdiction. -/
def article8JurisdictionExtendsThroughoutQuebec : CivilJusticeCourt → Bool
  | .quebecCourtOfAppeal | .superiorCourt | .courtOfQuebec => true
  | _ => false

def article8MunicipalCivilJurisdiction
    (assignedBySpecialAct territoryWithinStatuteAndConstitutingInstrument : Bool) : Bool :=
  assignedBySpecialAct && territoryWithinStatuteAndConstitutingInstrument

def article8FederalCivilJurisdiction (court : CivilJusticeCourt)
    (parliamentaryActProvidesJurisdiction : Bool) : Bool :=
  parliamentaryActProvidesJurisdiction &&
    match court with
    | .supremeCourtOfCanada | .federalCourtOfAppeal | .federalCourt => true
    | _ => false

def article9CourtAdjudicationMission
    (disputeBroughtOrLawRequiresApplicationWithoutDispute : Bool) : Bool :=
  disputeBroughtOrLawRequiresApplicationWithoutDispute

def article9ConciliationWithinCourtsMission (requiredByLaw partiesRequestedOrConsented
    circumstancesPermit settlementConferenceHeld : Bool) : Bool :=
  requiredByLaw || partiesRequestedOrConsented || circumstancesPermit || settlementConferenceHeld

inductive CourtAndJudgeInstitutionalPrinciple where
  | manageCasesConsistentlyWithProceduralPrinciplesAndObjectives
  | judicialImmunity
  | judicialImpartiality
  | considerBestInterestsOfJustice
  deriving Repr, DecidableEq

def article9InstitutionalPrinciples : List CourtAndJudgeInstitutionalPrinciple :=
  [.manageCasesConsistentlyWithProceduralPrinciplesAndObjectives, .judicialImmunity,
    .judicialImpartiality, .considerBestInterestsOfJustice]

def article10PartyCommencementAndRequestedReliefRespected
    (partyCommencedProceeding adjudicationDoesNotExceedReliefSought : Bool) : Bool :=
  partyCommencedProceeding && adjudicationDoesNotExceedReliefSought

def article10MayCorrectConclusions (correctionNecessary givesProperCharacterizationFromAllegations :
    Bool) : Bool :=
  correctionNecessary && givesProperCharacterizationFromAllegations

def article10NeedNotDecide (theoreticalQuestion judgmentWouldNotEndUncertaintyOrControversy :
    Bool) : Bool :=
  theoreticalQuestion || judgmentWouldNotEndUncertaintyOrControversy

def article10MayRefuseBecauseLawSilentObscureOrInsufficient : Bool := false

inductive CivilJusticePublicAccess where
  | publicHearing
  | courtRecordOrRegisterEntry
  deriving Repr, DecidableEq

/-- Statutory exceptions in this chapter apply despite section 23 of the Québec Charter. -/
def article11DefaultAccess (_accessKind : CivilJusticePublicAccess)
    (applicableInCameraOrAccessRestrictionProvidedByLaw : Bool) : Bool :=
  !applicableInCameraOrAccessRestrictionProvidedByLaw

inductive CivilJusticeCourtPrivacyOrder where
  | inCamera
  | prohibitOrRestrictDocumentAccess
  | prohibitOrRestrictDisclosureOrCirculation
  | protectAnonymity
  deriving Repr, DecidableEq

def article12CourtMayOrderException
    (courtConsidersPublicOrderRequiresMeasure : Bool) (_order : CivilJusticeCourtPrivacyOrder) :
    Bool :=
  courtConsidersPublicOrderRequiresMeasure

inductive InCameraCivilHearingAttendee where
  | lawyerNotaryOrArticlingStudent
  | journalist (provedStatus : Bool)
  | supportPerson (recognizedByConcernedPersonOrCourt : Bool)
  | requiredInInterestsOfJusticeByCourt
  | other
  deriving Repr, DecidableEq

def article13MayAttend (hearingConcernsPersonalIntegrityOrCapacity
    courtExcludedToPreventSeriousPrejudice : Bool) (attendee : InCameraCivilHearingAttendee) :
    Bool :=
  !courtExcludedToPreventSeriousPrejudice &&
    match attendee with
    | .lawyerNotaryOrArticlingStudent | .requiredInInterestsOfJusticeByCourt => true
    | .journalist provedStatus => provedStatus
    | .supportPerson recognized => hearingConcernsPersonalIntegrityOrCapacity && recognized
    | .other => false

inductive CivilHearingRecordingAction where
  | recordSound
  | recordImages
  | broadcastSoundOrImageRecording
  deriving Repr, DecidableEq

def article14RecordingActionPermitted (provedJournalistStatus courtProhibitsSound : Bool) :
    CivilHearingRecordingAction → Bool
  | .recordSound => provedJournalistStatus && !courtProhibitsSound
  | .recordImages | .broadcastSoundOrImageRecording => false

/-- Applies regardless of whether the person is physically present at the hearing. -/
def article14ConductRulesMet (conductRespectfulAndRestrained applicableReserveDutyMet
    courtAndJusticeOfficersOrdersObeyed recordingAndBroadcastRulesRespected : Bool) : Bool :=
  conductRespectfulAndRestrained && applicableReserveDutyMet &&
    courtAndJusticeOfficersOrdersObeyed && recordingAndBroadcastRulesRespected

inductive ProtectedCivilCourtMatter where
  | family
  | authorizationForCareOrAlienationOfBodyPart
  | confinementInInstitution
  | minorBirthActSexDesignationChange
  | other
  deriving Repr, DecidableEq

def article15HearingInCamera (matter : ProtectedCivilCourtMatter)
    (firstInstance courtOrdersPublicHearingInInterestsOfJustice : Bool) : Bool :=
  matter != .other && firstInstance && !courtOrdersPublicHearingInInterestsOfJustice

def article15IdentifyingDisclosureBarred (matter : ProtectedCivilCourtMatter)
    (wouldIdentifyPersonConcerned courtAuthorized : Bool) : Bool :=
  matter != .other && wouldIdentifyPersonConcerned && !courtAuthorized

def article15JudgmentPublicationRequirementsMet
    (partiesAndAffectedChildrenAnonymous identifyingPassagesRemovedOrRedacted : Bool) : Bool :=
  partiesAndAffectedChildrenAnonymous && identifyingPassagesRemovedOrRedacted

def article15RightsPublicationExceptionApplies
    (informationNecessaryToPublishRights civilCodeRegistryRulesMet : Bool) : Bool :=
  informationNecessaryToPublishRights && civilCodeRegistryRulesMet

inductive CivilCourtAccessRestriction where
  | article16NoRestrictionEstablished
  | generalRestrictedAccess
  | adoptionOrYouthProtectionRestrictedAccess
  deriving Repr, DecidableEq

def article16Restriction (matter : ProtectedCivilCourtMatter)
    (isAdoptionRecordOrYouthProtectionDocument isSealedHealthOrPsychosocialDocument : Bool) :
    CivilCourtAccessRestriction :=
  if isAdoptionRecordOrYouthProtectionDocument then .adoptionOrYouthProtectionRestrictedAccess
  else if matter != .other || isSealedHealthOrPsychosocialDocument then .generalRestrictedAccess
  else .article16NoRestrictionEstablished

inductive CivilCourtRestrictedAccessRequester where
  | party
  | representative
  | lawyerOrNotary
  | personDesignatedByLaw
  | other
  deriving Repr, DecidableEq

def article16MinisterOfJusticeHasLegitimateInterest
    (researchReformOrProcedureEvaluationPurpose : Bool) : Bool :=
  researchReformOrProcedureEvaluationPurpose

/-- Court conditions and procedure, where applicable, must be met in addition to authorization. -/
def article16RestrictedAccessAllowed (restriction : CivilCourtAccessRestriction)
    (requester : CivilCourtRestrictedAccessRequester)
    (legitimateInterestEstablished courtAuthorized applicableAccessConditionsMet : Bool) : Bool :=
  let authorizationEffective := courtAuthorized && applicableAccessConditionsMet
  match restriction with
  | .article16NoRestrictionEstablished => false
  | .generalRestrictedAccess =>
      requester != .other || (legitimateInterestEstablished && authorizationEffective)
  | .adoptionOrYouthProtectionRestrictedAccess =>
      (requester == .party || requester == .representative || legitimateInterestEstablished) &&
        authorizationEffective

def article16IdentifyingDisclosureByReaderBarred (matter : ProtectedCivilCourtMatter)
    (hadAccessToRecord identifiesPartyOrAffectedChild
      authorizedByCourtOrLaw necessaryToApplyLaw : Bool) : Bool :=
  matter != .other && hadAccessToRecord && identifiesPartyOrAffectedChild &&
    !authorizedByCourtOrLaw && !necessaryToApplyLaw

end QuebecLaw.CivilProcedure

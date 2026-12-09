namespace QuebecLaw.CivilProcedure

def article605SelectionPermitted (partiesMutuallyAgree : Bool) : Bool :=
  partiesMutuallyAgree

def article605ConflictDisclosureRequired
    (actualConflict apparentConflict impartialityInDoubt : Bool) : Bool :=
  actualConflict || apparentConflict || impartialityInDoubt

inductive MediationPrivilegeHolder where
  | participant
  | mediator (certifiedByRecognizedBody subjectToConductRules requiredLiabilitySecurity : Bool)
  deriving DecidableEq, Repr

def article606MayClaimNonCompellability : MediationPrivilegeHolder → Bool
  | .participant => true
  | .mediator certified conduct security => certified && conduct && security

def article606DocumentProductionProtected (holder : MediationPrivilegeHolder)
    (requiredByLaw lifeSafetyOrIntegrityAtStake neededForMediatorProfessionalDefense : Bool) :
    Bool :=
  article606MayClaimNonCompellability holder && !requiredByLaw &&
    !lifeSafetyOrIntegrityAtStake && !neededForMediatorProfessionalDefense

def article606InformationOrStatementExcluded
    (givenDuringMediation arbitralAdministrativeOrJudicialProceeding : Bool) : Bool :=
  givenDuringMediation && arbitralAdministrativeOrJudicialProceeding

def article607AccessRightBarApplies (documentInMediationRecord : Bool) : Bool :=
  documentInMediationRecord

def article607PersonalInformationObjectionBarApplies
    (documentUseDuringMediation soleGroundPossiblePersonalInformation : Bool) : Bool :=
  documentUseDuringMediation && soleGroundPossiblePersonalInformation

def article607_1CourtMayReferToMediation
    (agreementCoversIssue partyApplied courtFoundAgreementNull : Bool)
    (daysAfterService : Nat) : Bool :=
  agreementCoversIssue && partyApplied && !courtFoundAgreementNull &&
    decide (daysAfterService ≤ 45)

def article607_1ExchangedEvidenceMayBeFiled
    (mediationFailed exchangedBetweenParties partiesAgreeToFiling : Bool) : Bool :=
  mediationFailed && exchangedBetweenParties && partiesAgreeToFiling

inductive MediationInitiation where
  | partiesAgreed
  | unilateralInitiativeWithoutResponse
  | other
  deriving DecidableEq, Repr

inductive MediationInitiationEffect where
  | beginsWithoutFormalities
  | refusalToParticipate
  | unresolved
  deriving DecidableEq, Repr

def article608InitiationEffect : MediationInitiation → MediationInitiationEffect
  | .partiesAgreed => .beginsWithoutFormalities
  | .unilateralInitiativeWithoutResponse => .refusalToParticipate
  | .other => .unresolved

def article609CompanionPermitted (allConsentExpresslyOrTacitly contributionUseful : Bool) :
    Bool :=
  allConsentExpresslyOrTacitly && contributionUseful

def article609SettlementAuthorityAvailable (authorizedPersonsPresent reachableInTime : Bool) :
    Bool :=
  authorizedPersonsPresent || reachableInTime

def article610MediatorDutiesMet (fairTreatment eachPartyHasOpportunityToBeHeard : Bool) : Bool :=
  fairTreatment && eachPartyHasOpportunityToBeHeard

def article610MaySuspend (inInterestOfAtLeastOneParty : Bool) : Bool :=
  inInterestOfAtLeastOneParty

def article611SeparateCommunicationCompliant (partiesInformed : Bool) : Bool :=
  partiesInformed

def article611RelevantInformationDisclosurePermitted (providingPartyConsents : Bool) : Bool :=
  providingPartyConsents

end QuebecLaw.CivilProcedure

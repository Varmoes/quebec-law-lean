namespace QuebecLaw.AntiCorruption

def commissionerMayConductOrAssignProsecutorRequestedInvestigation (prosecutorRequested : Bool) :
    Bool := prosecutorRequested

def associateAuditsFunctionAuthorized (commissionerAssigned listedFunction : Bool) : Bool :=
  commissionerAssigned && listedFunction

def associateInvestigationsUnitOversight (specializedUnit governmentDesignatedUnit : Bool) :
    Bool :=
  specializedUnit || governmentDesignatedUnit

def commissionerDocumentAttributable (commissionerOrAssociateSigned staffSignedWithinDelegation :
    Bool) : Bool :=
  commissionerOrAssociateSigned || staffSignedWithinDelegation

def commissionerSignatureDelegationEffective (signedByCommissioner : Bool) : Bool :=
  signedByCommissioner

def commissionerDocumentEvidence (civilOrPenalProceeding purportsCommissionerOrAssociateSignature
    contraryProof : Bool) : Bool :=
  civilOrPenalProceeding && purportsCommissionerOrAssociateSignature && !contraryProof

def commissionerExternalAgreementAuthorized (authorizedOfficer eligibleCounterparty
    applicableLawPermits : Bool) : Bool :=
  authorizedOfficer && eligibleCounterparty && applicableLawPermits

def commissionerPersonnelMinimumRequirementsMet (goodMoralCharacter disqualifyingConviction :
    Bool) : Bool :=
  goodMoralCharacter && !disqualifyingConviction

def commissionerPoliceWorkDirectionApplies (withinPoliceForce reservedAssociateResponsibility :
    Bool) : Bool :=
  withinPoliceForce && !reservedAssociateResponsibility

def contractingAuditMayEnterPremises (qualifyingAudit authorizedAuditor reasonableHour
    qualifyingEnterpriseEstablishmentOrRelevantPremises : Bool) : Bool :=
  qualifyingAudit && authorizedAuditor && reasonableHour &&
    qualifyingEnterpriseEstablishmentOrRelevantPremises

def contractingAuditDocumentCooperationRequired (coveredDocument inCustodyPossessionOrControl :
    Bool) : Bool :=
  coveredDocument && inCustodyPossessionOrControl

def contractingAuditorMustIdentify (requested : Bool) : Bool := requested

def contractingAuditorMustShowAuthorization (requested applicableAuthorizationDocument : Bool) :
    Bool :=
  requested && applicableAuthorizationDocument

def antiCorruptionPolicePeaceOfficerThroughoutQuebec (memberOfForce : Bool) : Bool :=
  memberOfForce

def antiCorruptionPoliceSchedulesAOathsAndBOathsRequired (memberOfForce : Bool) : Bool :=
  memberOfForce

def specializedInvestigatorExemptFromPoliceAct115FirstParagraph4 (policeMemberInSpecializedUnit :
    Bool) : Bool :=
  policeMemberInSpecializedUnit

inductive AuditOrInvestigationOffenceConduct where
  | hinderOrAttempt
  | refuseRequiredInformationOrDocument
  | concealOrDestroyRelevantDocument
  deriving DecidableEq

def auditOrInvestigationOffenceFineRange (naturalPerson subsequentOffence : Bool) : Nat × Nat :=
  let base := if naturalPerson then (5000, 30000) else (15000, 100000)
  let factor := if subsequentOffence then 2 else 1
  (factor * base.1, factor * base.2)

def ancillaryAuditOrInvestigationOffence (_underlyingConduct : AuditOrInvestigationOffenceConduct)
    (helped inducedByStatutoryMeans : Bool) : Bool :=
  helped || inducedByStatutoryMeans

def designatedAuditTeamMustAuditAndCommunicateFindings (designatedTeam requestFromAssociateForAudits
    auditUnderCitedSections : Bool) : Bool :=
  designatedTeam && requestFromAssociateForAudits && auditUnderCitedSections

def designatedInvestigationUnitMustConductRequestedInvestigation (designatedUnit
    commissionerRequested : Bool) : Bool :=
  designatedUnit && commissionerRequested

def coveredBodyMustProvideInformationToCommissioner (section3BodyOrPerson hasMaterial
    requiredInExerciseOfFunctions respectsConstitutionalPrivacy : Bool) : Bool :=
  section3BodyOrPerson && hasMaterial && requiredInExerciseOfFunctions &&
    respectsConstitutionalPrivacy

def antiCorruptionUnitMayExchangeInformation (personsActingWithinUnit exerciseOfFunctions
    respectsConstitutionalPrivacy : Bool) : Bool :=
  personsActingWithinUnit && exerciseOfFunctions && respectsConstitutionalPrivacy

def commissionerMustNotifyProsecutorAtStart (penalOrCriminalInvestigation : Bool) : Bool :=
  penalOrCriminalInvestigation

end QuebecLaw.AntiCorruption

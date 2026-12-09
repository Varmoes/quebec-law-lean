namespace QuebecLaw.Persons

inductive CivilStatusSexIdentifier where
  | male
  | female
  | nonBinary
  deriving Repr, DecidableEq

/-- Identifies the basis of a properly recorded birth or death designation.
The symbol is set by regulation and changes to an act follow article 71. -/
def article70_1Identifier (attestedAtBirth : CivilStatusSexIdentifier)
    (recordedGenderIdentity : Option CivilStatusSexIdentifier) : CivilStatusSexIdentifier :=
  recordedGenderIdentity.getD attestedAtBirth

structure DesignationChangeEligibility where
  identityDiffersFromBirthAct : Bool
  codeRequirementsMet : Bool
  regulatoryRequirementsMet : Bool
  domiciledInQuebecAtLeastOneYear : Bool
  childUnderOneBornAndDomiciledInQuebec : Bool
  article3084_1ExceptionApplies : Bool
  deriving Repr

def DesignationChangeEligibility.article71RequirementsMet (facts : DesignationChangeEligibility) :
    Bool :=
  facts.identityDiffersFromBirthAct && facts.codeRequirementsMet && facts.regulatoryRequirementsMet &&
    (facts.domiciledInQuebecAtLeastOneYear || facts.childUnderOneBornAndDomiciledInQuebec ||
      facts.article3084_1ExceptionApplies)

def article71MedicalTreatmentOrSurgeryMayBeRequired : Bool :=
  false

inductive MinorDesignationApplicant where
  | minorAlone
  | tutor (minorConsents : Bool)
  deriving Repr, DecidableEq

def article71_1ApplicantEligible (yearsOfAge : Nat) (applicant : MinorDesignationApplicant) :
    Bool :=
  match applicant with
  | .minorAlone => decide (14 ≤ yearsOfAge)
  | .tutor consents => decide (yearsOfAge < 14) || consents

inductive OtherTutorDesignationPosition where
  | noOtherTutor
  | notifiedAndDoesNotObject
  | notNotified
  | objects
  deriving Repr, DecidableEq

def article71_1OtherTutorBarrier (yearsOfAge : Nat)
    (position : OtherTutorDesignationPosition) (compellingReason : Bool) : Bool :=
  decide (yearsOfAge < 14) && !compellingReason &&
    (position == .notNotified || position == .objects)

def article72FilingRequirementsMet (filedWithRegistrar prescribedDocumentsProvided : Bool) :
    Bool :=
  filedWithRegistrar && prescribedDocumentsProvided

def article73ProcedureAndDutiesMet (adaptedNameChangeProcedureMet sameDutiesPaid : Bool) :
    Bool :=
  adaptedNameChangeProcedureMet && sameDutiesPaid

def article73NameChangePublicationRequirementsApply : Bool :=
  false

def article73AdaptedNameChangeEffectsApply (designationChanged : Bool) : Bool :=
  designationChanged

def article73_1MayApplyToCourtFirst
    (yearsOfAge : Nat) (tutorApplies otherTutorObjects registrarApplicationAlreadyFiled : Bool) :
    Bool :=
  decide (yearsOfAge < 14) && tutorApplies && otherTutorObjects && !registrarApplicationAlreadyFiled

inductive ReviewableCivilStatusDecision where
  | assignmentOfName
  | changeOfName
  | changeOfDesignation
  | other
  deriving Repr, DecidableEq

def article74DecisionMayBeReviewed (decision : ReviewableCivilStatusDecision)
    (interestedPersonApplies : Bool) : Bool :=
  interestedPersonApplies && decision != .other

/-- Domicile for the exercise of civil rights. -/
def article75DomicileFromPrincipalEstablishment (principalEstablishment : Place) : Place :=
  principalEstablishment

def article76DomicileChanges (establishedResidenceElsewhere intendsPrincipalEstablishmentThere :
    Bool) : Bool :=
  establishedResidenceElsewhere && intendsPrincipalEstablishmentThere

def article77ResidenceRelevantToDomicile (ordinaryOrPrincipalResidence : Option Place) :
    Option Place :=
  ordinaryOrPrincipalResidence

def article78DeemedDomicile (domicileUncertain : Bool)
    (residence presentLocation lastKnownDomicile : Option Place) : Option Place :=
  if domicileUncertain then residence.orElse (fun _ =>
    presentLocation.orElse (fun _ => lastKnownDomicile))
  else none

def article79RetainsDomicile (temporaryOrRevocablePublicOffice contraryIntentionManifested :
    Bool) : Bool :=
  temporaryOrRevocablePublicOffice && !contraryIntentionManifested

inductive MinorTutorshipDomicileFacts (Place : Type) where
  | tutorDomicile (domicile : Place)
  | parentsBothTutorsWithSeparateDomiciles (usualResidentParentsDomicile courtFixedDomicile : Option Place)

def article80UnemancipatedMinorDomicile (facts : MinorTutorshipDomicileFacts Place) :
    Option Place :=
  match facts with
  | .tutorDomicile domicile => some domicile
  | .parentsBothTutorsWithSeparateDomiciles usual courtFixed => courtFixed.orElse (fun _ => usual)

inductive AdultTutorshipDomicileFacts (Place : Type) where
  | tutorDomicile (domicile : Place)
  | fatherAndMotherBothTutorsWithSeparateDomiciles (courtDesignatedParentsDomicile : Option Place)

def article81AdultUnderTutorshipDomicile (facts : AdultTutorshipDomicileFacts Place) :
    Option Place :=
  match facts with
  | .tutorDomicile domicile => some domicile
  | .fatherAndMotherBothTutorsWithSeparateDomiciles designated => designated

/-- Rules relating to community of life are assessed separately. -/
def article82SeparateDomicilesPermitted (marriedOrCivilUnionSpouses : Bool) : Bool :=
  marriedOrCivilUnionSpouses

def article83WrittenElectionEstablished
    (partiesToJuridicalAct writtenElectionForExecutionOrExerciseOfResultingRights : Bool) : Bool :=
  partiesToJuridicalAct && writtenElectionForExecutionOrExerciseOfResultingRights

end QuebecLaw.Persons

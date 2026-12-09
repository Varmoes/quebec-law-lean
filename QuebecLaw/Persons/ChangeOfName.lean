namespace QuebecLaw.Persons

inductive NameChangeAuthorizingAuthority where
  | registrarOfCivilStatus
  | court
  deriving Repr, DecidableEq

/-- A lawful authorization is needed for either a surname or given-name change. -/
def article57NameChangeAuthorized (authority : Option NameChangeAuthorizingAuthority) : Bool :=
  authority.isSome

def article58RegistrarHasAuthority
    (withinExclusiveCourtJurisdiction seriousReason addingPartOfParentsBirthActSurname : Bool) :
    Bool :=
  !withinExclusiveCourtJurisdiction && (seriousReason || addingPartOfParentsBirthActSurname)

/-- The second branch deems a Québec-born infant domiciled for one year. -/
def article59QuebecDomicileRequirementMet
    (quebecDomicileAtLeastOneYear childUnderOneYearBornAndDomiciledInQuebec : Bool) : Bool :=
  quebecDomicileAtLeastOneYear || childUnderOneYearBornAndDomiciledInQuebec

inductive Article60MinorApplicationSource where
  | tutor
  | minorActingAlone (ageInCompletedYears : Nat)
  | parentsSurnameChangeApplication (parentDeclaredInBirthAct childSharesAllOrPartOfSurname : Bool)
  deriving Repr, DecidableEq

def article60ApplicationSourcePermitted : Article60MinorApplicationSource → Bool
  | .tutor => true
  | .minorActingAlone age => decide (14 ≤ age)
  | .parentsSurnameChangeApplication declared shares => declared && shares

structure Article61NameChangeApplicationFacts where
  groundsStated : Bool
  requiredParentNamesGiven : Bool
  applicableSpouseChildrenAndOtherParentNamesGiven : Bool
  groundsAndInformationAttestedUnderOath : Bool
  necessaryDocumentsAppended : Bool
  deriving Repr

def Article61NameChangeApplicationFacts.requirementsMet
    (facts : Article61NameChangeApplicationFacts) : Bool :=
  facts.groundsStated && facts.requiredParentNamesGiven &&
    facts.applicableSpouseChildrenAndOtherParentNamesGiven &&
    facts.groundsAndInformationAttestedUnderOath && facts.necessaryDocumentsAppended

inductive Article62Objector where
  | parentActingAsLegalTutor
  | tutor
  | minor
  | other
  deriving Repr, DecidableEq

def article62ObjectionCounts (additionOfPartOfParentsBirthActSurname : Bool)
    (ageInCompletedYears : Nat) (objector : Article62Objector) : Bool :=
  match objector with
  | .parentActingAsLegalTutor | .tutor =>
    !additionOfPartOfParentsBirthActSurname || decide (ageInCompletedYears < 14)
  | .minor => decide (14 ≤ ageInCompletedYears)
  | .other => false

/-- The notice obligation continues for the special addition to a surname. -/
def article62MinorChangeBarred
    (compellingReason allRequiredPersonsNotified anyQualifyingObjection : Bool) : Bool :=
  !compellingReason && (!allRequiredPersonsNotified || anyQualifyingObjection)

structure NameChangePublicationExemptionFacts where
  ministerGrantedSpecialPublicInterestExemption : Bool
  givenNameChangeClearlyRelatesToGenderIdentityModification : Bool
  childUnderSixMonths : Bool
  deriving Repr

def NameChangePublicationExemptionFacts.exempt (facts : NameChangePublicationExemptionFacts) :
    Bool :=
  facts.ministerGrantedSpecialPublicInterestExemption ||
    facts.givenNameChangeClearlyRelatesToGenderIdentityModification || facts.childUnderSixMonths

def article63ApplicationPublicationRequirementMet (applicationNoticesPublished : Bool)
    (exemption : NameChangePublicationExemptionFacts) : Bool :=
  applicationNoticesPublished || exemption.exempt

def article63RegistrarMayRequireAdditionalInformation
    (additionalExplanationOrInformationNecessary : Bool) : Bool :=
  additionalExplanationOrInformationNecessary

def article63ThirdPersonMustHaveOpportunityToStateViews (thirdPersonRequested : Bool) : Bool :=
  thirdPersonRequested

inductive Article64RegulatedNameChangeMatter where
  | otherProcedureRules
  | publicationOfApplication
  | dutiesPayable
  | feeExemptPersonsOrCategories
  deriving Repr, DecidableEq

def article64DeterminedByGovernmentRegulation (_matter : Article64RegulatedNameChangeMatter) :
    Bool :=
  true

inductive Article65ChildNameChangeGround where
  | changeOfFiliation
  | abandonmentByOneOrBothParents
  | deprivationOfParentalAuthority
  | other
  deriving Repr, DecidableEq

def article65ExclusiveCourtJurisdiction (ground : Article65ChildNameChangeGround) : Bool :=
  ground != .other

def article66MinorMayActAlone (minorAgeInCompletedYears : Nat) : Bool :=
  decide (14 ≤ minorAgeInCompletedYears)

def article66SoloApplicationNoticeRequirementMet
    (minorAgeInCompletedYears : Nat) (notifiedParentalAuthorityHolder notifiedTutor : Bool) :
    Bool :=
  article66MinorMayActAlone minorAgeInCompletedYears && notifiedParentalAuthorityHolder &&
    notifiedTutor

/-- The qualified objection and nature of the application are assessed in
advance of administrative filing. -/
def article66_1MaySubmitProposedAdministrativeApplicationToCourt
    (proposedMinorAdministrativeNameChange qualifyingObjection notYetFiledWithRegistrar :
      Bool) : Bool :=
  proposedMinorAdministrativeNameChange && qualifyingObjection && notYetFiledWithRegistrar

inductive Article67AuthorizationStage where
  | judgmentAuthorizingChange (final : Bool)
  | registrarDecisionAuthorizingChange (noLongerOpenToReview : Bool)
  deriving Repr, DecidableEq

def article67NameChangeEffective : Article67AuthorizationStage → Bool
  | .judgmentAuthorizingChange final => final
  | .registrarDecisionAuthorizingChange noLongerOpenToReview => noLongerOpenToReview

def article67DecisionNoticePublicationRequired
    (registrarDecisionOrJudicialReviewDecision : Bool)
    (exemption : NameChangePublicationExemptionFacts) : Bool :=
  registrarDecisionOrJudicialReviewDecision && !exemption.exempt

/-- This preserves rights and obligations against change by renaming alone. -/
def article68RightsAndObligationsUnaffected (_nameChange : Bool) : Bool :=
  true

def article69FormerNameDocumentDeemedUnderNewName
    (documentMadeUnderFormerName effectiveNameChange : Bool) : Bool :=
  documentMadeUnderFormerName && effectiveNameChange

/-- The person making a qualifying rectification demand bears the expense. -/
def article69DocumentRectificationDemandAvailable (documentMadeUnderFormerName
    subjectOrInterestedThirdPerson proofOfChangeFurnished : Bool) : Bool :=
  documentMadeUnderFormerName && subjectOrInterestedThirdPerson && proofOfChangeFurnished

/-- A pending proceeding continues under the new name without a procedural
resumption of suit merely because the name changed. -/
def article70ProceedingContinuesUnderNewName
    (personPartyToProceeding effectiveNameChange : Bool) : Bool :=
  personPartyToProceeding && effectiveNameChange

end QuebecLaw.Persons

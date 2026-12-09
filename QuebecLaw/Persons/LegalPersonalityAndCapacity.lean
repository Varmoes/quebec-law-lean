namespace QuebecLaw.Persons

inductive LegalPersonKind where
  | publicInterest
  | privateInterest
  deriving Repr, DecidableEq

def article298HasJuridicalPersonality (_kind : LegalPersonKind) : Bool :=
  true

def article299ConstitutionFormProvidedByLaw
    (prescribedJuridicalForm constitutedDirectlyByLaw : Bool) : Bool :=
  prescribedJuridicalForm || constitutedDirectlyByLaw

inductive Article299ExistenceSource (Time : Type) where
  | publicInterestOrConstitutedDirectlyOrByOperationOfLaw
    (actComingIntoForce : Time) (otherTimeProvidedByAct : Option Time)
  | otherLegalPerson (timeProvidedByApplicableActs : Time)
  deriving Repr

def article299ExistsFrom : Article299ExistenceSource Time → Time
  | .publicInterestOrConstitutedDirectlyOrByOperationOfLaw comingIntoForce specified =>
    specified.getD comingIntoForce
  | .otherLegalPerson provided => provided

inductive Article300PrimaryLaw where
  | specialConstitutingAndApplicableActs
  | actsApplicableToParticularType
  deriving Repr, DecidableEq

def article300PrimaryLaw : LegalPersonKind → Article300PrimaryLaw
  | .publicInterest => .specialConstitutingAndApplicableActs
  | .privateInterest => .actsApplicableToParticularType

/-- The Code complements the applicable Acts where needed for either branch. -/
def article300CodeSupplementsOtherActs (_kind : LegalPersonKind) (complementRequired : Bool) :
    Bool :=
  complementRequired

def article301FullEnjoymentOfCivilRights (_kind : LegalPersonKind) : Bool :=
  true

def article302HasPatrimony (_kind : LegalPersonKind) : Bool :=
  true

inductive Article302PatrimonyUse where
  | division
  | appropriationToPurpose
  deriving Repr, DecidableEq

def article302PatrimonyUsePermitted (_operation : Article302PatrimonyUse)
    (withinExtentProvidedByLaw : Bool) : Bool :=
  withinExtentProvidedByLaw

def article302ExtrapatrimonialRightOrObligationRecognized (flowsFromLegalPersonsNature : Bool) :
    Bool :=
  flowsFromLegalPersonsNature

/-- Applies the provisions for exercise of rights by natural persons with the
necessary adaptations, subject to incapacity from nature or express law. -/
def article303CapacityToExerciseRight
    (incapacityFromNature incapacityFromExpressLaw : Bool) : Bool :=
  !incapacityFromNature && !incapacityFromExpressLaw

inductive Article304LegalPersonOffice where
  | tutorMandataryOrTemporaryRepresentativeToPerson
  | tutorMandataryOrTemporaryRepresentativeToProperty
  | successionLiquidator
  | sequestrator
  | trustee
  | administratorOfAnotherLegalPerson
  deriving Repr, DecidableEq

def article304MayHoldOffice (authorizedByLaw : Bool) : Article304LegalPersonOffice → Bool
  | .tutorMandataryOrTemporaryRepresentativeToPerson => false
  | .tutorMandataryOrTemporaryRepresentativeToProperty | .successionLiquidator |
    .sequestrator | .trustee | .administratorOfAnotherLegalPerson => authorizedByLaw

def article305ConstitutionNameRequirementsMet
    (nameAssignedAtConstitution nameConformsToLaw legalFormExpressionRequired
      nameClearlyIndicatesLegalForm : Bool) : Bool :=
  nameAssignedAtConstitution && nameConformsToLaw &&
    (!legalFormExpressionRequired || nameClearlyIndicatesLegalForm)

def article305NameForExerciseAndPerformance (constitutingName : Name) : Name :=
  constitutingName

def article306AlternateNameDeclarationsMet
    (usesAnotherName enterpriseDeclarationFiledInAccordanceWithAct
      syndicateOfCoOwners appliedToRegisterNoticeInLandRegister : Bool) : Bool :=
  !usesAnotherName ||
    (enterpriseDeclarationFiledInAccordanceWithAct &&
      (!syndicateOfCoOwners || appliedToRegisterNoticeInLandRegister))

structure LegalPersonDomicile (Place Address : Type) where
  place : Place
  address : Address
  deriving Repr, DecidableEq

def article307Domicile (headOfficePlace : Place) (headOfficeAddress : Address) :
    LegalPersonDomicile Place Address :=
  ⟨headOfficePlace, headOfficeAddress⟩

inductive Article308Change where
  | name
  | domicile
  deriving Repr, DecidableEq

def article308ChangeAllowed (_change : Article308Change) (legalProcedureFollowed : Bool) : Bool :=
  legalProcedureFollowed

def article309DistinctFromMembers (_kind : LegalPersonKind) : Bool :=
  true

/-- The general rule binds the legal person alone. A supplied statutory
exception may extend the effect beyond that legal person. -/
def article309ActBindsLegalPersonAlone (exceptionProvidedByLaw : Bool) : Bool :=
  !exceptionProvidedByLaw

end QuebecLaw.Persons

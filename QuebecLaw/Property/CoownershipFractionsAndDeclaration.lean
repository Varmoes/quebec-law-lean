namespace QuebecLaw.Property

inductive Article1045Boundary where
  | betweenPrivateAndCommon
  | betweenPrivatePortions
  | other
  deriving Repr, DecidableEq

/-- The presumption concerns the dividing partition or wall. The French text
describes it as mitoyen. -/
def article1045PresumedSharedWall (partitionOrWall outsideStructuralWorks : Bool)
    (boundary : Article1045Boundary) : Bool :=
  partitionOrWall && outsideStructuralWorks && boundary != .other

def article1046UndividedOwnershipInCommonPortions (coOwner : Bool) : Bool :=
  coOwner

def article1046CommonShare (relativeFractionValue : Proportion) : Proportion :=
  relativeFractionValue

inductive Article1047AlienationExtent where
  | whole
  | part
  deriving Repr, DecidableEq

inductive Article1047Appurtenance where
  | shareOfCommonPortions
  | applicableRightToUseRestrictedCommonPortions
  deriving Repr, DecidableEq

def article1047FractionAlienationIncludes (_extent : Article1047AlienationExtent)
    (restrictedUseRightApplies : Bool) : List Article1047Appurtenance :=
  if restrictedUseRightApplies then [.shareOfCommonPortions, .applicableRightToUseRestrictedCommonPortions]
  else [.shareOfCommonPortions]

inductive Article1048Operation where
  | alienation
  | actionInPartition
  deriving Repr, DecidableEq

def article1048SeparationBarApplies (_operation : Article1048Operation)
    (appurtenantCommonShareTreatedSeparatelyFromPrivatePortion : Bool) : Bool :=
  appurtenantCommonShareTreatedSeparatelyFromPrivatePortion

inductive Article1049RecordedChange where
  | newFraction (createdAndDescribed separateCadastralNumber relativeValueDetermined : Bool)
  | alteredBoundariesOfContiguousPrivatePortions (recorded : Bool)
  deriving Repr, DecidableEq

def article1049AlienationPrerequisitesMet (declarationAndCadastralPlanAmendedBeforeAlienation : Bool)
    (change : Article1049RecordedChange) : Bool :=
  declarationAndCadastralPlanAmendedBeforeAlienation &&
    match change with
    | .newFraction created number relativeValue => created && number && relativeValue
    | .alteredBoundariesOfContiguousPrivatePortions recorded => recorded

inductive Article1050SeparateFractionPurpose where
  | propertyAssessment
  | propertyTaxation
  deriving Repr, DecidableEq

def article1050SeparateFractionPurposes : List Article1050SeparateFractionPurpose :=
  [.propertyAssessment, .propertyTaxation]

def article1050SyndicateMustBeImpleaded (judicialAssessmentContestByCoOwner : Bool) : Bool :=
  judicialAssessmentContestByCoOwner

inductive Article1051Security where
  | hypothec
  | accessoryAdditionalSecurity
  | priorClaim
  deriving Repr, DecidableEq

def article1051DivisionProportion (_security : Article1051Security)
    (chargedEntireImmovableWhenDeclarationRegistered : Bool)
    (relativeFractionValue : Proportion) (otherEstablishedProportion : Option Proportion) :
    Option Proportion :=
  if chargedEntireImmovableWhenDeclarationRegistered then
    some (otherEstablishedProportion.getD relativeFractionValue)
  else none

structure Article1052DeclarationElements where
  constitutingAct : Bool
  bylaws : Bool
  descriptionOfFractions : Bool
  deriving Repr

def article1052DeclarationComplete (elements : Article1052DeclarationElements) : Bool :=
  elements.constitutingAct && elements.bylaws && elements.descriptionOfFractions

structure Article1053ConstitutingActElements where
  destinationsOfImmovablePrivateAndCommonPortionsDefined : Bool
  relativeValuesAndMethodSpecified : Bool
  commonExpenseSharesAndVotesSpecified : Bool
  boardAndGeneralMeetingPowersAndDutiesSpecified : Bool
  applicableOtherAgreementsAndPenalClausesProvided : Bool
  deriving Repr

def article1053ConstitutingActComplete (elements : Article1053ConstitutingActElements) : Bool :=
  elements.destinationsOfImmovablePrivateAndCommonPortionsDefined &&
    elements.relativeValuesAndMethodSpecified && elements.commonExpenseSharesAndVotesSpecified &&
    elements.boardAndGeneralMeetingPowersAndDutiesSpecified &&
    elements.applicableOtherAgreementsAndPenalClausesProvided

structure Article1054BylawElements where
  enjoymentUseAndMaintenanceOfPrivateAndCommonPortions : Bool
  operationAndAdministrationOfCoownership : Bool
  assessmentAndCollectionOfCommonExpenseContributions : Bool
  deriving Repr

def article1054BylawsComplete (elements : Article1054BylawElements) : Bool :=
  elements.enjoymentUseAndMaintenanceOfPrivateAndCommonPortions &&
    elements.operationAndAdministrationOfCoownership &&
    elements.assessmentAndCollectionOfCommonExpenseContributions

inductive Article1055RealRight where
  | hypothec
  | accessoryAdditionalSecurity
  | otherChargingOrBenefitingImmovable
  deriving Repr, DecidableEq

def article1055RealRightRequiredInDescription (right : Article1055RealRight) : Bool :=
  right == .otherChargingOrBenefitingImmovable

def article1055DescriptionComplete (cadastralDescriptionsOfPrivateAndCommonPortions
    requiredRealRightsDescribed : Bool) : Bool :=
  cadastralDescriptionsOfPrivateAndCommonPortions && requiredRealRightsDescribed

def article1056RestrictionPermitted (justifiedByDestination characteristics location : Bool) :
    Bool :=
  justifiedByDestination || characteristics || location

inductive Article1057Delivery where
  | coOwnerGaveCopy
  | syndicateGaveCopyInCoOwnerDefault
  | noQualifyingDelivery
  deriving Repr, DecidableEq

def article1057Opposable (lesseeOrOccupantOfPrivatePortion : Bool)
    (delivery : Article1057Delivery) : Bool :=
  lesseeOrOccupantOfPrivatePortion && delivery != .noQualifyingDelivery

structure Article1058PeriodicEnjoymentTerms where
  numberOfFractionsSpecified : Bool
  occupancyPeriodsSpecified : Bool
  maximumHoldersSpecified : Bool
  occupantRightsAndDutiesSpecified : Bool
  deriving Repr

def article1058HoldingOrAlienationPermitted (expresslyProvidedInConstitutingAct : Bool)
    (terms : Article1058PeriodicEnjoymentTerms) : Bool :=
  expresslyProvidedInConstitutingAct && terms.numberOfFractionsSpecified &&
    terms.occupancyPeriodsSpecified && terms.maximumHoldersSpecified &&
    terms.occupantRightsAndDutiesSpecified

inductive Article1059Instrument where
  | declaration (allOwnersSigned applicableEmphyteutaOrSuperficiarySigned
      allHypothecaryCreditorsSigned : Bool)
  | constitutingActOrFractionDescriptionAmendment (syndicateSigned : Bool)
  deriving Repr, DecidableEq

def article1059FormSatisfied (notarialActEnMinute : Bool) (instrument : Article1059Instrument) :
    Bool :=
  notarialActEnMinute &&
    match instrument with
    | .declaration owners holder creditors => owners && holder && creditors
    | .constitutingActOrFractionDescriptionAmendment syndicate => syndicate

inductive Article1060LandFiling where
  | declaration
  | constitutingActOrFractionDescriptionAmendment (directlyAffectsPrivatePortion : Bool)
  deriving Repr, DecidableEq

inductive Article1060EntryScope where
  | commonOnly
  | commonAndPrivate
  deriving Repr, DecidableEq

def article1060LandRegisterEntryScope : Article1060LandFiling → Article1060EntryScope
  | .declaration | .constitutingActOrFractionDescriptionAmendment true => .commonAndPrivate
  | .constitutingActOrFractionDescriptionAmendment false => .commonOnly

def article1060LandFilingCompliant (exclusivelyInFrench filedAtLandRegistryOffice : Bool)
    (instrument : Article1060LandFiling) (actualScope : Article1060EntryScope) : Bool :=
  exclusivelyInFrench && filedAtLandRegistryOffice &&
    actualScope == article1060LandRegisterEntryScope instrument

def article1060BylawAmendmentCompliant (expressInMinutesOrWrittenCoOwnersResolution
    exclusivelyInFrench depositedInSyndicateRegister : Bool) : Bool :=
  expressInMinutesOrWrittenCoOwnersResolution && exclusivelyInFrench && depositedInSyndicateRegister

def article1060NoticeToOwnerRequired (registered applicableEmphyteutaOrSuperficiary : Bool) :
    Bool :=
  registered && applicableEmphyteutaOrSuperficiary

def article1061RegistrationValidForAppurtenantShare (actConcerningPrivatePortionRegistered
    _separateCommonPortionEntry : Bool) : Bool :=
  actConcerningPrivatePortionRegistered

end QuebecLaw.Property

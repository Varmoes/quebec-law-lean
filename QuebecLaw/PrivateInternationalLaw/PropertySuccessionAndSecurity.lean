namespace QuebecLaw.PrivateInternationalLaw

/-- Article 3097 refers real rights on goods in transit to the destination,
while the general publication rule refers to the situs. -/
def article3097RealRightLaw (situs : State) (destinationIfInTransit : Option State) : State :=
  destinationIfInTransit.getD situs

def article3097PublicationLaw (situs : State) : State :=
  situs

inductive Article3098SuccessionProperty (State : Type) where
  | movable (lastDomicileOfDeceased : State)
  | immovable (situs : State)
  deriving Repr

def article3098DefaultSuccessionLaw : Article3098SuccessionProperty State → State
  | .movable domicile => domicile
  | .immovable situs => situs

inductive Article3098TestamentaryChoiceConnection where
  | nationalityAtDesignationOrDeath
  | domicileAtDesignationOrDeath
  | situsOfImmovableOwnedByTestator (concernsThatImmovable : Bool)
  | other
  deriving Repr, DecidableEq

def Article3098TestamentaryChoiceConnection.qualifies :
    Article3098TestamentaryChoiceConnection → Bool
  | .nationalityAtDesignationOrDeath | .domicileAtDesignationOrDeath => true
  | .situsOfImmovableOwnedByTestator concernsThatImmovable => concernsThatImmovable
  | .other => false

def article3098ChosenLawAvailable (designatedInWill : Bool)
    (connection : Article3098TestamentaryChoiceConnection) : Bool :=
  designatedInWill && connection.qualifies

/-- Tests the extent to which the choice is without effect. The claimant and
the deprivation of a default-law right are assessed independently. -/
def article3099DesignationDisplaced
    (protectedSpouseOrChild substantiallyDeprivedOfDefaultSuccessoralRight
      infringesSpecialInheritanceRegimeOfSitus : Bool) : Bool :=
  (protectedSpouseOrChild && substantiallyDeprivedOfDefaultSuccessoralRight) ||
    infringesSpecialInheritanceRegimeOfSitus

inductive Article3100CorrectivePartitionMeasure where
  | redeterminationOfShares
  | newSharingOfDebts
  | compensatoryDeduction
  deriving Repr, DecidableEq

def article3100CorrectiveMeasureAvailable
    (successionLawCannotBeImplementedForPropertyAbroad quebecPropertyAvailable : Bool)
    (_measure : Article3100CorrectivePartitionMeasure) : Bool :=
  successionLawCannotBeImplementedForPropertyAbroad && quebecPropertyAvailable

def article3101QuebecAppointmentAvailable
    (successionLawProvidesRepresentativeWhoCanActInQuebec heirsHaveRightsToExerciseInQuebec
      successionPropertyInQuebec : Bool) : Bool :=
  !successionLawProvidesRepresentativeWhoCanActInQuebec &&
    (heirsHaveRightsToExerciseInQuebec || successionPropertyInQuebec)

structure MovableSecurityConnectingLaws (State : Type) where
  validity : State
  publicationAndEffects : State
  deriving Repr, DecidableEq

def article3102MovableSecurityLaws (situsAtCreation currentSitus : State) :
    MovableSecurityConnectingLaws State :=
  ⟨situsAtCreation, currentSitus⟩

def article3103MayCreateAndPublishUnderDestinationLaw
    (movableNotIntendedToRemainInCurrentState : Bool) : Bool :=
  movableNotIntendedToRemainInCurrentState

/-- The elapsed time is computed from constitution to actual arrival in the
destination State using the applicable rules of computation. -/
def article3103DestinationPublicationEffective
    (movableNotIntendedToRemainInCurrentState publishedUnderDestinationLaw : Bool)
    (arrivalDaysFromCreation : Option Nat) : Bool :=
  movableNotIntendedToRemainInCurrentState && publishedUnderDestinationLaw &&
    match arrivalDaysFromCreation with
    | none => false
    | some days => decide (days ≤ 30)

structure QuebecSecurityContinuityFacts where
  publishedInRelevantFormerState : Bool
  publishedInQuebec : Bool
  quebecPublicationPrecedesCessationInFormerState : Bool
  quebecPublicationPrecedesThirtyDayExpiry : Bool
  quebecPublicationPrecedesFifteenDayNoticeExpiry : Bool
  deriving Repr

/-- The three comparisons are against the deadline instants. A deadline that
has not yet begun or expired does not independently bar the registration. -/
def QuebecSecurityContinuityFacts.deemedPublishedFromFirstPublication
    (facts : QuebecSecurityContinuityFacts) : Bool :=
  facts.publishedInRelevantFormerState && facts.publishedInQuebec &&
    facts.quebecPublicationPrecedesCessationInFormerState &&
    facts.quebecPublicationPrecedesThirtyDayExpiry &&
    facts.quebecPublicationPrecedesFifteenDayNoticeExpiry

/-- Thirty days from arrival of the property and fifteen days from notice to
the creditor are the applicable calendar triggers in this article. -/
def article3104DeemedPublishedFromFirstPublication (facts : QuebecSecurityContinuityFacts) :
    Bool :=
  facts.deemedPublishedFromFirstPublication

def article3104BuyerProtected (buyerAcquiredInOrdinaryCourseOfGrantorsActivities : Bool) :
    Bool :=
  buyerAcquiredInOrdinaryCourseOfGrantorsActivities

inductive Article3105SecuritySubject where
  | corporealMovableOrdinarilyUsedInMultipleStates
  | incorporealMovable (establishedByBearerTitle : Bool)
  | other
  deriving Repr, DecidableEq

def Article3105SecuritySubject.eligible : Article3105SecuritySubject → Bool
  | .corporealMovableOrdinarilyUsedInMultipleStates | .incorporealMovable false => true
  | .incorporealMovable true | .other => false

def article3105MovableSecurityLaws
    (subject : Article3105SecuritySubject) (publishedByCreditorHoldingTitle : Bool)
    (grantorDomicileAtCreation currentGrantorDomicile : State) :
    Option (MovableSecurityConnectingLaws State) :=
  if subject.eligible && !publishedByCreditorHoldingTitle then
    some ⟨grantorDomicileAtCreation, currentGrantorDomicile⟩
  else none

/-- Thirty days from the grantor's establishment of a Québec domicile and
fifteen days from notice to the creditor are the applicable calendar triggers. -/
def article3106DeemedPublishedFromFirstPublication
    (originalSecurityGovernedByLawOfGrantorsDomicile : Bool)
    (facts : QuebecSecurityContinuityFacts) : Bool :=
  originalSecurityGovernedByLawOfGrantorsDomicile && facts.deemedPublishedFromFirstPublication

def article3106BuyerProtected (buyerAcquiredInOrdinaryCourseOfGrantorsActivities : Bool) :
    Bool :=
  buyerAcquiredInOrdinaryCourseOfGrantorsActivities

inductive Article3106_1TransferredMoneyRecipient (State : Type) where
  | naturalPerson (domicile : State)
  | otherPerson (decisionMakingCentre : State)
  deriving Repr

inductive Article3106_1MonetaryClaim (State : Type) where
  | financialAccountBalance
    (accountEstablishmentExpresslyNamed establishmentIdentifiedByStatement : Option State)
    (accountMaintainersDecisionMakingCentre : State)
  | moneyTransferredToSecureObligation
    (recipient : Article3106_1TransferredMoneyRecipient State)
  deriving Repr

def Article3106_1MonetaryClaim.fallbackLaw : Article3106_1MonetaryClaim State → State
  | .financialAccountBalance (some named) _ _ => named
  | .financialAccountBalance none (some identified) _ => identified
  | .financialAccountBalance none none centre => centre
  | .moneyTransferredToSecureObligation (.naturalPerson domicile) => domicile
  | .moneyTransferredToSecureObligation (.otherPerson centre) => centre

structure Article3106_1ConnectingFacts (State : Type) where
  exactSecurityLawDesignatedInActGoverningClaim : Option State
  lawDesignatedForActGoverningClaim : Option State
  claim : Article3106_1MonetaryClaim State
  deriving Repr

/-- The more specific designation comes first, followed by the designated law
of the act and then the statutory fallback. -/
def Article3106_1ConnectingFacts.applicableLaw (facts : Article3106_1ConnectingFacts State) :
    State :=
  match facts.exactSecurityLawDesignatedInActGoverningClaim, facts.lawDesignatedForActGoverningClaim with
  | some securityLaw, _ => securityLaw
  | none, some actLaw => actLaw
  | none, none => facts.claim.fallbackLaw

/-- Applies to the specified article 2713.1 claims. The fact snapshot at
creation supplies the validity law. Registration is evaluated separately. -/
def article3106_1ValidityAndPublicationLaws
    (atCreation atPublicationAssessment : Article3106_1ConnectingFacts State) :
    MovableSecurityConnectingLaws State :=
  ⟨atCreation.applicableLaw, atPublicationAssessment.applicableLaw⟩

def article3106_1RegistrationLaw (grantorDomicile : State) : State :=
  grantorDomicile

end QuebecLaw.PrivateInternationalLaw

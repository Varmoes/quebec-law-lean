namespace QuebecLaw.PrivateInternationalLaw

inductive Article3111Designation (State : Type) where
  | expressForWholeAct (law : State)
  | expressForPart (law : State) (issueFallsWithinDesignatedPart : Bool)
  | inferredWithCertaintyFromTerms (law : State)
  | noDesignation
  deriving Repr, DecidableEq

def Article3111Designation.lawForIssue {State : Type} (designation : Article3111Designation State) :
    Option State :=
  match designation with
  | .expressForWholeAct law | .inferredWithCertaintyFromTerms law => some law
  | .expressForPart law covered => if covered then some law else none
  | .noDesignation => none

/-- Even with a chosen law, a wholly domestic act remains subject to the mandatory default rules. -/
def article3111MandatoryDefaultLaw {State : Type} (actContainsForeignElement : Bool)
    (lawApplicableAbsentDesignation : State) : Option State :=
  if actContainsForeignElement then none else some lawApplicableAbsentDesignation

/-- The closest connection is assessed from the nature of the act and attendant circumstances. -/
def article3112ApplicableLaw {State : Type} (lawDesignatedForIssue : Option State)
    (designationInvalidatesAct : Bool) (closestConnectedState : State) : State :=
  match lawDesignatedForIssue with
  | some chosen => if designationInvalidatesAct then closestConnectedState else chosen
  | none => closestConnectedState

/-- Identifies the presumptive rather than conclusively applicable law. -/
def article3113PresumedClosestConnection {State : Type} (actInOrdinaryCourseOfEnterprise : Bool)
    (characteristicPerformersResidence : State) (characteristicPerformersEstablishment : Option State) :
    Option State :=
  if actInOrdinaryCourseOfEnterprise then characteristicPerformersEstablishment
  else some characteristicPerformersResidence

structure Article3114CorporealMovableSaleFacts (State : Type) where
  sellerResidenceAtConclusion : State
  sellerEstablishmentAtConclusion : Option State
  saleInOrdinaryCourseOfEnterprise : Bool
  assessedBuyerResidenceOrEstablishmentAtConclusion : Option State
  negotiatedAndConcludedInBuyerConnectingState : Bool
  expresslyRequiresDeliveryInBuyerConnectingState : Bool
  mainlyBuyerTermsInResponseToCallForTenders : Bool
  deriving Repr

inductive Article3114Sale (State : Type) where
  | corporealMovable (facts : Article3114CorporealMovableSaleFacts State)
  | immovable (situs : State)
  deriving Repr

/-- The relevant buyer connection and the locations of negotiations, conclusion and delivery are assessed facts. -/
def article3114DefaultSaleLaw {State : Type} (lawDesignatedByParties : Bool)
    (sale : Article3114Sale State) : Option State :=
  if lawDesignatedByParties then none
  else match sale with
    | .immovable situs => some situs
    | .corporealMovable facts =>
      if facts.negotiatedAndConcludedInBuyerConnectingState ||
          facts.expresslyRequiresDeliveryInBuyerConnectingState ||
          facts.mainlyBuyerTermsInResponseToCallForTenders then
        facts.assessedBuyerResidenceOrEstablishmentAtConclusion
      else if facts.saleInOrdinaryCourseOfEnterprise then facts.sellerEstablishmentAtConclusion
      else some facts.sellerResidenceAtConclusion

inductive Article3115SaleEvent (State : Type) where
  | auction (whereAuctionTakesPlace : State)
  | stockExchange (whereExchangeIsSituated : State)
  deriving Repr

def article3115DefaultSaleLaw {State : Type} (lawDesignatedByParties : Bool)
    (event : Article3115SaleEvent State) : Option State :=
  if lawDesignatedByParties then none
  else match event with
    | .auction state | .stockExchange state => some state

/-- Concerns powers toward the third person and potential liability of the representative or represented person. -/
def article3116RepresentativeLaw {State : Type}
    (lawExpresslyDesignatedByRepresentedPersonAndThirdPerson : Option State)
    (stateWhereRepresentativeActed : State)
    (representedPersonDomiciledOrResidesThere thirdPersonDomiciledOrResidesThere : Bool) :
    Option State :=
  match lawExpresslyDesignatedByRepresentedPersonAndThirdPerson with
  | some chosen => some chosen
  | none =>
    if representedPersonDomiciledOrResidesThere || thirdPersonDomiciledOrResidesThere then
      some stateWhereRepresentativeActed
    else none

inductive ProtectedContractLaw (State : Type) where
  | chosenSubjectToMandatoryProtection (chosenLaw protectionLaw : State)
  | defaultLaw (law : State)
  | noConclusionUnderSpecialRule
  deriving Repr, DecidableEq

structure Article3117ConsumerContractFacts where
  precededBySpecificOfferOrAdvertisingInResidenceState : Bool
  consumerTookAllNecessaryStepsThere : Bool
  consumerOrderReceivedThere : Bool
  otherPartyInducedForeignTripToConcludeContract : Bool
  deriving Repr

def Article3117ConsumerContractFacts.residenceProtectionApplies
    (facts : Article3117ConsumerContractFacts) : Bool :=
  (facts.precededBySpecificOfferOrAdvertisingInResidenceState &&
    facts.consumerTookAllNecessaryStepsThere) || facts.consumerOrderReceivedThere ||
    facts.otherPartyInducedForeignTripToConcludeContract

def article3117ConsumerContractLaw {State : Type} (facts : Article3117ConsumerContractFacts)
    (chosenLaw : Option State) (consumerResidenceState : State) : ProtectedContractLaw State :=
  if facts.residenceProtectionApplies then
    match chosenLaw with
    | some law => .chosenSubjectToMandatoryProtection law consumerResidenceState
    | none => .defaultLaw consumerResidenceState
  else .noConclusionUnderSpecialRule

inductive Article3118EmploymentConnection (State : Type) where
  | habitualWork (state : State)
  | noSingleHabitualState (employerDomicileOrEstablishmentState : State)
  | unresolved
  deriving Repr, DecidableEq

/-- A temporary foreign assignment does not displace an established habitual work connection. -/
def article3118EmploymentContractLaw {State : Type} (connection : Article3118EmploymentConnection State)
    (chosenLaw : Option State) : ProtectedContractLaw State :=
  match connection with
  | .habitualWork state | .noSingleHabitualState state =>
    match chosenLaw with
    | some law => .chosenSubjectToMandatoryProtection law state
    | none => .defaultLaw state
  | .unresolved => .noConclusionUnderSpecialRule

structure Article3119InsuranceFacts where
  propertyOrInterestSituatedInQuebec : Bool
  subscribedInQuebecByQuebecResident : Bool
  policyholderAppliedInQuebec : Bool
  insurerSignedPolicyInQuebec : Bool
  insurerDeliveredPolicyInQuebec : Bool
  groupInsuranceOfPersonsParticipantResidedInQuebecAtJoining : Bool
  deriving Repr

def Article3119InsuranceFacts.governedByQuebecLaw (facts : Article3119InsuranceFacts) : Bool :=
  ((facts.propertyOrInterestSituatedInQuebec || facts.subscribedInQuebecByQuebecResident) &&
    (facts.policyholderAppliedInQuebec || facts.insurerSignedPolicyInQuebec ||
      facts.insurerDeliveredPolicyInQuebec)) ||
    facts.groupInsuranceOfPersonsParticipantResidedInQuebecAtJoining

def article3119SumDuePayableInQuebec (contractOfInsuranceGovernedByQuebecLaw : Bool) : Bool :=
  contractOfInsuranceGovernedByQuebecLaw

/-- This law governs assignability and the relations between assignee and assigned debtor. -/
def article3120LawForAssignabilityAndAssigneeDebtorRelations {State : Type}
    (lawBetweenAssignedDebtorAndAssignor : State) : State :=
  lawBetweenAssignedDebtorAndAssignor

def article3121DefaultArbitrationAgreementLaw {State : Type}
    (lawDesignatedForArbitrationAgreement : Bool) (principalContractLaw arbitrationStateLaw : State)
    (principalContractLawInvalidatesArbitrationAgreement : Bool) : Option State :=
  if lawDesignatedForArbitrationAgreement then none
  else if principalContractLawInvalidatesArbitrationAgreement then some arbitrationStateLaw
  else some principalContractLaw

end QuebecLaw.PrivateInternationalLaw

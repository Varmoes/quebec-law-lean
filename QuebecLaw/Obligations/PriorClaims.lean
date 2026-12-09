namespace QuebecLaw.Obligations

structure Article2650PriorClaimCharacteristics where
  preferredEvenOverHypothecaryClaims : Bool
  indivisiblePriority : Bool
  deriving Repr, DecidableEq

/-- The claim's origin must carry a statutory priority. -/
def article2650Characteristics (lawAttachesPriorityToOriginOfClaim : Bool) :
    Article2650PriorClaimCharacteristics :=
  ⟨lawAttachesPriorityToOriginOfClaim, lawAttachesPriorityToOriginOfClaim⟩

inductive PriorPropertyTaxCreditor where
  | municipality
  | schoolServiceCentre
  | schoolBoard
  deriving Repr, DecidableEq

inductive Article2651ClaimSource where
  | legalCostsOrCommonInterestExpenses
  | unpaidMovableSalePrice (buyerNaturalPersonNotOperatingEnterprise : Bool)
  | movableRetention (rightStillSubsists : Bool)
  | stateFiscalDues
  | propertyTaxOnTaxableImmovable (creditor : PriorPropertyTaxCreditor)
  | municipalNonPropertyTax (specificallyProvidedByApplicableLaw
      taxDueInRespectOfProperty : Bool)
  | other
  deriving Repr, DecidableEq

inductive PriorClaimRank where
  | legalCostsOrCommonInterestExpenses
  | unpaidMovableSalePrice
  | movableRetention
  | stateFiscalDues
  | municipalOrSchoolTax
  deriving Repr, DecidableEq

/-- Lower numbers are preferred; this statutory order is independent of contrary agreement. -/
def PriorClaimRank.position (rank : PriorClaimRank) : Nat :=
  match rank with
  | .legalCostsOrCommonInterestExpenses => 1
  | .unpaidMovableSalePrice => 2
  | .movableRetention => 3
  | .stateFiscalDues => 4
  | .municipalOrSchoolTax => 5

def Article2651ClaimSource.rank (source : Article2651ClaimSource) : Option PriorClaimRank :=
  match source with
  | .legalCostsOrCommonInterestExpenses => some .legalCostsOrCommonInterestExpenses
  | .unpaidMovableSalePrice true => some .unpaidMovableSalePrice
  | .movableRetention true => some .movableRetention
  | .stateFiscalDues => some .stateFiscalDues
  | .propertyTaxOnTaxableImmovable _ | .municipalNonPropertyTax true true =>
    some .municipalOrSchoolTax
  | _ => none

inductive PriorClaimEnforcementProperty where
  | movable
  | immovable
  deriving Repr, DecidableEq

/-- Legal costs and common-interest expenses are enforceable on both property classes. -/
def article2652CommonInterestClaimMayBeEnforced (_property : PriorClaimEnforcementProperty) :
    Bool :=
  true

def article2653StateFiscalClaimMayBeEnforced (property : PriorClaimEnforcementProperty) :
    Bool :=
  match property with
  | .movable => true
  | .immovable => false

inductive Article2654RequestingCreditor where
  | proceedingBySeizureInExecution
  | movableHypothecHolder (registeredPriorNotice : Bool)
  | other
  deriving Repr, DecidableEq

def Article2654RequestingCreditor.mayRequestStateDisclosure
    (creditor : Article2654RequestingCreditor) : Bool :=
  match creditor with
  | .proceedingBySeizureInExecution => true
  | .movableHypothecHolder priorNotice => priorNotice
  | .other => false

/-- The notification proof is filed at the personal and movable real rights registry office. -/
def article2654RequestFormalitiesMet (requestRegistered proofOfNotificationFiled : Bool) : Bool :=
  requestRegistered && proofOfNotificationFiled

/-- The elapsed time is measured from notification in accordance with the applicable rules. -/
def article2654StateDisclosureComplies (amountDeclared amountEnteredInRegister : Bool)
    (elapsedDaysAfterNotification : Nat) : Bool :=
  amountDeclared && amountEnteredInRegister && decide (elapsedDaysAfterNotification ≤ 30)

def article2654DeclarationLimitsStatePriority : Bool := false

/-- Only the classified property-tax route, rather than the other municipal tax route, is covered here. -/
def Article2651ClaimSource.hasRealRightFollowingTaxablePropertyUnderArticle2654_1
    (source : Article2651ClaimSource) : Bool :=
  match source with
  | .propertyTaxOnTaxableImmovable _ => true
  | _ => false

inductive Article2655OpposabilityTarget where
  | otherCreditor
  | otherThirdPerson
  deriving Repr, DecidableEq

/-- For an established prior claim, publication is unnecessary to the specified opposability. -/
def article2655OpposableWithoutPublication (target : Article2655OpposabilityTarget)
    (priorClaimConstitutesRealRight : Bool) : Bool :=
  match target with
  | .otherCreditor => true
  | .otherThirdPerson => priorClaimConstitutesRealRight

structure Article2656ApplicableRemedies where
  personalActionAvailable : Bool
  realActionAvailable : Bool
  provisionalMeasureAvailableUnderCodeOfCivilProcedure : Bool
  enforcementOrRealizationRemedyAvailableByLaw : Bool
  deriving Repr

inductive Article2656Remedy where
  | personalAction
  | realAction
  | provisionalMeasure
  | statutoryEnforcementOrRealization
  deriving Repr, DecidableEq

/-- Availability of the underlying remedies is classified under applicable law. -/
def Article2656ApplicableRemedies.forPriorCreditor (facts : Article2656ApplicableRemedies) :
    List Article2656Remedy :=
  (if facts.personalActionAvailable then [.personalAction] else []) ++
    (if facts.realActionAvailable then [.realAction] else []) ++
    (if facts.provisionalMeasureAvailableUnderCodeOfCivilProcedure then [.provisionalMeasure] else []) ++
    (if facts.enforcementOrRealizationRemedyAvailableByLaw then [.statutoryEnforcementOrRealization]
     else [])

inductive Article2657RankingClaim where
  | prior (rank : PriorClaimRank)
  | hypothecary
  deriving Repr, DecidableEq

/--
The first claim is preferred for an `.lt` result. Ranking among hypothecs
themselves is outside this comparison.
-/
def article2657CompareClaims (first second : Article2657RankingClaim) : Option Ordering :=
  match first, second with
  | .prior firstRank, .prior secondRank => some (compare firstRank.position secondRank.position)
  | .prior _, .hypothecary => some .lt
  | .hypothecary, .prior _ => some .gt
  | .hypothecary, .hypothecary => none

theorem article2657_priorPreferredToHypothec (rank : PriorClaimRank) :
    article2657CompareClaims (.prior rank) .hypothecary = some .lt := rfl

/-- Numerator and denominator of a creditor's exact weight in a single collocated rank. -/
def article2657SameRankProportionalWeight (claimAmount totalOfSameRank : Nat) :
    Option (Nat × Nat) :=
  if 0 < totalOfSameRank && claimAmount ≤ totalOfSameRank then some (claimAmount, totalOfSameRank)
  else none

inductive Article2658ClaimType where
  | indeterminate
  | unliquidated
  | suspendedByCondition
  | other
  deriving Repr, DecidableEq

def article2658CollocatedRank (claimType : Article2658ClaimType) (rank : PriorClaimRank)
    (distributionAmongPriorCreditors civilProcedureConditionsMet : Bool) : Option PriorClaimRank :=
  if distributionAmongPriorCreditors && civilProcedureConditionsMet then
    match claimType with
    | .indeterminate | .unliquidated | .suspendedByCondition => some rank
    | .other => none
  else none

/-- Extinction of the underlying obligation extinguishes its statutory priority by law. -/
def article2659PriorityCeases (underlyingObligationExtinguished : Bool) : Bool :=
  underlyingObligationExtinguished

end QuebecLaw.Obligations

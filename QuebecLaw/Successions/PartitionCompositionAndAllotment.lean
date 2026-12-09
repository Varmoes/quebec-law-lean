namespace QuebecLaw.Successions

def article848_heirMayExcludeTransferee (claimantIsHeir transfereeNotHeir
    transferredByAnotherHeir valueAtWithdrawalPaid transferCostsReimbursed : Prop) : Prop :=
  claimantIsHeir ∧ transfereeNotHeir ∧ transferredByAnotherHeir ∧
    valueAtWithdrawalPaid ∧ transferCostsReimbursed

inductive UndividedPartitionScope where
  | allProperty | partOnly

def article849_partitionScopeAllowed (_scope : UndividedPartitionScope) : Prop := True

def article849_immovablePartitionDeemedCompleted
    (otherwisePartitioned remainingPartsCommonIndivisibleOrIntendedUndivided : Prop) : Prop :=
  otherwisePartitioned ∧ remainingPartsCommonIndivisibleOrIntendedUndivided

def article850_lotCountRequirement (sharesEqual : Bool) (proposedLotCount heirsOrPartitioningRoots : Nat)
    (neededCountForDrawing : Nat) : Prop :=
  if sharesEqual then proposedLotCount = heirsOrPartitioningRoots
  else proposedLotCount = neededCountForDrawing

inductive RequiredLotCompositionFactor where
  | testamentaryProvisions | reciprocalClaimsForExcessPayments | survivingSpouseRights
  | preferentialAllotmentRequests | objections | reservesForPotentialJudgments

inductive OptionalLotCompositionFactor where
  | fiscalConsequences | willingnessToAssumeDebts | convenienceOfAllotment

def article851_requiredFactorsConsidered
    (applicable considered : RequiredLotCompositionFactor → Prop) : Prop :=
  ∀ factor, applicable factor → considered factor

def article851_optionalFactorMayBeConsidered (_factor : OptionalLotCompositionFactor) : Prop := True

def article852_lotCompositionRequirements
    (canAvoidParcellingImmovables avoidsParcelling canAvoidDividingEnterprises avoidsDividing
      equivalentLotsPossibleWithoutDividing equivalentLotsComposed valuesUnequal
      equalizingSumPaid : Prop) : Prop :=
  (canAvoidParcellingImmovables → avoidsParcelling) ∧
  (canAvoidDividingEnterprises → avoidsDividing) ∧
  (equivalentLotsPossibleWithoutDividing → equivalentLotsComposed) ∧
  (valuesUnequal → equalizingSumPaid)

inductive AmicableAllotmentMode where
  | agreedAllotment | drawingLots

def article853_amicablePartitionRequirements (_mode : AmicableAllotmentMode)
    (heirsComposeLotsAsTheyChoose modeAgreed saleConsideredNecessary saleTermsAgreed : Prop) :
    Prop :=
  heirsComposeLotsAsTheyChoose ∧ modeAgreed ∧ (saleConsideredNecessary → saleTermsAgreed)

def article854_disagreementConsequences (compositionDisputed allotmentDisputed
    sharesComposedByCourtDesignatedExpert allotmentByDrawing : Prop) : Prop :=
  (compositionDisputed → sharesComposedByCourtDesignatedExpert) ∧
  (allotmentDisputed → allotmentByDrawing)

def article854_mayContestBeforeDrawing (heirInIndivision beforeDrawing : Prop) : Prop :=
  heirInIndivision ∧ beforeDrawing

inductive PreferentialAllotmentRequest where
  | particularProperty | share

def article855_heirReceivesInKind (heir receivesShareInKind : Prop) : Prop :=
  heir → receivesShareInKind

def article855_heirMayApplyByPreference (heir : Prop) (_request : PreferentialAllotmentRequest) :
    Prop :=
  heir

inductive SurvivingSpousePartitionUnion where
  | marriage | civilUnion | parentalUnion | other

def article856_survivorResidencePreference (survivingSpouse requestsResidenceOrUseRight
    includesApplicableHouseholdMovables : Prop) (union : SurvivingSpousePartitionUnion) : Prop :=
  survivingSpouse ∧ requestsResidenceOrUseRight ∧ includesApplicableHouseholdMovables ∧
  match union with
  | .other => False
  | _ => True

def article856_valueExcessRequiresEqualizingSum (propertyValueExceedsShare
    retainsProperty equalizingSumPaid : Prop) : Prop :=
  propertyValueExceedsShare → retainsProperty ∧ equalizingSumPaid

def article857_residentHeirPreference (severalHeirsRequestDeceasedResidence
    claimantResidedThere overridingSpouseRights : Prop) : Prop :=
  severalHeirsRequestDeceasedResidence ∧ claimantResidedThere ∧ ¬ overridingSpouseRights

def article858_enterprisePreference (heir activelyParticipatedAtDeath
    enterpriseOrRelatedSharesOrSecurities : Prop) : Prop :=
  heir ∧ activelyParticipatedAtDeath ∧ enterpriseOrRelatedSharesOrSecurities

inductive ContestedAllotmentProperty where
  | residence | enterprise | relatedSecurities | other

inductive AllotmentDisputeResolution where
  | court | drawingLots
  deriving DecidableEq

def article859_contestedAllotmentResolution : ContestedAllotmentProperty → AllotmentDisputeResolution
  | .residence | .enterprise | .relatedSecurities => .court
  | .other => .drawingLots

inductive JudicialAllotmentFactor where
  | interests | preferenceReasons | participationInEnterprise | participationInResidenceMaintenance

def article859_courtConsidersApplicableFactors
    (applicable considered : JudicialAllotmentFactor → Prop) : Prop :=
  ∀ factor, applicable factor → considered factor

def article860_courtDeterminesDisputedEqualizingSum
    (determinationOrPaymentDisputed courtDeterminesSum : Prop) : Prop :=
  determinationOrPaymentDisputed → courtDeterminesSum

def article860_courtMaySetPaymentAndGuaranteeTerms
    (determinationOrPaymentDisputed necessaryInCircumstances : Prop) : Prop :=
  determinationOrPaymentDisputed ∧ necessaryInCircumstances

def article861_appraisalBasis {Condition : Type} (conditionAt : Nat → Condition)
    (valueAt : Nat → Nat) (partitionTime : Nat) : Condition × Nat :=
  (conditionAt partitionTime, valueAt partitionTime)

def article862_interestedPersonsMaySell
    (cannotConvenientlyPartitionOrAllot saleDecidedByInterestedPersons : Prop) : Prop :=
  cannotConvenientlyPartitionOrAllot ∧ saleDecidedByInterestedPersons

inductive PartitionDisagreementMeasure where
  | designateValuationExperts | orderSaleAndSetTerms | stayPartitionForSpecifiedTime

def article863_courtMeasureGround (interestedPersonsDisagree expertsApplicable
    cannotConvenientlyPartitionOrAllot : Prop) : PartitionDisagreementMeasure → Prop
  | .designateValuationExperts => interestedPersonsDisagree ∧ expertsApplicable
  | .orderSaleAndSetTerms => interestedPersonsDisagree ∧ cannotConvenientlyPartitionOrAllot
  | .stayPartitionForSpecifiedTime => interestedPersonsDisagree

def article864_creditorMayAttendAndIntervene (creditorOfSuccession creditorOfHeir
    aimsToPreventFraudOnRights atOwnExpense : Prop) : Prop :=
  (creditorOfSuccession ∨ creditorOfHeir) ∧ aimsToPreventFraudOnRights ∧ atOwnExpense

end QuebecLaw.Successions

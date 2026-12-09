namespace QuebecLaw.Property

inductive UsufructRenunciation where
  | total
  | partialRenunciation
  deriving Repr, DecidableEq

structure UsufructValuationFactors where
  scopeConsidered : Bool
  durationConsidered : Bool
  fruitsAndRevenuesConsidered : Bool
  deriving Repr

def UsufructValuationFactors.considered (facts : UsufructValuationFactors) : Bool :=
  facts.scopeConsidered && facts.durationConsidered && facts.fruitsAndRevenuesConsidered

def article1169MayRenounce (usufructuary : Bool) (_extent : UsufructRenunciation) : Bool :=
  usufructuary

def article1169CourtSetsNewObligations (extent : UsufructRenunciation) (agreementReached : Bool) :
    Bool :=
  extent == .partialRenunciation && !agreementReached

def article1169NewObligationsFactors (facts : UsufructValuationFactors) : Bool :=
  facts.considered

inductive Article1170OpposabilityEvent where
  | serviceOnBareOwner
  | judicialApplication
  | agreement
  deriving Repr, DecidableEq

def article1170OpposableFrom (extent : UsufructRenunciation)
    (event : Article1170OpposabilityEvent) : Bool :=
  match extent, event with
  | .total, .serviceOnBareOwner | .partialRenunciation, .judicialApplication | .partialRenunciation, .agreement => true
  | _, _ => false

inductive Article1171ConversionRespondent where
  | bareOwner
  | jointUsufructuary
  | successiveUsufructuary
  | other
  deriving Repr, DecidableEq

def article1171MayRequireAnnuity (seriousDifficultyPerformingObligations : Bool)
    (respondent : Article1171ConversionRespondent) : Bool :=
  seriousDifficultyPerformingObligations && respondent != .other

def article1171CourtDeterminesAnnuity (agreementReached courtConfirmedEntitlement : Bool) : Bool :=
  !agreementReached && courtConfirmedEntitlement

def article1171AnnuityFactors (facts : UsufructValuationFactors) : Bool :=
  facts.considered

def article1172UseWithinScope (propertyOfAnother exerciseTemporary
    withinNeedsOfUserCohabitantsOrDependants : Bool) : Bool :=
  propertyOfAnother && exerciseTemporary && withinNeedsOfUserCohabitantsOrDependants

inductive Article1173Operation where
  | assignment
  | seizure
  deriving Repr, DecidableEq

inductive Article1173InstrumentTerms where
  | permits
  | prohibits
  | silent
  deriving Repr, DecidableEq

def article1173OperationPermitted (_operation : Article1173Operation)
    (terms : Article1173InstrumentTerms) (courtAuthorized inUsersInterest ownerUninjured : Bool) :
    Bool :=
  match terms with
  | .permits => true
  | .prohibits => false
  | .silent => courtAuthorized && inUsersInterest && ownerUninjured

def article1174MayUseCommonFacility (rightCoversOnlyPart facilityForCommonUse : Bool) : Bool :=
  rightCoversOnlyPart && facilityForCommonUse

inductive Article1175LiabilityShare (Proportion : Type) where
  | whole
  | proportional (share : Proportion)
  deriving Repr, DecidableEq

def article1175ProductionRepairAndChargesShare (takesAllFruitsAndRevenues usesEntireProperty : Bool)
    (classifiedShareOfUse : Proportion) : Article1175LiabilityShare Proportion :=
  if takesAllFruitsAndRevenues || usesEntireProperty then .whole
  else .proportional classifiedShareOfUse

def article1176AdaptedUsufructRuleApplies (ordinaryRuleApplicableWithAdaptations
    isAnnuityConversionRule usageAssignable usageSeizable : Bool) : Bool :=
  ordinaryRuleApplicableWithAdaptations &&
    (!isAnnuityConversionRule || (usageAssignable && usageSeizable))

inductive Article1177Charge where
  | tolerateDominantOwnersUse
  | refrainFromOwnershipActs
  deriving Repr, DecidableEq

def article1177ServitudeStructure (_charge : Article1177Charge)
    (differentImmovables differentOwners servientChargedForDominant : Bool) : Bool :=
  differentImmovables && differentOwners && servientChargedForDominant

def article1177ExtendsTo (necessaryForExercise : Bool) : Bool :=
  necessaryForExercise

def article1178AffirmativeObligationPermitted (accessoryToServitude
    forServiceOrExploitationOfImmovable : Bool) : Bool :=
  accessoryToServitude && forServiceOrExploitationOfImmovable

inductive Article1179Exercise where
  | continuous
  | discontinuous
  deriving Repr, DecidableEq

def article1179Classification (requiresActualInterventionOfHolder : Bool) : Article1179Exercise :=
  if requiresActualInterventionOfHolder then .discontinuous else .continuous

inductive Article1180Appearance where
  | apparent
  | unapparent
  deriving Repr, DecidableEq

def article1180Classification (externalSign : Bool) : Article1180Appearance :=
  if externalSign then .apparent else .unapparent

inductive Article1181Source where
  | contract
  | will
  | destinationOfOwner
  | law
  | possessionAlone
  deriving Repr, DecidableEq

def article1181Established (source : Article1181Source) (qualifyingTitle : Bool) : Bool :=
  source != .possessionAlone && qualifyingTitle

inductive Article1182Transfer where
  | dominantLand
  | servientLand
  deriving Repr, DecidableEq

def article1182ServitudeRemainsAttached (_transfer : Article1182Transfer)
    (applicablePublicationConditionsMet : Bool) : Bool :=
  applicablePublicationConditionsMet

structure Article1183DestinationWriting where
  inWritingByLandowner : Bool
  contemplatesFutureSubdivision : Bool
  immediatelyEstablishesNatureScopeAndSituation : Bool
  burdensOnePartInFavourOfOthers : Bool
  deriving Repr

def article1183WritingRequirementsMet (facts : Article1183DestinationWriting) : Bool :=
  facts.inWritingByLandowner && facts.contemplatesFutureSubdivision &&
    facts.immediatelyEstablishesNatureScopeAndSituation && facts.burdensOnePartInFavourOfOthers

def article1184DominantOwnerMayUndertakeAtOwnExpense (necessaryForExerciseOrPreservation
    creatingActStipulatesOtherwise : Bool) : Bool :=
  necessaryForExerciseOrPreservation && !creatingActStipulatesOtherwise

def article1184MustRestoreFormerCondition (servitudeEnded servientOwnerRequests : Bool) : Bool :=
  servitudeEnded && servientOwnerRequests

inductive Article1185Abandonment where
  | entireServientLand
  | part (sufficientToExerciseServitude : Bool)
  deriving Repr, DecidableEq

def article1185ReleasedFromWorks (chargedByTitleWithNecessaryWorks abandonedToDominantOwner : Bool)
    (abandonment : Article1185Abandonment) : Bool :=
  chargedByTitleWithNecessaryWorks && abandonedToDominantOwner &&
    match abandonment with
    | .entireServientLand => true
    | .part sufficient => sufficient

def article1186DominantChangeBarApplies (wouldAggravateServientLand : Bool) : Bool :=
  wouldAggravateServientLand

def article1186ServientChangeBarApplies (wouldDiminishOrInconvenienceExercise : Bool) : Bool :=
  wouldDiminishOrInconvenienceExercise

def article1186ServientOwnerMayRelocate (hasInterest atOwnExpense exerciseNoLessConvenient : Bool) :
    Bool :=
  hasInterest && atOwnExpense && exerciseNoLessConvenient

def article1187ContinuesForEachDominantPortion (dominantLandDivided : Bool) : Bool :=
  dominantLandDivided

def article1187ExerciseAfterDominantDivisionPermitted (wouldAggravateServientLand rightOfWay
    allLotsUseSamePlace : Bool) : Bool :=
  !wouldAggravateServientLand && (!rightOfWay || allLotsUseSamePlace)

def article1188DominantRightsUnaffectedByServientDivision (servientLandDivided : Bool) : Bool :=
  servientLandDivided

def article1189RedemptionAvailable (rightOfWay dominantLandEnclosed
    usefulnessDisproportionateToBurdenOrDepreciation : Bool) : Bool :=
  rightOfWay && !dominantLandEnclosed && usefulnessDisproportionateToBurdenOrDepreciation

def article1189CourtFixesPrice (agreementReached courtGrantsRedemption : Bool) : Bool :=
  !agreementReached && courtGrantsRedemption

def article1189PriceFactors (ageOfServitudeConsidered valueChangeToServientLandsBenefitConsidered
    valueChangeToDominantLandsDetrimentConsidered : Bool) : Bool :=
  ageOfServitudeConsidered && valueChangeToServientLandsBenefitConsidered &&
    valueChangeToDominantLandsDetrimentConsidered

def article1190ExclusionPermitted (writtenAgreement : Bool) (years : Nat) : Bool :=
  writtenAgreement && decide (years ≤ 30)

end QuebecLaw.Property

namespace QuebecLaw.Family

inductive CompensatoryAllowanceEvent where
  | separationFromBedAndBoard
  | divorce
  | marriageNullity
  | death

/-- Article 427. Contribution in either property or services is a supplied finding. -/
def courtMayOrderCompensatoryAllowance
    (_event : CompensatoryAllowanceEvent) (contributionEnrichedOtherSpousesPatrimony : Bool) :
    Bool :=
  contributionEnrichedOtherSpousesPatrimony

def compensatoryAllowanceFactorsConsidered
    (event : CompensatoryAllowanceEvent)
    (matrimonialRegimeAdvantages marriageContractAdvantages successionAdvantages : Bool) : Bool :=
  matrimonialRegimeAdvantages && marriageContractAdvantages && match event with
    | .death => successionAdvantages
    | _ => true

inductive EnterpriseCooperationEndCause where
  | alienation
  | dissolution
  | voluntaryLiquidation
  | forcedLiquidation
  | other

def allowanceMayBeClaimedWhenCooperationEnds
    (regularCooperationFoundingClaim cooperationEnded : Bool)
    (cause : EnterpriseCooperationEndCause) : Bool :=
  regularCooperationFoundingClaim && cooperationEnded && match cause with
    | .other => false
    | _ => true

/-- Article 428. -/
def cooperatingSpouseMayUseAnyMeansToProveContribution : Bool := true

inductive CompensatoryAllowancePayment where
  | lumpSum
  | instalments
  | awardPropertyRights

inductive CompensatoryAllowanceAwardRight where
  | familyResidence
  | householdMovables
  | accruedRetirementPlanBenefits
  | other

/-- Article 429. -/
def courtFixesAllowanceAmount (allowancePayable partiesAgreedOnAmount : Bool) : Bool :=
  allowancePayable && !partiesAgreedOnAmount

def courtMaySetAllowancePaymentTerms
    (_method : CompensatoryAllowancePayment) (allowancePayable termsAppropriate : Bool) : Bool :=
  allowancePayable && termsAppropriate

def allowanceAwardAppliesSectionsTwoAndThree
    (right : CompensatoryAllowanceAwardRight) (courtAwardedToSpouseOrSurvivingSpouse : Bool) :
    Bool :=
  courtAwardedToSpouseOrSurvivingSpouse && match right with
    | .other => false
    | _ => true

/-- Article 430. -/
def spousesMayAgreeOnPartialAllowancePayment (duringMarriage : Bool) : Bool :=
  duringMarriage

/-- Compute the outstanding amount when the payment is a valid partial payment. -/
def allowanceAfterAgreedPartialPayment (allowanceValue paymentReceived : Nat) : Option Nat :=
  if paymentReceived ≤ allowanceValue then some (allowanceValue - paymentReceived) else none

/-- Article 431. -/
def marriageContractStipulationPermitted
    (consistentWithMandatoryLaw consistentWithPublicOrder : Bool) : Bool :=
  consistentWithMandatoryLaw && consistentWithPublicOrder

/-- Article 432. -/
def partnershipOfAcquestsAppliesByDefault (regimeFixedByPremaritalMarriageContract : Bool) :
    Bool :=
  !regimeFixedByPremaritalMarriageContract

/-- Article 433. Regime and amendment dates are fixed by law. -/
def matrimonialRegimeEffectiveDate {Date : Type} (solemnizationDate : Date) : Date := solemnizationDate
def regimeChangeEffectiveDate {Date : Type} (instrumentDate : Date) : Date := instrumentDate
def spousesMayStipulateDifferentRegimeEffectiveDate : Bool := false

/-- Article 434. The advice requirement concerns the person to be summoned. -/
def minorMayMakePremaritalMatrimonialAgreement
    (minorAuthorizedToMarry beforeSolemnization termPermitted courtAuthorizedAgreement : Bool) :
    Bool :=
  minorAuthorizedToMarry && beforeSolemnization && termPermitted && courtAuthorizedAgreement

def minorMayApplyAloneForAgreementAuthorization : Bool := true
def parentalAuthorityHolderOrTutorMustBeSummonedForAdvice : Bool := true

/-- Article 435. -/
def unauthorizedMinorAgreementMayBeChallenged
    (courtAuthorizationMissing challengerIsMinorOrPersonWhoHadToBeSummoned
      yearElapsedSinceSolemnization : Bool) : Bool :=
  courtAuthorizationMissing && challengerIsMinorOrPersonWhoHadToBeSummoned &&
    !yearElapsedSinceSolemnization

structure ProtectedAdultMatrimonialAgreement where
  underTutorshipOrProtectionMandate : Bool
  assistedByTutorOrMandatary : Bool
  courtAuthorizationApplicable : Bool
  assistantAuthorizedByCourt : Bool
  applicableTutorshipCouncilAdviceObtained : Bool

/-- Article 436. Advice is checked when applicable to the authorization route. -/
def ProtectedAdultMatrimonialAgreement.meetsArticle436
    (facts : ProtectedAdultMatrimonialAgreement) : Bool :=
  !facts.underTutorshipOrProtectionMandate ||
    (facts.assistedByTutorOrMandatary &&
      (!facts.courtAuthorizationApplicable ||
        (facts.assistantAuthorizedByCourt && facts.applicableTutorshipCouncilAdviceObtained)))

def protectedAdultAgreementMayBeChallenged
    (violatesArticle436 challengerIsAdultOrApplicableTutorOrMandatary
      withinYearFollowingSolemnizationOrChangeAct : Bool) : Bool :=
  violatesArticle436 && challengerIsAdultOrApplicableTutorOrMandatary &&
    withinYearFollowingSolemnizationOrChangeAct

/-- Article 437. -/
def intendedSpousesMayChangeMatrimonialAgreements
    (beforeSolemnization allOriginalPartiesPresent allOriginalPartiesConsent
      changeMadeByMarriageContract : Bool) : Bool :=
  beforeSolemnization && allOriginalPartiesPresent && allOriginalPartiesConsent &&
    changeMadeByMarriageContract

/-- Article 438. The gift route includes irrevocable and mortis causa gifts. -/
def spousesMayChangeRegimeOrStipulation
    (duringMarriage changeMadeByMarriageContract : Bool) : Bool :=
  duringMarriage && changeMadeByMarriageContract

def spousesMayChangeMarriageContractGift
    (duringMarriage changeMadeByMarriageContract allInterestedPersonsConsent : Bool) : Bool :=
  spousesMayChangeRegimeOrStipulation duringMarriage changeMadeByMarriageContract &&
    allInterestedPersonsConsent

def creditorMaySeekDeclarationOfNonOpposability
    (injuredByMarriageContractChange withinYearOfLearningOfChange : Bool) : Bool :=
  injuredByMarriageContractChange && withinYearOfLearningOfChange

/-- Article 439. The gift must be for the unborn child's benefit. -/
def spousesRepresentUnbornChildForGiftChangeOrCancellation
    (beforeOrDuringMarriage giftMadeToChildByMarriageContract : Bool) : Bool :=
  beforeOrDuringMarriage && giftMadeToChildByMarriageContract

/-- Article 440. -/
def marriageContractAbsolutelyNullForDefectOfForm (notarialActEnMinute : Bool) : Bool :=
  !notarialActEnMinute

structure MarriageContractChangeNotice where
  originalContractDepositaryNotifiedWithoutDelay : Bool
  regimeChangeDepositariesNotifiedWithoutDelay : Bool

/-- Article 441. -/
def MarriageContractChangeNotice.meetsArticle441 (facts : MarriageContractChangeNotice) : Bool :=
  facts.originalContractDepositaryNotifiedWithoutDelay &&
    facts.regimeChangeDepositariesNotifiedWithoutDelay

def marriageContractChangeNotationComplies
    (contractAndAllIssuedCopiesCovered permittedDirectOrReferenceNotation contractDated
      notaryNamed minuteNumberGiven : Bool) : Bool :=
  contractAndAllIssuedCopiesCovered && permittedDirectOrReferenceNotation &&
    contractDated && notaryNamed && minuteNumberGiven

/-- Article 442. -/
def marriageContractNoticeMustBeRegisteredOnNotarysRequisition : Bool := true

end QuebecLaw.Family

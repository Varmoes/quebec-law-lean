namespace QuebecLaw.Family

def article521_29PatrimonyEstablished (parentalUnionBegan : Bool) : Bool :=
  parentalUnionBegan

inductive Article521_30Property where
  | familyResidenceOrRightOfUse
  | householdFurnishingOrDecoration
  | motorVehicleUsedForFamilyTravel
  | other
  deriving Repr, DecidableEq

def article521_30Included (property : Article521_30Property)
    (oneOrBothSpousesOwn spouseOwningPropertyIsOfFullAge devolvedBySuccessionOrGift : Bool) :
    Bool :=
  property != .other && oneOrBothSpousesOwn && spouseOwningPropertyIsOfFullAge &&
    !devolvedBySuccessionOrGift

def article521_31MayChangeComposition (duringUnion spousesAgree : Bool) : Bool :=
  duringUnion && spousesAgree

def article521_31ExclusionFormSatisfied (excludesArticle521_30FirstParagraphProperty
    notarialActEnMinute : Bool) : Bool :=
  !excludesArticle521_30FirstParagraphProperty || notarialActEnMinute

/-- The date is the date of the notarial act where the mandatory form applies. -/
def article521_31ExclusionEffectiveDate
    (notarialActEnMinuteDate : Option Date) : Option Date :=
  notarialActEnMinuteDate

def article521_32ProtectedAdultAgreementConditions (underTutorshipOrProtectionMandate
    assistedByTutorOrMandatary courtAuthorizationApplicable
    authorizedAfterRequiredCouncilAdvice : Bool) : Bool :=
  !underTutorshipOrProtectionMandate ||
    (assistedByTutorOrMandatary &&
      (!courtAuthorizationApplicable || authorizedAfterRequiredCouncilAdvice))

def article521_32MayChallenge (violatesArticle protectedAdultOrTutorOrMandataryApplicant
    oneYearSinceSignatureElapsed : Bool) : Bool :=
  violatesArticle && protectedAdultOrTutorOrMandataryApplicant && !oneYearSinceSignatureElapsed

def article521_33WithdrawalEffectiveDate (duringUnion mutualAgreement : Bool)
    (notarialActEnMinuteDate : Option Date) : Option Date :=
  if duringUnion && mutualAgreement then notarialActEnMinuteDate else none

def article521_33PatrimonyDeemedNeverEstablished (withdrawalValid : Bool)
    (daysSinceUnionBegan : Nat) : Bool :=
  withdrawalValid && decide (daysSinceUnionBegan ≤ 90)

inductive Article521_34PartitionTrigger where
  | unionEnded
  | effectiveWithdrawal
  | judgmentEnablingLiquidationOfAbsenteeSpousesRights
  | none
  deriving Repr, DecidableEq

inductive Article521_34Recipients where
  | spouses
  | survivingSpouseAndHeirs
  deriving Repr, DecidableEq

def article521_34EqualPartitionRecipients (trigger : Article521_34PartitionTrigger)
    (deathOfSpouse : Bool) : Option Article521_34Recipients :=
  if trigger == .none then none
  else if deathOfSpouse then some .survivingSpouseAndHeirs
  else some .spouses

/-- The debt total covers acquisition, improvement, maintenance and preservation. -/
def article521_35NetValue (includedMarketValueAtPartitionRight qualifyingDebtAtPartitionRight : Int)
    (netValueOfStatutoryPropertyAtItsExclusion : List Int) : Int :=
  includedMarketValueAtPartitionRight - qualifyingDebtAtPartitionRight +
    netValueOfStatutoryPropertyAtItsExclusion.sum

inductive Article521_36ContributionSource where
  | outsidePatrimonyAccumulatedBeforeEstablishment
  | minorsOutsidePatrimonyAccumulatedBeforeMajority
  | successionOrGiftBeforeOrDuringUnion
  | fruitsOrRevenueOfQualifyingSource
  | other
  deriving Repr, DecidableEq

def article521_36ContributionEligible (forAcquisitionOrImprovementWhilePropertyInPatrimony : Bool)
    (source : Article521_36ContributionSource) : Bool :=
  forAcquisitionOrImprovementWhilePropertyInPatrimony && source != .other

/-- Represents the exact deduction before rounding. The deductible basis is
the net value at inclusion or the net value of a qualifying contribution.
The ratio numerator is the corresponding net value or contribution value.
The denominator is gross property value at inclusion or contribution. -/
def article521_36DeductionRatio (netDeductibleBasis ratioNumerator
    grossPropertyValue increaseWhileRelevant : Int) : Option (Int × Int) :=
  if grossPropertyValue ≤ 0 then none
  else some (netDeductibleBasis * grossPropertyValue + increaseWhileRelevant * ratioNumerator,
    grossPropertyValue)

def article521_36ReinvestmentDeductionApplies (duringUnion propertyCoveredByArticle : Bool) :
    Bool :=
  duringUnion && propertyCoveredByArticle

inductive Article521_37Payment where
  | money
  | givingInPayment (propertyOutsidePatrimony spousesAgreeToTransfer : Bool)
  deriving Repr, DecidableEq

def article521_37PaymentPermitted : Article521_37Payment → Bool
  | .money => true
  | .givingInPayment outside agreed => !outside || agreed

def article521_38CourtMayAwardProperty (atPartition : Bool) : Bool :=
  atPartition

def article521_38CourtMayOrderInstalments (necessaryToAvoidInjury termNoLongerThanTenYears : Bool) :
    Bool :=
  necessaryToAvoidInjury && termNoLongerThanTenYears

def article521_38CourtMayOrderExecutionMeasure (appropriateToEnsureExecution : Bool) : Bool :=
  appropriateToEnsureExecution

inductive Article521_39Disposition where
  | alienatedOrMisappropriatedInPrecedingYear (notReplaced : Bool)
  | alienatedMoreThanYearBefore (intendedToDecreaseOtherSpousesShare : Bool)
  | other
  deriving Repr, DecidableEq

def article521_39CourtMayAwardCompensatoryPayment (formerlyInPatrimony
    spouseWouldHaveBenefited : Bool) (disposition : Article521_39Disposition) : Bool :=
  formerlyInPatrimony && spouseWouldHaveBenefited &&
    match disposition with
    | .alienatedOrMisappropriatedInPrecedingYear notReplaced => notReplaced
    | .alienatedMoreThanYearBefore intent => intent
    | .other => false

def article521_40CourtMayDepartFromEqualPartition (applicationMade
    equalityWouldCauseInjusticeConsideringRelevantFactors : Bool) : Bool :=
  applicationMade && equalityWouldCauseInjusticeConsideringRelevantFactors

inductive Article521_41RenunciationForm where
  | notarialActEnMinute
  | recordedJudicialDeclarationInFamilyMatter
  | other
  deriving Repr, DecidableEq

def article521_41RenunciationPermitted (unionEnded : Bool)
    (form : Article521_41RenunciationForm) : Bool :=
  unionEnded && form != .other

def article521_41DeemedAccepted (oneYearSinceUnionEndedElapsed
    enteredInPersonalAndMovableRealRightsRegisterWithinYear : Bool) : Bool :=
  oneYearSinceUnionEndedElapsed && !enteredInPersonalAndMovableRealRightsRegisterWithinYear

def article521_42NotarialRenunciationMayBeAnnulled (renunciationByNotarialAct
    lesion otherContractNullityGround : Bool) : Bool :=
  renunciationByNotarialAct && (lesion || otherContractNullityGround)

inductive Article521_43ApplicationTrigger where
  | unionEnded
  | death
  | regularEnterpriseCooperationEndedDueToAlienationDissolutionOrLiquidation
  | other
  deriving Repr, DecidableEq

def article521_43MayApply (trigger : Article521_43ApplicationTrigger)
    (impoverishmentAttributableToContributionToOtherSpousesEnrichment : Bool) : Bool :=
  trigger != .other && impoverishmentAttributableToContributionToOtherSpousesEnrichment

def article521_43AdvantagesConsidered (trigger : Article521_43ApplicationTrigger)
    (patrimonyAdvantagesConsidered survivingSpousesSuccessionAdvantagesConsidered : Bool) : Bool :=
  patrimonyAdvantagesConsidered &&
    (trigger != .death || survivingSpousesSuccessionAdvantagesConsidered)

inductive Article521_44EvidenceSubject where
  | impoverishment
  | contributionToEnrichment
  deriving Repr, DecidableEq

/-- There is no restriction on means of proof in this article for the specified
subject. This does not decide admissibility in a specific proceeding. -/
def article521_44NoSpecificMeansPrescribed (_subject : Article521_44EvidenceSubject) : Bool :=
  true

def article521_45CourtMayAwardProvisionForCosts (spouseApplyingForAllowance : Bool) : Bool :=
  spouseApplyingForAllowance

def article521_46CourtValuationBase (allowancePayable agreementReached : Bool)
    (impoverishmentAttributableToContribution enrichment : Nat) : Option Nat :=
  if allowancePayable && !agreementReached then
    some (min impoverishmentAttributableToContribution enrichment)
  else none

inductive Article521_46AllowancePayment where
  | lumpSum
  | instalments
  | propertyRights (familyResidenceOrHouseholdMovables : Bool)
  deriving Repr, DecidableEq

def article521_46CourtPaymentForms (familyResidenceOrHouseholdMovables : Bool) :
    List Article521_46AllowancePayment :=
  [.lumpSum, .instalments, .propertyRights familyResidenceOrHouseholdMovables]

def article521_46FamilyResidenceChaptersApply (award : Article521_46AllowancePayment) : Bool :=
  match award with
  | .propertyRights protectedProperty => protectedProperty
  | _ => false

inductive Article521_46ValuationStandard where
  | impoverishment
  | enrichment
  deriving Repr, DecidableEq

def article521_46MinisterMaySetValuationStandardByRegulation
    (_subject : Article521_46ValuationStandard) : Bool :=
  true

def article521_47PartialPaymentAgreement (duringUnion spousesAgree : Bool) : Bool :=
  duringUnion && spousesAgree

def article521_47AllowanceAfterPayment (establishedValue paymentReceived : Nat) : Nat :=
  establishedValue - paymentReceived

end QuebecLaw.Family

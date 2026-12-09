namespace QuebecLaw.Property

def article1233SecuredRemedyAvailable (hasPriorClaimOrHypothecOnSubstitutedProperty
    remedyConferredByLaw : Bool) : Bool :=
  hasPriorClaimOrHypothecOnSubstitutedProperty && remedyConferredByLaw

def article1233OtherCreditorMayUseJudicialSale (personalPatrimonyDiscussed : Bool) : Bool :=
  personalPatrimonyDiscussed

def article1233SubstituteMayOpposeAndSeekLimitation (substitutedPropertySeized : Bool) : Bool :=
  substitutedPropertySeized

/-- The sale assumed here otherwise meets the judicial-sale requirements. -/
def article1233SaleTitleAndRecourseAgainstInstituteOnly
    (judicialSaleCompleted substituteOpposed : Bool) : Bool :=
  judicialSaleCompleted && !substituteOpposed

def article1234AdvanceRenunciationAllowed
    (beforeOpening inFavourOfSubstitute prejudicesCreditorRights
      prejudicesEventualSubstituteRights : Bool) : Bool :=
  beforeOpening && inFavourOfSubstitute && !prejudicesCreditorRights &&
    !prejudicesEventualSubstituteRights

inductive EventualSubstitutionRightAct where
  | dispose
  | renounce
  | conserve

def article1235SubstituteMayActOnEventualRight (_act : EventualSubstitutionRightAct)
    (substitutionNotOpened : Bool) : Bool :=
  substitutionNotOpened

def article1236SubstituteMayInventoryAtInstitutesExpense
    (instituteRefusedOrMissedInventoryDeadline instituteAndInterestedPersonsConvened : Bool) :
    Bool :=
  instituteRefusedOrMissedInventoryDeadline && instituteAndInterestedPersonsConvened

def article1237InitialSecurityRequired
    (creatingActRequiresSecurity courtOrderedOnProperApplicationEstablishingNecessity : Bool) :
    Bool :=
  creatingActRequiresSecurity || courtOrderedOnProperApplicationEstablishingNecessity

def article1237AdditionalSecurityRequired (obligationsIncreasedBeforeOpening : Bool) : Bool :=
  obligationsIncreasedBeforeOpening

inductive SubstitutionProtectiveRemedy where
  | depriveOfFruitsAndRevenues
  | restoreCapital
  | forfeitRightsInFavourOfSubstitute
  | appointSequestrator

def article1238CourtMayOrderProtectiveRemedy (_remedy : SubstitutionProtectiveRemedy)
    (instituteFailedObligationOrEndangeredRights gravitySupportsRemedy : Bool) : Bool :=
  instituteFailedObligationOrEndangeredRights && gravitySupportsRemedy

def article1238CandidateFromPreferredGroup (candidateIsSubstitute : Bool) : Bool :=
  candidateIsSubstitute

inductive SubstitutionCuratorRoute where
  | grantorDesignation (acceptsOffice : Bool)
  | courtAppointment (noAcceptedDesignation appliedByInstituteOrInterestedPerson : Bool)

def article1239CuratorMayExerciseRights (substituteNotYetConceived : Bool)
    (route : SubstitutionCuratorRoute) : Bool :=
  substituteNotYetConceived &&
    match route with
    | .grantorDesignation accepts => accepts
    | .courtAppointment noneAccepted properApplicant => noneAccepted && properApplicant

def article1239PublicCuratorMayBeDesignated : Bool := true

def article1240NaturalPersonOpeningDay (deathDay : Nat) (earlierDateFixed : Option Nat) : Nat :=
  match earlierDateFixed with
  | none => deathDay
  | some day => min deathDay day

inductive LegalPersonSubstitutionTimingBasis where
  | gift
  | openingOfSuccession
  | arisingOfInstitutesRight

/-- The caller determines the applicable event and whether the proposed
opening falls after its thirtieth anniversary. -/
def article1240LegalPersonOpeningWithinLimit (_basis : LegalPersonSubstitutionTimingBasis)
    (moreThanThirtyYearsAfterApplicableEvent : Bool) : Bool :=
  !moreThanThirtyYearsAfterApplicableEvent

def article1241DeferredOpeningTriggered (survivorshipStipulated lastInstituteDied : Bool) :
    Bool :=
  survivorshipStipulated && lastInstituteDied

def article1241RightVestedButExerciseSuspended
    (survivorshipDeferredOpening wouldHaveReceivedButForStipulation substitutionStillClosed : Bool) :
    Bool :=
  survivorshipDeferredOpening && wouldHaveReceivedButForStipulation && substitutionStillClosed

def article1242QualifiesOrProtected (qualifiedAtOpening sameRankAsOtherSubstitute
    otherQualifiedWhenRightArose subsequentlyAccepted : Bool) : Bool :=
  qualifiedAtOpening ||
    (sameRankAsOtherSubstitute && otherQualifiedWhenRightArose && subsequentlyAccepted)

def article1243SubstituteTakesDirectlyAndSeised
    (substituteAccepted substitutionOpened : Bool) : Bool :=
  substituteAccepted && substitutionOpened

def article1244AccountAndHandoverRequired (substitutionOpened : Bool) : Bool :=
  substitutionOpened

inductive SubstitutedPropertyDelivery (Property : Type) where
  | original (property : Property)
  | reinvested (property : Property)
  | alienationValue (value : Nat)
  deriving DecidableEq

def article1244DeliveryObject {Property : Type} (original reinvestment : Option Property)
    (valueAtAlienation : Nat) : SubstitutedPropertyDelivery Property :=
  match original, reinvestment with
  | some property, _ => .original property
  | none, some property => .reinvested property
  | none, none => .alienationValue valueAtAlienation

def article1245DeliveryCondition {Condition : Type} (conditionAtOpening : Condition) : Condition :=
  conditionAtOpening

def article1245InstituteLiableForLoss (causedByFault resultedFromNormalUse : Bool) : Bool :=
  causedByFault || !resultedFromNormalUse

def article1246ResidueDelivery {Property : Type} (remaining : List Property)
    (balanceOfAlienationProceeds : Nat) : List Property × Nat :=
  (remaining, balanceOfAlienationProceeds)

def article1247ReimbursableWithInterestFromOpening
    (capitalDebtPaidWithoutBeingCharged capitalExpenseIncurredBecauseOfSubstitution : Bool) :
    Bool :=
  capitalDebtPaidWithoutBeingCharged || capitalExpenseIncurredBecauseOfSubstitution

def article1247RevenueExpenseReimbursementAvailable
    (expenseUsuallyDebitedToRevenue objectLastsBeyondDurationOfRight : Bool) : Bool :=
  expenseUsuallyDebitedToRevenue && objectLastsBeyondDurationOfRight

/-- Check the amount against the applicable duration fraction in a common unit. -/
def article1247RevenueExpenseProportional (expense durationNumerator durationDenominator
    reimbursement : Nat) : Bool :=
  decide (0 < durationDenominator ∧ durationNumerator ≤ durationDenominator ∧
    reimbursement * durationDenominator = expense * durationNumerator)

def article1248UsefulDisbursementReimbursable
    (usefulDisbursementMade goodFaithPossessorRulesPermit : Bool) : Bool :=
  usefulDisbursementMade && goodFaithPossessorRulesPermit

def article1249ClaimOrDebtRevives
    (substitutionOpened previouslyExistedBetweenInstituteAndGrantor
      isInterestAccruedUntilOpening : Bool) : Bool :=
  substitutionOpened && previouslyExistedBetweenInstituteAndGrantor &&
    !isInterestAccruedUntilOpening

def article1250MayRetainSubstitutedProperty (sumDueToInstituteRemainsUnpaid : Bool) : Bool :=
  sumDueToInstituteRemainsUnpaid

def article1251SectionRightsAndDutiesPassToHeir (isInstitutesHeir : Bool) : Bool :=
  isInstitutesHeir

def article1251ContinuationRequired
    (isInstitutesHeir necessarilyFollowsActsOfInstitute delayRisksLoss : Bool) : Bool :=
  isInstitutesHeir && (necessarilyFollowsActsOfInstitute || delayRisksLoss)

inductive AffectedSubstitutionParty where
  | institute
  | substitute

inductive SubstitutionAccrualBeneficiary where
  | coinstitutes
  | substitute
  | cosubstitutes
  | institute
  deriving DecidableEq

private def substitutionAccrualBeneficiary (affected : AffectedSubstitutionParty)
    (sameRoleOthersExist : Bool) : SubstitutionAccrualBeneficiary :=
  match affected, sameRoleOthersExist with
  | .institute, true => .coinstitutes
  | .institute, false => .substitute
  | .substitute, true => .cosubstitutes
  | .substitute, false => .institute

def article1252TestamentaryLapseBeneficiary (affected : AffectedSubstitutionParty)
    (sameRoleOthersExist : Bool) : SubstitutionAccrualBeneficiary :=
  substitutionAccrualBeneficiary affected sameRoleOthersExist

def article1252InstituteLapseCreatesRepresentation : Bool := false

def article1253DonorMayRevokeAsToSubstitute
    (substitutionNotOpened acceptedByOrForSubstitute substituteIsInstitutesChild
      cosubstituteAccepted : Bool) : Bool :=
  substitutionNotOpened && !acceptedByOrForSubstitute && !substituteIsInstitutesChild &&
    !cosubstituteAccepted

def article1254RevocationBeneficiary (affected : AffectedSubstitutionParty)
    (sameRoleOthersExist : Bool) : SubstitutionAccrualBeneficiary :=
  substitutionAccrualBeneficiary affected sameRoleOthersExist

inductive SubstituteShareDeterminationAuthority where
  | reservedByGrantor
  | conferredOnInstitute

def article1255ShareDeterminationRecognized (_authority : SubstituteShareDeterminationAuthority) :
    Bool := true

def article1255DonorExerciseIsNotRevocation (donorExercisedReservedSharePower
    _fullyExcludedSubstitute : Bool) : Bool :=
  donorExercisedReservedSharePower

end QuebecLaw.Property

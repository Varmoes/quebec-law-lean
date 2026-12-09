namespace QuebecLaw.Family

/-- Article 521.10. A positive result leaves the declaration to the court. -/
def civilUnionNullityMayBeDeclared
    (interestedApplicant contractedInBreach threeYearsElapsed publicOrderAtIssue
      consentNotFreeOrEnlightened : Bool) : Bool :=
  interestedApplicant && contractedInBreach &&
    (!threeYearsElapsed || publicOrderAtIssue || consentNotFreeOrEnlightened)

/-- Article 521.11. -/
def civilUnionNullityHasMarriageNullityEffects : Bool := true

inductive CivilUnionDissolutionGround where
  | death
  | courtJudgment
  | jointNotarialDeclaration
  | spousesMarryEachOther
  deriving DecidableEq

/-- Article 521.12. The ground denotes an otherwise valid event. -/
def civilUnionDissolves
    (ground : CivilUnionDissolutionGround) (willToShareLifeIrretrievablyUndermined : Bool) :
    Bool :=
  match ground with
  | .death | .spousesMarryEachOther => true
  | .courtJudgment | .jointNotarialDeclaration => willToShareLifeIrretrievablyUndermined

def civilUnionEffectsContinueAsMarriageEffects (ground : CivilUnionDissolutionGround) : Bool :=
  decide (ground = .spousesMarryEachOther)

def civilUnionRegimeContinuesUnmodifiedInMarriage
    (ground : CivilUnionDissolutionGround) (changedByMarriageContract : Bool) : Bool :=
  civilUnionEffectsContinueAsMarriageEffects ground && !changedByMarriageContract

structure CivilUnionNotarialDissolution where
  jointDeclaration : Bool
  agreementSettlesAllConsequences : Bool
  bothNotarialActsEnMinute : Bool
  agreementRecordedBeforeDeclaration : Bool
  consequencesExplainedBeforehand : Bool
  trueConsentVerified : Bool
  mandatoryLawAndPublicOrderRespected : Bool

/-- Article 521.13. Conciliation-services advice may be given if appropriate. -/
def CivilUnionNotarialDissolution.meetsArticle521_13
    (facts : CivilUnionNotarialDissolution) : Bool :=
  facts.jointDeclaration && facts.agreementSettlesAllConsequences &&
    facts.bothNotarialActsEnMinute && facts.agreementRecordedBeforeDeclaration &&
    facts.consequencesExplainedBeforehand && facts.trueConsentVerified &&
    facts.mandatoryLawAndPublicOrderRespected

inductive CivilUnionValuationLowerBound where
  | jointDissolutionStep
  | cessationOfCommunityOfLife

/-- Article 521.14. The applicable statutory lower-bound event is a supplied classification. -/
def civilUnionValuationDateWithinWindow
    (_event : CivilUnionValuationLowerBound) (lowerBound valuationDate notarialContractDate : Nat) :
    Bool :=
  decide (lowerBound ≤ valuationDate ∧ valuationDate ≤ notarialContractDate)

structure CivilUnionDissolutionDeclarationContents where
  namesAndDomiciles : Bool
  birthPlacesAndDates : Bool
  solemnizationPlaceAndDate : Bool
  transactionAndDeclarationExecutionPlacesAndDates : Bool
  bothMinuteNumbers : Bool

/-- Article 521.15. -/
def CivilUnionDissolutionDeclarationContents.complete
    (facts : CivilUnionDissolutionDeclarationContents) : Bool :=
  facts.namesAndDomiciles && facts.birthPlacesAndDates && facts.solemnizationPlaceAndDate &&
    facts.transactionAndDeclarationExecutionPlacesAndDates && facts.bothMinuteNumbers

/-- Article 521.16. Subsequent notification is checked independently. -/
def civilUnionNotarialActsHaveJudgmentEffects (validDeclarationAndTransactionExecuted : Bool) :
    Bool :=
  validDeclarationAndTransactionExecuted

structure CivilUnionDissolutionPublication where
  registrarNotified : Bool
  originalAndApplicableAmendmentDepositariesReceivedDeclaration : Bool
  contractAndCopiesNotatedInPermittedForm : Bool
  notationIncludesDeclarationDateMinuteAndNotaryNameAndAddress : Bool
  bothActsSentToRetraiteQuebec : Bool
  noticeEnteredOnNotarysRequisition : Bool

def CivilUnionDissolutionPublication.complies
    (facts : CivilUnionDissolutionPublication) : Bool :=
  facts.registrarNotified && facts.originalAndApplicableAmendmentDepositariesReceivedDeclaration &&
    facts.contractAndCopiesNotatedInPermittedForm &&
    facts.notationIncludesDeclarationDateMinuteAndNotaryNameAndAddress &&
    facts.bothActsSentToRetraiteQuebec && facts.noticeEnteredOnNotarysRequisition

/-- Article 521.17. -/
def courtMustPronounceCivilUnionDissolution
    (jointNotarialDeclaration commonChildrensInterestsAtStake : Bool) : Bool :=
  !jointNotarialDeclaration || commonChildrensInterestsAtStake

def courtDissolutionMeetsReviewDuties
    (confirmedIrretrievableBreakdown fosteredConciliation respectedChildrensInterestsAndRights :
      Bool) : Bool :=
  confirmedIrretrievableBreakdown && fosteredConciliation && respectedChildrensInterestsAndRights

def courtMayOrderInterimCivilUnionMeasures (dissolutionProceedingsPending : Bool) : Bool :=
  dissolutionProceedingsPending

def courtMayOrderSupportAtOrAfterCivilUnionDissolution (uponOrAfterPronouncement : Bool) : Bool :=
  uponOrAfterPronouncement

def courtMayDetermineCivilUnionChildArrangements
    (uponOrAfterPronouncement respectedChildrensInterestsAndRights
      applicableAgreementsConsidered : Bool) : Bool :=
  uponOrAfterPronouncement && respectedChildrensInterestsAndRights &&
    applicableAgreementsConsidered

/-- Article 521.18. -/
def childrensCivilUnionAdvantagesSurviveDissolution : Bool := true
def parentalRightsAndDutiesSurviveCivilUnionDissolution : Bool := true

inductive CivilUnionRegimeEffectiveEvent where
  | death
  | jointNotarialDeclaration
  | familyPatrimonyValuation
  | courtApplication
  | cessationOfCommunityOfLife
  deriving DecidableEq

/-- Article 521.19. Marriage conversion is governed separately by article 521.12. -/
def civilUnionRegimeDissolutionEffectiveEvent
    (ground : CivilUnionDissolutionGround)
    (notarialValuationDateStipulated courtOrderedCessationDate : Bool) :
    Option CivilUnionRegimeEffectiveEvent :=
  match ground with
  | .death => some .death
  | .jointNotarialDeclaration =>
    some (if notarialValuationDateStipulated then .familyPatrimonyValuation
      else .jointNotarialDeclaration)
  | .courtJudgment =>
    some (if courtOrderedCessationDate then .cessationOfCommunityOfLife else .courtApplication)
  | .spousesMarryEachOther => none

inductive CivilUnionGift where
  | mortisCausaBetweenSpouses
  | otherMortisCausa
  | interVivos

def civilUnionGiftLapsesByOperationOfLaw
    (ground : CivilUnionDissolutionGround) (gift : CivilUnionGift) : Bool :=
  match ground, gift with
  | .courtJudgment, .mortisCausaBetweenSpouses
  | .jointNotarialDeclaration, .mortisCausaBetweenSpouses => true
  | _, _ => false

def courtMayDeclareCivilUnionGiftLapsedOrReduce
    (uponPronouncingDissolution : Bool) (gift : CivilUnionGift) : Bool :=
  match gift with
  | .mortisCausaBetweenSpouses => false
  | _ => uponPronouncingDissolution

def courtMayDeferCivilUnionGiftPayment
    (uponPronouncingDissolution : Bool) (gift : CivilUnionGift) : Bool :=
  match gift with
  | .interVivos => uponPronouncingDissolution
  | _ => false

structure ParentalUnionFormation where
  shareCommunityOfLife : Bool
  cohabit : Bool
  parentsOfSameChild : Bool
  publiclyRepresentAsCouple : Bool
  communityOfLifePresumptionRebutted : Bool
  barredRelationship : Bool
  existingUnionWithAnotherPerson : Bool

/-- Article 521.20. Evaluate at the proposed formation event, including any end of a prior union. -/
def ParentalUnionFormation.communityOfLifePresumed (facts : ParentalUnionFormation) : Bool :=
  facts.cohabit && facts.parentsOfSameChild

def ParentalUnionFormation.forms (facts : ParentalUnionFormation) : Bool :=
  let communityOfLife := facts.shareCommunityOfLife ||
    (facts.communityOfLifePresumed && !facts.communityOfLifePresumptionRebutted)
  communityOfLife && facts.parentsOfSameChild && facts.publiclyRepresentAsCouple &&
    !facts.barredRelationship && !facts.existingUnionWithAnotherPerson

/-- Article 521.21. -/
def parentalUnionPartiesMayDerogate (lawProvidesException : Bool) : Bool :=
  lawProvidesException

inductive ParentalUnionEndGround where
  | death
  | cessationOfCommunityOfLife
  | marriageOrCivilUnionToEachOther
  | marriageOrCivilUnionWithThirdPerson
  | other

/-- Article 521.22. -/
def parentalUnionEnds : ParentalUnionEndGround → Bool
  | .other => false
  | _ => true

/-- Article 521.23. In the absence of express choice the presumption remains rebuttable. -/
def parentalUnionResidenceChosenTogether (jointChoice : Bool) : Bool := jointChoice

def parentalUnionFamilyResidencePresumed
    (noExpressChoice familyLivesThereDuringPrincipalActivities : Bool) : Bool :=
  noExpressChoice && familyLivesThereDuringPrincipalActivities

/-- Article 521.24. -/
def adaptedMarriedResidenceRulesApplyInParentalUnion : Bool := true

def parentalUnionResidenceProtectionsSubsistAfterCessation (elapsedDays : Nat) : Bool :=
  decide (elapsedDays ≤ 120)

/-- Article 521.25. A positive result denotes availability of judicial authorization. -/
def courtMayAuthorizeParentalUnionResidenceActAlone
    (otherSpousesConsentRequired consentUnobtainable refusalUnjustifiedByFamilyInterest : Bool) :
    Bool :=
  otherSpousesConsentRequired && (consentUnobtainable || refusalUnjustifiedByFamilyInterest)

/-- Article 521.26. The input measures service to the sole cancellation request. -/
def parentalUnionSoleCancellationNoticeMeetsArticle521_26
    (intentionNoticeServedOnOtherSpouse : Bool) (daysBeforeRequest : Nat) : Bool :=
  intentionNoticeServedOnOtherSpouse && decide (120 ≤ daysBeforeRequest)

inductive ParentalUnionResidenceAward where
  | ownershipOfHouseholdMovables
  | useOfHouseholdMovables
  | leaseOfFamilyResidence
  | rightToUseFamilyResidence

/-- Article 521.27. -/
def parentalUnionResidenceAwardApplicationTimely
    (_kind : ParentalUnionResidenceAward) (daysAfterEnd : Nat) : Bool :=
  decide (daysAfterEnd ≤ 120)

/-- Article 521.28. -/
def courtMayOrderDepartureFromParentalUnionResidence
    (proceedingsToSettleConsequencesPending : Bool) : Bool :=
  proceedingsToSettleConsequencesPending

def courtMayAuthorizeTemporaryRetentionOfCommonUseMovables
    (proceedingsToSettleConsequencesPending previouslyForCommonUse : Bool) : Bool :=
  proceedingsToSettleConsequencesPending && previouslyForCommonUse

end QuebecLaw.Family

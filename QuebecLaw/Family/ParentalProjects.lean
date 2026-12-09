namespace QuebecLaw.Family

inductive ParentalProjectParticipants where
  | solePerson
  | spouses

def thirdPersonProjectFormedArt538 (_participants : ParentalProjectParticipants)
    (decisionToHaveChild providerOutsideProject providerAgreesToUseForProject : Prop) : Prop :=
  decisionToHaveChild ∧ providerOutsideProject ∧ providerAgreesToUseForProject

def projectPreservesChildrenTogetherArt538 (allChildrenIncluded noDissociation : Prop) : Prop :=
  allChildrenIncluded ∧ noDissociation

def birthEstablishesFiliationArt538_1 (childBornOfProject candidateGaveBirth : Prop) : Prop :=
  childBornOfProject ∧ candidateGaveBirth

def uninterruptedPossessionOfStatusArt538_1
    (adequateFacts startedAtBirth exceptionalCircumstances simultaneousPossession : Prop)
    (monthsOfConduct : Nat) : Prop :=
  adequateFacts ∧ ¬ simultaneousPossession ∧
    ((startedAtBirth ∧ 24 ≤ monthsOfConduct) ∨ exceptionalCircumstances)

def otherParentFiliationArt538_1
    (childBornOfProject otherParentApplicable acknowledgementInBirthDeclaration
      acknowledgementCompliesWithCode uninterruptedPossession : Prop) : Prop :=
  childBornOfProject ∧ otherParentApplicable ∧
    ((acknowledgementInBirthDeclaration ∧ acknowledgementCompliesWithCode) ∨
      (¬ acknowledgementInBirthDeclaration ∧ uninterruptedPossession))

/-- The bar works in both directions between the child and the third person. -/
def thirdPersonFiliationClaimBarredArt538_2
    (childBornOfProject suppliedForProjectAsThirdPerson : Prop) : Prop :=
  childBornOfProject ∧ suppliedForProjectAsThirdPerson

structure SpousalFiliationPresumptionFacts where
  childBornOfSpousesThirdPersonProject : Prop
  bornDuringUnion : Prop
  daysAfterUnionEnded : Option Nat
  subsequentUnionBeforeBirth : Prop
  daysAfterJudgmentOfSeparationFromBedAndBoard : Option Nat
  voluntarilyResumedCommunityOfLifeBeforeBirth : Prop
  childBornOfAssistedActivityAfterSpouseDeath : Prop

def otherParentPresumedArt538_3 (facts : SpousalFiliationPresumptionFacts) : Prop :=
  let within300DaysAfterUnion :=
    ∃ day, facts.daysAfterUnionEnded = some day ∧ day ≤ 300
  let moreThan300DaysAfterSeparation :=
    ∃ day, facts.daysAfterJudgmentOfSeparationFromBedAndBoard = some day ∧ 300 < day
  facts.childBornOfSpousesThirdPersonProject ∧
    (facts.bornDuringUnion ∨ within300DaysAfterUnion) ∧
    ¬ (within300DaysAfterUnion ∧ facts.subsequentUnionBeforeBirth) ∧
    ¬ (moreThan300DaysAfterSeparation ∧ ¬ facts.voluntarilyResumedCommunityOfLifeBeforeBirth) ∧
    ¬ facts.childBornOfAssistedActivityAfterSpouseDeath

def fallbackFiliationAvailableArt539
    (validityConditionMissing acknowledgementOrBloodRuleSatisfied
      candidateAgreedAsThirdPerson candidateWantedProjectButDidNotGiveBirth : Prop) : Prop :=
  validityConditionMissing ∧ acknowledgementOrBloodRuleSatisfied ∧
    ¬ candidateAgreedAsThirdPerson ∧ ¬ candidateWantedProjectButDidNotGiveBirth

def paternalRulesAssignedArt539_1
    (bothParentsWomen ruleDiffersFromMothers candidateDidNotGiveBirth : Prop) : Prop :=
  bothParentsWomen ∧ ruleDiffersFromMothers ∧ candidateDidNotGiveBirth

def surrogacyProjectFormedArt541_1 (_participants : ParentalProjectParticipants)
    (intendedParentsDomiciledInQuebec decisionToHaveChild gestatingPersonOutsideProject : Prop) :
    Prop :=
  intendedParentsDomiciledInQuebec ∧ decisionToHaveChild ∧ gestatingPersonOutsideProject

def surrogacyProjectPreservesChildrenTogetherArt541_1
    (allChildrenIncluded noDissociation : Prop) : Prop :=
  allChildrenIncluded ∧ noDissociation

def agreementEligibilityArt541_2
    (madeBeforePlannedPregnancy concludedBetweenRequiredPartiesOnly
      statutoryFamilyRestrictionSatisfied : Prop) (gestatingPersonsAgeAtAgreement : Nat) :
    Prop :=
  madeBeforePlannedPregnancy ∧ concludedBetweenRequiredPartiesOnly ∧
    21 ≤ gestatingPersonsAgeAtAgreement ∧ statutoryFamilyRestrictionSatisfied

def contributionMustBeGratuitousArt541_3 (contributionToProject : Prop) : Prop :=
  contributionToProject

def expenseOrIncomeEntitlementArt541_3
    (qualifiesUnderQuebecRegulation domiciledOutsideQuebec qualifiesUnderDomicileLaw : Prop) :
    Prop :=
  qualifiesUnderQuebecRegulation ∨ (domiciledOutsideQuebec ∧ qualifiesUnderDomicileLaw)

def reimbursementClaimBarredArt541_3
    (paymentUnderFirstParagraph noncompletionSoleGround : Prop) : Prop :=
  paymentUnderFirstParagraph ∧ noncompletionSoleGround

def completionConsentArt541_4
    (consentByPersonWhoGaveBirth afterBirth exclusivelyForProjectParents : Prop) : Prop :=
  consentByPersonWhoGaveBirth ∧ afterBirth ∧ exclusivelyForProjectParents

inductive IneffectiveSurrogacyTerm where
  | waiverOfRightToExpressWillAfterBirth
  | obstructionOfFreeAndEnlightenedConsentAfterBirth
  | penaltyAimedAtObstructingFreeAndEnlightenedConsent

def termWithoutEffectArt541_5 (_term : IneffectiveSurrogacyTerm) : Prop :=
  True

def childClaimBarredArt541_6 (bornToContributorInSurrogacyProject : Prop) : Prop :=
  bornToContributorInSurrogacyProject

def birthParentClaimBarredArt541_6
    (gaveBirthAsContributor consentGivenOrDeemedForExclusiveProjectFiliation : Prop) : Prop :=
  gaveBirthAsContributor ∧ consentGivenOrDeemedForExclusiveProjectFiliation

/-- Each period is the legally determined number of full years immediately
preceding the agreement. For spouses the shorter period governs this test. -/
def quebecDomicileGateArt541_7
    (shortestIntendedParentYears gestatingPersonYears : Nat) : Prop :=
  1 ≤ shortestIntendedParentYears ∧ 1 ≤ gestatingPersonYears

def unilateralTerminationArt541_8
    (byGestatingParty beforeBirth inWriting copyNotifiedToSoleIntendedParentOrEitherSpouse :
      Prop) : Prop :=
  byGestatingParty ∧ beforeBirth ∧ inWriting ∧ copyNotifiedToSoleIntendedParentOrEitherSpouse

def noticeDeemedGivenToOtherSpouseArt541_8 (copyNotifiedToOneProjectSpouse : Prop) : Prop :=
  copyNotifiedToOneProjectSpouse

def terminationWithoutFormalityArt541_8 (pregnancyTerminated : Prop) : Prop :=
  pregnancyTerminated

inductive SurrogacyConsentForm where
  | notarialActEnMinute
  | privateWriting (twoDisinterestedWitnesses allSigned dateAndPlaceIndicated : Prop)
  | judicialDeclaration (inChildFiliationProceeding : Prop)

def consentFormAcceptedArt541_9 : SurrogacyConsentForm → Prop
  | .notarialActEnMinute => True
  | .privateWriting witnesses signed datedAndLocated => witnesses ∧ signed ∧ datedAndLocated
  | .judicialDeclaration inProceeding => inProceeding

def consentMeetsRequirementsArt541_9 (form : SurrogacyConsentForm)
    (expresslyDeemsBirthParentBondNeverToHaveExisted expresslyEstablishesProjectFiliation
      givenInFrench authenticatedQuebecTranslation otherRegulatoryRequirementsSatisfied : Prop) :
    Prop :=
  expresslyDeemsBirthParentBondNeverToHaveExisted ∧ expresslyEstablishesProjectFiliation ∧
    consentFormAcceptedArt541_9 form ∧ (givenInFrench ∨ authenticatedQuebecTranslation) ∧
    otherRegulatoryRequirementsSatisfied

def refusalRequiresNoFormArt541_9 (refusalToConsent : Prop) : Prop :=
  refusalToConsent

inductive SurrogacyProtectedPayment where
  | expenseReimbursement
  | workIncomeLossCompensation

def surrogacyPaymentExemptArt541_10 (payment : SurrogacyProtectedPayment)
    (supportDebtSeizureUnderCivilProcedure : Prop) : Prop :=
  match payment with
  | .expenseReimbursement => True
  | .workIncomeLossCompensation => ¬ supportDebtSeizureUnderCivilProcedure

end QuebecLaw.Family

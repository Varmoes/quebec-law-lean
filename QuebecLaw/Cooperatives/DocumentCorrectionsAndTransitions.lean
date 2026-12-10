namespace QuebecLaw.Cooperatives.DocumentCorrectionsAndTransitions

inductive CapitalShareClass where
  | common
  | preferred
  deriving DecidableEq

/-- Section 269.11. Technological document deemed received at time determined by Minister for medium and method. -/
def technologyDocumentReceiptTime
    (ministerDeterminedTime : Nat) (determinationUsesActualMediumAndMethod : Prop) (atTime : Nat) : Prop :=
  determinationUsesActualMediumAndMethod ∧ atTime = ministerDeterminedTime

/-- Section 269.12. Incomplete or erroneous ministerial document may be corrected on own motion or interested request. -/
def ministerMayCorrectDocument
    (ministerDrewDocument incompleteOrErroneous ministerActsOnOwnMotion interestedPersonRequests : Prop) : Prop :=
  ministerDrewDocument ∧ incompleteOrErroneous ∧ (ministerActsOnOwnMotion ∨ interestedPersonRequests)

/-- Section 269.13. Corrected document deemed correct since origin. -/
def correctionTakesEffectFromOrigin
    (correctedUnder269Twelve : Prop) (originalTime effectiveTime : Nat) : Prop :=
  correctedUnder269Twelve ∧ effectiveTime = originalTime

/-- Section 273. By-law common share price from $2 through $10. -/
def homeEconomicsCommonSharePriceCompliant
    (priceCents : Nat) (fixedByBylaw : Prop) : Prop :=
  fixedByBylaw ∧ 200 ≤ priceCents ∧ priceCents ≤ 1000

/-- Section 274. Existing A-24 common shares retain nonconforming prices without mandatory adjustment. -/
def legacyCommonSharePriceMayRemain
    (formerlyGovernedByA24 commonShareAlreadyIssued priceDiffersFromAct : Prop) : Prop :=
  formerlyGovernedByA24 ∧ commonShareAlreadyIssued ∧ priceDiffersFromAct

/-- Section 275. Legacy agricultural cooperative deemed to elect Title II, Chapter I, Division I. -/
def legacyAgriculturalCooperativeDeemedElection
    (agriculturalCooperative previouslyGovernedByS24 : Prop) : Prop :=
  agriculturalCooperative ∧ previouslyGovernedByS24

/-- Section 276. Legacy common and preferred shares keep corresponding classification. -/
def legacyShareClassificationPreserved
    (formerlyGovernedByS24 agriculturalCooperative : Prop) (original current : CapitalShareClass) : Prop :=
  formerlyGovernedByS24 ∧ agriculturalCooperative ∧ original = current

/-- Section 277. Incorporation deeds for both predecessors deemed articles. -/
def incorporationDeedDeemedArticles
    (previouslyGovernedByA24 previouslyGovernedByS24 : Prop) : Prop :=
  previouslyGovernedByA24 ∨ previouslyGovernedByS24

/-- Section 279. Additional transitional measures by government regulation. -/
def governmentMayAdoptTransitionalMeasures
    (byRegulation otherTransitionalProvisionOrUsefulMeasure enablesApplicationOfAct : Prop) : Prop :=
  byRegulation ∧ otherTransitionalProvisionOrUsefulMeasure ∧ enablesApplicationOfAct

/-- Section 326. Reference to replaced provision follows statutory substitute. -/
def referenceUsesSubstitute
    (referencesProvisionReplacedByThisAct : Prop) : Prop :=
  referencesProvisionReplacedByThisAct

/-- Section 327.1. Historical amalgamation strictly before February 14, 2011 under former Title I, Chapter XXI, Division IV. -/
def legacyAmalgamationPermitted
    (amalgamationDate : Nat) (companyGovernedByPartOneOfC38 withCooperative compliesWithVerifiedPriorDivision : Prop) : Prop :=
  amalgamationDate < 20110214 ∧ companyGovernedByPartOneOfC38 ∧ withCooperative ∧ compliesWithVerifiedPriorDivision

/-- Section 327.2. Historical conversion strictly before February 14, 2011 under former Title VII, Chapter III. -/
def legacyConversionPermitted
    (conversionDate : Nat) (companyGovernedByPartOneOfC38 convertsToContinueUnderCooperativesAct compliesWithVerifiedPriorChapter : Prop) : Prop :=
  conversionDate < 20110214 ∧ companyGovernedByPartOneOfC38 ∧ convertsToContinueUnderCooperativesAct ∧ compliesWithVerifiedPriorChapter

/-- Section 328. Specified housing duties allocated to Municipal Affairs statute portfolio, with Economy default. -/
def housingPortfolioException
    (sections221TwoThreeThroughNine section246OneForBreachOf221TwoThreeOrFour section246TwoParagraphSevenOrEight : Prop) : Prop :=
  sections221TwoThreeThroughNine ∨ section246OneForBreachOf221TwoThreeOrFour ∨ section246TwoParagraphSevenOrEight

/-- Section 269.12. Documents previously sent to registrar trigger notification and copy steps. -/
def correctedDocumentFollowUpCompliant (originalSentToRegistrar informedCooperative
    ministerRegisteredCopy registrarReceivedAndDepositedCopy substantialCorrection
    copySentToCooperative : Prop) : Prop :=
  originalSentToRegistrar →
    informedCooperative ∧ ministerRegisteredCopy ∧ registrarReceivedAndDepositedCopy ∧
    (substantialCorrection → copySentToCooperative)

/-- Section 277. Transition defaults for the articles of qualifying predecessors. -/
def legacyAgriculturalObjectDeemed (previouslyGovernedByS24 agriculturalCooperative
    deedLacksObjectProvision : Prop) : Prop :=
  previouslyGovernedByS24 ∧ agriculturalCooperative ∧ deedLacksObjectProvision

def legacyNoRebatePermissionDeemed (governedBySection121OfA24 : Prop) : Prop :=
  governedBySection121OfA24

/-- Section 328. The economic portfolio is responsible outside the enumerated exceptions. -/
def economyPortfolioResponsible (statutoryHousingException : Prop) : Prop :=
  ¬ statutoryHousingException

def housingMinisterExercisesException (statutoryHousingException order1801Of2022Applies : Prop) :
    Prop :=
  statutoryHousingException ∧ order1801Of2022Applies

end QuebecLaw.Cooperatives.DocumentCorrectionsAndTransitions

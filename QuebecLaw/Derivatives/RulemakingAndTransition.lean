namespace QuebecLaw.Derivatives.RulemakingAndTransition

inductive Regulator where
  | government | minister | authority
  deriving DecidableEq

inductive ClassificationSubject where
  | persons | derivatives | transactions
  deriving DecidableEq

def mayPrescribeClassRules (_regulator : Regulator) (_subject : ClassificationSubject)
    (exercisingOwnRegulatoryPowers : Prop) : Prop :=
  exercisingOwnRegulatoryPowers

def regulationMayConferDiscretionOnAuthority (regulationUnderAct : Prop) : Prop :=
  regulationUnderAct

inductive RepealedSecuritiesRule where
  | section (number : String)
  | section224Paragraph3ItemE
  deriving DecidableEq

def repealedUnder227 : RepealedSecuritiesRule → Prop
  | .section number =>
      number ∈ (["1.1", "1.2", "1.3", "1.4", "1.5", "1.6", "71", "72", "192.1"] : List String)
  | .section224Paragraph3ItemE => True

inductive PreviouslyRegisteredRole where
  | dealer | adviser | representative
  deriving DecidableEq

def entitlementToRegistration (_role : PreviouslyRegisteredRole) (priorRegistrationDate : Nat)
    (registeredUnderFormer148Or149 derivativeOnlyConditionsMet applied : Prop) : Prop :=
  priorRegistrationDate < 20090201 ∧ registeredUnderFormer148Or149 ∧
    derivativeOnlyConditionsMet ∧ applied

def initialRegistrationFeeReductionRequired (qualifiesUnder228 firstRegistration
    feesAlreadyPaidForLaterPeriod : Prop) : Prop :=
  qualifiesUnder228 ∧ firstRegistration ∧ feesAlreadyPaidForLaterPeriod

def mayContinueLegacyMarketActivity (qualifyingRecognitionAuthorizationOrExemptionBeforeCutoff
    carriesOnCoveredActivity compliesWithApplicableConditions : Prop) : Prop :=
  qualifyingRecognitionAuthorizationOrExemptionBeforeCutoff ∧
    carriesOnCoveredActivity ∧ compliesWithApplicableConditions

def newMarketConditionsApply (authoritySetSwitchDate : Prop) (switchDate activityDate : Nat) : Prop :=
  authoritySetSwitchDate ∧ switchDate ≤ activityDate

def derivativeDeemedSelfCertified (madeAvailableByPersonQualifiedUnderFormer67 : Prop)
    (dateAvailable : Nat) : Prop :=
  madeAvailableByPersonQualifiedUnderFormer67 ∧ dateAvailable < 20090201

def formerSecuritiesRegulationContinues (inForceOnTransitionDate subjectWithinDerivativePower
    personGoverned successorRegulationInForce : Prop) : Prop :=
  inForceOnTransitionDate ∧ subjectWithinDerivativePower ∧ personGoverned ∧
    ¬ successorRegulationInForce

inductive PendingMatter where
  | inspectionOrInvestigation | authorityComplaintDisciplineProceedingOrRecourse | boardProceeding
  deriving DecidableEq

def governingHistoricalDate (_kind : PendingMatter) (startDate : Nat)
    (coveredMatter correctHistoricalActorOrForum : Bool) : Option Nat :=
  if coveredMatter && correctHistoricalActorOrForum && decide (startDate < 20090201)
    then some startDate
    else none

def mayMakeTransitionalMeasure (madeWithinTwelveMonthsAfterFebruary1_2009 expedient : Prop) : Prop :=
  madeWithinTwelveMonthsAfterFebruary1_2009 ∧ expedient

def transitionalMeasureEffectiveDate (publicationDate : Nat) (laterDate : Option Nat) : Nat :=
  max publicationDate (laterDate.getD publicationDate)

def transitionalMeasureMayApplyFrom (expresslyProvided : Prop) (date : Nat) : Prop :=
  expresslyProvided ∧ 20080620 ≤ date

def administeringBody : Regulator := .authority

def responsibleMinister : Regulator := .minister

def repealScheduleApplies (sectionNumber : Nat)
    (chapter24Of2008InForceOnAugust1_2009 revisedChapterCommenced : Prop) : Prop :=
  sectionNumber ≠ 240 ∧ chapter24Of2008InForceOnAugust1_2009 ∧ revisedChapterCommenced

end QuebecLaw.Derivatives.RulemakingAndTransition

import Std.Internal.Rat

namespace QuebecLaw.FinancialCooperatives.DesjardinsTransitionAndFinalProvisions

open Std.Internal (Rat)

def amalgamationDate : Nat := 20010701

def earlyTransitionDate : Nat := 20000616

def federationArticlesCompliant (section702BylawAdopted articlesDraftedWithBylawProvisions
    forwardedToInspector articlesAndCertificateDeposited : Prop) (effectiveDate : Nat) :
    Prop :=
  section702BylawAdopted ∧ articlesDraftedWithBylawProvisions ∧ forwardedToInspector ∧
    articlesAndCertificateDeposited ∧ effectiveDate = amalgamationDate

def priorCreditUnionActAppliesToApplication (coveredApplicationFiledWithInspector : Prop)
    (filingDate : Nat) : Prop :=
  coveredApplicationFiledWithInspector ∧ filingDate ≤ amalgamationDate

def successorName : String := "Fédération des caisses Desjardins du Québec"

def nameReplacementApplies (nameBelongsToAmalgamatingFederationOrConfederation : Prop) :
    Prop := nameBelongsToAmalgamatingFederationOrConfederation

def priorActGovernsOffenceProceeding (offenceUnderSavingsAndCreditUnionsAct : Prop) :
    Prop := offenceUnderSavingsAndCreditUnionsAct

def successorSubstitutedWithoutContinuanceOfSuit (predecessorAmalgamatedAndWasParty :
    Prop) : Prop := predecessorAmalgamatedAndWasParty

def depositsConvertedOnBookValueBasis (correspondingClass sameRightsAndAttributes
    valuedAtAmalgamation : Prop) : Prop :=
  correspondingClass ∧ sameRightsAndAttributes ∧ valuedAtAmalgamation

def investmentDepositProportion (holderBookValue allHoldersBookValue : Rat) : Option Rat :=
  if 0 < allHoldersBookValue then some (holderBookValue / allHoldersBookValue) else none

inductive InvestmentDepositAction where
  | exchangeForInvestmentFundCapitalShares | reimburse | subdivide

def investmentDepositActionAvailable (_ : InvestmentDepositAction)
    (withinYearFollowingJuly1_2001 federationBylaw : Prop) : Prop :=
  withinYearFollowingJuly1_2001 ∧ federationBylaw

def partialConsiderationRecognitionAvailable (qualifyingExchangeUnder702Or709 boardDetermines
    valueAndHolderRightsUnaffected : Prop) : Prop :=
  qualifyingExchangeUnder702Or709 ∧ boardDetermines ∧ valueAndHolderRightsUnaffected

def shareClassExchangeAvailable (eligibleCapitalOrInvestmentShares
    withinYearFollowingSection689Amalgamation federationBylaw : Prop) : Prop :=
  eligibleCapitalOrInvestmentShares ∧ withinYearFollowingSection689Amalgamation ∧ federationBylaw

/-- Section 712 first paragraph carries the archive's July 1, 2001 commencement marker. -/
def qualifyingShareDeemed (evaluationDate issueDate : Nat)
    (coveredIssuer cancelledInSection689Amalgamation : Prop) : Prop :=
  amalgamationDate ≤ evaluationDate ∧ issueDate < amalgamationDate ∧
    coveredIssuer ∧ ¬ cancelledInSection689Amalgamation

def olderQualifyingShareReimbursementAllowed (issueDate : Nat)
    (issuedByFederationIncludedInAmalgamation : Prop) : Prop :=
  issueDate < earlyTransitionDate ∧ issuedByFederationIncludedInAmalgamation

inductive CooperativeShareSource where
  | chapterC4_1FederationOrConfederation | chapterC4CreditUnionFederationOrConfederation

def formerCooperativeShareTreatment (_ : CooperativeShareSource)
    (issuedUnderSpecifiedPriorAct cancelledInSection689Amalgamation : Prop) : Prop :=
  issuedUnderSpecifiedPriorAct ∧ ¬ cancelledInSection689Amalgamation

def preTransitionInterestRemainsPayable (interestDeterminedPayableBeforeJuly1_2001 : Prop) :
    Prop := interestDeterminedPayableBeforeJuly1_2001

def shareConversionAvailable (qualifiedIssuerBylaw preservesHolderRightsAndPrivileges :
    Prop) : Prop :=
  qualifiedIssuerBylaw ∧ preservesHolderRightsAndPrivileges

inductive ShareRank where
  | qualifyingOrCooperative | capitalOrPermanent | preferred

def windupRank : ShareRank → Nat
  | .qualifyingOrCooperative => 0
  | .capitalOrPermanent => 1
  | .preferred => 2

def priorPreferredShareTreatment (issuedByCoveredIssuer cancelledInSection689Amalgamation :
    Prop) : Prop :=
  issuedByCoveredIssuer ∧ ¬ cancelledInSection689Amalgamation

def priorPermanentShareTermsContinue (permanentShare : Prop) : Prop := permanentShare

def permanentSharePurchaseAvailable (creditUnionOpts holderOpts : Prop) : Prop :=
  creditUnionOpts ∧ holderOpts

def lawfulEarlierCommitmentDeemedCompliant (transactionDate : Nat)
    (coveredActor validLoanInvestmentOrCommitment : Prop) : Prop :=
  transactionDate < amalgamationDate ∧ coveredActor ∧ validLoanInvestmentOrCommitment

def successorControlDeemed (legalPersonWasControlledByConfederationBeforeJuly1_2001 :
    Prop) : Prop :=
  legalPersonWasControlledByConfederationBeforeJuly1_2001

def confederationMayExerciseFederationPowers (date : Nat)
    (federationRequests determinedCoveredPowers concernsAffiliatedCreditUnions : Prop) :
    Prop :=
  earlyTransitionDate ≤ date ∧ federationRequests ∧ determinedCoveredPowers ∧
    concernsAffiliatedCreditUnions

def securityFundOrBylawDeemedUnderNewAct (establishedOrMadeUnderFormerSecurityFundsAct :
    Prop) : Prop := establishedOrMadeUnderFormerSecurityFundsAct

def securityFundAdministratorContinues (priorAdministrator termExpired replacedOrReappointed :
    Prop) : Prop :=
  priorAdministrator ∧ ¬ termExpired ∧ ¬ replacedOrReappointed

def formerSecurityFundProvisionContinues (sectionNumber : Nat)
    (replacementRegulationUnder599InForce : Prop) : Prop :=
  34 ≤ sectionNumber ∧ sectionNumber ≤ 43 ∧ ¬ replacementRegulationUnder599InForce

def referenceRedirected (coveredOldActOrProvision contextIndicatesOtherwise : Prop) : Prop :=
  coveredOldActOrProvision ∧ ¬ contextIndicatesOtherwise

def transitionalInstrumentRemainsInForce (inForceJuly1_2001 madeUnderProvisionRepealedByAct
    consistent replacedOrRepealed : Prop) : Prop :=
  inForceJuly1_2001 ∧ madeUnderProvisionRepealedByAct ∧ consistent ∧ ¬ replacedOrRepealed

def transitionalRegulationMayApplyNewActToPriorEntities (regulationDate : Nat)
    (priorActCreditUnionFederationOrConfederation : Prop) : Prop :=
  regulationDate < amalgamationDate ∧ priorActCreditUnionFederationOrConfederation

def transitionalRegulationEffectiveDate (publicationDate : Nat) (laterFixedDate : Option Nat) :
    Nat := max publicationDate (laterFixedDate.getD publicationDate)

def transitionalRegulationRetroactivityAvailable (published expresslyProvidesApplicationDate :
    Prop) (applicationDate : Nat) : Prop :=
  published ∧ expresslyProvidesApplicationDate ∧ earlyTransitionDate ≤ applicationDate

def consolidatedFundTransitionSpending (fiscalYear2001To2002 forActPurposes
    withinGovernmentDetermination : Prop) : Prop :=
  fiscalYear2001To2002 ∧ forActPurposes ∧ withinGovernmentDetermination

def authorityBearsGovernmentCosts (governmentAdministrationCosts annuallyDeterminedByGovernment :
    Prop) : Prop := governmentAdministrationCosts ∧ annuallyDeterminedByGovernment

inductive ActAdministrator where
  | authority | ministerOfFinance

def responsibleForAdministration : ActAdministrator → Prop
  | .authority | .ministerOfFinance => True

inductive ReplacementPurpose where
  | caissesEntraideEconomic | certainCaissesEntraideEconomic | societesEntraideEconomic
  | confederationPrivateAct1989 | other

def formerActReplaced (purpose : ReplacementPurpose) (withinOrdersUnder731 : Prop) : Prop :=
  withinOrdersUnder731 ∧
    match purpose with
    | .other => True
    | _ => False

end QuebecLaw.FinancialCooperatives.DesjardinsTransitionAndFinalProvisions

namespace QuebecLaw.Securities.OffencesFinesAndCivilActions

/-- The statute distinguishes invested sums from the separately allocated transaction amount. -/
inductive TradeAmountBasis where
  | invested (dollars : Nat)
  | allocated (dollars : Nat)

/-- Common enhanced bounds in whole dollars. The inequalities preserve the statutory fractions. -/
def enhancedFineWithinBounds (profit fine : Nat) (basis : TradeAmountBasis) : Prop :=
  5000 ≤ fine ∧ 2 * profit ≤ fine ∧
    match basis with
    | .invested amount =>
        amount ≤ 5 * fine ∧ (fine ≤ max 5000000 (4 * profit) ∨ 2 * fine ≤ amount)
    | .allocated amount =>
        amount ≤ fine ∧ fine ≤ max (max 5000000 (4 * profit)) amount

/-- Section 197. Models misrepresentation including omission and the distinct section 196 boundary. -/
def materialMisrepresentationOffence
    (outsideSection196 coveredContext misleadingMaterialInformation omittedMaterialFact : Prop)
    : Prop :=
  outsideSection196 ∧ coveredContext ∧ (misleadingMaterialInformation ∨ omittedMaterialFact)

/-- Section 199. Models the four prohibited statement classes using verified absence of exceptions. -/
def transactionRepresentationOffence
    (effectsSecuritiesTransaction unauthorizedResaleOrRepurchaseRepresentation
    unauthorizedRefundRepresentation unguaranteedFutureValueUndertaking
    unauthorizedListingRepresentation : Prop) : Prop :=
  effectsSecuritiesTransaction ∧ (unauthorizedResaleOrRepurchaseRepresentation ∨
    unauthorizedRefundRepresentation ∨ unguaranteedFutureValueUndertaking ∨
    unauthorizedListingRepresentation)

/-- Section 199. A written undertaking may qualify above the statutory threshold. -/
def writtenResaleRepurchaseOrRefundUndertakingPermitted
    (transactionDollars : Nat) (undertakingInWriting : Prop) : Prop :=
  50000 < transactionDollars ∧ undertakingInWriting

/-- Section 199.1. Models completed market misconduct and the attempt clause. -/
def securitiesMisconductOffence
    (engagesOrParticipates knowsOrOughtToKnow misleadingActivityOrArtificialPrice
    fraudOnAnyPerson attemptsCoveredOffence : Prop) : Prop :=
  (engagesOrParticipates ∧ knowsOrOughtToKnow ∧ (misleadingActivityOrArtificialPrice ∨
    fraudOnAnyPerson)) ∨ attemptsCoveredOffence

/-- Section 199.2. Models both branches for conduct involving a designated benchmark and attempts. -/
def benchmarkMisconductOffence
    (engagesOrParticipates knowsOrOughtToKnow designatedBenchmark falseOrMisleadingInput
    manipulationOfComputation attemptsCoveredOffence : Prop) : Prop :=
  (engagesOrParticipates ∧ knowsOrOughtToKnow ∧ designatedBenchmark ∧ (falseOrMisleadingInput ∨
    manipulationOfComputation)) ∨ attemptsCoveredOffence

/-- Section 200. Models the registration, influence and distinct advantage conditions. -/
def unregisteredInvestorInformationOffence
    (registeredDealerAdviserOrRepresentative gaveInvestorDecisionInfluencingInfo
    separateAdvantage : Prop) : Prop :=
  ¬ registeredDealerAdviserOrRepresentative ∧ gaveInvestorDecisionInfluencingInfo ∧
    separateAdvantage

/-- Section 202. Models ordinary minimum and maximum amounts in whole dollars. -/
def ordinaryFineWithinBounds
    (naturalPerson : Bool) (profitDollars fineDollars : Nat) : Prop :=
  max (if naturalPerson then 2000 else 3000) (2 * profitDollars) ≤ fineDollars ∧ fineDollars ≤
    max (if naturalPerson then 150000 else 200000) (4 * profitDollars)

/-- Section 203. Models the statutory equivalence for regulatory contraventions. -/
def regulationContraventionIsOffence
    (contravenesRegulationUnderAct : Prop) : Prop :=
  contravenesRegulationUnderAct

/-- Section 204. Models special statutory bounds using invested sums or allocated amounts, as applicable to the transaction. -/
def privilegedInformationFineWithinBounds
    (profit fine : Nat) (transactionBasis : TradeAmountBasis) : Prop :=
  enhancedFineWithinBounds profit fine transactionBasis

/-- Section 204.1. Models fine bounds for specified prospectus distribution and other offences. -/
def specialDisclosureFineWithinBounds
    (profit fine invested : Nat) : Prop :=
  enhancedFineWithinBounds profit fine (.invested invested)

/-- Section 205. Models shared liability of specified persons connected with a principal offender. -/
def samePenaltyAsPrincipalOffender
    (coveredRelationship authorizesOrPermitsOffence : Prop) : Prop :=
  coveredRelationship ∧ authorizesOrPermitsOffence

/-- Section 207. Models the statutory offence for conspiracy. -/
def conspiracyOffence
    (conspiresToCommitActOffence : Prop) : Prop :=
  conspiresToCommitActOffence

/-- Section 208. Models both secondary liability routes. -/
def participationLiability
    (aidsByActionOrOmission inducesByIncitationCounselOrOrder : Prop) : Prop :=
  aidsByActionOrOmission ∨ inducesByIncitationCounselOrOrder

/-- Section 208.1. Models availability of the statutory imprisonment cap regardless of the applicable fine. -/
def imprisonmentAvailable
    (listedContravention : Prop) : Prop :=
  listedContravention

/-- Section 209. Models the separate count for each day of a continuing offence. -/
def continuingOffenceCount
    (daysContinuing : Nat) (separateOffences : Nat) : Prop :=
  separateOffences = daysContinuing

/-- Section 210. Models the statutory power to prosecute. -/
def authorityMayInstitutePenalProceeding
    (offenceUnderAct : Prop) : Prop :=
  offenceUnderAct

/-- Section 210.1. Models the disposition of the fine. -/
def courtFineBelongsToAuthority
    (fineImposedByCourt authorityTookChargeOfProsecution : Prop) : Prop :=
  fineImposedByCourt ∧ authorityTookChargeOfProsecution

/-- Section 211. Models the limitation gate and its starting event. -/
def listedProceedingTimely
    (listedOffence withinFiveYearsOfOpeningInvestigation : Prop) : Prop :=
  listedOffence ∧ withinFiveYearsOfOpeningInvestigation

/-- Section 211. The secretary's certificate establishes the opening date absent contrary proof. -/
def openingDateEstablishedByCertificate (secretaryCertificate contraryEvidence : Prop) : Prop :=
  secretaryCertificate ∧ ¬ contraryEvidence

/-- Section 212. Models recovery application conditions and notice. -/
def investigationCostApplicationComplies
    (qualifyingConviction statementPrepared presentedToQuebecCourtJudge
    notifiedInterestedParties : Prop) (advanceDays : Nat) : Prop :=
  qualifyingConviction ∧ statementPrepared ∧ presentedToQuebecCourtJudge ∧
    notifiedInterestedParties ∧ 5 ≤ advanceDays

/-- Section 213. Models the statutory recognition gate for a warrant issued elsewhere in Canada. -/
def quebecJudgeMayEndorseOutsideWarrant
    (authenticityProved issuedByJudgeOfProvinceOrTerritory chargesSecuritiesViolationThere :
    Prop) : Prop :=
  authenticityProved ∧ issuedByJudgeOfProvinceOrTerritory ∧ chargesSecuritiesViolationThere

/-- Section 213.1. Models preservation of ordinary civil liability grounds. -/
def ordinaryCivilActionRemainsAvailable
    (ordinaryCivilLiabilityGroundsEstablished : Prop) : Prop :=
  ordinaryCivilLiabilityGroundsEstablished

/-- Section 214. Models the remedy election for subscription or acquisition without the required prospectus. -/
def maySeekRescissionOrPriceRevision
    (subscribedOrAcquired mandatoryProspectusAbsent : Prop) : Prop :=
  subscribedOrAcquired ∧ mandatoryProspectusAbsent

/-- Section 214. Where the complaint is nonreceipt of a prospectus the claimant had
a right to receive, damages may be sought only from a person required to send it. -/
def prospectusNonreceiptDamagesDefendantQualifies
    (personRequiredToSendUnderSection29 : Prop) : Prop :=
  personRequiredToSendUnderSection29

/-- Section 214.1. Models the restricted defendant class and covered securities. -/
def dealerDamagesClaimAvailableForMissingFundDocument
    (listedOrAlternativeSystemTradedMutualFund holderDidNotReceiveSection109_7Document
    dealerRequiredToSend : Prop) : Prop :=
  listedOrAlternativeSystemTradedMutualFund ∧ holderDidNotReceiveSection109_7Document ∧
    dealerRequiredToSend

/-- Section 215. Models the remedy election for disposal without the required circular. -/
def mayRescindBidDisposalOrRevisePrice
    (disposedInResponseToTakeoverOrIssuerBid requiredCircularAbsent : Prop) : Prop :=
  disposedInResponseToTakeoverOrIssuerBid ∧ requiredCircularAbsent

/-- Section 215.1. Models the removed transaction-reliance requirement for damages actions. -/
def transactionRelianceProofDispensedWith
    (damagesActionBasedOnAbsenceOrNonreceiptOfRequiredProspectusOrCircular : Prop) : Prop :=
  damagesActionBasedOnAbsenceOrNonreceiptOfRequiredProspectusOrCircular

end QuebecLaw.Securities.OffencesFinesAndCivilActions

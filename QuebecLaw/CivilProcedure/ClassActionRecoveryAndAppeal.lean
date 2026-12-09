namespace QuebecLaw.CivilProcedure

inductive ClassActionRepresentativeAwardSource where
  | fromCollectiveRecovery
  | beforeIndividualClaimsPaid

def article593RepresentativeAwardAvailable (_source : ClassActionRepresentativeAwardSource)
    (courtAwardsAuthorizedDisbursementsCostsOrFee : Bool) : Bool :=
  courtAwardsAuthorizedDisbursementsCostsOrFee

def article593ReviewOfCostsAndFeeRequirements
    (consideredClassInterests assessedReasonableness heardAssistanceFund consideredFundGuarantee :
      Bool) : Bool :=
  consideredClassInterests && assessedReasonableness && heardAssistanceFund &&
    consideredFundGuarantee

def article593CourtMaySetFee (feeChargedUnreasonable : Bool) : Bool :=
  feeChargedUnreasonable

inductive ForeignClassActionApplication where
  | homologateTransaction
  | recognizeJudgment

structure ForeignClassActionSafeguards where
  civilCodeRecognitionAndEnforcementRequirementsMet : Bool
  noticesInQuebecSufficient : Bool
  equivalentRequirementsForQuebecResidents : Bool
  quebecResidentsMayExerciseRightsInQuebec : Bool
  collectiveRecovery : Bool
  quebecCourtDeterminesThirdPartyRemittanceOfQuebecResidentsBalance : Bool

def article594ForeignClassActionSafeguards (_application : ForeignClassActionApplication)
    (facts : ForeignClassActionSafeguards) : Bool :=
  facts.civilCodeRecognitionAndEnforcementRequirementsMet && facts.noticesInQuebecSufficient &&
    facts.equivalentRequirementsForQuebecResidents && facts.quebecResidentsMayExerciseRightsInQuebec &&
    (!facts.collectiveRecovery ||
      facts.quebecCourtDeterminesThirdPartyRemittanceOfQuebecResidentsBalance)

def article595CollectiveRecoveryRequired (evidenceAllowsSufficientlyPreciseTotal : Bool) : Bool :=
  evidenceAllowsSufficientlyPreciseTotal

def article595AggregateAssessmentRequirements
    (independentOfIndividualIdentities independentOfExactIndividualClaims : Bool) : Bool :=
  independentOfIndividualIdentities && independentOfExactIndividualClaims

def article595CourtMayOrderDeposit
    (amountDetermined financialInstitutionDoesBusinessInQuebec : Bool) : Bool :=
  amountDetermined && financialInstitutionDoesBusinessInQuebec

def article595InterestAccruesToMembers (interestOnDepositedAmount : Bool) : Bool :=
  interestOnDepositedAmount

def article595CourtMayReduceTotal (orderedAdditionalReparation : Bool) : Bool :=
  orderedAdditionalReparation

def article595CourtMayOrderReparationInsteadOfMonetaryAward (appropriateToCircumstances : Bool) :
    Bool :=
  appropriateToCircumstances

def article595RepresentativeGivesExecutionInstructions (executionMeasuresNeeded : Bool) : Bool :=
  executionMeasuresNeeded

inductive CollectiveRecoveryProcessing where
  | individualLiquidation
  | distributionToEachMember

def article596JudgmentProcessingRequirements (_method : CollectiveRecoveryProcessing)
    (personDesignated instructionsOnProofAndProcedureGiven remunerationSet : Bool) : Bool :=
  personDesignated && instructionsOnProofAndProcedureGiven && remunerationSet

inductive CollectiveRecoveryBalanceDestination where
  | accessToJusticeFund
  | courtDispositionHavingRegardToMembersInterests
  deriving DecidableEq

def article596BalanceDestination (judgmentAgainstState : Bool) :
    CollectiveRecoveryBalanceDestination :=
  if judgmentAgainstState then .accessToJusticeFund
  else .courtDispositionHavingRegardToMembersInterests

def article597ThirdPartyRemittanceAppropriate (impracticable inappropriate tooCostly : Bool) :
    Bool :=
  impracticable || inappropriate || tooCostly

def article597RemittanceRequiredSteps
    (balanceDeterminedAfterCollocation thirdPersonDesignated partiesHeard assistanceFundHeard
      otherPersonsDeemedUsefulHeard : Bool) : Bool :=
  balanceDeterminedAfterCollocation && thirdPersonDesignated && partiesHeard &&
    assistanceFundHeard && otherPersonsDeemedUsefulHeard

structure CollectiveRecoveryAllocation where
  legalCostsPaid : Nat
  lawyerFeePaid : Nat
  representativeDisbursementsPaid : Nat
  remaining : Nat
  deriving DecidableEq

/-- Amounts use a common currency unit. Legal costs include notices and the
designated person's remuneration. Fee and disbursements are court-set amounts. -/
def article598AllocateRecoveredAmount (recovered legalCosts courtSetFee courtSetDisbursements :
    Nat) : CollectiveRecoveryAllocation :=
  let costsPaid := min recovered legalCosts
  let afterCosts := recovered - costsPaid
  let feePaid := min afterCosts courtSetFee
  let afterFee := afterCosts - feePaid
  let disbursementsPaid := min afterFee courtSetDisbursements
  ⟨costsPaid, feePaid, disbursementsPaid, afterFee - disbursementsPaid⟩

def article599IndividualRecoveryJudgmentAndNoticeRequirements
    (judgmentSpecifiesRemainingIssues noticeExplainsIssuesAndRequiredInformationAndDocuments
      noticeIncludesOtherCourtSpecifiedInformation : Bool) : Bool :=
  judgmentSpecifiesRemainingIssues && noticeExplainsIssuesAndRequiredInformationAndDocuments &&
    noticeIncludesOtherCourtSpecifiedInformation

def article599IndividualClaimFiledAsRequired
    (filedWithinOneYearOfNoticePublication filedInHearingDistrictOrCourtSpecifiedDistrict : Bool) :
    Bool :=
  filedWithinOneYearOfNoticePublication && filedInHearingDistrictOrCourtSpecifiedDistrict

inductive IndividualClaimDecider where
  | court
  | specialClerk (courtOrderedDetermination : Bool)

def article600IndividualClaimDeciderAuthorized : IndividualClaimDecider → Bool
  | .court => true
  | .specialClerk ordered => ordered

def article600SpecialProofOrProcedureMayApply (establishedByCourt : Bool) : Bool :=
  establishedByCourt

def article601PreliminaryExceptionAvailable
    (trialOfIndividualClaim previouslyBarredAgainstRepresentativeByClassActionTitle : Bool) :
    Bool :=
  trialOfIndividualClaim && previouslyBarredAgainstRepresentativeByClassActionTitle

def article602AppealAsOfRight (judgmentDisposesOfClassAction : Bool) : Bool :=
  judgmentDisposesOfClassAction

def article602MemberMaySeekSubstitution
    (isClassMember representativeDidNotAppealOrAppealDismissedAsImproperlyInitiated
      appliedToCourtOfAppealWithinStrictTwoMonthsOfJudgmentNotice : Bool) : Bool :=
  isClassMember && representativeDidNotAppealOrAppealDismissedAsImproperlyInitiated &&
    appliedToCourtOfAppealWithinStrictTwoMonthsOfJudgmentNotice

def article603AppealNoticeContentRequestComplete
    (appellantAskedCourtOfFirstInstanceToSetNoticeContentForMembers : Bool) : Bool :=
  appellantAskedCourtOfFirstInstanceToSetNoticeContentForMembers

inductive ClassActionAppealRemandPurpose where
  | collectiveRecovery
  | determinationOfIndividualClaims

def article604CourtOfAppealMayReturnRecord (_purpose : ClassActionAppealRemandPurpose)
    (representativesAppealGrantedInWholeOrPart : Bool) : Bool :=
  representativesAppealGrantedInWholeOrPart

end QuebecLaw.CivilProcedure

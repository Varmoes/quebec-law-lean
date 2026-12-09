namespace QuebecLaw.CivilProcedure

inductive SupportCollectionMeasure where
  | deductionNotice | paymentOrder | seizure

def article669_supportMeasureRemainsEffective
    (_measure : SupportCollectionMeasure) (underSupportPaymentAct : Prop)
    (_voluntaryDepositUsed : Prop) : Prop :=
  underSupportPaymentAct

def article669_voluntaryDepositNetOfSupportAmount (depositRequired supportDeductedPaidOrSeized : Nat) :
    Nat :=
  depositRequired - supportDeductedPaidOrSeized

def article670_thirdPersonBurden (contractualLinkSubstantiallyChangedOrEnded
    debtorUsedVoluntaryDeposit : Prop) : Prop :=
  contractualLinkSubstantiallyChangedOrEnded ∧ debtorUsedVoluntaryDeposit

def article670_damagesExposure (burdenTriggered provedDecisionUnrelatedToVoluntaryDeposit : Prop) :
    Prop :=
  burdenTriggered ∧ ¬ provedDecisionUnrelatedToVoluntaryDeposit

inductive HandoverProperty where
  | movable | immovable

def article671_handoverExecution (movableDelivered immovableSurrendered entitledPartyCanPossess
    judgmentProvidesAlternative alternativeSatisfied : Prop) (property : HandoverProperty) : Prop :=
  (¬ judgmentProvidesAlternative ∧ entitledPartyCanPossess ∧
    match property with
    | .movable => movableDelivered
    | .immovable => immovableSurrendered) ∨
    (judgmentProvidesAlternative ∧ alternativeSatisfied)

def article672_suretyshipJudgmentRequirements (liabilityAmountSpecified presentationTimeSpecified :
    Prop) : Prop :=
  liabilityAmountSpecified ∧ presentationTimeSpecified

inductive SecurityPresentation where
  | surety | substituteSecurity

def article673_noticeRequirements (filedWithCourtOffice presentsSuretyAndContactInformation
    statesIntentToFurnishSufficientSubstituteAndSpecifiesNature : Prop) :
    SecurityPresentation → Prop
  | .surety => filedWithCourtOffice ∧ presentsSuretyAndContactInformation
  | .substituteSecurity => filedWithCourtOffice ∧ statesIntentToFurnishSufficientSubstituteAndSpecifiesNature

def article673_suretyUndertakingRequirements
    (showsSolvency suppliesGuaranteeAndPropertyInformation producesTitles : Prop) : Prop :=
  showsSolvency ∧ suppliesGuaranteeAndPropertyInformation ∧ producesTitles

def article673_securityMayBeContested (doesNotMeetLegalRequirements insufficientAmountOrGuarantee :
    Prop) (_presentation : SecurityPresentation) : Prop :=
  doesNotMeetLegalRequirements ∨ insufficientAmountOrGuarantee

def article674_acceptedSuretyshipEffects (suretyAccepted agreementFiled survivesRevocationOrAppeal :
    Prop) : Prop :=
  suretyAccepted → agreementFiled ∧ survivesRevocationOrAppeal

def article675_renderingOfAccountExecution (accountAndSupportingDocumentsNotifiedToRequester
    withinJudgmentDeadline : Prop) : Prop :=
  accountAndSupportingDocumentsNotifiedToRequester ∧ withinJudgmentDeadline

def article675_postNotificationExaminationOrProductionAvailable (accountNotified
    factOrDocumentRelatesToAccount : Prop) : Prop :=
  accountNotified ∧ factOrDocumentRelatesToAccount

def article676_accountRequirements (generallyAcceptedStandards metCivilCodeAdministrationRules
    receivablesTreatedAsIncome preparationAndVerificationCostsTreatedAsExpenses
    legalCostsIncluded courtAllowsLegalCosts : Prop) : Prop :=
  generallyAcceptedStandards ∧ metCivilCodeAdministrationRules ∧ receivablesTreatedAsIncome ∧
    preparationAndVerificationCostsTreatedAsExpenses ∧ (legalCostsIncluded → courtAllowsLegalCosts)

def article677_accountDeemedAdmitted (fifteenDaysAfterNotificationElapsed timelyContestation : Prop) :
    Prop :=
  fifteenDaysAfterNotificationElapsed ∧ ¬ timelyContestation

def article677_balanceDueOnAdmission (accountDeemedAdmitted remainingBalanceExists : Prop) : Prop :=
  accountDeemedAdmitted ∧ remainingBalanceExists

def article677_balanceEnforcementPreservesRemainderContestation
    (obtainedOrExecutedBalanceJudgment mayContestRemainder : Prop) : Prop :=
  obtainedOrExecutedBalanceJudgment → mayContestRemainder

def article677_contestationRequirements (contested groundsAndJustificationFiled : Prop) : Prop :=
  contested → groundsAndJustificationFiled

def article677_challengeGroundsDeemedValid (challengeNotified tenDaysElapsed
    respondingGroundsAndJustificationFiledInTime : Prop) : Prop :=
  challengeNotified ∧ tenDaysElapsed ∧ ¬ respondingGroundsAndJustificationFiledInTime

def article677_trialAndJudgmentRequirements (groundsFiled partiesProceedToTrial
    contestationJudgmentRendersExactBalance : Prop) : Prop :=
  groundsFiled → partiesProceedToTrial ∧ contestationJudgmentRendersExactBalance

def article678_requesterMayPrepareAndSetDown (noVoluntaryExecution : Prop) : Prop :=
  noVoluntaryExecution

def article678_accountingPartyParticipation (requesterPreparedAndSetDown
    accountDebatedByAccountingParty mayCrossExamineWitnesses : Prop) : Prop :=
  requesterPreparedAndSetDown → ¬ accountDebatedByAccountingParty ∧ mayCrossExamineWitnesses

def article679_creditorMayUndertakeForcedExecution
    (judgmentCreditor debtorFailedToExecuteVoluntarily : Prop) : Prop :=
  judgmentCreditor ∧ debtorFailedToExecuteVoluntarily

inductive BailiffExecutionInstructionMeasure where
  | seizureAndDisposition | placingCreditorInPossession | eviction

def article680_executionInstructionsRequirements (_measure : BailiffExecutionInstructionMeasure)
    (givenToBailiff includesNecessaryExecutionInformation necessaryFundsSentWithInstructions : Prop) :
    Prop :=
  givenToBailiff ∧ includesNecessaryExecutionInformation ∧ necessaryFundsSentWithInstructions

structure ExecutionNoticeContent where
  conformsToMinisterialModel : Prop
  judgmentAndDateIdentified : Prop
  partiesAndBailiffContactInformationIncluded : Prop
  claimAmountIncluded : Prop
  partialExecutionDisclosedWhereApplicable : Prop
  measuresDescribed : Prop
  immovableDescriptionAndAddressWhereApplicable : Prop

def article681_executionNoticeRequirements (content : ExecutionNoticeContent)
    (filedWithClerk debtorServed creditorNotified : Prop) : Prop :=
  content.conformsToMinisterialModel ∧ content.judgmentAndDateIdentified ∧
    content.partiesAndBailiffContactInformationIncluded ∧ content.claimAmountIncluded ∧
    content.partialExecutionDisclosedWhereApplicable ∧ content.measuresDescribed ∧
    content.immovableDescriptionAndAddressWhereApplicable ∧
    filedWithClerk ∧ debtorServed ∧ creditorNotified

def article681_executionBeginsOnNoticeFiling (noticeFilingTime : Nat) : Nat := noticeFilingTime

def article682_singleNoticeRequirement (allMeasuresInOneNotice : Prop) : Prop :=
  allMeasuresInOneNotice

def article682_noticeAmendmentGround (newCreditorInstructions
    anotherCreditorExecutesAnotherJudgmentAgainstSameDebtor : Prop) : Prop :=
  newCreditorInstructions ∨ anotherCreditorExecutesAnotherJudgmentAgainstSameDebtor

def article682_joiningCreditorRequirements (anotherCreditorExecutesAnotherJudgmentAgainstSameDebtor
    joinsExistingProceedingsInOriginalDistrict sendsInstructionsToExecutingBailiff : Prop) : Prop :=
  anotherCreditorExecutesAnotherJudgmentAgainstSameDebtor →
    joinsExistingProceedingsInOriginalDistrict ∧ sendsInstructionsToExecutingBailiff

def article682_amendedNoticeRequirements (filedInEachConcernedRecord
    joiningCreditorAndClaimIdentifiedWhereApplicable describesAdditionalMeasuresWhereApplicable
    notifiedToDebtorAndInstructingCreditors : Prop) : Prop :=
  filedInEachConcernedRecord ∧ joiningCreditorAndClaimIdentifiedWhereApplicable ∧
    describesAdditionalMeasuresWhereApplicable ∧ notifiedToDebtorAndInstructingCreditors

def article683_participantDuties (notificationMade participant actsInGoodFaith
    cooperatesInProperExecution abstainsFromLikelyHindrance : Prop) : Prop :=
  (notificationMade ∧ participant) → actsInGoodFaith ∧ cooperatesInProperExecution ∧
    abstainsFromLikelyHindrance

def article684_debtorInformationRequirements (noticeServed givesIdentityIncludingBirthDate
    givesPatrimonialSituation listsQualifyingCreditors : Prop) : Prop :=
  noticeServed → givesIdentityIncludingBirthDate ∧ givesPatrimonialSituation ∧ listsQualifyingCreditors

def article684_courtMayOrderContactInformation (bailiffRequests personOfficerOrBodyHasRelevantContacts :
    Prop) : Prop :=
  bailiffRequests ∧ personOfficerOrBodyHasRelevantContacts

def article684_disclosureOrderEnforceable (validContactOrder professionalSecrecyRespected : Prop)
    (_otherwiseConfidentialByLaw : Prop) : Prop :=
  validContactOrder ∧ professionalSecrecyRespected

def article685_bailiffExecutionDuties (impartial informsParticipants notifiedDebtorAndGarnisheesOfRights
    explanationRequested explainedProcedureAndSeizableIncomeCalculation
    executesInstructionsMostAdvantageouslyForAllParties informsAndInvitesListedCreditors : Prop) : Prop :=
  impartial ∧ informsParticipants ∧ notifiedDebtorAndGarnisheesOfRights ∧
    (explanationRequested → explainedProcedureAndSeizableIncomeCalculation) ∧
    executesInstructionsMostAdvantageouslyForAllParties ∧ informsAndInvitesListedCreditors

inductive BailiffProtectedExecutionFunction where
  | eviction | propertyRemoval | seizureOfDebtorPropertyOrPassengerVehicle
  | judicialSaleAsRealizationMethod

def article685_bailiffLiabilityProtection (_function : BailiffProtectedExecutionFunction)
    (actingInAssignedFunction badFaith intentionalFault grossFault : Prop) : Prop :=
  actingInAssignedFunction ∧ ¬ badFaith ∧ ¬ intentionalFault ∧ ¬ grossFault

def article686_priorSpecialClerkAuthorizationRequired
    (coveredExecutionRequiresForcedEntry priorAuthorizationFromSpecialClerkOfExecutionDistrict :
      Prop) : Prop :=
  coveredExecutionRequiresForcedEntry → priorAuthorizationFromSpecialClerkOfExecutionDistrict

def article686_peaceOfficerAssistanceMayBeRequested
    (bailiffAnticipatesDifficulties : Prop) : Prop :=
  bailiffAnticipatesDifficulties

end QuebecLaw.CivilProcedure

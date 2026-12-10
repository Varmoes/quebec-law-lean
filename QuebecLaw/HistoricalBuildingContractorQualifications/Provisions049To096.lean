namespace QuebecLaw.HistoricalBuildingContractorQualifications.Provisions049To096

/-- Q-1, s. 44. -/
def falseDeclarationLicenceCancellationAvailable
    (verifiedHistoricalApplicability : Prop) (licenceIssuedOrRenewed onBasisOfHoldersFalseDeclarationOrDistortion : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (licenceIssuedOrRenewed ∧ onBasisOfHoldersFalseDeclarationOrDistortion)

/-- Q-1, s. 44.1. -/
def examCandidateRevisionRequestTimely
    (verifiedHistoricalApplicability : Prop) (underwentCoveredExamination requestSentByRegisteredLetter : Prop) (daysAfterRegisteredDecisionReceipt : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (underwentCoveredExamination ∧
    requestSentByRegisteredLetter ∧ daysAfterRegisteredDecisionReceipt ≤ 30)

/-- Q-1, s. 45. -/
def decisionRevisionRequestTimely
    (verifiedHistoricalApplicability : Prop) (interestedPerson decisionNotAppealed qualifyingRevisionGround registeredOrCertifiedApplication : Prop) (daysAfterRegisteredOrCertifiedReceipt : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (interestedPerson ∧
    decisionNotAppealed ∧ qualifyingRevisionGround ∧ registeredOrCertifiedApplication ∧ daysAfterRegisteredOrCertifiedReceipt ≤ 30)

/-- Q-1, s. 45.1. -/
def licenceDecisionPracticeRulemakingAvailable (verifiedHistoricalApplicability : Prop) (ruleForSection43Or44Or45 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ruleForSection43Or44Or45)

/-- Q-1, s. 46. -/
def boardDecisionAppealTimely
    (verifiedHistoricalApplicability : Prop) (interestedPerson requiredNoticeFiledAndServed : Prop) (daysSinceDecisionRendered : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (interestedPerson ∧ requiredNoticeFiledAndServed ∧ daysSinceDecisionRendered ≤ 30)

/-- Q-1, s. 47. -/
def appealCourtSubstitutionAvailable (verifiedHistoricalApplicability : Prop) (courtSittingInAppeal boardDecisionReferred : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (courtSittingInAppeal ∧ boardDecisionReferred)

/-- Q-1, s. 48. -/
def bankruptcyVoidsLicence (verifiedHistoricalApplicability : Prop) (licenceHolderBankrupt : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (licenceHolderBankrupt)

/-- Q-1, s. 49. -/
def historicBankruptcyClassification
    (verifiedHistoricalApplicability : Prop) (qualifyingReceivingOrder qualifyingAssignment corporateInsolvencyWindingUpOrder : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifyingReceivingOrder ∨ qualifyingAssignment ∨ corporateInsolvencyWindingUpOrder)

/-- Q-1, s. 52. -/
def bankruptcyOffenceLicenceBar
    (verifiedHistoricalApplicability : Prop) (imprisonmentSentenceForBankruptcyActOffence fiveYearsSinceSentenceExpired : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (imprisonmentSentenceForBankruptcyActOffence ∧ ¬ fiveYearsSinceSentenceExpired)

/-- Q-1, s. 53. -/
def ownerBuilderLicenceRequired
    (verifiedHistoricalApplicability : Prop) (ownerBuilderUndertakesConstruction licensedGeneralContractorExecutes anotherStatutoryException : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ownerBuilderUndertakesConstruction ∧
    ¬ licensedGeneralContractorExecutes ∧ ¬ anotherStatutoryException)

/-- Q-1, s. 54. -/
def ownerBuilderLicenceScopeSatisfied
    (verifiedHistoricalApplicability : Prop) (dutiesPaid otherIssuanceConditionsMet workWithinLicensedScope timeWithinWorkDuration : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (dutiesPaid ∧ otherIssuanceConditionsMet ∧ workWithinLicensedScope ∧ timeWithinWorkDuration)

/-- Q-1, s. 55. -/
def personalOwnerBuilderExemptionApplies
    (verifiedHistoricalApplicability : Prop) (individualPerformsAllOrSomeWork exclusivelyOwnOrFamilyDwelling otherOwnOrFamilyWorks notCoveredByPublicBuildingOrOccupationalSafetyActs : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (individualPerformsAllOrSomeWork ∧
    (exclusivelyOwnOrFamilyDwelling ∨ (otherOwnOrFamilyWorks ∧ notCoveredByPublicBuildingOrOccupationalSafetyActs)))

/-- Q-1, s. 56. -/
def additionalOwnerBuilderExemptionRulemakingAvailable (verifiedHistoricalApplicability : Prop) (caseOutsideSection55 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (caseOutsideSection55)

/-- Q-1, s. 57. -/
def ownerBuilderLicenceGeneralRequirementsApply (verifiedHistoricalApplicability : Prop) (section53Licence : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (section53Licence)

/-- Q-1, s. 58. -/
def licenceFeeRegulationAvailable (verifiedHistoricalApplicability : Prop) (issueOrRenewalDutiesOrInvestigationCosts : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (issueOrRenewalDutiesOrInvestigationCosts)

/-- Q-1, s. 58.1. -/
def occupationalQualificationRuleConsultationRequired
    (verifiedHistoricalApplicability : Prop) (regulationOnRequiredOccupationalSafetyKnowledgeOrExperience : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (regulationOnRequiredOccupationalSafetyKnowledgeOrExperience)

/-- Q-1, s. 59. -/
def boardRegulationSubmissionCompliant
    (verifiedHistoricalApplicability : Prop) (forwardedToMinister submittedToGovernmentForApproval : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (forwardedToMinister ∧ submittedToGovernmentForApproval)

/-- Q-1, s. 60. -/
def draftRegulationNoticeCompliant
    (verifiedHistoricalApplicability draftPublishedInGazetteBeforeApproval
      noticeSpecifiesObjectionWindow : Prop) (objectionWindowDays : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ draftPublishedInGazetteBeforeApproval ∧
    noticeSpecifiesObjectionWindow ∧ objectionWindowDays = 30

/-- Q-1, s. 61. -/
def regulationObjectionInquiryAvailable (verifiedHistoricalApplicability : Prop) (objectionFiledUnderSection60 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (objectionFiledUnderSection60)

/-- Q-1, s. 62. -/
def regulationApprovalStageReached
    (verifiedHistoricalApplicability : Prop) (objectionWindowExpired applicableInquiryRequired inquiryHeld : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((¬ applicableInquiryRequired ∧ objectionWindowExpired) ∨ (applicableInquiryRequired ∧ inquiryHeld))

/-- Q-1, s. 63. -/
def ordinaryLicenceRegulationInForce
    (verifiedHistoricalApplicability : Prop) (approvalNoticePublished applicableLaterDateReachedIfAny : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (approvalNoticePublished ∧ applicableLaterDateReachedIfAny)

/-- Q-1, s. 64. -/
def governmentIndependentRulemakingAvailable
    (verifiedHistoricalApplicability : Prop) (governmentConsideredPublicInterestDemandsAction : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (governmentConsideredPublicInterestDemandsAction)

/-- Q-1, s. 66. -/
def falseLicenceApplicationOffence (verifiedHistoricalApplicability : Prop) (falseDeclarationInLicenceApplication : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (falseDeclarationInLicenceApplication)

/-- Q-1, s. 67. -/
def unjustifiedWorkInterruptionOffence
    (verifiedHistoricalApplicability : Prop) (licenceHolder ceasedOrInterruptedWorkInProgress noLegitimateReason prejudiceToInterestedPersons : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (licenceHolder ∧
    ceasedOrInterruptedWorkInProgress ∧ noLegitimateReason ∧ prejudiceToInterestedPersons)

/-- Q-1, s. 68. -/
def defaultLicenceOffenceFineAllowed
    (verifiedHistoricalApplicability : Prop) (offenceUnder66Or67 noOtherPenalty : Prop) (individual repeatWithinTwoYears : Bool) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (offenceUnder66Or67 ∧
    noOtherPenalty ∧ (let maximum := if individual then 700 else 1400; if repeatWithinTwoYears then fineDollars = 2 * maximum else fineDollars ≤ maximum))

/-- Q-1, s. 69. -/
def unlicensedWorkFineWithinRange
    (verifiedHistoricalApplicability : Prop) (contraventionOf25Or53 : Prop) (individual : Bool) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (contraventionOf25Or53 ∧
    (if individual then 700 ≤ fineDollars ∧ fineDollars ≤ 1400 else 1400 ≤ fineDollars ∧ fineDollars ≤ 2800))

/-- Q-1, s. 70. -/
def accessoryOffenceLiability (verifiedHistoricalApplicability : Prop) (committedUnderlyingOffence aidedOrCounselled : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (committedUnderlyingOffence ∧ aidedOrCounselled)

/-- Q-1, s. 71. -/
def automaticLicenceCancellationApplies
    (verifiedHistoricalApplicability : Prop) (section36TransferContravention contraventionOf37To39 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (section36TransferContravention ∨ contraventionOf37To39)

/-- Q-1, s. 72.1. -/
def infractionTicketMayIssue (verifiedHistoricalApplicability : Prop) (coveredInspector committedStatutoryInfraction : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredInspector ∧ committedStatutoryInfraction)

/-- Q-1, s. 72.2. -/
def infractionTicketContentsCompliant
    (verifiedHistoricalApplicability : Prop) (infractionMinimumFineAndCostsStated paymentPlaceSpecified : Prop) (daysAllowed : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (infractionMinimumFineAndCostsStated ∧ paymentPlaceSpecified ∧ daysAllowed = 10)

/-- Q-1, s. 72.3. -/
def ticketPaymentDeemedGuiltyPlea (verifiedHistoricalApplicability : Prop) (paidRequiredAmount atIndicatedPlace withinPaymentPeriod : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (paidRequiredAmount ∧ atIndicatedPlace ∧ withinPaymentPeriod)

/-- Q-1, s. 72.4. -/
def ticketCostRegulationInForce
    (verifiedHistoricalApplicability : Prop) (daysFromGazettePublication : Nat) (applicableLaterDateReachedIfAny : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (10 ≤ daysFromGazettePublication ∧ applicableLaterDateReachedIfAny)

/-- Q-1, s. 73. -/
def licenceActPenalProceedingInitiatorAuthorized (verifiedHistoricalApplicability : Prop) (filedByBoardOrAuthorizedPerson : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (filedByBoardOrAuthorizedPerson)

/-- Q-1, s. 74. -/
def informantEvidenceBarApplies
    (verifiedHistoricalApplicability : Prop) (offeredToProveInvestigationOrProceedingFollowedInformation offeredToIdentifyInformant : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (offeredToProveInvestigationOrProceedingFollowedInformation ∨ offeredToIdentifyInformant)

/-- Q-1, s. 75. -/
def licenceDuesCivilRecoveryAvailable
    (verifiedHistoricalApplicability : Prop) (boardOrAuthorizedPerson competentCivilCourt dutiesPayableUnderActOrRegulations : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (boardOrAuthorizedPerson ∧ competentCivilCourt ∧ dutiesPayableUnderActOrRegulations)

/-- Q-1, s. 76. -/
def coveredTradeMembersTransitionalApplication
    (verifiedHistoricalApplicability : Prop) (requiredM3OrM4Membership statutoryDateOrEarlierProclamationReached : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requiredM3OrM4Membership ∧ statutoryDateOrEarlierProclamationReached)

/-- Q-1, s. 77. -/
def installationsLicenceExemptionRegulationAvailable
    (verifiedHistoricalApplicability : Prop) (outsideSection76 coveredElectricalOrPipingInstallationLicence : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (outsideSection76 ∧ coveredElectricalOrPipingInstallationLicence)

/-- Q-1, s. 78. -/
def tradeTransitionLicenceEligibility
    (verifiedHistoricalApplicability : Prop) (coveredContractorUnder76Or77 holdsElectricalOrPipingLicence becameSubjectToAct appliedAndPaidDuties : Prop) (section76Member memberDuesAndAssessmentProven : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredContractorUnder76Or77 ∧
    holdsElectricalOrPipingLicence ∧ becameSubjectToAct ∧ appliedAndPaidDuties ∧ (section76Member → memberDuesAndAssessmentProven))

/-- Q-1, s. 79. -/
def historicContractorReportingTransitionGate
    (verifiedHistoricalApplicability : Prop) (outside76And77 qualifyingMonthlyReportInTwelveMonthWindow onOfficeList writtenApplicationBefore1976May15 requisiteFeesPaid : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (outside76And77 ∧
    qualifyingMonthlyReportInTwelveMonthWindow ∧ onOfficeList ∧ writtenApplicationBefore1976May15 ∧ requisiteFeesPaid)

/-- Q-1, s. 80. -/
def historicalContractorSecurityGracePeriod
    (verifiedHistoricalApplicability : Prop) (securityObligationApplicableFrom1975November15 : Prop) (graceYears : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (securityObligationApplicableFrom1975November15 ∧ graceYears = 1)

/-- Q-1, s. 81. -/
def transitionEligibilityExcluded
    (verifiedHistoricalApplicability : Prop) (undischargedBankruptcyAtApplicableDate qualifyingConvictionInFiveYearWindow unsatisfiedConstructionDebtJudgment : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (undischargedBankruptcyAtApplicableDate ∨ qualifyingConvictionInFiveYearWindow ∨ unsatisfiedConstructionDebtJudgment)

/-- Q-1, s. 82. -/
def historicOwnerBuilderWorkLicenceException
    (verifiedHistoricalApplicability : Prop) (ownerBuilderWorkStartedBefore1975November15 completedWithinSixMonthsOfThatDate : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ownerBuilderWorkStartedBefore1975November15 ∧ completedWithinSixMonthsOfThatDate)

/-- Q-1, s. 83. -/
def historicalMinisterPortfolioFunctions
    (verifiedHistoricalApplicability : Prop) (ministerOfHousingAndConsumerProtectionOrVerifiedSuccessor : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerOfHousingAndConsumerProtectionOrVerifiedSuccessor)

end QuebecLaw.HistoricalBuildingContractorQualifications.Provisions049To096

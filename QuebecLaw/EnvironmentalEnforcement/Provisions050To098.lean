namespace QuebecLaw.EnvironmentalEnforcement.Provisions050To098

inductive SpecialClaimKind
  | executionNotice | administrativePenalty

def claimDesignationSection : SpecialClaimKind → Nat
  | .executionNotice => 17
  | .administrativePenalty => 22

inductive ReviewKind
  | executionNotice | administrativePenalty | buildingEnvironmentalPerformanceRating
  deriving DecidableEq

def reviewableKinds : List ReviewKind :=
  [.executionNotice, .administrativePenalty, .buildingEnvironmentalPerformanceRating]

inductive ExistingRegulation
  | inspectionAndInvestigationRates | soilTraceabilityFees

def deemedRegulationSection : ExistingRegulation → Nat
  | .inspectionAndInvestigationRates => 89
  | .soilTraceabilityFees => 90

/-- Section 60. The debtors under a shared notice are solidarily liable. -/
def debtorsUnderNoticeSolidarilyLiable (appliesToMultipleDebtors : Prop) : Prop :=
  appliesToMultipleDebtors

/-- Section 68. Agreement or payment has no acknowledgement effect for these proceedings. -/
def noAcknowledgementInPenaltyOrPenalProceeding
    (qualifyingPaymentAgreementOrFullOrPartialPayment : Prop) : Prop :=
  qualifyingPaymentAgreementOrFullOrPartialPayment

/-- Section 50. Attribution through proven acts of an agent, mandatary or employee, subject to diligence defence. -/
def offenceAttributedToParty
    (coveredPenalProceeding provedAgentMandataryOrEmployeeOffence dueDiligenceAndNecessaryPrecautionsProved : Prop) : Prop :=
  coveredPenalProceeding ∧ provedAgentMandataryOrEmployeeOffence ∧ ¬ dueDiligenceAndNecessaryPrecautionsProved

/-- Section 51. Presumption against directors or officers subject to diligence defence. -/
def directorOrOfficerPresumedResponsible
    (qualifyingEntityOffence directorOrOfficer dueDiligenceAndNecessaryPrecautionsProved : Prop) : Prop :=
  qualifyingEntityOffence ∧ directorOrOfficer ∧ ¬ dueDiligenceAndNecessaryPrecautionsProved

/-- Section 52. Presumption where professional knowingly produces false or misleading information for a required signed document. -/
def professionalPresumedToHaveProducedMisleadingDocument
    (professional knowinglyProducedFalseOrMisleadingInformation concernedActRequiresProfessionalSignature : Prop) : Prop :=
  professional ∧ knowinglyProducedFalseOrMisleadingInformation ∧ concernedActRequiresProfessionalSignature

/-- Section 53. Reasons required when minimum fine imposed despite aggravation. -/
def minimumFineRequiresReasons
    (aggravatingFactorPresent minimumFineImposed : Prop) : Prop :=
  aggravatingFactorPresent ∧ minimumFineImposed

/-- Section 54. Additional fine limited to financial benefit, on application with statement. -/
def additionalBenefitFineAllowed
    (prosecutorApplicationSubmittedWithStatement : Prop) (fine realizedBenefit : Nat) : Prop :=
  prosecutorApplicationSubmittedWithStatement ∧ fine ≤ realizedBenefit

/-- Section 55. Legal authority for authorized remedial orders on conviction. -/
def remedialOrderMayBeMade
    (foundGuiltyUnderActOrConcernedAct requestedOrderIsAuthorized : Prop) : Prop :=
  foundGuiltyUnderActOrConcernedAct ∧ requestedOrderIsAuthorized

/-- Section 56. Notice for applications under s. 55 para. 1 subparas. 5 and 6. -/
def remedialApplicationNoticeComplies
    (partiesBeforeJudge : Prop) (daysPriorNotice : Nat) : Prop :=
  partiesBeforeJudge ∨ 10 ≤ daysPriorNotice

/-- Section 57. Minister may carry out ordered act and recover costs. -/
def ministerMayImplementCourtOrderAtOffenderExpense
    (thingOrderedByCourt refusesOrNeglectsToComply : Prop) : Prop :=
  thingOrderedByCourt ∧ refusesOrNeglectsToComply

/-- Section 58. Evidence of assets and liabilities supports ability-to-pay assessment. -/
def judgeMayConsiderAbilityToPay
    (determinesAboveMinimumFineOrPaymentTime assetsAndLiabilitiesProved : Prop) : Prop :=
  determinesAboveMinimumFineOrPaymentTime ∧ assetsAndLiabilitiesProved

/-- Section 59. Later applicable deadline using either standard or extended period. -/
def penalProceedingTimely
    (withinFiveYearsFromOffence qualifyingExtendedCase withinTwoYearsFromDiscoveringInspectionOrInvestigationStart : Prop) : Prop :=
  withinFiveYearsFromOffence ∨ (qualifyingExtendedCase ∧ withinTwoYearsFromDiscoveringInspectionOrInvestigationStart)

/-- Section 60. Minister’s notice of claim and separate solidaristic effect for multiple debtors. -/
def debtClaimMayBeNotified
    (amountOwedUnderActOrConcernedAct : Prop) : Prop :=
  amountOwedUnderActOrConcernedAct

/-- Section 61. Designated person under s. 17 or 22 according to the claim type. -/
def specialClaimIssuerMatches
    (kind : SpecialClaimKind) (designatedUnderSection : Nat) : Prop :=
  designatedUnderSection = claimDesignationSection kind

/-- Section 62. Default interest from thirty-first day of notice under s. 61. -/
def ordinaryInterestAccrualBegins
    (contraryRuleApplies : Prop) (daysAfterNotification : Nat) : Prop :=
  ¬ contraryRuleApplies ∧ 31 ≤ daysAfterNotification

/-- Section 63. Core notice content requires amount, reasons and interest start. -/
def noticeOfClaimCoreContentsComply
    (amountStated reasonsStated interestStartStated : Prop) : Prop :=
  amountStated ∧ reasonsStated ∧ interestStartStated

/-- Section 64. Notice interrupts Civil Code recovery prescription. -/
def claimNoticeInterruptsPrescription
    (noticeOfClaimNotified : Prop) : Prop :=
  noticeOfClaimNotified

/-- Section 65. Thirty-day Administrative Tribunal challenge to ordinary notice of claim. -/
def ordinaryClaimContestTimely
    (claimUnderSection17Or22 broughtByDebtorBeforeTribunal : Prop) (daysAfterNotification : Nat) : Prop :=
  ¬ claimUnderSection17Or22 ∧ broughtByDebtorBeforeTribunal ∧ daysAfterNotification ≤ 30

/-- Section 66. Director/officer solidarity after default subject to diligence defence. -/
def directorOrOfficerSolidarilyLiable
    (legalPersonDefaulted personIsDirectorOrOfficer dueCareAndDiligenceEstablished : Prop) : Prop :=
  legalPersonDefaulted ∧ personIsDirectorOrOfficer ∧ ¬ dueCareAndDiligenceEstablished

/-- Section 67. Legal hypothec on movable and immovable debtor property. -/
def amountSecuredByLegalHypothec
    (amountOwing : Prop) : Prop :=
  amountOwing

/-- Section 68. Payment agreement permitted and separate statutory non-admission effect. -/
def repaymentAgreementAvailable
    (ministerAndDebtorAgree amountOwing : Prop) : Prop :=
  ministerAndDebtorAgree ∧ amountOwing

/-- Section 69. Certificate after default and applicable deadline, or on authorized early issue. -/
def recoveryCertificateMayIssue
    (notPaidInFullOrAgreementBreached applicablePeriodExpired ministerFindsAttemptToEvadePayment : Prop) : Prop :=
  notPaidInFullOrAgreementBreached ∧ (applicablePeriodExpired ∨ ministerFindsAttemptToEvadePayment)

/-- Section 70. Fiscal refund allocation interrupts prescription after certificate. -/
def taxRefundAllocationInterruptsRecoveryPrescription
    (recoveryCertificateIssued refundAllocatedUnderSection31 : Prop) : Prop :=
  recoveryCertificateIssued ∧ refundAllocatedUnderSection31

/-- Section 71. Filing confers effect of final judgment without appeal. -/
def decisionEnforceableOnFiling
    (finalDecisionAndMinisterCertificateFiledInCompetentCourt : Prop) : Prop :=
  finalDecisionAndMinisterCertificateFiledInCompetentCourt

/-- Section 72. Recovery charges under a ministerial regulation. -/
def incurredRecoveryChargePayable
    (ministerIncurredRecoveryCharge regulatoryCaseAndConditionsMet : Prop) : Prop :=
  ministerIncurredRecoveryCharge ∧ regulatoryCaseAndConditionsMet

/-- Section 73. Recovery powers delegable by agreement. -/
def recoveryPowerDelegable
    (agreementWithDepartmentOrPublicBody coveredRecoveryPower : Prop) : Prop :=
  agreementWithDepartmentOrPublicBody ∧ coveredRecoveryPower

/-- Section 74. Execution notice register trigger. -/
def executionNoticeBelongsInRegister
    (noticeSentUnderSection17SecondParagraph : Prop) : Prop :=
  noticeSentUnderSection17SecondParagraph

/-- Section 75. Monetary administrative penalty register trigger. -/
def administrativePenaltyBelongsInRegister
    (penaltyImposedUnderActOrConcernedAct : Prop) : Prop :=
  penaltyImposedUnderActOrConcernedAct

/-- Section 76. Conviction register trigger. -/
def guiltyFindingBelongsInRegister
    (guiltyFindingForCoveredOffence : Prop) : Prop :=
  guiltyFindingForCoveredOffence

/-- Section 77. Registers normally public and promptly published, subject to statutory exceptions. -/
def registerInformationPublic
    (entryInStatutoryRegister accessRestricted protectedSpeciesLocation : Prop) : Prop :=
  entryInStatutoryRegister ∧ ¬ accessRestricted ∧ ¬ protectedSpeciesLocation

/-- Section 78. Minister designates reviewers from a separate administrative unit. -/
def reviewBoardMemberEligible
    (ministerDesignated memberOfSeparateAdministrativeUnit : Prop) : Prop :=
  ministerDesignated ∧ memberOfSeparateAdministrativeUnit

/-- Section 79. Three statutory review categories. -/
def reviewBoardHandlesApplication
    (kind : ReviewKind) : Prop :=
  kind ∈ reviewableKinds

/-- Section 80. Ordinary decision on record after opportunity to make submissions. -/
def reviewMayBeDecidedOnRecord
    (applicantGivenOpportunityForObservationsAndDocuments differentProcedureNecessary : Prop) : Prop :=
  applicantGivenOpportunityForObservationsAndDocuments ∧ ¬ differentProcedureNecessary

/-- Section 81. Suspension of interest pending overdue review decision. -/
def reviewDelaySuspendsInterest
    (applicationConcernsAmountOwing applicableReviewTimeExceeded decisionNotYetRendered : Prop) : Prop :=
  applicationConcernsAmountOwing ∧ applicableReviewTimeExceeded ∧ decisionNotYetRendered

/-- Section 82. Reasoned written decision, notification and publication. -/
def reviewDecisionRequirementsMet
    (clearConciseWrittenReasons notifiedWithContestationRightsAndDeadline publishedOnWebsite : Prop) : Prop :=
  clearConciseWrittenReasons ∧ notifiedWithContestationRightsAndDeadline ∧ publishedOnWebsite

/-- Section 83. Review ordinarily does not suspend execution, except monetary decision. -/
def decisionRemainsExecutoryDuringReview
    (decisionConcernsAmountOwing : Prop) : Prop :=
  ¬ decisionConcernsAmountOwing

/-- Section 84. Review decision may be challenged within thirty days. -/
def reviewDecisionContestationTimely
    (broughtByConcernedPersonBeforeAdministrativeTribunal : Prop) (daysAfterNotification : Nat) : Prop :=
  broughtByConcernedPersonBeforeAdministrativeTribunal ∧ daysAfterNotification ≤ 30

/-- Section 85. Thirty-day filing period. -/
def administrativeTribunalProceedingTimely
    (daysAfterContestedDecisionNotification : Nat) : Prop :=
  daysAfterContestedDecisionNotification ≤ 30

/-- Section 86. Tribunal may address interest during contested proceeding. -/
def tribunalMayRuleOnInterest
    (tribunalDecidesNoticeOfClaim : Prop) : Prop :=
  tribunalDecidesNoticeOfClaim

/-- Section 87. Exception to default continued execution on urgent motion and qualifying grounds. -/
def tribunalMaySuspendExecution
    (urgentMotion urgencyOrRiskOfSeriousIrreparableHarm : Prop) : Prop :=
  urgentMotion ∧ urgencyOrRiskOfSeriousIrreparableHarm

/-- Section 88. Any person may intervene in a covered proceeding. -/
def interventionBeforeTribunalAvailable
    (proceedingUnderThisActBeforeAdministrativeTribunal : Prop) : Prop :=
  proceedingUnderThisActBeforeAdministrativeTribunal

/-- Section 89. Ministerial regulation may set qualifying costs. -/
def inspectionInvestigationCostRateMayBeSet
    (ministerialRegulation qualifyingInspectionOrInvestigationCosts : Prop) : Prop :=
  ministerialRegulation ∧ qualifyingInspectionOrInvestigationCosts

/-- Section 90. Ministerial authority for monitoring and control fees. -/
def controlMonitoringFeeMayBeSet
    (ministerialRegulation specifiedPayer qualifyingControlOrMonitoringCosts : Prop) : Prop :=
  ministerialRegulation ∧ specifiedPayer ∧ qualifyingControlOrMonitoringCosts

/-- Section 91. Qualifying costs included in civil or penal proceeding costs. -/
def inspectionInvestigationCostsIncludedInProceeding
    (civilOrPenalProceedingUnderActOrConcernedAct qualifyingInspectionOrInvestigationCosts : Prop) : Prop :=
  civilOrPenalProceedingUnderActOrConcernedAct ∧ qualifyingInspectionOrInvestigationCosts

/-- Section 92. Administrative evidentiary conditions for analysis certificates. -/
def analysisCertificateAdmissibleInLieuOfAffidavit
    (coveredProceeding analystSignedAtMinisterRequest personallyRecordedFactsAttested : Prop) : Prop :=
  coveredProceeding ∧ analystSignedAtMinisterRequest ∧ personallyRecordedFactsAttested

/-- Section 93. Preserves designated frameworks until replacement with adaptations. -/
def formerPenaltyFrameworkContinues
    (qualifyingFramework replacedForSection21 : Prop) : Prop :=
  qualifyingFramework ∧ ¬ replacedForSection21

/-- Section 94. Preserves capacity certificates issued under specified former laws. -/
def formerCapacityCertificateDeemedIssuedUnderAct
    (certificateUnderListedFormerProvision attestsCapacity : Prop) : Prop :=
  certificateUnderListedFormerProvision ∧ attestsCapacity

/-- Section 95. Continues listed pending inspections or investigations under this Act. -/
def pendingInspectionOrInvestigationContinues
    (initiatedUnderListedAct pendingOnMay12_2022 : Prop) : Prop :=
  initiatedUnderListedAct ∧ pendingOnMay12_2022

/-- Section 96. Continues listed pending claims or recoveries under this Act. -/
def pendingClaimOrRecoveryContinues
    (initiatedUnderListedAct pendingOnMay12_2022 : Prop) : Prop :=
  initiatedUnderListedAct ∧ pendingOnMay12_2022

/-- Section 97. Q-2 r. 47 deemed under s. 89 and Q-2 r. 28.01 under s. 90. -/
def formerRegulationDeemedUnderAct
    (regulation : ExistingRegulation) (enablingSection : Nat) : Prop :=
  enablingSection = deemedRegulationSection regulation

/-- Section 98. Administration assigned to environment minister. -/
def environmentMinisterResponsible
    (actorIsResponsibleEnvironmentMinister : Prop) : Prop :=
  actorIsResponsibleEnvironmentMinister

end QuebecLaw.EnvironmentalEnforcement.Provisions050To098

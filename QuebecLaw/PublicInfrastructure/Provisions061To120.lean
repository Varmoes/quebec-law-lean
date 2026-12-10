namespace QuebecLaw.PublicInfrastructure.Provisions061To120

/-- I-8.3, s. 54. -/
def acknowledgedDebtPaidTimely (daysFromTransfer : Nat) : Prop :=
  daysFromTransfer ≤ 180

/-- I-8.3, s. 55. -/
def transferNoteAmount (propertyValueExcludingReceivablesAndPayables : Nat) : Nat :=
  propertyValueExcludingReceivablesAndPayables

/-- I-8.3, s. 56. -/
def landStatementFilingAllowed (acquiredUnderSection53 civilCodeDescriptionIncluded : Prop) : Prop :=
  acquiredUnderSection53 ∧ civilCodeDescriptionIncluded

/-- I-8.3, s. 57. -/
def municipalPaymentAssumed
    (societeOwns qualifyingAnnualStatePayment currentlyCoveredCategory : Prop) : Prop :=
  societeOwns ∧ qualifyingAnnualStatePayment ∧ currentlyCoveredCategory

/-- I-8.3, s. 58. -/
def schoolTaxReplacementDue
    (societeOwns listedBodyUsesOrWillUse otherListedBodyWillUseAndTransferredUnder43 : Prop) : Prop :=
  societeOwns ∧ ¬ listedBodyUsesOrWillUse ∧ ¬ otherListedBodyWillUseAndTransferredUnder43

/-- I-8.3, s. 59. -/
def companiesActSectionExcluded (sectionNumber : Nat) : Prop :=
  sectionNumber = 142 ∨ (159 ≤ sectionNumber ∧
    sectionNumber ≤ 162) ∨ sectionNumber = 179 ∨ sectionNumber = 184 ∨ (188 ≤ sectionNumber ∧ sectionNumber ≤ 196)

/-- I-8.3, s. 60. -/
def boardHeadcountCompliant (members : Nat) (chairAndCEOIncluded : Prop) : Prop :=
  9 ≤ members ∧ members ≤ 11 ∧ chairAndCEOIncluded

/-- I-8.3, s. 61. -/
def boardAppointmentBarred
    (notQuebecDomiciled convictionListedWithinTenYears chargedWithListedOffence : Prop) : Prop :=
  notQuebecDomiciled ∨ convictionListedWithinTenYears ∨ chargedWithListedOffence

/-- I-8.3, s. 62. -/
def ordinaryBoardAppointmentCompliant
    (appointedByGovernment matchesBoardApprovedProfiles : Prop) : Prop :=
  appointedByGovernment ∧ matchesBoardApprovedProfiles

/-- I-8.3, s. 64. -/
def vicePresidentAppointmentTerm (years : Nat) : Prop :=
  years ≤ 5

/-- I-8.3, s. 65. -/
def vicePresidentTermsOfficial (setByGovernment : Prop) : Prop :=
  setByGovernment

/-- I-8.3, s. 66. -/
def actingCEODesignationAvailable
    (ceoAbsentOrUnable treasuryChairDesignatesVicePresident : Prop) : Prop :=
  ceoAbsentOrUnable ∧ treasuryChairDesignatesVicePresident

/-- I-8.3, s. 67. -/
def boardRemunerationOrdinaryRuleApplies (ceo employedByListedPublicBody : Prop) : Prop :=
  ¬ ceo ∧ ¬ employedByListedPublicBody

/-- I-8.3, s. 68. -/
def vicePresidentHoldsOver (termEnded replaced reappointed : Prop) : Prop :=
  termEnded ∧ ¬ replaced ∧ ¬ reappointed

/-- I-8.3, s. 69. -/
def boardMembershipCeases (qualificationLostDuringTerm : Prop) : Prop :=
  qualificationLostDuringTerm

/-- I-8.3, s. 70. -/
def vacancyFilledCompliantly (appointmentRulesFollowed : Prop) : Prop :=
  appointmentRulesFollowed

/-- I-8.3, s. 72. -/
def boardQuorum (members present : Nat) (chairOrCEOPresent : Prop) : Prop :=
  present ≤ members ∧ members < 2 * present ∧ chairOrCEOPresent

/-- I-8.3, s. 73. -/
def jointCommitteeComposition (boardMembers publicBodyRepresentatives : Prop) : Prop :=
  boardMembers ∧ publicBodyRepresentatives

/-- I-8.3, s. 74. -/
def committeeOversightSatisfied (boardEnsuresFunctionsProperlyExercised : Prop) : Prop :=
  boardEnsuresFunctionsProperlyExercised

/-- I-8.3, s. 75. -/
def boardMinutesAuthentic (approvedByBoard certifiedByAuthorizedSigner : Prop) : Prop :=
  approvedByBoard ∧ certifiedByAuthorizedSigner

/-- I-8.3, s. 76. -/
def documentSignatureValid (chairSigned ceoSigned authorizedStaffSigned : Prop) : Prop :=
  chairSigned ∨ ceoSigned ∨ authorizedStaffSigned

/-- I-8.3, s. 77. -/
def approvalClassBylawEffective
    (subjectToApproval governmentApproved effectiveDateReached : Prop) : Prop :=
  subjectToApproval ∧ governmentApproved ∧ effectiveDateReached

/-- I-8.3, s. 78. -/
def staffAppointmentCompliant (followsBylawStaffingPlan : Prop) : Prop :=
  followsBylawStaffingPlan

/-- I-8.3, s. 79. -/
def societeMustDefend (thirdPartySuit actWithinFunctions grossFault : Prop) : Prop :=
  thirdPartySuit ∧ actWithinFunctions ∧ ¬ grossFault

/-- I-8.3, s. 80. -/
def inheritedConflictRequiresDisposal (conflictingInterest receivedBySuccessionOrGift : Prop) : Prop :=
  conflictingInterest ∧ receivedBySuccessionOrGift

/-- I-8.3, s. 80.1. -/
def personnelClassListed (classNumber : Nat) : Prop :=
  1 ≤ classNumber ∧ classNumber ≤ 5

/-- I-8.3, s. 80.2. -/
def bargainingUnitLimitsSatisfied (classes associations agreements : Nat) : Prop :=
  classes ≤ 1 ∧ associations ≤ 1 ∧ agreements ≤ 1

/-- I-8.3, s. 80.3. -/
def labourTribunalPersonnelClassification
    (inclusionOrExclusionDispute statutoryPersonnelClass : Prop) : Prop :=
  inclusionOrExclusionDispute ∧ statutoryPersonnelClass

/-- I-8.3, s. 81. -/
def authorizedCapitalDollars : Nat :=
  300000 * 1000

/-- I-8.3, s. 82. -/
def financeMinisterSubscriptionAllowed (boardOffered governmentAuthorized : Prop) : Prop :=
  boardOffered ∧ governmentAuthorized

/-- I-8.3, s. 83. -/
def shareCertificatesIssuable (allottedToFinanceMinister parPaidFromConsolidatedFund : Prop) : Prop :=
  allottedToFinanceMinister ∧ parPaidFromConsolidatedFund

/-- I-8.3, s. 84. -/
def dividendDecisionAuthority (amountSetByGovernment : Prop) : Prop :=
  amountSetByGovernment

/-- I-8.3, s. 85. -/
def loanSinkingFundManagementAllowed
    (healthSocialServicesActivity fundsForLoanPrincipal financeManagesForRepayment : Prop) : Prop :=
  healthSocialServicesActivity ∧ fundsForLoanPrincipal ∧ financeManagesForRepayment

/-- I-8.3, s. 86. -/
def governmentGuaranteeAvailable
    (societeOrSubsidiary coveredObligation meetsGovernmentTerms : Prop) : Prop :=
  societeOrSubsidiary ∧ coveredObligation ∧ meetsGovernmentTerms

/-- I-8.3, s. 87. -/
def serviceTariffSubmissionSatisfied (submittedToTreasuryBoardForApproval : Prop) : Prop :=
  submittedToTreasuryBoardForApproval

/-- I-8.3, s. 88. -/
def activityFundingSourceListed (fees otherRemuneration otherReceipts : Prop) : Prop :=
  fees ∨ otherRemuneration ∨ otherReceipts

/-- I-8.3, s. 89. -/
def fiscalYearEnd (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- I-8.3, s. 90. -/
def annualFilingTimely (month day : Nat) : Prop :=
  month < 9 ∨ (month = 9 ∧ day ≤ 30)

/-- I-8.3, s. 91. -/
def assemblyTablingTimely
    (assemblySittingAtReceipt : Bool) (daysFromReceipt daysFromResumption : Nat) : Prop :=
  if assemblySittingAtReceipt then daysFromReceipt ≤ 15 else daysFromResumption ≤ 15

/-- I-8.3, s. 92. -/
def auditorGeneralAuditRequired (annualCycle governmentOrdersAudit : Prop) : Prop :=
  annualCycle ∨ governmentOrdersAudit

/-- I-8.3, s. 93. -/
def capitalBudgetAttachmentRequired (section453Estimates : Prop) : Prop :=
  section453Estimates

/-- I-8.3, s. 94. -/
def informationSupplyRequired (treasuryChairRequests concernsSocieteOrSubsidiary : Prop) : Prop :=
  treasuryChairRequests ∧ concernsSocieteOrSubsidiary

end QuebecLaw.PublicInfrastructure.Provisions061To120

namespace QuebecLaw.EnergyBoard.Provisions185To230

/-- Verify governing edition, commencement and case-specific applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 92. Carrier or distributor may review its own decision. -/
def carrierMayReviewDecision (c : Context) (electricityCarrierOrDistributor itsOwnDecision : Prop)
    : Prop :=
  c.sectionApplies "92" ∧ electricityCarrierOrDistributor ∧ itsOwnDecision

/-- Section 93. Deemed negative decision on expiration of allotted time. -/
def negativeDecisionDeemedForwarded (c : Context) (allottedTimeExpired failedToForwardDecision :
    Prop) : Prop :=
  c.sectionApplies "93" ∧ allottedTimeExpired ∧ failedToForwardDecision

/-- Section 94. Thirty-day complaint referral and discretionary late-examination grounds. -/
def complaintMayBeExamined (c : Context) (complainantDisagrees seriousAndValidReasonsForDelay
    noGraveInjury : Prop) (daysFromActualOrDeemedForwarding : Nat) : Prop :=
  c.sectionApplies "94" ∧ complainantDisagrees ∧ (daysFromActualOrDeemedForwarding ≤ 30 ∨
    (seriousAndValidReasonsForDelay ∧ noGraveInjury))

/-- Section 95. Written reasons and decision attachment if available. -/
def complaintSubmissionFormalitiesMet (c : Context) (writtenComplaint includesReasons
    decisionAttachedIfAny : Prop) : Prop :=
  c.sectionApplies "95" ∧ writtenComplaint ∧ includesReasons ∧ decisionAttachedIfAny

/-- Section 97. Fifteen-day forwarding and complainant access to file. -/
def internalComplaintFileForwardedOnTime (c : Context) (carrierOrDistributor sentFileToSecretary :
    Prop) (daysFromReceiptOfComplaintCopy : Nat) : Prop :=
  c.sectionApplies "97" ∧ carrierOrDistributor ∧ sentFileToSecretary ∧
    daysFromReceiptOfComplaintCopy ≤ 15

/-- Section 98. Review of application of rates and service conditions. -/
def complaintReviewScopeMet (c : Context) (reviewChecksApplicationOfRatesAndServiceConditions :
    Prop) : Prop :=
  c.sectionApplies "98" ∧ reviewChecksApplicationOfRatesAndServiceConditions

/-- Section 99. Discretionary refusal or cessation grounds including one-year rule and exceptions. -/
def regieMayDeclineComplaint (c : Context)
    (reasonableGroundsToBelieveUnfoundedVexatiousBadFaithOrNoUsefulPurpose
    moreThanOneYearFromKnowledge exceptionalCircumstances : Prop) : Prop :=
  c.sectionApplies "99" ∧ (reasonableGroundsToBelieveUnfoundedVexatiousBadFaithOrNoUsefulPurpose ∨
    (moreThanOneYearFromKnowledge ∧ ¬ exceptionalCircumstances))

/-- Section 100. Required information and attendance at summonsed meetings. -/
def informationAndAttendanceDutiesMet (c : Context) (requiredInformation suppliedInformation
    summoned attended : Prop) : Prop :=
  c.sectionApplies "100" ∧ (requiredInformation → suppliedInformation) ∧ (summoned → attended)

/-- Section 100.0.1. Conference call and post-conference mediation response deadlines. -/
def complaintConferenceCalledOnTime (c : Context) (subjectToSection99Compliance partiesCalled :
    Prop) (daysAfterInternalFileReceived : Nat) : Prop :=
  c.sectionApplies "100.0.1" ∧ subjectToSection99Compliance ∧ partiesCalled ∧
    daysAfterInternalFileReceived ≤ 15

/-- Section 100.1. Consent, 30-day initial suspension, and signed binding agreement. -/
def initialMediationSuspensionMet (c : Context) (bothPartiesAgree : Prop) (suspensionDays : Nat) :
    Prop :=
  c.sectionApplies "100.1" ∧ bothPartiesAgree ∧ suspensionDays ≤ 30

/-- Section 100.2. Mediation evidence inadmissible absent agreement of both parties. -/
def mediationEvidenceExcluded (c : Context) (mediationSessionStatementOrWriting
    bothPartiesConsentedToAdmission : Prop) : Prop :=
  c.sectionApplies "100.2" ∧ mediationSessionStatementOrWriting ∧ ¬
    bothPartiesConsentedToAdmission

/-- Section 100.3. Bar on access to mediation record and noncompellability of mediator. -/
def mediationRecordAccessBarApplies (c : Context) (mediationRecordDocument : Prop) : Prop :=
  c.sectionApplies "100.3" ∧ mediationRecordDocument

/-- Section 101. Valid complaint requires order for remedial measures on applicable rates or conditions. -/
def remedialOrderRequired (c : Context) (complaintValid : Prop) : Prop :=
  c.sectionApplies "101" ∧ complaintValid

/-- Section 102. Annual duty for covered parties, including Hydro-Québec despite H-5 s.16. -/
def annualDutyPayable (c : Context) (coveredDistributorOwnerOperatorOrCarrier : Prop) : Prop :=
  c.sectionApplies "102" ∧ coveredDistributorOwnerOperatorOrCarrier

/-- Section 103. Collection of prescribed examination fees. -/
def examinationFeeCollectible (c : Context) (coveredApplication prescribedFeeAndTerms : Prop) :
    Prop :=
  c.sectionApplies "103" ∧ coveredApplication ∧ prescribedFeeAndTerms

/-- Section 104. Paid examination fees, registration fees and duties form Régie revenue. -/
def paidAmountsFormRegieRevenue (c : Context) (paidExaminationFeeRegistrationFeeOrDuty : Prop) :
    Prop :=
  c.sectionApplies "104" ∧ paidExaminationFeeRegistrationFeeOrDuty

/-- Section 105. Deposit in bank or C-67.3 cooperative on collection. -/
def depositRequirementMet (c : Context) (dutyOrFee depositedAsCollected
    eligibleBankOrFinancialServicesCooperative : Prop) : Prop :=
  c.sectionApplies "105" ∧ dutyOrFee ∧ depositedAsCollected ∧
    eligibleBankOrFinancialServicesCooperative

/-- Section 105.1. Government may authorize Finance Minister advance out of Consolidated Revenue Fund. -/
def governmentMayAuthorizeAdvance (c : Context) (amountNecessaryForObjects termsDetermined
    consolidatedRevenueFund : Prop) : Prop :=
  c.sectionApplies "105.1" ∧ amountNecessaryForObjects ∧ termsDetermined ∧ consolidatedRevenueFund

/-- Section 107. No accumulated deficit and carry-over of surplus. -/
def budgetRequirementsMet (c : Context) (noAccumulatedDeficit carriedOverAnySurplus : Prop) : Prop
    :=
  c.sectionApplies "107" ∧ noAccumulatedDeficit ∧ carriedOverAnySurplus

/-- Section 108. Separate accounts for carrier and every distributor. -/
def separateAccountsMaintained (c : Context) (separateCarrierAndEachDistributorAccounts : Prop) :
    Prop :=
  c.sectionApplies "108" ∧ separateCarrierAndEachDistributorAccounts

/-- Section 109. Annual and Government-ordered Auditor General audits. -/
def auditorGeneralAuditRequired (c : Context) (annualAuditDue governmentOrderedAudit : Prop) :
    Prop :=
  c.sectionApplies "109" ∧ (annualAuditDue ∨ governmentOrderedAudit)

/-- Section 109.0.1. Competent committee hears chairman at least every four years. -/
def committeeHearingIntervalMet (c : Context)
    (competentCommitteeHearsChairOnAdministrativeManagement : Prop) (yearsBetweenHearings : Nat) :
    Prop :=
  c.sectionApplies "109.0.1" ∧ competentCommitteeHearsChairOnAdministrativeManagement ∧
    yearsBetweenHearings ≤ 4

/-- Section 109.1. Consider Government-indicated economic, social and environmental concerns. -/
def governmentConcernsMustBeConsidered (c : Context)
    (economicSocialOrEnvironmentalConcernsIndicatedByGovernment decisionUnderAct : Prop) : Prop :=
  c.sectionApplies "109.1" ∧ economicSocialOrEnvironmentalConcernsIndicatedByGovernment ∧
    decisionUnderAct

/-- Section 110. Ministerial directive on general policy or objectives. -/
def ministerMayIssuePolicyDirective (c : Context) (concerningRegieGeneralPolicyOrObjectives :
    Prop) : Prop :=
  c.sectionApplies "110" ∧ concerningRegieGeneralPolicyOrObjectives

/-- Section 111. Binding effect on Government approval and Assembly tabling deadline. -/
def policyDirectiveBinding (c : Context) (ministerialDirective governmentApproved : Prop) : Prop
    :=
  c.sectionApplies "111" ∧ ministerialDirective ∧ governmentApproved

/-- Section 112. Fifteen-percent cap on regulatory nonpayment penalties. -/
def governmentNonpaymentPenaltyWithinCap (c : Context) (coveredParagraph1NonpaymentPenalty : Prop)
    (amountDue penalty : Nat) : Prop :=
  c.sectionApplies "112" ∧ coveredParagraph1NonpaymentPenalty ∧ 100 * penalty ≤ 15 * amountDue

/-- Section 113. Special rules required on request where circumstances warrant. -/
def specialProceduralRulesRequired (c : Context) (interestedPersonRequested circumstancesWarrant :
    Prop) : Prop :=
  c.sectionApplies "113" ∧ interestedPersonRequested ∧ circumstancesWarrant

/-- Section 114. Regulation under a verified operative head and monthly capitalization for qualifying repayments. -/
def regieRegulatoryAuthorityApplies (c : Context) (regieRegulation verifiedOperativeHeadOfPower :
    Prop) : Prop :=
  c.sectionApplies "114" ∧ regieRegulation ∧ verifiedOperativeHeadOfPower

/-- Section 115. Government submission, except special procedure rules under s.113 para.3. -/
def governmentSubmissionRequired (c : Context) (regieRuleOrRegulation
    specialRulesUnderSection113Paragraph3 : Prop) : Prop :=
  c.sectionApplies "115" ∧ regieRuleOrRegulation ∧ ¬ specialRulesUnderSection113Paragraph3

/-- Section 116. Base and repeat-offence fine ranges. -/
def section116FineWithinBounds (c : Context) (coveredOffenceProved : Prop) (firstOffence : Bool)
    (fineDollars : Nat) : Prop :=
  c.sectionApplies "116" ∧ coveredOffenceProved ∧ (if firstOffence then 2000 ≤ fineDollars ∧
    fineDollars ≤ 4000 else 5000 ≤ fineDollars ∧ fineDollars ≤ 50000)

/-- Section 117. Base and repeat-offence fine ranges. -/
def section117FineWithinBounds (c : Context) (coveredOffenceProved : Prop) (firstOffence : Bool)
    (fineDollars : Nat) : Prop :=
  c.sectionApplies "117" ∧ coveredOffenceProved ∧ (if firstOffence then 1000 ≤ fineDollars ∧
    fineDollars ≤ 2000 else 2000 ≤ fineDollars ∧ fineDollars ≤ 5000)

/-- Section 97. The complainant may inspect the file and obtain a copy on payment. -/
def complaintFileCopyAvailable (c : Context) (complainant reproductionCostsPaid : Prop) : Prop :=
  c.sectionApplies "97" ∧ complainant ∧ reproductionCostsPaid

/-- Section 100.0.1. The written response gives reasons when declining mediation. -/
def mediationResponseOnTime (c : Context) (writtenResponse declinesMediation reasonsGiven : Prop)
    (daysAfterConference : Nat) : Prop :=
  c.sectionApplies "100.0.1" ∧ writtenResponse ∧
    (declinesMediation → reasonsGiven) ∧ daysAfterConference ≤ 15

def mediationAgreementBinding (c : Context) (written signedByMediatorAndBothParties : Prop) :
    Prop :=
  c.sectionApplies "100.1" ∧ written ∧ signedByMediatorAndBothParties

def mediatorDisclosureNotCompellable (c : Context) (mediationFunctionMaterial : Prop) : Prop :=
  c.sectionApplies "100.3" ∧ mediationFunctionMaterial

/-- Section 111. Verify approval or resumption as the applicable tabling trigger. -/
def approvedDirectiveTabledOnTime (c : Context) (governmentApproved : Prop)
    (daysFromApplicableTrigger : Nat) : Prop :=
  c.sectionApplies "111" ∧ governmentApproved ∧ daysFromApplicableTrigger ≤ 15

/-- Section 114. Interest on the qualifying sums is capitalized monthly. -/
def distributorRepaymentInterestRuleApplies (c : Context)
    (sumsToBeRepaid standToCreditOfClimateFund : Prop) : Prop :=
  c.sectionApplies "114" ∧ sumsToBeRepaid ∧ standToCreditOfClimateFund

end QuebecLaw.EnergyBoard.Provisions185To230

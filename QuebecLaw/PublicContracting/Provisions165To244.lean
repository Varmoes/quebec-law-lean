namespace QuebecLaw.PublicContracting.Provisions165To244

inductive Offender
  | naturalPerson | other

def lowerFineRange : Offender → Nat × Nat
  | .naturalPerson => (2500, 13000)
  | .other => (7500, 40000)

def higherFineRange : Offender → Nat × Nat
  | .naturalPerson => (5000, 30000)
  | .other => (15000, 100000)

def fineInRange (bounds : Nat × Nat) (amount : Nat) : Prop :=
  bounds.1 ≤ amount ∧ amount ≤ bounds.2

def referenceReplacementDestinations : List (String × String) :=
  [("C-11.5", "Schedule C, s. 43"), ("C-19", "29.9.2"), ("C-19", "573.3.2"),
    ("C-27.1", "14.7.2"), ("C-27.1", "938.2"), ("C-37.01", "114"), ("C-37.02", "107"),
    ("M-28", "11.5"), ("P-9.001", "2"), ("V-6.1", "207.1"), ("V-6.1", "358.5")]

/-- Section 25.0.5. Website publication within fifteen days of specified trigger. -/
def publicationDeadlineMet
    (triggerUnderDesignatedSections websitePublishesRequiredInformation : Prop) (elapsedDays : Nat) : Prop :=
  triggerUnderDesignatedSections ∧ websitePublishesRequiredInformation ∧ elapsedDays ≤ 15

/-- Section 25.1. Policies for compliance monitors’ selection and support. -/
def monitorPolicyWithinAuthority
    (setsDesignationConditionsOrSupportsCoherentFunctions : Prop) : Prop :=
  setsDesignationConditionsOrSupportsCoherentFunctions

/-- Section 26. Directives for management of listed public contracts. -/
def contractDirectiveWithinAuthority
    (relatesToPublicBodySupplyServiceOrConstructionManagement : Prop) : Prop :=
  relatesToPublicBodySupplyServiceOrConstructionManagement

/-- Section 27. Power to prescribe standard forms, documents and clauses. -/
def publicBodyModelDocumentsAvailable
    (bodySelectedByConseil standardFormDocumentOrClause : Prop) : Prop :=
  bodySelectedByConseil ∧ standardFormDocumentOrClause

/-- Section 27.1. Chair’s audit mandate for regulated bodies. -/
def chairMayAuditContracting
    (bodyGovernedByAct auditOfTenderingOrAwarding : Prop) : Prop :=
  bodyGovernedByAct ∧ auditOfTenderingOrAwarding

/-- Section 27.3. Duty to make requested audit materials available. -/
def auditedBodyMustProvideInformation
    (bodyUnderAudit chairRequestsInformationConsideredNecessary : Prop) : Prop :=
  bodyUnderAudit ∧ chairRequestsInformationConsideredNecessary

/-- Section 27.4. Corrective and follow-up measures after audit recommendations. -/
def conseilMayRequireAuditCorrection
    (chairProvidesAuditOpinionAndRecommendations : Prop) : Prop :=
  chairProvidesAuditOpinionAndRecommendations

/-- Section 27.5. Fine for false or misleading authorization or removal statement. -/
def falseAuthorizationStatementFine
    (offenceEstablished : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ fineInRange (higherFineRange actor) amount

/-- Section 27.6. Fine for false or misleading statement in tendering, award or performance. -/
def falseContractStatementFine
    (offenceEstablished : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ fineInRange (higherFineRange actor) amount

/-- Section 27.7. Fine for ineligible enterprise bidding or contracting, subject to permission. -/
def ineligibleEnterpriseBidOrContractFine
    (offenceEstablished section25_0_3Permission : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ ¬ section25_0_3Permission ∧ fineInRange (lowerFineRange actor) amount

/-- Section 27.8. Fine range for covered ineligible or unauthorized subcontracting. -/
def ineligibleSubcontractFine
    (offenceEstablished : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ fineInRange (lowerFineRange actor) amount

/-- Section 27.9. Fine for failure to provide required information under listed provisions. -/
def requiredInformationFailureFine
    (offenceEstablished : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ fineInRange (higherFineRange actor) amount

/-- Section 27.10. Fine for failure to update or notify under s. 21.40. -/
def updateOrChangeNotificationFailureFine
    (offenceEstablished : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ fineInRange (lowerFineRange actor) amount

/-- Section 27.10.0.1. Fine for proven obstruction or attempted obstruction of an audit. -/
def auditObstructionFine
    (offenceEstablished : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ fineInRange (higherFineRange actor) amount

/-- Section 27.10.1. Fine for covered pre-award influence attempt, except permitted post-closing evaluation communication. -/
def selectionInfluenceFine
    (offenceEstablished authorizedPostClosingEvaluationCommunication : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ ¬ authorizedPostClosingEvaluationCommunication ∧ fineInRange (higherFineRange actor) amount

/-- Section 27.10.2. Fixed fine range for unauthorized disclosure by selection committee member. -/
def selectionDisclosureFine
    (offenceEstablished : Prop) (amount : Nat) : Prop :=
  offenceEstablished ∧ fineInRange (5000, 30000) amount

/-- Section 27.11. Fine for false or misleading request including an amount not owed. -/
def falsePaymentRequestFine
    (offenceEstablished : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ fineInRange (higherFineRange actor) amount

/-- Section 27.12. Fine range for offence designated under s. 23 para. 15. -/
def regulatoryOffenceFine
    (offenceEstablished : Prop) (actor : Offender) (amount : Nat) : Prop :=
  offenceEstablished ∧ fineInRange (higherFineRange actor) amount

/-- Section 27.13. Aiding or inducing commission of a listed offence. -/
def accompliceLiabilityApplies
    (coveredUnderlyingOffence aidedOrInducedThroughQualifyingConduct : Prop) : Prop :=
  coveredUnderlyingOffence ∧ aidedOrInducedThroughQualifyingConduct

/-- Section 27.13.1. Attribution subject to due diligence and all necessary precautions. -/
def offenceAttributedToPrincipal
    (provedAgentMandataryOrEmployeeOffence dueDiligenceAndAllNecessaryPrecautionsEstablished : Prop) : Prop :=
  provedAgentMandataryOrEmployeeOffence ∧ ¬ dueDiligenceAndAllNecessaryPrecautionsEstablished

/-- Section 27.14. Doubles both fine bounds for subsequent offences. -/
def repeatFineInRange
    (base : Nat × Nat) (amount : Nat) : Prop :=
  fineInRange (2 * base.1, 2 * base.2) amount

/-- Section 27.14.1. Three years from awareness and seven-year outer limit. -/
def penalProceedingTimely
    (withinThreeYearsFromKnowledge withinSevenYearsFromOffence : Prop) : Prop :=
  withinThreeYearsFromKnowledge ∧ withinSevenYearsFromOffence

/-- Section 27.15. First listed failure generally permits monetary administrative penalty. -/
def ineligibleBidMayTriggerAdministrativePenalty
    (submittedBidOrEnteredCoveredContractOrSubcontract ineligibleOrLacksRequiredAuthorization section25_0_3Permission : Prop) : Prop :=
  submittedBidOrEnteredCoveredContractOrSubcontract ∧ ineligibleOrLacksRequiredAuthorization ∧ ¬ section25_0_3Permission

/-- Section 27.16. Monetary administrative penalty cap of $10,000. -/
def administrativePenaltyWithinStatutoryMaximum
    (amount : Nat) : Prop :=
  amount ≤ 10000

/-- Section 27.17. Regulation submitted to Government for approval with or without amendment. -/
def authorityRegulationRequiresGovernmentApproval
    (madeUnderPenaltySubdivision : Prop) : Prop :=
  madeUnderPenaltySubdivision

/-- Section 27.18. Continuing failure creates a new failure for each day. -/
def eachContinuingDayCountsAsFailure
    (penaltyEligibleFailure continuesOnLaterDay : Prop) : Prop :=
  penaltyEligibleFailure ∧ continuesOnLaterDay

/-- Section 27.19. Imposition authority of designated persons. -/
def designatedPersonMayImposePenalty
    (designatedByAuthorityPresidentAndCEO coveredPenalty : Prop) : Prop :=
  designatedByAuthorityPresidentAndCEO ∧ coveredPenalty

/-- Section 27.20. Notice may urge immediate measures for qualifying failure. -/
def noncomplianceNoticeMayIssue
    (coveredFailure : Prop) : Prop :=
  coveredFailure

/-- Section 27.21. Two-year administrative penalty prescription. -/
def administrativePenaltyWithinPrescription
    (withinTwoYearsFromFailure : Prop) : Prop :=
  withinTwoYearsFromFailure

/-- Section 27.22. Prevents overlap or stacking for same facts, day and provision. -/
def duplicatePenaltyBarApplies
    (sameEnterpriseProvisionDayAndFacts statementOfOffenceAlreadyServed duplicateAdministrativePenalty : Prop) : Prop :=
  sameEnterpriseProvisionDayAndFacts ∧ (statementOfOffenceAlreadyServed ∨ duplicateAdministrativePenalty)

/-- Section 27.23. Notification imposes administrative penalty. -/
def penaltyImposedByClaimNotice
    (notifiedNoticeOfClaim : Prop) : Prop :=
  notifiedNoticeOfClaim

/-- Section 27.24. Thirty-day written review and separate responsibility. -/
def reviewApplicationTimely
    (writtenApplicationToAuthority : Prop) (daysAfterNotice : Nat) : Prop :=
  writtenApplicationToAuthority ∧ daysAfterNotice ≤ 30

/-- Section 27.25. Opportunity to submit observations and documents before decision. -/
def reviewApplicantMustBeHeard
    (reviewApplicationPending : Prop) : Prop :=
  reviewApplicationPending

/-- Section 27.26. Clear written reasons, notice and procedure for contestation. -/
def reviewDecisionFormComplies
    (clearConciseWrittenWithReasons notifiedToApplicant statesTribunalRightAndDeadline : Prop) : Prop :=
  clearConciseWrittenWithReasons ∧ notifiedToApplicant ∧ statesTribunalRightAndDeadline

/-- Section 27.27. Sixty days after notice to contest confirmation. -/
def tribunalContestationTimely
    (enterpriseContestsConfirmingReviewDecision beforeAdministrativeTribunal : Prop) (daysAfterNotification : Nat) : Prop :=
  enterpriseContestsConfirmingReviewDecision ∧ beforeAdministrativeTribunal ∧ daysAfterNotification ≤ 60

/-- Section 27.28. Solidary responsibility for default subject to due care and diligence. -/
def directorOrOfficerSolidarilyLiable
    (enterpriseDefaulted directorOrOfficer provedDueCareAndDiligence : Prop) : Prop :=
  enterpriseDefaulted ∧ directorOrOfficer ∧ ¬ provedDueCareAndDiligence

/-- Section 27.29. Hypothec secures payment on debtor property. -/
def legalHypothecSecuresAdministrativePenalty
    (debtorUnderSubdivision monetaryAdministrativePenaltyOwing : Prop) : Prop :=
  debtorUnderSubdivision ∧ monetaryAdministrativePenaltyOwing

/-- Section 27.30. Debtor and Authority may enter payment agreement. -/
def paymentAgreementMayBeMade
    (debtorAndAuthorityAgree monetaryAdministrativePenaltyOwing : Prop) : Prop :=
  debtorAndAuthorityAgree ∧ monetaryAdministrativePenaltyOwing

/-- Section 27.31. Recovery certificate after relevant deadline or statutory early-issue exception. -/
def recoveryCertificateMayIssue
    (unpaidOrPaymentAgreementBreached timeLimitExpiredOrAuthorityFindsAttemptToEvadePayment : Prop) : Prop :=
  unpaidOrPaymentAgreementBreached ∧ timeLimitExpiredOrAuthorityFindsAttemptToEvadePayment

/-- Section 27.32. Tax refund setoff interrupts recovery prescription. -/
def refundApplicationInterruptsPrescription
    (certificateIssued ministerAppliedFiscalRefundUnderSection31 : Prop) : Prop :=
  certificateIssued ∧ ministerAppliedFiscalRefundUnderSection31

/-- Section 27.33. Filing gives final court judgment enforcement effect. -/
def penaltyEnforceableLikeFinalJudgment
    (recoveryCertificateAndFinalDecisionFiledAtCompetentCourt : Prop) : Prop :=
  recoveryCertificateAndFinalDecisionFiledAtCompetentCourt

/-- Section 27.34. Recovery charge where prescribed. -/
def debtorOwesRecoveryCharge
    (regulatoryCasesAndConditionsMet : Prop) : Prop :=
  regulatoryCasesAndConditionsMet

/-- Section 27.35. Agreement delegation of recovery power. -/
def recoveryPowerMayBeDelegated
    (agreementWithDepartmentOrOtherBody powerRelatesToRecoveryUnderActOrRegulations : Prop) : Prop :=
  agreementWithDepartmentOrOtherBody ∧ powerRelatesToRecoveryUnderActOrRegulations

/-- Section 27.36. Public on finality and withdrawal three years after entry. -/
def penaltyRegisterEntryPublic
    (decisionFinal stillWithinThreeYearsOfEntry : Prop) : Prop :=
  decisionFinal ∧ stillWithinThreeYearsOfEntry

/-- Section 52. All operative integrated reference destinations in s. 52. -/
def replacementReferenceApplies
    (chapter sectionNumber : String) (referenceToPublicAdministrationAct : Prop) : Prop :=
  (chapter, sectionNumber) ∈ referenceReplacementDestinations ∧ referenceToPublicAdministrationAct

/-- Section 53. Existing reference to A-6.01 contract regime read as corresponding current rule. -/
def referenceReadAsCorrespondingRule
    (coveredFormerReference correspondingRuleApplies contextIndicatesOtherwise : Prop) : Prop :=
  coveredFormerReference ∧ correspondingRuleApplies ∧ ¬ contextIndicatesOtherwise

/-- Section 54. Deeming and continuation of qualifying contract regulations and by-laws. -/
def formerContractRegulationContinues
    (belongsToEnumeratedCategories replacedOrRepealedByRegulation : Prop) : Prop :=
  belongsToEnumeratedCategories ∧ ¬ replacedOrRepealedByRegulation

/-- Section 55. Continues predecessor travel expense rules pending replacement. -/
def honorariumTravelRulesContinue
    (correspondingProvisionsUnderActReplaceRules : Prop) : Prop :=
  ¬ correspondingProvisionsUnderActReplaceRules

/-- Section 56. Deemed approval of designated SEAO system. -/
def seaoDeemedApproved
    (isSystemInOrder493_2004 : Prop) : Prop :=
  isSystemInOrder493_2004

/-- Section 57. Earlier rules govern a pre-October 2008 award procedure. -/
def formerAwardProcedureContinues
    (procedureBeganBeforeOctober1_2008 : Prop) : Prop :=
  procedureBeganBeforeOctober1_2008

/-- Section 58. Conflicting terms of contracts already in progress prevail. -/
def incompatibleExistingContractTermPrevails
    (contractInProgressOctober1_2008 incompatibleStatutoryProvision : Prop) : Prop :=
  contractInProgressOctober1_2008 ∧ incompatibleStatutoryProvision

/-- Section 58.1. Bans covered bidder information disclosure by public body before applicable trigger, subject to authorized partnership disclosure. -/
def publicBodyBidderInformationWithheld
    (beforePublicOpeningOrAwardWithoutOpening coveredEnterpriseCountOrIdentity partnershipIdentityDisclosureAuthorized : Prop) : Prop :=
  beforePublicOpeningOrAwardWithoutOpening ∧ coveredEnterpriseCountOrIdentity ∧ ¬ partnershipIdentityDisclosureAuthorized

/-- Section 59. Justice portfolio covers specified exceptions to Treasury Board chair’s general responsibility. -/
def justiceMinisterResponsibleForExceptedProvision
    (section21_48_29FirstParagraphOrSection24_3 : Prop) : Prop :=
  section21_48_29FirstParagraphOrSection24_3

end QuebecLaw.PublicContracting.Provisions165To244

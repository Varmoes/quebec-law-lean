import QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery

namespace QuebecLaw.TrustCompanies.RulemakingAndAdministrativePenalties


/-- Section 270. Independent Superior Court proceeding with procedural code and Authority security exemption. -/
def authorityMaySeekInjunction
    (matterConcernsCarryingOutAct applicationToSuperiorCourt : Prop) : Prop :=
  matterConcernsCarryingOutAct ∧ applicationToSuperiorCourt

/-- Section 271. Authority may intervene at own initiative without notice. -/
def authorityMayIntervene
    (relatesToTrustAct provisionOfCorporationsActApplicableToCompanyGovernedByTrustAct : Prop) : Prop :=
  relatesToTrustAct ∨ provisionOfCorporationsActApplicableToCompanyGovernedByTrustAct

/-- Section 272. Court cancellation or suspension application and ten-year limit. -/
def contractReliefAvailable
    (authorizedTrustCompanyContractContravenesAct servesCoContractingPartiesInterest interestPrevailsOverLegalSecurityOfAffectedPersons beforeOrAtEndOfTenthYear : Prop) : Prop :=
  authorizedTrustCompanyContractContravenesAct ∧ servesCoContractingPartiesInterest ∧ interestPrevailsOverLegalSecurityOfAffectedPersons ∧ beforeOrAtEndOfTenthYear

/-- Section 273. Document or information requirement for statutory applications. -/
def authorityMayRequireApplicationInformation
    (authorizedCompanyOrRegulatedCorporationOrApplicant usefulToAssessmentOfApplicationAuthorityOrMinisterMustRuleOn : Prop) : Prop :=
  authorizedCompanyOrRegulatedCorporationOrApplicant ∧ usefulToAssessmentOfApplicationAuthorityOrMinisterMustRuleOn

/-- Section 274. Exact rational minimum plus prior-year Québec income share of annual costs. -/
def annualAdministrationContribution
    (minimumContribution administrationCosts companyQuebecGrossIncome allCompaniesQuebecGrossIncome : Nat) (contributionNumerator contributionDenominator : Nat) : Prop :=
  0 < allCompaniesQuebecGrossIncome ∧ 0 < contributionDenominator ∧ companyQuebecGrossIncome ≤ allCompaniesQuebecGrossIncome ∧ contributionNumerator * allCompaniesQuebecGrossIncome = (minimumContribution * allCompaniesQuebecGrossIncome + administrationCosts * companyQuebecGrossIncome) * contributionDenominator

/-- Section 277. Authority regulates commercial and management practice standards for authorized companies. -/
def authorityMaySetTrustCompanyStandards
    (authorizedTrustCompanyStandard commercialOrManagementPractice regulation : Prop) : Prop :=
  authorizedTrustCompanyStandard ∧ commercialOrManagementPractice ∧ regulation

/-- Section 278. Ministerial approval or substitution and 30-day draft interval. -/
def regulationMakingCompliant
    (daysSinceDraftPublished : Nat) (authorityMade ministerApproved ministerMadeAfterAuthorityMissedTime draftAndRequiredNoticeInBulletin : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.ministerialDraftWaitingPeriodSatisfied daysSinceDraftPublished ∧ draftAndRequiredNoticeInBulletin ∧ ((authorityMade ∧ ministerApproved) ∨ ministerMadeAfterAuthorityMissedTime)

/-- Section 279. Government regulation prescribes fees for specified formalities. -/
def prescribedFormalityFee
    (formalityPrescribedByAuthorityOrMinisterRegulation feePrescribedByGovernmentRegulation : Prop) : Prop :=
  formalityPrescribedByAuthorityOrMinisterRegulation ∧ feePrescribedByGovernmentRegulation

/-- Section 280. Three eligibility routes for holding out or reserved words. -/
def eligibleTrustNameUser
    (authorizedTrustCompany regulatedCorporationSeekingAuthorization foreignCompanyAuthorizedThere exercisesQuebecRightsAndObligationsWithoutTrustActivities : Prop) : Prop :=
  authorizedTrustCompany ∨ regulatedCorporationSeekingAuthorization ∨ (foreignCompanyAuthorizedThere ∧ exercisesQuebecRightsAndObligationsWithoutTrustActivities)

/-- Section 281. Reporting and document failure grounds, including regulated-corporation shareholder disclosure. -/
def informationPenaltyGround
    (authorizedTrustCompany omittedIncompleteOrLateCoveredReportOrNotice regulatedCorporation shareholderStatementBreach coveredCompanyControllerGroupMemberOrAuditor requiredAuthorityInformationRefusedIncompleteOrLate : Prop) : Prop :=
   (authorizedTrustCompany ∧ omittedIncompleteOrLateCoveredReportOrNotice) ∨ (regulatedCorporation ∧ shareholderStatementBreach) ∨ (coveredCompanyControllerGroupMemberOrAuditor ∧ requiredAuthorityInformationRefusedIncompleteOrLate)

/-- Section 282. Company or regulated-corporation governance failure grounds, fixed $2,500. -/
def governancePenaltyGround
    (authorizedTrustCompany coveredCompanyUndertakingBreach missingRequiredPolicyOrEthicsRules absentRequiredComplaintsRegister missingRequiredBoardReport deficientUnauthorizedCommittees regulatedCorporation undertaking187Breach : Prop) : Prop :=
   (authorizedTrustCompany ∧ (coveredCompanyUndertakingBreach ∨ missingRequiredPolicyOrEthicsRules ∨ absentRequiredComplaintsRegister ∨ missingRequiredBoardReport ∨ deficientUnauthorizedCommittees)) ∨ (regulatedCorporation ∧ undertaking187Breach)

/-- Section 283. Prudential penalty grounds across both entity classes. -/
def prudentialPenaltyGround
    (authorizedTrustCompany unauthorizedHoldings insufficientIndependentDirectors missingOrUnqualifiedAuditor operationNoticeFailure regulatedCorporation insufficientQuebecResidentDirectors improperDebtOrSecurity unpaidShares : Prop) : Prop :=
   (authorizedTrustCompany ∧ (unauthorizedHoldings ∨ insufficientIndependentDirectors ∨ missingOrUnqualifiedAuditor ∨ operationNoticeFailure)) ∨ (regulatedCorporation ∧ (insufficientQuebecResidentDirectors ∨ improperDebtOrSecurity ∨ unpaidShares))

/-- Section 284. Order or decision noncompliance, $2,000 natural person and $10,000 otherwise. -/
def authorityDecisionPenalty
    (failedToComply : Bool) (kind : QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.SubjectKind) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.authorityOrderPenaltyAmount failedToComply kind = some (match kind with | .naturalPerson => 2000 | .other => 10000)

/-- Section 285. Separate failures by day during continued qualifying breach. -/
def continuingFailureCount
    (qualifies : Bool) (days totalFailures : Nat) : Prop :=
  totalFailures = QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.separateFailuresForContinuingNonCompliance qualifies days

/-- Section 286. Regulated penalties may vary by seriousness but are capped by section 284. -/
def regulatoryPenaltyWithinCap
    (kind : QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.SubjectKind) (amount : Nat) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.regulatoryPenaltyWithinCap kind amount

/-- Section 287. Discretionary noncompliance notice with immediate correction and penalty warning. -/
def nonComplianceNoticeComplies
    (divisionIFailure urgesImmediateRemedy mentionsPotentialPenalty : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.nonComplianceNoticeComplies divisionIFailure urgesImmediateRemedy mentionsPotentialPenalty

/-- Section 288. Two-year prescription from the failure. -/
def penaltyPrescribed
    (twoYearPeriodFromFailureExpired : Prop) : Prop :=
  twoYearPeriodFromFailureExpired

/-- Section 289. Bars penalty after prior same-provision, same-day, same-facts offence statement served on responsible party. -/
def barFromPriorOffenceStatement
    (servedOnResponsibleParty sameProvision sameDay sameFacts : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.penaltyBarredByPriorStatementOfOffence servedOnResponsibleParty sameProvision sameDay sameFacts

/-- Section 290. Notice of claim imposition and required contents and warnings. -/
def noticeOfClaimValid
    (notified statesAmount reasons interestStart reviewRightAndTime tribunalRightAndTime recoveryProcedure warnsAuthorizationConsequences penalProceedingsApplicable warnsPenalProceedings : Prop) : Prop :=
  notified ∧ QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.noticeOfClaimCoreContentsComply statesAmount reasons interestStart reviewRightAndTime tribunalRightAndTime recoveryProcedure ∧ warnsAuthorizationConsequences ∧ (penalProceedingsApplicable → warnsPenalProceedings)

/-- Section 291. Written review by responsible party within 30 days of notification. -/
def reviewApplicationTimely
    (daysAfterNotice : Nat) (responsibleParty appliedInWriting : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.reviewApplicationTimely daysAfterNotice responsibleParty appliedInWriting

/-- Section 292. Prompt review, opportunity to supplement, decision on record or necessary alternative. -/
def reviewProcessComplies
    (prompt opportunityForObservationsAndDocuments onRecord otherProcedureDeemedNecessary : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.reviewProcessComplies prompt opportunityForObservationsAndDocuments onRecord otherProcedureDeemedNecessary

/-- Section 293. Written reasoned decision with notice and contestation information. -/
def reviewDecisionComplies
    (writtenClearConciseReasons notifiedApplicant statesTribunalRightAndDeadline : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.reviewDecisionComplies writtenClearConciseReasons notifiedApplicant statesTribunalRightAndDeadline

/-- Section 294. Sixty-day deadline for responsible party after penalty-confirming review decision. -/
def tribunalContestationTimely
    (daysAfterReviewDecisionNotice : Nat) (reviewConfirmedPenalty responsiblePartyContests : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.tribunalContestationTimely daysAfterReviewDecisionNotice reviewConfirmedPenalty responsiblePartyContests

/-- Section 295. Solidary liability on default, subject to due care and diligence defense. -/
def directorOrOfficerSolidarilyLiable
    (paymentDefault directorOrOfficer provedDueCareAndDiligence : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.directorOrOfficerSolidarilyLiable paymentDefault directorOrOfficer provedDueCareAndDiligence

/-- Section 296. Legal hypothec on debtor movable and immovable property. -/
def paymentSecuredByLegalHypothec
    (responsiblePartyMustPay solidarilyLiableOfficerOrDirector debtorMovableOrImmovableProperty : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.penaltySecuredByLegalHypothec responsiblePartyMustPay solidarilyLiableOfficerOrDirector debtorMovableOrImmovableProperty

/-- Section 297. Payment agreement and no deemed admission for another administrative penalty. -/
def paymentAgreementAvailable
    (betweenDebtorAndAuthority penaltyOwing : Prop) : Prop :=
  betweenDebtorAndAuthority ∧ penaltyOwing

/-- Section 298. Recovery routes at procedural expiry or 30 days from final confirmation, plus early evasion ground. -/
def recoveryCertificateMayIssue
    (route : QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.RecoveryRoute) (unpaidOrPaymentAgreementBreached applicableDeadlineExpired authorityBelievesEvadingPayment : Prop) (daysFromFinalTribunalConfirmation : Nat) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.recoveryCertificateMayIssue route unpaidOrPaymentAgreementBreached applicableDeadlineExpired authorityBelievesEvadingPayment daysFromFinalTribunalConfirmation

/-- Section 299. Tax refund withholding after recovery certificate, interrupting Civil Code prescription. -/
def refundMayBeWithheld
    (recoveryCertificateIssued refundOwedByRevenueMinister conformsToSection31TaxAdministrationAct : Prop) : Prop :=
  QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.refundMayBeWithheld recoveryCertificateIssued refundOwedByRevenueMinister conformsToSection31TaxAdministrationAct

/-- Section 270. The Authority cannot be required to provide security. -/
def injunctionSecurityExempt (authorityApplicantUnder270 : Prop) : Prop :=
  authorityApplicantUnder270

/-- Section 272. Court discretion to order solidary director payment. -/
def directorPaymentOrderAvailable (qualifyingContract director party authorized facilitated : Prop) :
    Prop :=
  qualifyingContract ∧ director ∧ (party ∨ authorized ∨ facilitated)

/-- Section 278. Dates use chronological YYYYMMDD encoding. -/
abbrev regulationCommencement := QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.regulationCommencement

def gazettePrevailsOnDiscrepancy (publishedTextsDiffer : Prop) : Prop :=
  publishedTextsDiffer

/-- Section 280. Article 1266 applies to “fiducie” and “trust”. -/
def prohibitedHoldingOutOrName (eligibleUser holdingOut usesFideicommis usesFiducieOrTrust
    article1266Permits : Prop) : Prop :=
  ¬ eligibleUser ∧
    (holdingOut ∨ usesFideicommis ∨ (usesFiducieOrTrust ∧ ¬ article1266Permits))

/-- Sections 281–283. Dollar amounts attached to the established grounds. -/
abbrev informationPenaltyDollars := QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.informationPenaltyAmount

def governancePenaltyDollars : Nat := 2500

def prudentialPenaltyDollars : QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.SubjectKind → Nat
  | .naturalPerson => 1000
  | .other => 5000

/-- Section 290. Interest starts on day 31 at the statutory tax rate unless altered. -/
abbrev defaultInterestStartDay := QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.defaultInterestStartDayAfterNotice

/-- Section 291. Reviewers are designated but administratively separate. -/
abbrev designatedReviewerIndependent := QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.designatedReviewerIndependent

/-- Section 293. Deadline measured from the applicable start or allowance. -/
abbrev reviewDelaySuspendsInterest := QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.reviewDelaySuspendsInterest

/-- Section 294. Confirming or quashing are the only merits dispositions. -/
abbrev TribunalDisposition := QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.TribunalDisposition

/-- Section 297. Agreement or payment does not establish an admission in another penalty case. -/
abbrev paymentEstablishesAdmission := QuebecLaw.DepositProtection.RulemakingAndPenaltyRecovery.agreementOrPaymentConstitutesAcknowledgementForAnotherAdministrativePenalty

/-- Section 298. The certificate identifies the debtor and the amount. -/
def certificateContents (statesDebtorName statesDebtorAddress statesDebtAmount : Prop) :
    Prop :=
  statesDebtorName ∧ statesDebtorAddress ∧ statesDebtAmount

/-- Section 299. Actual withholding interrupts prescription. -/
def withholdingInterruptsPrescription (refundWithheldUnder299 : Prop) : Prop :=
  refundWithheldUnder299

end QuebecLaw.TrustCompanies.RulemakingAndAdministrativePenalties

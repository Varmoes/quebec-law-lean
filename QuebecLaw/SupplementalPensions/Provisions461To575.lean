import Std

namespace QuebecLaw.SupplementalPensions.Provisions461To575

/-- R-15.1, s. 230.0.0.1. Models the conjunctive applicability conditions. -/
def insolventEmployerSubdivisionScope (verifiedApplicableVersion : Prop)
    (chapterXPlan withdrawalAmendmentOrTermination specifiedInsolvencyEvent timingRequirementsMet affectedBenefitsNotFullyFunded noSection228Exemption assetsUnlikelyRecovered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chapterXPlan ∧ withdrawalAmendmentOrTermination ∧ specifiedInsolvencyEvent ∧ timingRequirementsMet ∧ affectedBenefitsNotFullyFunded ∧ noSection228Exemption ∧ assetsUnlikelyRecovered)

/-- R-15.1, s. 230.0.0.3. Models the gateways and three payment routes. -/
def affectedPensionPaymentChoice (verifiedApplicableVersion : Prop)
    (affectedByWithdrawalOrTermination inPaymentOnEventDate reducedForInsufficientAssets choseInsurerOrSection98TransferOrAgencyPension : Prop) : Prop :=
  verifiedApplicableVersion ∧ (affectedByWithdrawalOrTermination ∧ inPaymentOnEventDate ∧ reducedForInsufficientAssets ∧ choseInsurerOrSection98TransferOrAgencyPension)

/-- R-15.1, s. 230.0.0.4. Models assumption of powers and corresponding displacement. -/
def agencyAssumesCommitteePowers (verifiedApplicableVersion : Prop)
    (choseAgencyPension correspondingSection218Assets agencyExercisesPowers formerHolderDisqualifiedToSameExtent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (choseAgencyPension ∧ correspondingSection218Assets → agencyExercisesPowers ∧ formerHolderDisqualifiedToSameExtent)

/-- R-15.1, s. 230.0.0.5. Models the restriction on membership for administered assets. -/
def membershipOfAgencyAdministeredAssets (verifiedApplicableVersion : Prop)
    (personUnderSection230point0point0point4 consideredMemberForAssets : Prop) : Prop :=
  verifiedApplicableVersion ∧ (consideredMemberForAssets → personUnderSection230point0point0point4)

/-- R-15.1, s. 230.0.0.6. Models default expense allocation. -/
def administeredPartBearsExpenses (verifiedApplicableVersion : Prop)
    (agencyElectsToPay coveredExpensesBorneByAdministeredPart : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ agencyElectsToPay → coveredExpensesBorneByAdministeredPart)

/-- R-15.1, s. 230.0.0.7. Models gates for agency amendments improving benefits. -/
def agencyBenefitImprovementAmendment (verifiedApplicableVersion : Prop)
    (coveredMembersOrBeneficiaries compliesWithPrescribedTerms improvesBenefits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredMembersOrBeneficiaries ∧ compliesWithPrescribedTerms ∧ improvesBenefits)

/-- R-15.1, s. 230.0.0.8. Models exclusion of section 243 contestation for specified decisions. -/
def trusteeDecisionContestExclusion (verifiedApplicableVersion : Prop)
    (agencyActsAsTrusteeOrUnderSubdivision section243Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agencyActsAsTrusteeOrUnderSubdivision → ¬ section243Applies)

/-- R-15.1, s. 230.0.0.9. Models the deadline by the end of the tenth following fiscal year. -/
def agencyInsurerGuaranteeDeadline (verifiedApplicableVersion : Prop)
    (insurerGuaranteeObtained : Prop) (firstFiscalYear guaranteeFiscalYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (insurerGuaranteeObtained ∧ guaranteeFiscalYear ≤ firstFiscalYear + 10)

/-- R-15.1, s. 230.0.0.10. Models the discretionary reduction gate. -/
def agencyMayReducePensions (verifiedApplicableVersion : Prop)
    (insufficientAssetsForPensionsGuaranteesOrExpenses : Prop) : Prop :=
  verifiedApplicableVersion ∧ (insufficientAssetsForPensionsGuaranteesOrExpenses)

/-- R-15.1, s. 230.0.0.11. Models the scope of the delegated regulatory power. -/
def governmentSubdivisionRegulatoryPower (verifiedApplicableVersion : Prop)
    (regulationRequiredForSubdivision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regulationRequiredForSubdivision)

/-- R-15.1, s. 230.1. Models nonnegative excess of verified asset value over liability value. -/
def terminationSurplus (verifiedApplicableVersion : Prop)
    (assets liabilities surplus : Nat) : Prop :=
  verifiedApplicableVersion ∧ (surplus = assets - liabilities)

/-- R-15.1, s. 230.2. Models concurrent proportional allocation if surplus cannot cover both recorded amounts, before rounding. -/
def prorateInsufficientSurplus (verifiedApplicableVersion : Prop)
    (surplus recordedEmployer recordedMembers employerAllocated memberAllocated : Nat) : Prop :=
  verifiedApplicableVersion ∧ (surplus < recordedEmployer + recordedMembers ∧ employerAllocated + memberAllocated = surplus ∧ employerAllocated * recordedMembers = memberAllocated * recordedEmployer)

/-- R-15.1, s. 236. Models the principal transfer route for eligible benefits. -/
def terminationBenefitTransfer (verifiedApplicableVersion : Prop)
    (affectedMember eligibleNonSection237Benefit deathBeforeTransferException transferUnderSection98 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (affectedMember ∧ eligibleNonSection237Benefit ∧ ¬ deathBeforeTransferException → transferUnderSection98)

/-- R-15.1, s. 237. Models the default insured guarantee and named statutory exclusions. -/
def guaranteeVestedPensionUponWithdrawalOrTermination (verifiedApplicableVersion : Prop)
    (affectedMemberOrBeneficiary inPaymentOrSuspended excludedSection67point2Or90point1 vested guaranteedByInsurer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (affectedMemberOrBeneficiary ∧ inPaymentOrSuspended ∧ ¬ excludedSection67point2Or90point1 ∧ vested → guaranteedByInsurer)

/-- R-15.1, s. 238. Models mandatory transfer after the three years following the section 207.2 deadline. -/
def unclaimedTerminationAmountsTransfer (verifiedApplicableVersion : Prop)
    (amountUnclaimed periodExpired paidToRevenueMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountUnclaimed ∧ periodExpired → paidToRevenueMinister)

/-- R-15.1, s. 238.1. Models consequence for recovery out of plan assets. -/
def lateAssertionLosesPlanAssetClaim (verifiedApplicableVersion : Prop)
    (lateClaim section238Exception paymentFromPlanAssetsAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (lateClaim ∧ ¬ section238Exception → ¬ paymentFromPlanAssetsAvailable)

/-- R-15.1, s. 239. Models inclusion of guaranteed benefit values for settlement. -/
def includeInsurerGuaranteedBenefitsInAssets (verifiedApplicableVersion : Prop)
    (uninsuredPlan containsInsurerGuaranteedBenefits qualifyingTerminationOrWithdrawal guaranteedValueIncludedForSettlement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (uninsuredPlan ∧ containsInsurerGuaranteedBenefits ∧ qualifyingTerminationOrWithdrawal → guaranteedValueIncludedForSettlement)

/-- R-15.1, s. 240. Models gates and maximum additional insurance out of the excess. -/
def reallocateGuaranteedBenefitExcess (verifiedApplicableVersion : Prop)
    (section239Scenario committeeRequested solvencyUnimpaired : Prop) (originalInsuredValue statutoryInsuredValue coverageOfPreviouslyUninsured : Nat) : Prop :=
  verifiedApplicableVersion ∧ (section239Scenario ∧ committeeRequested ∧ solvencyUnimpaired ∧ statutoryInsuredValue < originalInsuredValue ∧ coverageOfPreviouslyUninsured ≤ originalInsuredValue - statutoryInsuredValue)

/-- R-15.1, s. 240.2. Models the threshold for retaining membership solely to share surplus. -/
def formerMemberIncludedForSurplus (verifiedApplicableVersion : Prop)
    (rightsSatisfiedBeforeTermination : Prop) (yearsBeforeTermination : Nat) : Prop :=
  verifiedApplicableVersion ∧ (rightsSatisfiedBeforeTermination ∧ yearsBeforeTermination ≤ 3)

/-- R-15.1, s. 240.3. Models the discretionary exemption gateway. -/
def agencyMayGrantTerminationExemption (verifiedApplicableVersion : Prop)
    (terminatedOrWithdrawalPlan agencyConsidersBestInterests specifiedConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (terminatedOrWithdrawalPlan ∧ agencyConsidersBestInterests ∧ specifiedConditionsMet)

/-- R-15.1, s. 240.4. Models the effect of a remedial order. -/
def documentRemediationExtendsResponseTime (verifiedApplicableVersion : Prop)
    (nonconformingChapterDocument agencyOrdersRemediation responseTimeExtended : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nonconformingChapterDocument ∧ agencyOrdersRemediation → responseTimeExtended)

/-- R-15.1, s. 243. Models the ordinary contestation route and deadline from sending. -/
def ordinaryAgencyContestDeadline (verifiedApplicableVersion : Prop)
    (personConcerned decisionOrOrder contestedAtAdministrativeTribunal : Prop) (elapsedDaysAfterSending : Nat) : Prop :=
  verifiedApplicableVersion ∧ (personConcerned ∧ decisionOrOrder ∧ contestedAtAdministrativeTribunal ∧ elapsedDaysAfterSending ≤ 30)

/-- R-15.1, s. 244. Models the operative document-related power in paragraph 1 of the first paragraph. -/
def documentRegulatoryAuthority (verifiedApplicableVersion : Prop)
    (setsFormContentConditionsOrProductionForRequiredDocument : Prop) : Prop :=
  verifiedApplicableVersion ∧ (setsFormContentConditionsOrProductionForRequiredDocument)

/-- R-15.1, s. 245. Models the agency’s supervisory function. -/
def agencyOverseesLawfulAdministration (verifiedApplicableVersion : Prop)
    (ensuresPlansLawfullyAdministeredAndOperated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ensuresPlansLawfullyAdministeredAndOperated)

/-- R-15.1, s. 246. Models the statutory instruction power in paragraph 2. -/
def generalOrSpecificAdministrationInstructions (verifiedApplicableVersion : Prop)
    (instructionsConcernAdministrationOfAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (instructionsConcernAdministrationOfAct)

/-- R-15.1, s. 247. Models time, role and premises limits for inspection. -/
def inspectionEntryScope (verifiedApplicableVersion : Prop)
    (appointedInspector reasonableTime listedPlanActorKeepsPlanDocumentsThere : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appointedInspector ∧ reasonableTime ∧ listedPlanActorKeepsPlanDocumentsThere)

/-- R-15.1, s. 247.1. Models the authorized departure gate. -/
def agencyInvestmentLimitsDeparture (verifiedApplicableVersion : Prop)
    (eligibleRegulatoryLimit authorizationGranted prescribedConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleRegulatoryLimit ∧ authorizationGranted ∧ prescribedConditionsMet)

/-- R-15.1, s. 248. Models the class of addressees and need for an applicable remedial ground. -/
def remedialOrderAuthority (verifiedApplicableVersion : Prop)
    (specifiedPlanActor verifiedRemedialGround : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specifiedPlanActor ∧ verifiedRemedialGround)

/-- R-15.1, s. 249. Models authority for agreements with verified public or international counterparts. -/
def governmentalAgreementAuthority (verifiedApplicableVersion : Prop)
    (ministerOrAgency authorizedCounterparty servesApplicableAct agreementAccordingToLaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerOrAgency ∧ authorizedCounterparty ∧ servesApplicableAct ∧ agreementAccordingToLaw)

/-- R-15.1, s. 252. Models the newspaper route for required notice. -/
def publishAgencyNoticeInLocalDaily (verifiedApplicableVersion : Prop)
    (qualifyingNotice dailyNewspaperCirculatedInStatutoryLocality : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingNotice ∧ dailyNewspaperCirculatedInStatutoryLocality)

/-- R-15.1, s. 253. Models the website bulletin duty and contents. -/
def publishAgencyBulletin (verifiedApplicableVersion : Prop)
    (periodicWebsitePosting includesActivitiesAndGeneralInstructions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (periodicWebsitePosting ∧ includesActivitiesAndGeneralInstructions)

/-- R-15.1, s. 254. Models conditions for postponement and court referral. -/
def courtReferralForInterpretation (verifiedApplicableVersion : Prop)
    (interpretationProblemForPendingDecision promptSolutionInPartiesInterest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interpretationProblemForPendingDecision ∧ promptSolutionInPartiesInterest)

/-- R-15.1, s. 255. Models jurisdiction and subject-matter gate for agency injunction applications. -/
def agencyMaySeekInjunction (verifiedApplicableVersion : Prop)
    (matterWithinAct appliedToSuperiorCourtJudge : Prop) : Prop :=
  verifiedApplicableVersion ∧ (matterWithinAct ∧ appliedToSuperiorCourtJudge)

/-- R-15.1, s. 256. Models the scope of agency intervention on its own initiative without notice. -/
def agencyCivilArbitrationIntervention (verifiedApplicableVersion : Prop)
    (civilActionOrArbitrationRelatedToAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (civilActionOrArbitrationRelatedToAct)

/-- R-15.1, s. 256.1. Models intervention timing and notification. -/
def agencyAdministrativeTribunalIntervention (verifiedApplicableVersion : Prop)
    (relatedProceeding byEndOfHearing noticeToEachPartyAndTribunal : Prop) : Prop :=
  verifiedApplicableVersion ∧ (relatedProceeding ∧ byEndOfHearing ∧ noticeToEachPartyAndTribunal)

/-- R-15.1, s. 257. Models ordinary fine range for a verified section 257 offence. -/
def ordinaryFineRangeForSection257 (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (500 ≤ fineDollars ∧ fineDollars ≤ 25000)

/-- R-15.1, s. 258. Models ordinary fine ceiling for a verified section 258 offence. -/
def ordinaryFineCeilingForSection258 (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (fineDollars ≤ 2000)

/-- R-15.1, s. 259. Models fine multiplier for verified corporate offences under sections 257–258. -/
def corporateFineMultiplier (verifiedApplicableVersion : Prop)
    (ordinaryFine corporateFine : Nat) : Prop :=
  verifiedApplicableVersion ∧ (corporateFine = 3 * ordinaryFine)

/-- R-15.1, s. 260. Models the incitement pathway. -/
def incitesPensionOffence (verifiedApplicableVersion : Prop)
    (incitedThroughEncouragementAdviceOrOrders coveredOffenceCommitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (incitedThroughEncouragementAdviceOrOrders ∧ coveredOffenceCommitted)

/-- R-15.1, s. 261. Models aiding and knowledge requirement. -/
def aidsPensionOffence (verifiedApplicableVersion : Prop)
    (aidedByActOrOmission offenceUnder257Or258 knewOrShouldHaveKnownProbableResult : Prop) : Prop :=
  verifiedApplicableVersion ∧ (aidedByActOrOmission ∧ offenceUnder257Or258 ∧ knewOrShouldHaveKnownProbableResult)

/-- R-15.1, s. 262. Models doubling on subsequent offence. -/
def repeatOffenceMultiplier (verifiedApplicableVersion : Prop)
    (firstOffenceAmount subsequentAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (subsequentAmount = 2 * firstOffenceAmount)

/-- R-15.1, s. 263. Models required fine-setting considerations. -/
def courtFineFactors (verifiedApplicableVersion : Prop)
    (prejudiceConsidered benefitsIfAnyConsidered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prejudiceConsidered ∧ benefitsIfAnyConsidered)

/-- R-15.1, s. 264. Models protections in the first enumerated category. -/
def protectFundContributionsAndInterest (verifiedApplicableVersion : Prop)
    (paidOrPayableFundOrInsurerContributionWithInterest statutoryException assignable seizable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidOrPayableFundOrInsurerContributionWithInterest ∧ ¬ statutoryException → ¬ assignable ∧ ¬ seizable)

/-- R-15.1, s. 266. Models status of authorized external administrators. -/
def otherActAdministratorDeeming (verifiedApplicableVersion : Prop)
    (authorizedUnderAnotherAct toAdministerGovernedPlan deemedPensionCommittee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedUnderAnotherAct ∧ toAdministerGovernedPlan → deemedPensionCommittee)

/-- R-15.1, s. 282. Models repeal limited to prior agency approval under other legislation. -/
def removeOtherActApprovalRequirement (verifiedApplicableVersion : Prop)
    (priorApprovalRequirementForPlanAmendmentOrCoveredTransfer appliesThatRequirement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (priorApprovalRequirementForPlanAmendmentOrCoveredTransfer → ¬ appliesThatRequirement)

/-- R-15.1, s. 283. Models the express replacement of R-17 by R-15.1. -/
def historicalChapterReplacement (verifiedApplicableVersion : Prop)
    (replacementR17ByR15point1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (replacementR17ByR15point1)

/-- R-15.1, s. 284. Models continuity of historical decisions and registrations. -/
def legacyRegistrationContinuity (verifiedApplicableVersion : Prop)
    (validRegistrationCertificateOrOtherDecisionUnderR17 remainsValid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (validRegistrationCertificateOrOtherDecisionUnderR17 → remainsValid)

/-- R-15.1, s. 285. Models continued effect of historical reciprocal agreements. -/
def legacyReciprocalAgreementContinuity (verifiedApplicableVersion : Prop)
    (agreementUnderR17Section74 laterAmendedReplacedOrRepealed remainsEffective : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementUnderR17Section74 ∧ ¬ laterAmendedReplacedOrRepealed → remainsEffective)

/-- R-15.1, s. 286. Models savings for matters pending on 31 December 1989. -/
def pending1989MattersHistoricalLaw (verifiedApplicableVersion : Prop)
    (pendingBeforeAgencyAtEndOf1989 listedAmendmentException section311point1Override appliesR17 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pendingBeforeAgencyAtEndOf1989 ∧ ¬ listedAmendmentException ∧ ¬ section311point1Override → appliesR17)

/-- R-15.1, s. 286.1. Models version preservation in verified review transition cases. -/
def historicalReviewVersionSaving (verifiedApplicableVersion : Prop)
    (verified1993Or2000TransitionCase savedToR17 otherOverride priorApplicableVersionUsed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verified1993Or2000TransitionCase ∧ ¬ savedToR17 ∧ ¬ otherOverride → priorApplicableVersionUsed)

/-- R-15.1, s. 287. Models procedural savings for offences under R-17. -/
def historicalOffenceProceedings (verifiedApplicableVersion : Prop)
    (allegedOffenceAgainstR17 proceedingsUnderR17 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (allegedOffenceAgainstR17 → proceedingsUnderR17)

/-- R-15.1, s. 288. Models default coverage of service credited before 1990. -/
def pre1990CreditedServiceApplication (verifiedApplicableVersion : Prop)
    (creditedBefore1990 exceptionUnderChapter appliesAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (creditedBefore1990 ∧ ¬ exceptionUnderChapter → appliesAct)

/-- R-15.1, s. 288.0.1. Models historical orders deemed regulations. -/
def ordersDeemedRegulations (verifiedApplicableVersion : Prop)
    (madeByGovernmentUnderPreDecember5Of2000Section2 deemedRegulation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (madeByGovernmentUnderPreDecember5Of2000Section2 → deemedRegulation)

/-- R-15.1, s. 288.0.2. Models the complete set of prior-registration gate categories. -/
def preDecember2000PlanSection2point1Gate (verifiedApplicableVersion : Prop)
    (priorRegistration writtenApplication planAdjustedIfNeeded notifiedAllAndReceivedConsent feesFullyPaid registrationRevoked : Prop) : Prop :=
  verifiedApplicableVersion ∧ (priorRegistration ∧ writtenApplication ∧ planAdjustedIfNeeded ∧ notifiedAllAndReceivedConsent ∧ feesFullyPaid ∧ registrationRevoked)

/-- R-15.1, s. 288.1. Models the transition for legacy surplus provisions. -/
def legacySurplusProvisionUsesNewBalance (verifiedApplicableVersion : Prop)
    (definedBenefitPlan allocationTermInForceAtEndOf2015 coveredBalance governedFrom2016 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (definedBenefitPlan ∧ allocationTermInForceAtEndOf2015 ∧ coveredBalance → governedFrom2016)

/-- R-15.1, s. 288.1.1. Models treatment under section 146.9 for legacy employer-only clauses. -/
def legacyEmployerOnlySurplusDeeming (verifiedApplicableVersion : Prop)
    (definedBenefitPlan qualifyingEndOf2015TermAppliesAllSurplusToEmployerContributions extendsPastSection42point2Records : Prop) : Prop :=
  verifiedApplicableVersion ∧ (definedBenefitPlan ∧ qualifyingEndOf2015TermAppliesAllSurplusToEmployerContributions → extendsPastSection42point2Records)

/-- R-15.1, s. 288.1.2. Models historical amendment obligation and strict cutoff. -/
def missingSurplusTermAmendmentDeadline (verifiedApplicableVersion : Prop)
    (chapterXPlan missingSurplusAppropriationClause amendedBefore2019February22 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chapterXPlan ∧ missingSurplusAppropriationClause → amendedBefore2019February22)

/-- R-15.1, s. 288.2. Models continuity from 1 January 2016. -/
def legacyLetterOfCreditContinuity (verifiedApplicableVersion : Prop)
    (section42point1CreditProvidedPriorTo2016 treatedUnderNewSectionFrom2016 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section42point1CreditProvidedPriorTo2016 → treatedUnderNewSectionFrom2016)

/-- R-15.1, s. 288.3. Models requirement to record qualifying contributions. -/
def recordMonitoredContributionsTransition (verifiedApplicableVersion : Prop)
    (paidBefore2016 monitoredUnderPlanForSurplus recordedUnderSection42point2From2016 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidBefore2016 ∧ monitoredUnderPlanForSurplus → recordedUnderSection42point2From2016)

/-- R-15.1, s. 288.3.1. Models prohibition on recording pre-2016 letter-of-credit reductions. -/
def pre2016LetterOfCreditReductionNonRecording (verifiedApplicableVersion : Prop)
    (pre2016PaymentToReduceLetter recordedUnderSection42point2 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pre2016PaymentToReduceLetter → ¬ recordedUnderSection42point2)

end QuebecLaw.SupplementalPensions.Provisions461To575

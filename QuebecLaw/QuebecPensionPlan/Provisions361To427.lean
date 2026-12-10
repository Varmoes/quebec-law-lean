namespace QuebecLaw.QuebecPensionPlan.Provisions361To427

/-- Verify the applicable edition and any relevant event-specific legal scope. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 184. Routes specified ministerial decisions and assessments to adapted Tax Administration Act Chapter III.2. -/
def taxReviewApplies (c : Context)
    (decision65or69 coveredAssessment : Prop)
    : Prop :=
  c.sectionApplies "184" ∧
    (decision65or69 ∨ coveredAssessment)

/-- Section 185. Classifies the division as fiscal law. -/
def divisionIsFiscalLaw (c : Context)
    (withinDivision : Prop)
    : Prop :=
  c.sectionApplies "185" ∧
    (withinDivision)

/-- Section 186. Models written review requests, 90 days from sending and valid-reason extension. -/
def reviewRequestEligible (c : Context)
    (interested written briefGrounds authorizedValidReasonExtension : Prop)
    (daysAfterSending : Nat)
    : Prop :=
  c.sectionApplies "186" ∧
    (interested ∧ written ∧ briefGrounds ∧ (daysAfterSending ≤ 90 ∨ authorizedValidReasonExtension))

/-- Section 187. Captures prompt consideration, written reasons, sending and notice of contest rights and deadline. -/
def reviewDecisionComplies (c : Context)
    (consideredForthwith written reasoned sent mentionsContestRight statesDeadline : Prop)
    : Prop :=
  c.sectionApplies "187" ∧
    (consideredForthwith ∧ written ∧ reasoned ∧ sent ∧ mentionsContestRight ∧ statesDeadline)

/-- Section 188. Captures the 60-day contest period and separate inaction route with both extensions. -/
def reviewDecisionContestTimely (c : Context)
    (daysFromSending : Nat)
    : Prop :=
  c.sectionApplies "188" ∧
    (daysFromSending ≤ 60)

/-- Section 188 silence route. The start is receipt or presentation/production after the applicant obtained more time. -/
def originalDecisionContestAfterSilence (c : Context) (elapsedDays : Nat)
    (necessaryExamOrDocuments noticeGiven decisionRenderedWithinTime : Prop)
    (furtherDays : Nat) : Prop :=
  c.sectionApplies "188" ∧ ¬ decisionRenderedWithinTime ∧
    ((necessaryExamOrDocuments ∧ furtherDays = 90) ∨
      (¬ necessaryExamOrDocuments ∧ furtherDays = 0)) ∧
    (necessaryExamOrDocuments → noticeGiven) ∧ 90 + furtherDays ≤ elapsedDays

/-- Section 189. Models the Tribunal certificate at Retraite Québec’s request. -/
def noFurtherProceedingCertificateRequired (c : Context)
    (requestedByRetraiteQuebec noProceedingAvailable : Prop)
    : Prop :=
  c.sectionApplies "189" ∧
    (requestedByRetraiteQuebec ∧ noProceedingAvailable)

/-- Section 191. Captures scope of the Record of Contributors. -/
def contributorRecordDuty (c : Context)
    (earningsOrContributions underActOrAgreement neededForStatutoryDetermination : Prop)
    : Prop :=
  c.sectionApplies "191" ∧
    (earningsOrContributions ∧ underActOrAgreement ∧ neededForStatutoryDetermination)

/-- Section 192. Captures request routes, frequency limit and employer-request delivery safeguards. -/
def earningsStatementRequired (c : Context)
    (agreementAllows writtenContributorRequest employerIdentifiedEmployees priorWithin12Months necessary : Prop)
    : Prop :=
  c.sectionApplies "192" ∧
    (agreementAllows ∧ (writtenContributorRequest ∨ employerIdentifiedEmployees) ∧ (¬ priorWithin12Months ∨ necessary))

/-- Section 192 delivery for an employer-requested statement. -/
def employerRequestedStatementDeliveryComplies (c : Context)
    (sentToContributorPersonalAddress sealedEnvelopeThroughEmployer : Prop) : Prop :=
  c.sectionApplies "192" ∧ (sentToContributorPersonalAddress ∨ sealedEnvelopeThroughEmployer)

/-- Section 193. Captures review of an earnings statement and agreement-based correction constraint. -/
def statementReviewAvailable (c : Context)
    (dissatisfiedContributor : Prop)
    : Prop :=
  c.sectionApplies "193" ∧
    (dissatisfiedContributor)

/-- Section 193 agreement-based record entries may be changed only under the agreement. -/
def agreementEntryChangeComplies (c : Context)
    (basedOnSection211Agreement changeConformsToAgreement : Prop) : Prop :=
  c.sectionApplies "193" ∧ (basedOnSection211Agreement → changeConformsToAgreement)

/-- Section 194. Captures the agreement constraint and time limit for correction of covered earnings/contribution entries. -/
def earningsEntryRectificationAvailable (c : Context)
    (agreementConditionsSatisfied ownInitiativeOrInterestedRequest withinFourYears statutoryException : Prop)
    : Prop :=
  c.sectionApplies "194" ∧
    (agreementConditionsSatisfied ∧ ownInitiativeOrInterestedRequest ∧ (withinFourYears ∨ statutoryException))

/-- Section 194.1. Requires request or consent for the specified late reduction of a pension in payment. -/
def pensionReducingLateCorrectionAllowed (c : Context)
    (under194Paragraph1or3 inPayment reduction afterFourYears requestedOrConsented : Prop)
    : Prop :=
  c.sectionApplies "194.1" ∧
    ((under194Paragraph1or3 ∧ inPayment ∧ reduction ∧ afterFourYears) → requestedOrConsented)

/-- Section 195. Captures correction notice trigger. -/
def earningsCorrectionNoticeRequired (c : Context)
    (unadjustedEarningsReduced recordShowsPreviouslyInformed : Prop)
    : Prop :=
  c.sectionApplies "195" ∧
    (unadjustedEarningsReduced ∧ recordShowsPreviouslyInformed)

/-- Section 195.1. Captures age band and phased-retirement agreement prerequisites. -/
def phasedRetirementAgreementEligible (c : Context)
    (age : Nat)
    (workingTimeReducedByPhasedRetirement prescribedConditions employerAgreement prescribedForm approved : Prop)
    : Prop :=
  c.sectionApplies "195.1" ∧
    (55 ≤ age ∧ age < 72 ∧ workingTimeReducedByPhasedRetirement ∧ prescribedConditions ∧ employerAgreement ∧ prescribedForm ∧ approved)

/-- Section 196. Captures 30-day application duty where no number assigned. -/
def employeeNumberApplicationTimely (c : Context)
    (eligibleEmployee noNumber : Prop)
    (daysFromApplicableEvent : Nat)
    : Prop :=
  c.sectionApplies "196" ∧
    ((eligibleEmployee ∧ noNumber) → daysFromApplicableEvent ≤ 30)

/-- Section 197. Captures employer’s card request deadline. -/
def employerCardRequestTimely (c : Context)
    (coveredEmployment : Prop)
    (daysFromApplicableEvent : Nat)
    : Prop :=
  c.sectionApplies "197" ∧
    (coveredEmployment → daysFromApplicableEvent ≤ 30)

/-- Section 198. Captures recordkeeping duty for pensionable employment. -/
def employerNumberRecordRequired (c : Context)
    (employeeInPensionableEmployment : Prop)
    : Prop :=
  c.sectionApplies "198" ∧
    (employeeInPensionableEmployment)

/-- Section 199. Captures employee production deadline from employer request. -/
def employeeCardProductionTimely (c : Context)
    (employeeInPensionableEmployment requested : Prop)
    (daysSinceRequest : Nat)
    : Prop :=
  c.sectionApplies "199" ∧
    ((employeeInPensionableEmployment ∧ requested) → daysSinceRequest ≤ 30)

/-- Section 200. Captures number application trigger for section 76 filer. -/
def returnFilerNumberApplicationRequired (c : Context)
    (requiredSection76Return noNumber : Prop)
    : Prop :=
  c.sectionApplies "200" ∧
    (requiredSection76Return ∧ noNumber)

/-- Section 201. Captures duty to assign number and issue card. -/
def issueNumberAndCardRequired (c : Context)
    (application noPreviousAssignment : Prop)
    : Prop :=
  c.sectionApplies "201" ∧
    (application ∧ noPreviousAssignment)

/-- Section 202. Captures signature and witnessed-mark alternative. -/
def numberApplicationSignatureValid (c : Context)
    (signed unableToSign marked twoWitnesses namesAndSignaturesPresent : Prop)
    : Prop :=
  c.sectionApplies "202" ∧
    (signed ∨ (unableToSign ∧ marked ∧ twoWitnesses ∧ namesAndSignaturesPresent))

/-- Section 203. Captures replacement-card application deadline. -/
def replacementCardApplicationTimely (c : Context)
    (previousCard changedName applicableEmploymentEvent : Prop)
    (daysAfterEvent : Nat)
    : Prop :=
  c.sectionApplies "203" ∧
    ((previousCard ∧ changedName ∧ applicableEmploymentEvent) → daysAfterEvent ≤ 60)

/-- Section 204. Captures permissive assignment despite failure to apply. -/
def assignmentWithoutApplicationPermitted (c : Context)
    (workerRequired196or200 failedToFile : Prop)
    : Prop :=
  c.sectionApplies "204" ∧
    (workerRequired196or200 ∧ failedToFile)

/-- Section 205. Captures Québec assignment and issuance option for beneficiary without card. -/
def beneficiaryCardIssuancePermitted (c : Context)
    (beneficiary lacksCard : Prop)
    : Prop :=
  c.sectionApplies "205" ∧
    (beneficiary ∧ lacksCard)

/-- Section 206. Captures deeming under federal agreement. -/
def federalNumberDeemedAssigned (c : Context)
    (deemingAgreementApplies assignedByAppropriateAuthority : Prop)
    : Prop :=
  c.sectionApplies "206" ∧
    (deemingAgreementApplies ∧ assignedByAppropriateAuthority)

/-- Section 207. Captures privilege and section 210 limit. -/
def contributorInformationPrivileged (c : Context)
    (aboutContributorOrBeneficiary obtainedUnderAct byGovernmentOrPlanEmployee administrationProceeding : Prop)
    : Prop :=
  c.sectionApplies "207" ∧
    (aboutContributorOrBeneficiary ∧ obtainedUnderAct ∧ byGovernmentOrPlanEmployee ∧ ¬ administrationProceeding)

/-- Section 208. Captures Retraite Québec information acquisition authority notwithstanding other Acts. -/
def governmentInformationMayBeObtained (c : Context)
    (departmentOrGovernmentAuthority necessaryForAdministration : Prop)
    : Prop :=
  c.sectionApplies "208" ∧
    (departmentOrGovernmentAuthority ∧ necessaryForAdministration)

/-- Section 209. Captures shield against compulsory evidence or production. -/
def employeeProtectedFromCompulsion (c : Context)
    (governmentOrPlanEmployee section207Privileged legalProceeding administrationProceeding : Prop)
    : Prop :=
  c.sectionApplies "209" ∧
    (governmentOrPlanEmployee ∧ section207Privileged ∧ legalProceeding ∧ ¬ administrationProceeding)

/-- Section 210. Captures exception to sections 207 and 209. -/
def administrationProceedingException (c : Context)
    (administrationProceeding : Prop)
    : Prop :=
  c.sectionApplies "210" ∧
    (administrationProceeding)

/-- Section 211. Captures statutory scope for exchange with any government administering a similar plan. -/
def similarPlanExchangeAgreementScope (c : Context)
    (withGovernment similarPlanAdministered byEachApplicableLaw : Prop)
    : Prop :=
  c.sectionApplies "211" ∧
    (withGovernment ∧ similarPlanAdministered ∧ byEachApplicableLaw)

/-- Section 212. Captures agreement purpose and eligible counterparty. -/
def otherProvinceAgreementScope (c : Context)
    (otherProvince obtainInformationForAdministration : Prop)
    : Prop :=
  c.sectionApplies "212" ∧
    (otherProvince ∧ obtainInformationForAdministration)

/-- Section 213. Captures government approval and disclosure scope. -/
def intergovernmentalDisclosureAllowed (c : Context)
    (canadaOrOtherProvince governmentApproval obtainedUnderAct : Prop)
    : Prop :=
  c.sectionApplies "213" ∧
    (canadaOrOtherProvince ∧ governmentApproval ∧ obtainedUnderAct)

/-- Section 214. Captures access-law and Tax Administration Act section 69.7 limits. -/
def quebecAgencyDisclosureAllowed (c : Context)
    (quebecDepartmentOrAgency underAct satisfiesAccessAct earningsOrContributions neededForTaxContract : Prop)
    : Prop :=
  c.sectionApplies "214" ∧
    (quebecDepartmentOrAgency ∧ underAct ∧ satisfiesAccessAct ∧ (earningsOrContributions → neededForTaxContract))

/-- Section 215. Captures foreign authority and pension-system scope. -/
def foreignPensionAgreementScope (c : Context)
    (nonCanadianState appropriateAuthority qualifyingBenefitsUnderForeignLaw : Prop)
    : Prop :=
  c.sectionApplies "215" ∧
    (nonCanadianState ∧ appropriateAuthority ∧ qualifyingBenefitsUnderForeignLaw)

/-- Section 216. Captures valuation cadence and minimum horizon. -/
def valuationTimingAndProjection (c : Context)
    (yearsSinceLast projectionYears : Nat)
    : Prop :=
  c.sectionApplies "216" ∧
    (yearsSinceLast ≤ 3 ∧ 50 ≤ projectionYears)

/-- Section 217. Captures report trigger for immediate or future amendment. -/
def amendingBillReportRequired (c : Context)
    (billIntroduced amendsAct : Prop)
    : Prop :=
  c.sectionApplies "217" ∧
    (billIntroduced ∧ amendsAct)

/-- Section 218. Captures actuarial qualification and split tabling deadlines. -/
def valuationReportActuaryQualified (c : Context)
    (fellow instituteRecognizesEquivalent : Prop)
    : Prop :=
  c.sectionApplies "218" ∧
    (fellow ∨ instituteRecognizesEquivalent)

/-- Section 218 tabling timing. The days are sitting days of the next session. -/
def reportTablingComplies (c : Context) (assemblySitting tabledForthwith : Prop)
    (dayOfNextSession : Nat) : Prop :=
  c.sectionApplies "218" ∧
    (assemblySitting → tabledForthwith) ∧
    (¬ assemblySitting → 1 ≤ dayOfNextSession ∧ dayOfNextSession ≤ 5)

/-- Section 218.0.1. Captures Gazette publication before July 1 of the following year. -/
def actuarialRatesPublicationTimely (c : Context)
    (tablingYear publicationYear month : Nat)
    : Prop :=
  c.sectionApplies "218.0.1" ∧
    (publicationYear = tablingYear + 1 ∧ 1 ≤ month ∧ month < 7)

/-- Section 218.1. Captures six-year public consultation cadence. -/
def publicConsultationTimely (c : Context)
    (yearsSinceLast : Nat)
    : Prop :=
  c.sectionApplies "218.1" ∧
    (yearsSinceLast ≤ 6)

/-- Section 218.2. Computes pre-rounding difference in common exact units. -/
def referenceRateDifference (c : Context)
    (reference stated temporary difference : Int)
    : Prop :=
  c.sectionApplies "218.2" ∧
    (difference = reference - (stated - temporary))

/-- Section 218.2.1 trigger. Rate differences use integer basis points. -/
def contributionAdjustmentTrigger (priorYear latestYear : Nat) (priorDiff latestDiff : Int)
    (consecutive : Prop) : Prop :=
  (2036 ≤ priorYear ∧ priorYear < latestYear ∧ consecutive ∧
    ((priorDiff ≤ -31 ∧ latestDiff ≤ -31) ∨
      (21 ≤ priorDiff ∧ priorDiff ≤ 49 ∧ 21 ≤ latestDiff ∧ latestDiff ≤ 49))) ∨
  (2039 ≤ latestYear ∧ 50 ≤ latestDiff)

/-- Section 218.2.1. Captures both consecutive-report bands and 2039 high band with order override. -/
def contributionAdjustmentRequired (c : Context)
    (priorYear latestYear : Nat)
    (priorDiff latestDiff : Int)
    (consecutive governmentOptOut : Prop)
    : Prop :=
  c.sectionApplies "218.2.1" ∧
    (contributionAdjustmentTrigger priorYear latestYear priorDiff latestDiff consecutive ∧ ¬ governmentOptOut)

/-- Section 218.2.2. Computes direction-dependent pre-rounding adjustment in half basis points. -/
def totalAdjustmentBeforeRounding (c : Context)
    (decrease : Bool)
    (diff netRate resultHalfBasisPoints : Int)
    : Prop :=
  c.sectionApplies "218.2.2" ∧
    (resultHalfBasisPoints = (if decrease then max diff (2 * (100 - netRate)) else min diff (2 * (300 - netRate))))

/-- Section 218.2.3 annual step within the three-year adjustment window, in basis points. -/
def contributionStep (yearOffset : Nat) (total : Int) : Int :=
  let threshold : Int := 10 * Int.ofNat yearOffset
  if total ≤ -threshold then -10 else if threshold ≤ total then 10 else 0

/-- Section 218.2.3. Models one to three annual steps using rounded basis points. -/
def firstAdditionalRateAdjusted (c : Context)
    (yearOffset : Nat)
    (roundedTotal priorRate updatedRate : Int)
    : Prop :=
  c.sectionApplies "218.2.3" ∧
    (1 ≤ yearOffset ∧ yearOffset ≤ 3 ∧ roundedTotal ≠ 0 ∧ updatedRate = priorRate + contributionStep yearOffset roundedTotal)

/-- Section 218.2.4. Computes second additional rate using four times annual first-rate adjustment. -/
def secondAdditionalRateAdjusted (c : Context)
    (yearOffset : Nat)
    (priorRate annualFirstAdjustment updatedRate : Int)
    : Prop :=
  c.sectionApplies "218.2.4" ∧
    (1 ≤ yearOffset ∧ yearOffset ≤ 3 ∧ updatedRate = priorRate + 4 * annualFirstAdjustment)

/-- Section 218.3. Captures separate benefits adjustment trigger and opt-out. -/
def benefitPortionAdjustmentRequired (c : Context)
    (section218_2_1Trigger validOptOut : Prop)
    (totalRate : Int)
    : Prop :=
  c.sectionApplies "218.3" ∧
    (section218_2_1Trigger ∧ totalRate ≠ 0 ∧ ¬ validOptOut)

/-- Section 218.3.1. Computes annual benefit adjustment in basis points including section 119 branch. -/
def annualAdditionalBenefitAdjustment (c : Context)
    (contributionAdjustment section119Rate result : Int)
    : Prop :=
  c.sectionApplies "218.3.1" ∧
    (result = (if contributionAdjustment = 10 ∧ section119Rate ≤ 10100 then min 0 (10010 - section119Rate) else -10 * contributionAdjustment))

/-- Section 218.3.2. Captures 2041 baseline and additive subsequent index. -/
def additionalBenefitIndex (c : Context)
    (year : Nat)
    (priorIndex adjustment index : Int)
    : Prop :=
  c.sectionApplies "218.3.2" ∧
    ((year = 2041 ∧ index = 10000) ∨ (2041 < year ∧ index = priorIndex + adjustment))

/-- Section 218.3.3. Captures exact index-ratio calculation on compatible units. -/
def additionalBenefitPortionAdjusted (c : Context)
    (priorDecemberAmount currentAmount priorIndex currentIndex : Int)
    : Prop :=
  c.sectionApplies "218.3.3" ∧
    (0 < priorIndex ∧ currentAmount * priorIndex = priorDecemberAmount * currentIndex)

/-- Section 218.4. Captures cost coverage, prior participation cap and permanent funding for future participation. -/
def costIncreasingChangeFunding (c : Context)
    (higherCost coversAdditionalCost priorParticipation permanentIncrease : Prop)
    (temporaryYears : Nat)
    : Prop :=
  c.sectionApplies "218.4" ∧
    (higherCost → coversAdditionalCost ∧ (priorParticipation → temporaryYears ≤ 15) ∧ (¬ priorParticipation → permanentIncrease))

/-- Section 218.5. Captures preceding September 15 publication deadline. -/
def optOutOrderPublicationTimely (c : Context)
    (applicableYear publicationYear month day : Nat)
    : Prop :=
  c.sectionApplies "218.5" ∧
    (publicationYear + 1 = applicableYear ∧ ((1 ≤ month ∧ month < 9) ∨ (month = 9 ∧ 1 ≤ day ∧ day ≤ 15)))

/-- Section 218.6. Captures CNESST allocation of named costs. -/
def measureCostsChargedToCommission (c : Context)
    (section116_3_c benefitIncreaseOrRelatedDevelopmentMaintenanceAdministration : Prop)
    : Prop :=
  c.sectionApplies "218.6" ∧
    (section116_3_c ∧ benefitIncreaseOrRelatedDevelopmentMaintenanceAdministration)

/-- Section 219. Captures general regulatory authority under paragraphs a and r. -/
def generalRegulatoryAuthority (c : Context)
    (titleIII divisionITitleV prescribedOrNecessaryOrUseful : Prop)
    : Prop :=
  c.sectionApplies "219" ∧
    (¬ titleIII ∧ ¬ divisionITitleV ∧ prescribedOrNecessaryOrUseful)

/-- Section 220. Captures prerequisites for force of Retraite Québec regulation. -/
def regulationForcePrerequisites (c : Context)
    (governmentApproved gazettePublished : Prop)
    : Prop :=
  c.sectionApplies "220" ∧
    (governmentApproved ∧ gazettePublished)

/-- Section 221. Captures Government authorization and fiscal/ordinary signing split. -/
def agreementSigningAuthority (c : Context)
    (governmentAuthorized providedForUnderAct titleIIIOrDivisionITitleV signedByMinister signedByRetraiteQuebec : Prop)
    : Prop :=
  c.sectionApplies "221" ∧
    (governmentAuthorized ∧ providedForUnderAct ∧ ((titleIIIOrDivisionITitleV ∧ signedByMinister) ∨ (¬ titleIIIOrDivisionITitleV ∧ signedByRetraiteQuebec)))

/-- Section 223. Captures statutory fine band for verified live offence. -/
def offenceFineWithinRange (c : Context)
    (offenceUnderLiveParagraph : Prop)
    (fineDollars : Nat)
    : Prop :=
  c.sectionApplies "223" ∧
    (offenceUnderLiveParagraph ∧ 25 ≤ fineDollars ∧ fineDollars ≤ 200)

/-- Section 224. Captures common role and participation elements only. -/
def corporateOffencePartyParticipation (c : Context)
    (coveredOfficerOrAgent directedAuthorizedAssentedAcquiescedOrParticipated : Prop)
    : Prop :=
  c.sectionApplies "224" ∧
    (coveredOfficerOrAgent ∧ directedAuthorizedAssentedAcquiescedOrParticipated)

/-- Section 225. Captures five-year commencement-event limitation for listed offences. -/
def fiveYearOffenceLimitation (c : Context)
    (offenceUnder59Or63 : Prop)
    (withinFiveYearsOfCommission : Prop)
    : Prop :=
  c.sectionApplies "225" ∧
    (offenceUnder59Or63 ∧ withinFiveYearsOfCommission)

/-- Section 228. Captures statutory residual assignment to Minister of Employment and Social Solidarity. -/
def statutoryMinisterialAssignment (c : Context)
    (ministerOfRevenueJurisdiction : Prop)
    : Prop :=
  c.sectionApplies "228" ∧
    (¬ ministerOfRevenueJurisdiction)

/-- Section 231. Captures conditions on the repayment referenced in section 229 only if predecessor authority independently verified. -/
def historicalRepaymentEligible (c : Context)
    (predecessorRepaymentBasisVerified : Prop)
    (age : Nat)
    (lastResortEligible socialAidDec31_1971 section105Pension : Prop)
    : Prop :=
  c.sectionApplies "231" ∧
    (predecessorRepaymentBasisVerified ∧ age < 65 ∧ lastResortEligible ∧ socialAidDec31_1971 ∧ ¬ section105Pension)

end QuebecLaw.QuebecPensionPlan.Provisions361To427

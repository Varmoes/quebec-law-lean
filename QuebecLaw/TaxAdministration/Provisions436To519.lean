namespace QuebecLaw.TaxAdministration.Provisions436To519

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 93.1.22. Captures eight-day clerk notification to both recipients. -/
def contestationDecisionNotificationTimely (c : Context)
    (daysFromDecision : Nat)
    (notifiedMinister notifiedPerson : Prop)
    : Prop :=
  c.sectionApplies "93.1.22" ∧
    (daysFromDecision ≤ 8 ∧ notifiedMinister ∧ notifiedPerson)

/-- Section 93.1.23. Captures respondent-expense rule. -/
def ministerPrincipalAppealExpensesRequired (c : Context)
    (appealByMinister incidentalAppeal reasonableJustifiedExpenses : Prop)
    (taxInControversyDollars : Nat)
    : Prop :=
  c.sectionApplies "93.1.23" ∧
    (appealByMinister ∧ ¬ incidentalAppeal ∧ reasonableJustifiedExpenses ∧ taxInControversyDollars ≤ 2000)

/-- Section 93.1.24. Captures collection default and exceptions. -/
def contestationDoesNotStayCollection (c : Context)
    (coveredContestationOrAppeal section12_0_2Or12_0_3Stay : Prop)
    : Prop :=
  c.sectionApplies "93.1.24" ∧
    (coveredContestationOrAppeal ∧ ¬ section12_0_2Or12_0_3Stay)

/-- Section 93.1.25. Captures covered fee and expense routing. -/
def consolidatedFundRuleApplies (c : Context)
    (section93_1_18Fee section93_1_23Expenses : Prop)
    : Prop :=
  c.sectionApplies "93.1.25" ∧
    (section93_1_18Fee ∨ section93_1_23Expenses)

/-- Section 93.2. Captures paragraph a(i) amount limits. -/
def partIIncomeReductionWithinSmallClaimsScope (c : Context)
    (partITaxationAct : Prop)
    (incomeReductionDollars largestLossGivingRiseToReductionDollars : Nat)
    : Prop :=
  c.sectionApplies "93.2" ∧
    (partITaxationAct ∧ incomeReductionDollars ≤ 55000 ∧ largestLossGivingRiseToReductionDollars ≤ 55000)

/-- Section 93.2.1. Captures district and Havre-Aubert routes. -/
def smallClaimsFilingVenuePermitted (c : Context)
    (chiefPlaceResidenceOrEstablishmentDistrict montrealOrQuebecChiefPlace eligibleIlesResidenceOrEstablishment havreAubertCourtHouse : Prop)
    : Prop :=
  c.sectionApplies "93.2.1" ∧
    (chiefPlaceResidenceOrEstablishmentDistrict ∨ montrealOrQuebecChiefPlace ∨ (eligibleIlesResidenceOrEstablishment ∧ havreAubertCourtHouse))

/-- Section 93.4. Captures ancillary jurisdiction despite cap excess. -/
def incidentalAmountsWithinJurisdiction (c : Context)
    (objectOtherwiseWithinJurisdiction onlyIncidentalInterestOrPenaltiesIncreaseTotal : Prop)
    : Prop :=
  c.sectionApplies "93.4" ∧
    (objectOtherwiseWithinJurisdiction ∧ onlyIncidentalInterestOrPenaltiesIncreaseTotal)

/-- Section 93.6. Captures prohibition. -/
def claimSplittingProhibited (c : Context)
    (directOrIndirectSplitToUseChapter : Prop)
    : Prop :=
  c.sectionApplies "93.6" ∧
    (directOrIndirectSplitToUseChapter)

/-- Section 93.7. Captures lapse of small-claims contestation and related proceedings or judgment. -/
def parallelProceedingCausesLapse (c : Context)
    (smallClaimsContestation anotherCourtOfQuebecAction overlappingObject sameYear : Prop)
    : Prop :=
  c.sectionApplies "93.7" ∧
    (smallClaimsContestation ∧ anotherCourtOfQuebecAction ∧ (overlappingObject ∨ sameYear))

/-- Section 93.8. Captures transfer to Chapter III.2. -/
def consentTransferFromSmallClaimsPermitted (c : Context)
    (pendingSmallClaims canBeOtherCourtOfQuebecAction jointConsentFiledBeforeHearing : Prop)
    : Prop :=
  c.sectionApplies "93.8" ∧
    (pendingSmallClaims ∧ canBeOtherCourtOfQuebecAction ∧ jointConsentFiledBeforeHearing)

/-- Section 93.9. Captures admissibility of party application and additional ministerial limits. -/
def partyTransferApplicationAdmissible (c : Context)
    (filedWithCourtJudgeBeforeHearing applicantIsMinister commonSeriesForMultiplePersons issuesLikelyAffectOtherDecisionOrAssessment : Prop)
    : Prop :=
  c.sectionApplies "93.9" ∧
    (filedWithCourtJudgeBeforeHearing ∧ (applicantIsMinister → commonSeriesForMultiplePersons ∨ issuesLikelyAffectOtherDecisionOrAssessment))

/-- Section 93.11. Captures objection and contestation deadlines by reference to fiscal law. -/
def smallClaimsContestationTimely (c : Context)
    (underlyingObjectionWithinFiscalLawDelay contestationWithinFiscalLawCourtDelay : Prop)
    : Prop :=
  c.sectionApplies "93.11" ∧
    (underlyingObjectionWithinFiscalLawDelay ∧ contestationWithinFiscalLawCourtDelay)

/-- Section 93.12. Captures extension conditions. -/
def lateContestationExtensionMustBeGranted (c : Context)
    (expiredNoMoreThanOneYear impossibleToAct filedAsSoonAsCircumstancesPermitted : Prop)
    : Prop :=
  c.sectionApplies "93.12" ∧
    (expiredNoMoreThanOneYear ∧ impossibleToAct ∧ filedAsSoonAsCircumstancesPermitted)

/-- Section 93.13. Captures required form, content, fee and party joinder. -/
def contestationFilingComplies (c : Context)
    (prescribedForm withReasonsFactsMediationPosition attestationAccurate filedOrRegisteredMail properOffice feePaid nonIndividual qualifyingEmployeeAttestation multiplePersonsJoined : Prop)
    : Prop :=
  c.sectionApplies "93.13" ∧
    (prescribedForm ∧ withReasonsFactsMediationPosition ∧ attestationAccurate ∧ filedOrRegisteredMail ∧ properOffice ∧ feePaid ∧ (nonIndividual → qualifyingEmployeeAttestation) ∧ ¬ multiplePersonsJoined)

/-- Section 93.14. Captures reciprocal delivery duties. -/
def clerkAndMinisterDocumentExchangeComplies (c : Context)
    (clerkImmediatelySentTwoCopies ministerPromptlyReturnedRequiredDocuments : Prop)
    : Prop :=
  c.sectionApplies "93.14" ∧
    (clerkImmediatelySentTwoCopies ∧ ministerPromptlyReturnedRequiredDocuments)

/-- Section 93.14.1. Captures deadline, service and exhibits. -/
def agencyDefenceMemorandumTimely (c : Context)
    (daysAfterOfficeReceipt : Nat)
    (filedAtOffice notifiedPerson includedDefenceExhibits : Prop)
    : Prop :=
  c.sectionApplies "93.14.1" ∧
    (daysAfterOfficeReceipt ≤ 90 ∧ filedAtOffice ∧ notifiedPerson ∧ includedDefenceExhibits)

/-- Section 93.15. Captures required transfer. -/
def ineligibleSmallClaimMustBeRouted (c : Context)
    (courtOrJudgeFindsChapterUnavailable : Prop)
    : Prop :=
  c.sectionApplies "93.15" ∧
    (courtOrJudgeFindsChapterUnavailable)

/-- Section 93.16.1. Captures permissive summons. -/
def witnessSummonsPermitted (c : Context)
    (requestedByParty witnessIndicatedByParty : Prop)
    : Prop :=
  c.sectionApplies "93.16.1" ∧
    (requestedByParty ∧ witnessIndicatedByParty)

/-- Section 93.17. Captures discretion to hear in camera. -/
def closedHearingPermitted (c : Context)
    (courtSatisfiedJustifiedByCircumstances : Prop)
    : Prop :=
  c.sectionApplies "93.17" ∧
    (courtSatisfiedJustifiedByCircumstances)

/-- Section 93.18. Captures individual representation exception. -/
def individualRepresentativeMandateComplies (c : Context)
    (cannotSelfRepresent eligibleRelativeSpouseConnectionOrFriend noRemuneration writtenIdentifiesMandataryAndReasons signed : Prop)
    : Prop :=
  c.sectionApplies "93.18" ∧
    (cannotSelfRepresent ∧ eligibleRelativeSpouseConnectionOrFriend ∧ noRemuneration ∧ writtenIdentifiesMandataryAndReasons ∧ signed)

/-- Section 93.21.1. Captures consent and presiding professional. -/
def mediationPermitted (c : Context)
    (bothPartiesConsent certifiedAdvocateNotaryOrCpa : Prop)
    : Prop :=
  c.sectionApplies "93.21.1" ∧
    (bothPartiesConsent ∧ certifiedAdvocateNotaryOrCpa)

/-- Section 93.21.2. Captures confidentiality duty. -/
def mediationConfidentialityRequired (c : Context)
    (mediatorOrParty materialFromMediation agreementOrSpecialLawException : Prop)
    : Prop :=
  c.sectionApplies "93.21.2" ∧
    (mediatorOrParty ∧ materialFromMediation ∧ ¬ agreementOrSpecialLawException)

/-- Section 93.21.3. Captures settlement notice or agreement filing requirement. -/
def mediationSettlementFilingComplies (c : Context)
    (mediationEndedDispute noticeOrSignedSettlementFiledAtSmallClaimsOffice : Prop)
    : Prop :=
  c.sectionApplies "93.21.3" ∧
    (mediationEndedDispute → noticeOrSignedSettlementFiledAtSmallClaimsOffice)

/-- Section 93.22. Captures scheduling consideration for parties and witnesses. -/
def hearingSchedulingDuty (c : Context)
    (hearingNecessary practicableWithoutUndueWorkDisruption : Prop)
    : Prop :=
  c.sectionApplies "93.22" ∧
    (hearingNecessary ∧ practicableWithoutUndueWorkDisruption)

/-- Section 93.23. Captures hearing steps at scheduled time. -/
def hearingCallAndJudgmentComply (c : Context)
    (caseCalled attendanceAscertained judgedAccordingToProof : Prop)
    : Prop :=
  c.sectionApplies "93.23" ∧
    (caseCalled ∧ attendanceAscertained ∧ judgedAccordingToProof)

/-- Section 93.24. Captures duties alongside discretion over procedure. -/
def summaryEvidenceHandlingComplies (c : Context)
    (judgeFollowsEvidenceRules judgeSummarilyInstructsParties : Prop)
    : Prop :=
  c.sectionApplies "93.24" ∧
    (judgeFollowsEvidenceRules ∧ judgeSummarilyInstructsParties)

/-- Section 93.25. Captures parties’ respective presentations. -/
def partyPresentationComplies (c : Context)
    (statesAllegations presentsWitnesses : Prop)
    : Prop :=
  c.sectionApplies "93.25" ∧
    (statesAllegations ∧ presentsWitnesses)

/-- Section 93.26. Captures judicial examination and assistance within merits determination. -/
def judicialAssistanceComplies (c : Context)
    (judgeExaminesAndCrossExamines equitableAssistance impartialAssistance : Prop)
    : Prop :=
  c.sectionApplies "93.26" ∧
    (judgeExaminesAndCrossExamines ∧ equitableAssistance ∧ impartialAssistance)

/-- Section 93.26.1. Captures ongoing court authority, including own initiative. -/
def caseManagementMeasurePermitted (c : Context)
    (proceedingOngoing courtConsidersMeasureAppropriate : Prop)
    : Prop :=
  c.sectionApplies "93.26.1" ∧
    (proceedingOngoing ∧ courtConsidersMeasureAppropriate)

/-- Section 93.27. Captures own-motion inquiry. -/
def courtDesignatedExpertInquiryPermitted (c : Context)
    (courtActingOwnMotion betterServesJustice factRelatesToCase judgeDesignatedExpert : Prop)
    : Prop :=
  c.sectionApplies "93.27" ∧
    (courtActingOwnMotion ∧ betterServesJustice ∧ factRelatesToCase ∧ judgeDesignatedExpert)

/-- Section 93.28. Captures sole statutory route for expert testimony under the chapter. -/
def expertTestimonyAdmissibilityGate (c : Context)
    (authorizedUnder93_27 : Prop)
    : Prop :=
  c.sectionApplies "93.28" ∧
    (authorizedUnder93_27)

/-- Section 93.29. Captures limit on remedies. -/
def quashingOrVariationBarredForFormalDefect (c : Context)
    (assessmentDecisionOrDetermination onlyDefectUnderNonMandatoryProvision : Prop)
    : Prop :=
  c.sectionApplies "93.29" ∧
    (assessmentDecisionOrDetermination ∧ onlyDefectUnderNonMandatoryProvision)

/-- Section 93.30. Captures judgment form and reasons. -/
def writtenJudgmentComplies (c : Context)
    (written signedByDecidingJudge conclusionsIncluded reasonsSummarized : Prop)
    : Prop :=
  c.sectionApplies "93.30" ∧
    (written ∧ signedByDecidingJudge ∧ conclusionsIncluded ∧ reasonsSummarized)

/-- Section 93.31. Captures notice rule. -/
def judgmentCopiesMustBeNotified (c : Context)
    (renderedInOpenCourt partiesPresent : Prop)
    : Prop :=
  c.sectionApplies "93.31" ∧
    (¬ (renderedInOpenCourt ∧ partiesPresent))

/-- Section 93.32. Captures finality and absence of appeal in small claims. -/
def smallClaimsJudgmentUnappealable (c : Context)
    (judgmentInThisChapter : Prop)
    : Prop :=
  c.sectionApplies "93.32" ∧
    (judgmentInThisChapter)

/-- Section 93.33. Captures bar in listed other proceedings. -/
def otherProceedingUseBarred (c : Context)
    (smallClaimsJudgment otherSmallClaimsOr93_1_10ContestationOr93_1_23Appeal offeredAsBasis : Prop)
    : Prop :=
  c.sectionApplies "93.33" ∧
    (smallClaimsJudgment ∧ otherSmallClaimsOr93_1_10ContestationOr93_1_23Appeal ∧ offeredAsBasis)

/-- Section 93.34. Captures regulatory witness cap and indication. -/
def witnessIndemnityPermitted (c : Context)
    (witnessIndicatedByJudge : Prop)
    (witnessCosts regulatoryLimit : Nat)
    : Prop :=
  c.sectionApplies "93.34" ∧
    (witnessIndicatedByJudge ∧ witnessCosts ≤ regulatoryLimit)

/-- Section 93.35. Captures total cap using common monetary units. -/
def costAwardWithinCeiling (c : Context)
    (orderedCosts section93_13Costs establishedWitnessAndExpertCosts : Nat)
    : Prop :=
  c.sectionApplies "93.35" ∧
    (orderedCosts ≤ section93_13Costs + establishedWitnessAndExpertCosts)

/-- Section 94. Captures remission gateway. -/
def governmentRemissionPermitted (c : Context)
    (publicInterest seriousPublicInconvenience hardshipOrInjustice qualifyingAmountOrForfeiture excludedBreach : Prop)
    : Prop :=
  c.sectionApplies "94" ∧
    (publicInterest ∧ (seriousPublicInconvenience ∨ hardshipOrInjustice) ∧ qualifyingAmountOrForfeiture ∧ ¬ excludedBreach)

/-- Section 94.0.2. Captures historical window and attributable amounts. -/
def historicalTipAssessmentRemissionPermitted (c : Context)
    (individualPartIAssessment portionAttributableToUnreportedTips : Prop)
    (assessmentDate : Nat)
    : Prop :=
  c.sectionApplies "94.0.2" ∧
    (individualPartIAssessment ∧ portionAttributableToUnreportedTips ∧ 19960731 < assessmentDate ∧ assessmentDate < 19980410)

/-- Section 94.0.4. Captures income threshold and arrival year. -/
def newResidentRemissionPermitted (c : Context)
    (becameCanadianResidentDuringYear : Prop)
    (taxationYear taxableIncome qualifyingAssistanceAggregate : Nat)
    : Prop :=
  c.sectionApplies "94.0.4" ∧
    (1997 < taxationYear ∧ becameCanadianResidentDuringYear ∧ taxableIncome ≤ qualifyingAssistanceAggregate)

/-- Section 94.1. Captures statutory object. -/
def ministerWaiverOrCancellationAllowed (c : Context)
    (interestPenaltyOrChargeProvidedByFiscalLaw : Prop)
    : Prop :=
  c.sectionApplies "94.1" ∧
    (interestPenaltyOrChargeProvidedByFiscalLaw)

/-- Section 94.2. Captures discretionary reduction. -/
def mistakenDutyPaymentReductionAllowed (c : Context)
    (assessedMandataryForRelevantFailure mistakenDutyPaymentUnderSameLawAndPeriod : Prop)
    : Prop :=
  c.sectionApplies "94.2" ∧
    (assessedMandataryForRelevantFailure ∧ mistakenDutyPaymentUnderSameLawAndPeriod)

/-- Section 94.3. Captures permissible reduction amount, subject to discretion. -/
def mistakenCollectionReductionAmount (c : Context)
    (assessedForDutyNonpayment qualifyingGoodFaithCollectionRemitted : Prop)
    (mistakenAmount reimbursedToTaxpayer reduction : Nat)
    : Prop :=
  c.sectionApplies "94.3" ∧
    (assessedForDutyNonpayment ∧ qualifyingGoodFaithCollectionRemitted ∧ reimbursedToTaxpayer ≤ mistakenAmount ∧ reduction = mistakenAmount - reimbursedToTaxpayer)

/-- Section 94.4. Captures discretionary net reduction amount for same-property duty. -/
def propertyDutyReductionAmount (c : Context)
    (assessedForFailureToRemitMistakenCollection dutyPaidOnSamePropertyUnderSameLaw : Prop)
    (dutyPaid reimbursedToTaxpayer reduction : Nat)
    : Prop :=
  c.sectionApplies "94.4" ∧
    (assessedForFailureToRemitMistakenCollection ∧ dutyPaidOnSamePropertyUnderSameLaw ∧ reimbursedToTaxpayer ≤ dutyPaid ∧ reduction = dutyPaid - reimbursedToTaxpayer)

/-- Section 94.5. Captures discretionary advance gate. -/
def estimatedRefundAdvancePermitted (c : Context)
    (prescribedConditions requestAccompaniesReturn beforeFinalDetermination : Prop)
    (estimatedRefund prescribedMaximum : Nat)
    : Prop :=
  c.sectionApplies "94.5" ∧
    (prescribedConditions ∧ requestAccompaniesReturn ∧ beforeFinalDetermination ∧ estimatedRefund ≤ prescribedMaximum)

/-- Section 94.6. Captures deemed tax addition in the same year. -/
def refundAdvanceAddedToTax (c : Context)
    (advanceMadeUnder94_5 : Prop)
    (otherwisePayable advance deemedTotal : Nat)
    : Prop :=
  c.sectionApplies "94.6" ∧
    (advanceMadeUnder94_5 ∧ deemedTotal = otherwisePayable + advance)

/-- Section 94.7. Captures regulatory authority. -/
def refundAdvanceRegulationAuthority (c : Context)
    (fixesIndividualConditions fixesMaximumEstimatedRefund : Prop)
    : Prop :=
  c.sectionApplies "94.7" ∧
    (fixesIndividualConditions ∨ fixesMaximumEstimatedRefund)

/-- Section 94.8. Captures opt-in and suspension. -/
def advanceSchemeAppliesForYear (c : Context)
    (ministerOptedInAfterYearEnded currentlySuspended : Prop)
    : Prop :=
  c.sectionApplies "94.8" ∧
    (ministerOptedInAfterYearEnded ∧ ¬ currentlySuspended)

/-- Section 94.9. Captures duty to give effect to DPCP notice. -/
def prosecutionNoticeEffectRequired (c : Context)
    (receivedDpcpNoticeUnder24_2Or24_4 : Prop)
    : Prop :=
  c.sectionApplies "94.9" ∧
    (receivedDpcpNoticeUnder24_2Or24_4)

/-- Section 94.10. Captures subsidy program expense scope. -/
def volunteerTaxReturnProgramEligibleCosts (c : Context)
    (organizationParticipates expensesForSection1000ReturnsOnBehalfOfOthers : Prop)
    : Prop :=
  c.sectionApplies "94.10" ∧
    (organizationParticipates ∧ expensesForSection1000ReturnsOnBehalfOfOthers)

/-- Section 95. Captures cross-reference to Taxation Act §§1000–1079.16. -/
def taxationActProcedureAppliesWithAdaptations (c : Context)
    (matterCoveredByFiscalLaw contraryToThisActOrRegulations isReturn anotherFiscalLawSpecialReturnRule : Prop)
    : Prop :=
  c.sectionApplies "95" ∧
    (matterCoveredByFiscalLaw ∧ ¬ contraryToThisActOrRegulations ∧ (isReturn → ¬ anotherFiscalLawSpecialReturnRule))

/-- Section 95.1. Captures absence of binding return or other submitted information. -/
def assessmentOrRefundDeterminationIndependentOfReturn (c : Context)
    (assessmentOrRefundDetermination : Prop)
    : Prop :=
  c.sectionApplies "95.1" ∧
    (assessmentOrRefundDetermination)

/-- Section 95.2. Captures alternative argument and conjunctive evidence bar. -/
def alternativeBasisAvailableAfterReassessmentPeriod (c : Context)
    (reassessmentPeriodExpired supportsAmountAlreadyAssessed contestedOrAppealed evidenceRequiresCourtLeave courtProductionInappropriate : Prop)
    : Prop :=
  c.sectionApplies "95.2" ∧
    (reassessmentPeriodExpired ∧ supportsAmountAlreadyAssessed ∧ ¬ (contestedOrAppealed ∧ evidenceRequiresCourtLeave ∧ courtProductionInappropriate))

/-- Section 96. Captures general statutory regulation power. -/
def governmentImplementingRegulationAuthority (c : Context)
    (implementsThisAct givesEffectToSection9Agreement : Prop)
    : Prop :=
  c.sectionApplies "96" ∧
    (implementsThisAct ∨ givesEffectToSection9Agreement)

/-- Section 96.1. Captures fee tariff authority. -/
def feeTariffRegulationAuthorized (c : Context)
    (forAgencyAdvanceRulingOrWrittenOpinionUsers : Prop)
    : Prop :=
  c.sectionApplies "96.1" ∧
    (forAgencyAdvanceRulingOrWrittenOpinionUsers)

/-- Section 97. Captures publication or later date. -/
def regulationCommencementComplies (c : Context)
    (publishedInGazette laterDateSpecified : Prop)
    (publicationDate fixedDate commencementDate : Nat)
    : Prop :=
  c.sectionApplies "97" ∧
    (publishedInGazette ∧ ((¬ laterDateSpecified ∧ commencementDate = publicationDate) ∨ (laterDateSpecified ∧ publicationDate < fixedDate ∧ commencementDate = fixedDate)))

/-- Section 93.2, second paragraph. Use the peak count during the prior 12 months. -/
def smallClaimsApplicantEmployeeLimitMet (c : Context) (individual : Prop)
    (maximumEmployeesUnderDirectionOrControl : Nat) : Prop :=
  c.sectionApplies "93.2" ∧ (individual ∨ maximumEmployeesUnderDirectionOrControl ≤ 10)

/-- Section 93.2(c)–(d). The object must be the specified allocation or exclusively
a determination of interest or penalties. Amounts are in dollars. -/
def lowValueAllocationOrChargesWithinScope (c : Context)
    (allocationUnderSection31FirstParagraph exclusivelyInterestOrPenalties : Prop)
    (amountDollars : Nat) : Prop :=
  c.sectionApplies "93.2" ∧
    (allocationUnderSection31FirstParagraph ∨ exclusivelyInterestOrPenalties) ∧
    amountDollars ≤ 5500

/-- Section 93.11, second paragraph. Use the four-year period following allocation. -/
def allocationContestationTimely (c : Context) (withinFourYearsFollowingAllocation : Prop) : Prop :=
  c.sectionApplies "93.11" ∧ withinFourYearsFollowingAllocation

/-- Section 93.12. Upper limit for the extended filing period after judgment. -/
def extensionDeadlineWithinCap (c : Context) (daysFollowingGrantJudgment : Nat) : Prop :=
  c.sectionApplies "93.12" ∧ daysFollowingGrantJudgment ≤ 15

/-- Section 93.21.2. Exceptions to the bar on compelled production of mediation documents. -/
def mediationDocumentCompulsionPermitted (c : Context)
    (inCoveredProceedings documentPreparedOrObtainedInMediation
      lawRequiresDisclosure necessaryForMediatorProfessionalFaultDefence : Prop) : Prop :=
  c.sectionApplies "93.21.2" ∧ inCoveredProceedings ∧
    documentPreparedOrObtainedInMediation ∧
    (lawRequiresDisclosure ∨ necessaryForMediatorProfessionalFaultDefence)

/-- Section 93.21.3. Effect of homologation by either authorized decision-maker. -/
def mediationSettlementHasJudgmentEffect (c : Context)
    (settlementAgreement homologatedBySpecialClerkOrCourt : Prop) : Prop :=
  c.sectionApplies "93.21.3" ∧ settlementAgreement ∧ homologatedBySpecialClerkOrCourt

/-- Section 94.3. Exact penalty arithmetic in common monetary units before rounding. -/
def mistakenCollectionPenaltyAmount (c : Context) (benefitsFromReduction : Prop)
    (amountAssessed penalty : Nat) : Prop :=
  c.sectionApplies "94.3" ∧ benefitsFromReduction ∧ 10 * penalty = amountAssessed

/-- Section 94.9. Gateway to a new assessment or determination after the specified notice. -/
def terminatedTaxMeasureReplacementPermitted (c : Context)
    (noticeUnder24_4 coveredMeasureTerminatedUnder24_1 withinOneYearOfNotice
      considersElementsOfTerminatedMeasure : Prop) : Prop :=
  c.sectionApplies "94.9" ∧ noticeUnder24_4 ∧ coveredMeasureTerminatedUnder24_1 ∧
    withinOneYearOfNotice ∧ considersElementsOfTerminatedMeasure

end QuebecLaw.TaxAdministration.Provisions436To519

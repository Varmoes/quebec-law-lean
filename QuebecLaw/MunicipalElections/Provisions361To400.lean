namespace QuebecLaw.MunicipalElections.Provisions361To400


/-- Section 297. Attendance and remuneration effects of provisional execution, without replacing elected member. -/
def provisionalElectionJudgmentBarsAttendance
    (provisionallyExecutingNullityJudgment coveredSittingAsMember : Prop) : Prop :=
  provisionallyExecutingNullityJudgment ∧ coveredSittingAsMember

/-- Section 298. Certified judgment and order notices to municipal clerk, with onward body notices. -/
def electionJudgmentNotificationCompliant
    (finalJudgmentGrantingApplication provisionalExecutionPendingAppeal finalCertifiedCopySentToClerk appealedCertifiedCopyAndAnyOrderSent notifiedAffectedBodies : Prop) : Prop :=
  (finalJudgmentGrantingApplication → finalCertifiedCopySentToClerk) ∧ (provisionalExecutionPendingAppeal → appealedCertifiedCopyAndAnyOrderSent) ∧ ((finalJudgmentGrantingApplication ∨ provisionalExecutionPendingAppeal) → notifiedAffectedBodies)

/-- Section 299. Court-declared replacement deemed elected when final judgment notified. -/
def replacementElectionEffective
    (courtDeclaredReplacementElected finalJudgmentNotifiedToMunicipalClerk : Prop) : Prop :=
  courtDeclaredReplacementElected ∧ finalJudgmentNotifiedToMunicipalClerk

/-- Section 300. Full-term, current ineligibility and simultaneous-office routes, including 31-day grace categories. -/
def sittingCouncilMemberDisqualified
    (electedWhileIneligible presentlyFails61 presentlyIneligibleUnder62Or63 incompatibleOfficeHeldAtElectionAndContinuedBeyondGrace laterAcceptedIncompatibleOfficeAndStillHeld : Prop) : Prop :=
  electedWhileIneligible ∨ presentlyFails61 ∨ presentlyIneligibleUnder62Or63 ∨ incompatibleOfficeHeldAtElectionAndContinuedBeyondGrace ∨ laterAcceptedIncompatibleOfficeAndStillHeld

/-- Section 301. Five-year disqualification from final judgment for specified offences. -/
def electoralOffenceCouncilDisqualification
    (specifiedElectoralOffenceConviction finalJudgment fiveYearsElapsed : Prop) : Prop :=
  specifiedElectoralOffenceConviction ∧ finalJudgment ∧ ¬ fiveYearsElapsed

/-- Section 302. Two-year punishability threshold and longer of five years or double imprisonment term. -/
def criminalConvictionDisqualification
    (convictionFinal qualifyingCanadianOrQuebecOffence : Prop) (maximumMonthsOnApplicableRoute sentenceMonths monthsSinceFinal : Nat) : Prop :=
  convictionFinal ∧ qualifyingCanadianOrQuebecOffence ∧ 24 ≤ maximumMonthsOnApplicableRoute ∧ monthsSinceFinal < max 60 (2 * sentenceMonths)

/-- Section 303. Knowing declaration or section 361 breach grounds. -/
def pecuniaryConflictDisqualificationGround
    (knowinglyFalseOrIncompleteDeclaration knowsPersonalFinancialInterest disclosureBreach abstentionOrNonInfluenceBreach privateSittingDepartureBreach contraryTo361 : Prop) : Prop :=
  knowinglyFalseOrIncompleteDeclaration ∨ (knowsPersonalFinancialInterest ∧ contraryTo361 ∧ (disclosureBreach ∨ abstentionOrNonInfluenceBreach ∨ privateSittingDepartureBreach))

/-- Section 304. Knowing municipal contract interest subject to statutory exceptions and five-year judgment clock. -/
def contractInterestDisqualificationGround
    (councilOrMunicipalBodyMember duringTerm knowinglyHasDirectOrIndirectInterest coveredMunicipalContract exceptionUnder305Or305ZeroOne : Prop) : Prop :=
  councilOrMunicipalBodyMember ∧ duringTerm ∧ knowinglyHasDirectOrIndirectInterest ∧ coveredMunicipalContract ∧ ¬ exceptionUnder305Or305ZeroOne

/-- Section 305. Models minority shareholder under strict ten-percent threshold and selected other exceptions. -/
def noncontrollingShareInterestException
    (doesNotControl neitherDirectorNorExecutive : Prop) (heldVotingShares issuedVotingShares : Nat) : Prop :=
  doesNotControl ∧ neitherDirectorNorExecutive ∧ 0 < issuedVotingShares ∧ 10 * heldVotingShares < issuedVotingShares

/-- Section 305.0.1. Goods and manual-service conflict exceptions, with statutory procurement and disclosure conditions. -/
def goodsContractInterestException
    (eligibleGoodsAcquisitionOrLease memberHasInterest regulatedBusinessType qualifyingUniqueLocalOrNearestNeighbour supplierConditionsMet materialsRestrictionsMet contractManagementPublicationAndTablingCompliant : Prop) : Prop :=
  eligibleGoodsAcquisitionOrLease ∧ memberHasInterest ∧ regulatedBusinessType ∧ qualifyingUniqueLocalOrNearestNeighbour ∧ supplierConditionsMet ∧ materialsRestrictionsMet ∧ contractManagementPublicationAndTablingCompliant

/-- Section 305.1. Five-year dignity disqualification or shorter judgment period. -/
def dignityDisqualificationApplies
    (seriouslyUnderminesHonourAndDignity finalDeclaringJudgment : Prop) (elapsedMonths : Nat) (courtShorterMonths : Option Nat) : Prop :=
  seriouslyUnderminesHonourAndDignity ∧ finalDeclaringJudgment ∧ elapsedMonths < min 60 (courtShorterMonths.getD 60)

/-- Section 306. Knowing misuse of position and five-year consequence. -/
def misuseOfOfficeDisqualificationGround
    (councilOrMunicipalBodyMember duringTerm knowinglyUsesPosition misappropriationBreachOfTrustOrMisconduct : Prop) : Prop :=
  councilOrMunicipalBodyMember ∧ duringTerm ∧ knowinglyUsesPosition ∧ misappropriationBreachOfTrustOrMisconduct

/-- Section 307. Municipal body definition for sections 304–306. -/
def municipalBodyForConflictRules
    (coveredCouncilCommitteeOrCommission statutoryAgent municipalBoardMajority municipalBudget municipalMajorityFunding publicBodyWithMultimunicipalCouncilMajority ministerDesignated : Prop) : Prop :=
  coveredCouncilCommitteeOrCommission ∧ (statutoryAgent ∨ municipalBoardMajority ∨ municipalBudget ∨ municipalMajorityFunding ∨ publicBodyWithMultimunicipalCouncilMajority ∨ ministerDesignated)

/-- Section 308. Standing of elector, Attorney General, municipality or qualified Commission. -/
def disqualificationActionStanding
    (electorOfRelevantMunicipality respondentMemberFormerMemberOrCandidate attorneyGeneral municipality commissionAuthorized : Prop) : Prop :=
  (electorOfRelevantMunicipality ∧ respondentMemberFormerMemberOrCandidate) ∨ attorneyGeneral ∨ municipality ∨ commissionAuthorized

/-- Section 309. Superior Court venue and five-year expiry gate. -/
def disqualificationActionForumAndTiming
    (superiorCourtDistrictIncludesMunicipalityPart beforeFiveYearExpiryFromTermEnd : Prop) : Prop :=
  superiorCourtDistrictIncludesMunicipalityPart ∧ beforeFiveYearExpiryFromTermEnd

/-- Section 310. CPC applies with priority and appeal under same Code. -/
def disqualificationActionProcedureCompliant
    (cpcProcedure heardAndDecidedByPreference : Prop) : Prop :=
  cpcProcedure ∧ heardAndDecidedByPreference

/-- Section 311. Section 297 effects apply to provisional disqualification or ouster. -/
def adaptedProvisionalRestrictionsApply
    (provisionallyExecutingJudgment currentCouncilMember disqualifiedOrOusted : Prop) : Prop :=
  provisionallyExecutingJudgment ∧ currentCouncilMember ∧ disqualifiedOrOusted

/-- Section 312. Judgment notices and onward notifications with municipality appellant exception. -/
def disqualificationJudgmentNotificationCompliant
    (appellantMunicipality finalJudgmentOrProvisionalExecution certifiedJudgmentAndAnyOrderNotifiedToClerk affectedBodiesInformedPromptly : Prop) : Prop :=
  ¬ appellantMunicipality ∧ finalJudgmentOrProvisionalExecution → certifiedJudgmentAndAnyOrderNotifiedToClerk ∧ affectedBodiesInformedPromptly

/-- Section 312.1. Provisional incapacity for qualifying case in public interest, with party eligibility and procedural protection. -/
def provisionalIncapacityAvailable
    (applicationToSuperiorCourt eligibleApplicant currentCouncilMember qualifyingProceedingStarted courtFindsPublicInterest : Prop) : Prop :=
  applicationToSuperiorCourt ∧ eligibleApplicant ∧ currentCouncilMember ∧ qualifyingProceedingStarted ∧ courtFindsPublicInterest

/-- Section 312.3. No appeal from covered judgment. -/
def provisionalIncapacityJudgmentNonappealable
    (judgmentWithinSubdivision : Prop) : Prop :=
  judgmentWithinSubdivision

/-- Section 312.4. Ends on earliest of qualifying prosecutorial, court, discontinuance or term events. -/
def provisionalIncapacityEndsByDate
    (qualifyingEvents : List Nat) (date : Nat) : Prop :=
  qualifyingEvents.any (· ≤ date) = true

/-- Section 312.5. Ending after substantial modification and preferential disposition. -/
def courtCanEndProvisionalIncapacity
    (councilMemberApplied superiorCourt basisProceedingSubstantiallyModified courtConsidersEndWarranted : Prop) : Prop :=
  councilMemberApplied ∧ superiorCourt ∧ basisProceedingSubstantiallyModified ∧ courtConsidersEndWarranted

/-- Section 312.6. Repay allowances or remuneration after final adverse outcome on same ground. -/
def provisionalIncapacityRepaymentDue
    (finalConvictionOrDisqualification sameUnderlyingGround receivedRemunerationOrAllowanceDuringExclusion : Prop) : Prop :=
  finalConvictionOrDisqualification ∧ sameUnderlyingGround ∧ receivedRemunerationOrAllowanceDuringExclusion

/-- Section 312.7. Program for electors bringing or intending section 312.1 application. -/
def incapacityApplicantSupportProgramAllowed
    (municipalMinister electorBroughtOrIntendsCoveredApplication : Prop) : Prop :=
  municipalMinister ∧ electorBroughtOrIntendsCoveredApplication

/-- Section 313. Oath within 30 days and ordinarily starts term. -/
def electedPersonOathTimely
    (declaredElected statutoryOathTaken : Prop) (daysAfterDeclaration : Nat) : Prop :=
  declaredElected ∧ statutoryOathTaken ∧ daysAfterDeclaration ≤ 30

/-- Section 314. Ordinary end upon applicable successor oath or expiry, with special treatment for candidacy to another office. -/
def ordinaryGeneralElectionTermExpires
    (applicableSuccessorSworn oathDeadlineExpiredWithoutOath : Prop) : Prop :=
  applicableSuccessorSworn ∨ oathDeadlineExpiredWithoutOath

/-- Section 314.1. Special councillor transition on individual oath plus majority or day 35 exception. -/
def compositionChangeNewTermMayBegin
    (coveredCompositionChange candidateSworn majoritySworn day35Reached : Prop) : Prop :=
  coveredCompositionChange ∧ candidateSworn ∧ (majoritySworn ∨ day35Reached)

/-- Section 314.2. Limited sitting during general-election restricted period. -/
def electionPeriodCouncilSittingAllowed
    (restrictedPeriod fortuitousEventRequiresIntervention businessLimitedToEvent : Prop) : Prop :=
  restrictedPeriod → fortuitousEventRequiresIntervention ∧ businessLimitedToEvent

/-- Section 315. Enumerated premature termination grounds, including co-optation as mayor. -/
def prematureCouncilTermEnd
    (died statutoryResignation statutoryAbsence statutoryDisqualification annulledElection ousted electedMayorByCooptationAndMayorTermBegun : Prop) : Prop :=
  died ∨ statutoryResignation ∨ statutoryAbsence ∨ statutoryDisqualification ∨ annulledElection ∨ ousted ∨ electedMayorByCooptationAndMayorTermBegun

/-- Section 316. Signed resignation effective on transmission or specified later date. -/
def councilResignationEffective
    (signedWritingTransmittedToClerk : Prop) (transmissionDate effectiveDate : Nat) (specifiedLaterDate : Option Nat) : Prop :=
  signedWritingTransmittedToClerk ∧ effectiveDate = max transmissionDate (specifiedLaterDate.getD transmissionDate)

/-- Section 317. Ordinary attendance termination, grace, protected events and suspensions partly modeled separately. -/
def termEndsForOrdinaryNonattendance
    (ninetyConsecutiveDaysMissed firstPostPeriodSittingClosed attendedThatSitting graceOrProtectionApplies : Prop) : Prop :=
  ninetyConsecutiveDaysMissed ∧ firstPostPeriodSittingClosed ∧ ¬ attendedThatSitting ∧ ¬ graceOrProtectionApplies

/-- Section 317.1. Commission 30-day extension route after refusal or nondecision and 15-day filing limit. -/
def commissionAttendanceExtensionApplicationTimely
    (qualifyingSeriousReason noCitizenPrejudice councilRefusedOrFailedToDecide : Prop) (daysAfterFirstSitting : Nat) : Prop :=
  qualifyingSeriousReason ∧ noCitizenPrejudice ∧ councilRefusedOrFailedToDecide ∧ daysAfterFirstSitting ≤ 15

/-- Section 318. Term end for final judgment and special incompatible office or qualifying conviction events. -/
def statutoryDisqualificationEndsTerm
    (finalDeclaringJudgment qualifyingPostElectionIncompatibleOfficeStarted final301Conviction final302Conviction immediatePardon contestRulesSatisfied : Prop) : Prop :=
  finalDeclaringJudgment ∨ (contestRulesSatisfied ∧ (qualifyingPostElectionIncompatibleOfficeStarted ∨ final301Conviction)) ∨ (final302Conviction ∧ ¬ immediatePardon)

/-- Section 319. Final annulment or ouster ends term. -/
def finalAnnulmentOrOusterEndsTerm
    (annulmentOrOusterJudgmentFinal : Prop) : Prop :=
  annulmentOrOusterJudgmentFinal

/-- Section 320. Inquiry, simultaneous notice and special contest text, whether or not clerk notified Commission. -/
def commissionTermInquiryCompliant
    (commissionInquired simultaneousCopiesToMunicipalityAndMember foundEndUnder318SecondOrThird enclosedSections321Through328 : Prop) : Prop :=
  commissionInquired ∧ simultaneousCopiesToMunicipalityAndMember ∧ (foundEndUnder318SecondOrThird → enclosedSections321Through328)

/-- Section 321. Signed contest within ten days to both recipients, under absolute nullity. -/
def termEndContestationAdmissible
    (under318SecondOrThird memberSignedWriting deliveredToClerkAndCommission : Prop) (daysAfterDecisionTransmission : Nat) : Prop :=
  under318SecondOrThird ∧ memberSignedWriting ∧ deliveredToClerkAndCommission ∧ daysAfterDecisionTransmission ≤ 10

/-- Section 322. Standing to seek term-date confirmation upon contest. -/
def judicialTermConfirmationStanding
    (contestation commission municipality municipalElector attorneyGeneral : Prop) : Prop :=
  contestation ∧ (commission ∨ municipality ∨ municipalElector ∨ attorneyGeneral)

/-- Section 323. Forum, filing, respondent and preferential contentious procedure. -/
def judicialTermConfirmationFilingCompliant
    (superiorCourtInQualifyingDistrict filedInCourtOffice concernedMemberRespondent adaptedContentiousCpcProcedure heardAndDecidedByPreference : Prop) : Prop :=
  superiorCourtInQualifyingDistrict ∧ filedInCourtOffice ∧ concernedMemberRespondent ∧ adaptedContentiousCpcProcedure ∧ heardAndDecidedByPreference

/-- Section 324. Thirty-day filing from Commission receipt and prior municipal service for specified applicants. -/
def judicialTermConfirmationTimely
    (commissionElectorOrAttorneyGeneral municipalServiceBeforeFiling : Prop) (daysAfterCommissionReceivesContestation : Nat) : Prop :=
  daysAfterCommissionReceivesContestation ≤ 30 ∧ (commissionElectorOrAttorneyGeneral → municipalServiceBeforeFiling)

/-- Section 297. For annualized remuneration, the deduction is one percent per missed sitting. -/
def provisionalAttendanceDeduction (sittings annualAmount deduction : Nat) : Prop :=
  100 * deduction = sittings * annualAmount

/-- Sections 303, 304 and 306. Common five-year consequence following a final declaration. -/
def fiveYearCouncilDisqualificationContinues (finalDeclaringJudgment fiveYearsElapsed :
    Prop) : Prop :=
  finalDeclaringJudgment ∧ ¬ fiveYearsElapsed

/-- Section 305(1) and (5.1). Selected contract-interest exceptions. -/
def successionGiftOrImmovableException (interestFromSuccessionOrGift timelyDivestedOrRenounced
    immovableSaleOrLease onNonPreferentialTerms : Prop) : Prop :=
  (interestFromSuccessionOrGift ∧ timelyDivestedOrRenounced) ∨
    (immovableSaleOrLease ∧ onNonPreferentialTerms)

/-- Section 305.0.1. When construction materials qualify, they are limited to
repair or maintenance and a project total of $5,000. -/
def constructionMaterialsExceptionCompliant (repairOrMaintenanceOnly : Prop)
    (totalCents : Nat) : Prop :=
  repairOrMaintenanceOnly ∧ totalCents ≤ 500000

/-- Section 305.0.1. Two alternatives for qualifying manual services. Each tender
fact is verified under the cited procurement provisions. -/
def manualServicesExceptionCompliant (manualWithRequiredPhysicalPresence requiresOpenProcedure
    compliantFailedFirstAndIdenticalSecondOnlyInterestedTender
    interestedPartyDidNotBidInitially noAwardParticipationOrPreferentialTreatment
    compliantThreeInvitationsAndNoticeFailed interestedPartyDidNotBid
    disclosureBylawPublicationAndTablingCompliant : Prop) (termIncludingRenewalsMonths : Nat) :
    Prop :=
  manualWithRequiredPhysicalPresence ∧ disclosureBylawPublicationAndTablingCompliant ∧
    termIncludingRenewalsMonths ≤ 24 ∧
    ((requiresOpenProcedure ∧ compliantFailedFirstAndIdenticalSecondOnlyInterestedTender ∧
      interestedPartyDidNotBidInitially ∧ noAwardParticipationOrPreferentialTreatment) ∨
     (¬ requiresOpenProcedure ∧ compliantThreeInvitationsAndNoticeFailed ∧ interestedPartyDidNotBid))

/-- Section 317. Qualifying pregnancy, birth or adoption absence of at most 18 weeks. -/
def parentalNonattendanceProtected (pregnancyBirthOrAdoption : Prop) (consecutiveDays : Nat) :
    Prop :=
  pregnancyBirthOrAdoption ∧ consecutiveDays ≤ 18 * 7

end QuebecLaw.MunicipalElections.Provisions361To400

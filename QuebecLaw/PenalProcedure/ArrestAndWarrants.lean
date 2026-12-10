namespace QuebecLaw.PenalProcedure.ArrestAndWarrants

/-- Article 75. Warrantless arrest gate and release once detention is no longer necessary to prevent current repetition or continuation. -/
def warrantlessCessationArrestPermitted
    (peaceOfficer findsCommission onlyReasonableMeansToEndOffence : Prop) : Prop :=
  peaceOfficer ∧ findsCommission ∧ onlyReasonableMeansToEndOffence

/-- Article 76. Security at service for qualifying flight risk, with age floor and minimum-fine-plus-costs amount. -/
def ordinarySecurityPermitted
    (peaceOfficer statementBeingServed reasonableGroundsOfImminentDepartureToAbscond : Prop)
    (ageYears : Nat) : Prop :=
  peaceOfficer ∧ statementBeingServed ∧ reasonableGroundsOfImminentDepartureToAbscond ∧ 18 ≤
    ageYears

/-- Article 77. Court-controlled higher security before service with both required findings and no minors. -/
def increasedSecurityPermitted
    (officerAppliedBeforeService judgeInDistrictOfPossibleProceeding
    judgeSatisfiedOrdinaryAmountInsufficient
    judgeSatisfiedDepartureToEludeJusticeWithoutIncrease : Prop) (ageYears : Nat) : Prop :=
  officerAppliedBeforeService ∧ judgeInDistrictOfPossibleProceeding ∧
    judgeSatisfiedOrdinaryAmountInsufficient ∧
    judgeSatisfiedDepartureToEludeJusticeWithoutIncrease ∧ 18 ≤ ageYears

/-- Article 78. Officer must give defendant receipt on payment. -/
def securityReceiptRequired
    (officerReceivedRequiredSecurity : Prop) : Prop :=
  officerReceivedRequiredSecurity

/-- Article 79. Warrantless nonpayment arrest and release after payment. -/
def nonpaymentArrestPermitted
    (peaceOfficer validSecurityDemand refusalOrNeglectToPay : Prop) : Prop :=
  peaceOfficer ∧ validSecurityDemand ∧ refusalOrNeglectToPay

/-- Article 80. Review ordinary security in proceeding district after at least one clear day of notice. -/
def ordinarySecurityReviewAvailable
    (defendantApplied paidArticle76Security judgeInProceedingDistrict
    priorNoticeServedOnProsecutor : Prop) (clearDays : Nat) : Prop :=
  defendantApplied ∧ paidArticle76Security ∧ judgeInProceedingDistrict ∧
    priorNoticeServedOnProsecutor ∧ 1 ≤ clearDays

/-- Article 81. Superior Court review of higher security amount or payment form, with one clear day's notice. -/
def increasedSecurityReviewAvailable
    (defendantApplied paidArticle77Security superiorCourtJudgeInProceedingDistrict
    priorNoticeServedOnProsecutor : Prop) (clearDays : Nat) : Prop :=
  defendantApplied ∧ paidArticle77Security ∧ superiorCourtJudgeInProceedingDistrict ∧
    priorNoticeServedOnProsecutor ∧ 1 ≤ clearDays

/-- Article 82. Information duties and statutory force limit. -/
def arrestSafeguardsComply
    (officerIdentifiedNameAndCapacity statedGrounds forceNoMoreThanNecessary : Prop) : Prop :=
  officerIdentifiedNameAndCapacity ∧ statedGrounds ∧ forceNoMoreThanNecessary

/-- Article 83. Restrictions on entry for this chapter, limited to statutory exceptions. -/
def nonPublicEntryAuthorityAvailable
    (article84Applies article85Applies chapterII_1Applies : Prop) : Prop :=
  article84Applies ∨ article85Applies ∨ chapterII_1Applies

/-- Article 84. Danger and necessity threshold for exception, with applicable prior notice duty. -/
def dangerExceptionToNonPublicEntryBar
    (reasonableGroundsOfOffenceAndDanger arrestOnlyReasonableMeansToEndOffence : Prop) : Prop :=
  reasonableGroundsOfOffenceAndDanger ∧ arrestOnlyReasonableMeansToEndOffence

/-- Article 85. Legal authority for continuing pursuit, subject to particular notice safeguard. -/
def pursuitExceptionToNonPublicEntryBar
    (reasonableGroundsPersonFleeingArrest coveredPlaceOfRefuge : Prop) : Prop :=
  reasonableGroundsPersonFleeingArrest ∧ coveredPlaceOfRefuge

/-- Article 86. Statutory force ceiling on entry. -/
def entryForceComplies
    (noMoreForceThanNecessary : Prop) : Prop :=
  noMoreForceThanNecessary

/-- Article 87. Delegated powers restricted under article 75, with no article 76 security power and separate custody-transfer duty. -/
def delegatedEnforcementArrestPermitted
    (statutorilyResponsible personFoundCommittingDangerousOffence otherwisePermittedUnder75 :
    Prop) : Prop :=
  statutorilyResponsible ∧ personFoundCommittingDangerousOffence ∧ otherwisePermittedUnder75

/-- Article 88. Under-18 custody transfer to local director of youth protection, subject to article 48. -/
def youthProtectionCustodyRequired
    (arrested unreleasableUnder74Or75 : Prop) (ageYears : Nat) : Prop :=
  arrested ∧ unreleasableUnder74Or75 ∧ ageYears < 18

/-- Article 89. Prompt appearance in eligible district within 24 hours, or earliest possible when no judge available. -/
def initialJudicialAppearanceComplies
    (stillDetained eligibleDistrict promptlyPresented noJudgeAvailableWithin24
    presentedAsSoonAsPossible : Prop) (hoursSinceArrest : Nat) : Prop :=
  stillDetained → eligibleDistrict ∧ ((promptlyPresented ∧ hoursSinceArrest ≤ 24) ∨
    (noJudgeAvailableWithin24 ∧ presentedAsSoonAsPossible))

/-- Article 89.1. Technological appearance, additional consent trigger and private counsel access. -/
def technologicalAppearancePermitted
    (arrestedPersonConsents judgeAuthorizesAppropriateMeans witnessesMustTestify
    lacksSimultaneousAudioVisual prosecutorConsents represented privateCounselCommunication :
    Prop) : Prop :=
  arrestedPersonConsents ∧ judgeAuthorizesAppropriateMeans ∧ ((witnessesMustTestify ∧
    lacksSimultaneousAudioVisual) → prosecutorConsents) ∧ (represented →
    privateCounselCommunication)

/-- Article 90. Judge can order identity and confirmation, with immediate service or discretionary contempt as applicable. -/
def identityOrderAvailable
    (arrestedUnder74 appearsBeforeJudge : Prop) : Prop :=
  arrestedUnder74 ∧ appearsBeforeJudge

/-- Article 91. Plea opportunity, preserved time to plead and separate consequences for both pleas. -/
def arrestedDefendantPleaOpportunityRequired
    (appearsBeforeJudge servedStatementOfOffence : Prop) : Prop :=
  appearsBeforeJudge ∧ servedStatementOfOffence

/-- Article 92. Release default, continued detention basis and separate remand and security conditions. -/
def custodyMustBeReleased
    (appearsBeforeJudge detentionJustifiedUnder74_75_79 : Prop) : Prop :=
  appearsBeforeJudge ∧ ¬ detentionJustifiedUnder74_75_79

/-- Article 93. Superior Court review after one clear day of notice, with committal warrant upon detention after release. -/
def custodyOrderReviewAvailable
    (application superiorCourtJudgeInOrderDistrict adversePartyServed : Prop) (clearDays : Nat)
    : Prop :=
  application ∧ superiorCourtJudgeInOrderDistrict ∧ adversePartyServed ∧ 1 ≤ clearDays

/-- Article 94. Eight-day and undue delay trial safeguard, subject to defendant delay or separate detention. -/
def unconditionalReleaseRequired
    (continuedDetention trialNotTimely defendantCausedDelay detentionForAnotherReason : Prop) :
    Prop :=
  continuedDetention ∧ trialNotTimely ∧ ¬ defendantCausedDelay ∧ ¬ detentionForAnotherReason

/-- Article 94.1. Judicial authorization baseline and three narrowly qualified exceptions for listed arrest warrants. -/
def dwellingArrestAuthorityAvailable
    (judicialEntryAuthority coveredRefugeException consentOfPersonInCharge article94_3Satisfied
    urgentImminentHarmThreshold obtainingAuthorityDifficult : Prop) : Prop :=
  judicialEntryAuthority ∨ coveredRefugeException ∨ consentOfPersonInCharge ∨
    (article94_3Satisfied ∧ urgentImminentHarmThreshold ∧ obtainingAuthorityDifficult)

/-- Article 94.2. Applicant and issuing judge classes, authorized districts and signature. -/
def entryAuthorizationIssuanceComplies
    (eligibleApplicant authorizedIssuingJudge signedByIssuer : Prop) : Prop :=
  eligibleApplicant ∧ authorizedIssuingJudge ∧ signedByIssuer

/-- Article 94.3. Required judicial finding concerning expected presence. -/
def entryAuthorizationGroundsMet
    (judgeSatisfiedOfApplicantsReasonableGroundsPersonPresentAtArrest : Prop) : Prop :=
  judgeSatisfiedOfApplicantsReasonableGroundsPersonPresentAtArrest

/-- Article 94.4. Reasonableness and conditions set by issuing judge. -/
def entryAuthorizationConditionsComply
    (termsSetAsJudgeConsidersAppropriateToEnsureReasonableness : Prop) : Prop :=
  termsSetAsJudgeConsidersAppropriateToEnsureReasonableness

/-- Article 94.5. Notice baseline and independently required judicial and contemporaneous statutory safeguards. -/
def dwellingEntryNoticeComplies
    (noticeWithIdentityAndPurpose judicialNoNoticeAuthorization
    reasonableGroundsAtExecutionOfImminentHarm : Prop) : Prop :=
  noticeWithIdentityAndPurpose ∨ (judicialNoNoticeAuthorization ∧
    reasonableGroundsAtExecutionOfImminentHarm)

/-- Article 94.6. Contemporaneous grounds for presence despite issued warrant. -/
def entryAuthorizationExecutionGroundsMet
    (authorizedExecutor reasonableGroundsAtExecutionPersonThere : Prop) : Prop :=
  authorizedExecutor ∧ reasonableGroundsAtExecutionPersonThere

/-- Article 94.7. Access to warrant, promptly if unavailable at the time. -/
def warrantInspectionComplies
    (allowedExaminationByArrestedPersonAndApplicablePersonInCharge warrantInPossession
    promptAccessIfNotInPossession : Prop) : Prop :=
  allowedExaminationByArrestedPersonAndApplicablePersonInCharge ∧ (¬ warrantInPossession →
    promptAccessIfNotInPossession)

/-- Article 94.8. Five mandatory warrant or telewarrant content categories. -/
def entryAuthorizationContentsComply
    (namesPerson identifiesDwelling identifiesAuthorizedExecutor numbered
    identifiesUnderlyingWarrant : Prop) : Prop :=
  namesPerson ∧ identifiesDwelling ∧ identifiesAuthorizedExecutor ∧ numbered ∧
    identifiesUnderlyingWarrant

/-- Article 94.9. Issue applies adapted articles 99–101.1. -/
def incorporatedEntryIssuanceProcedureComplies
    (articles99To101_1AppliedWithNecessaryAdaptations : Prop) : Prop :=
  articles99To101_1AppliedWithNecessaryAdaptations

/-- Article 75. The section-specific detention ends when reasonably no longer necessary. -/
def cessationArrestReleaseRequired (arrestedUnder75 reasonableGroundsDetentionNoLongerNecessary :
    Prop) : Prop :=
  arrestedUnder75 ∧ reasonableGroundsDetentionNoLongerNecessary

/-- Article 76. Ordinary security is the statutory minimum fine plus regulated costs. -/
def ordinarySecurityAmount (minimumFineCents regulatedCostsCents : Nat) : Nat :=
  minimumFineCents + regulatedCostsCents

/-- Article 79. Payment ends the section-specific detention. -/
def securityNonpaymentArrestReleaseRequired (arrestedUnder79 requiredSecurityNowPaid : Prop) :
    Prop :=
  arrestedUnder79 ∧ requiredSecurityNowPaid

/-- Articles 84 and 85. The applicable notice safeguard requires a notice when triggered. -/
def applicableNonPublicEntryNoticeComplies (noticeRequired noticeGivenWithIdentityAndPurpose :
    Prop) : Prop :=
  noticeRequired → noticeGivenWithIdentityAndPurpose

/-- Article 87. Absent the youth route, an unreleasable person must be promptly
placed in peace officer custody. -/
def custodyTransferRequired (delegatedEnforcerArrest cannotRelease youthCustodyException : Prop) :
    Prop :=
  delegatedEnforcerArrest ∧ cannotRelease ∧ ¬ youthCustodyException

/-- Article 90. Compliance allows immediate service, while noncompliance can lead to contempt. -/
def identityOrderDisposition (validOrder complied immediateServiceAllowed contemptAvailable :
    Prop) : Prop :=
  validOrder → (complied → immediateServiceAllowed) ∧ (¬ complied → contemptAvailable)

/-- Article 91. A guilty plea leads to lawful sentencing and a not-guilty plea to a trial date. -/
def enteredPleaDispositionComplies (guiltyPlea notGuiltyPlea convictedAndSentencedLawfully
    trialDateSet : Prop) : Prop :=
  (guiltyPlea → convictedAndSentencedLawfully) ∧ (notGuiltyPlea → trialDateSet)

/-- Article 92. Security may be fixed for a minor up to $500, subject to other applicable rules. -/
def judicialReleaseSecurityWithinAgeLimit (ageYears securityCents : Nat) : Prop :=
  ageYears < 18 → securityCents ≤ 50000

/-- Article 93. Detention ordered on review after release requires a warrant of committal. -/
def reviewCommittalWarrantRequired (detentionOrderedOnReview previouslyReleased : Prop) : Prop :=
  detentionOrderedOnReview ∧ previouslyReleased

/-- Article 94. The trial starts without undue delay and by day eight of the applicable trigger. -/
def continuedDetentionTrialTimely (withoutUndueDelay : Prop) (daysFromApplicableTrigger : Nat) :
    Prop :=
  withoutUndueDelay ∧ daysFromApplicableTrigger ≤ 8

end QuebecLaw.PenalProcedure.ArrestAndWarrants

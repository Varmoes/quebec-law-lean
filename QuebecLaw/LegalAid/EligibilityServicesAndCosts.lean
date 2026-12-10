namespace QuebecLaw.LegalAid.EligibilityServicesAndCosts

/-- Section 0.1. Distinguishes Chapter II legal aid from Chapter III other services. -/
def providesStatutoryServices
    (chapterTwoAid chapterThreeServices : Prop) : Prop :=
  chapterTwoAid ∨ chapterThreeServices

/-- Section 1. Includes regional and qualifying local centres. -/
def isLegalAidCentre
    (regional localUnder32c : Prop) : Prop :=
  regional ∨ localUnder32c

/-- Section 1.0.1. Includes the three defined classes of person. -/
def isChapterTwoPerson
    (natural groupOfNatural nonprofitWithEligibleNaturalMembers : Prop) : Prop :=
  natural ∨ groupOfNatural ∨ nonprofitWithEligibleNaturalMembers

/-- Section 1.1. Distinguishes the three statutory routes to spouse status. -/
def areSpouses
    (marriedOrCivilUnion cohabit deFacto parentsOfSameChild bothAdults cohabitedAtLeastYear :
    Prop) : Prop :=
  (marriedOrCivilUnion ∧ cohabit) ∨ (deFacto ∧ (parentsOfSameChild ∨ (bothAdults ∧
    cohabitedAtLeastYear)))

/-- Section 1.2. Models the minor and adult student categories, subject to prescribed rules. -/
def qualifiesAsFamilyChild
    (livesWithDesignatedPerson minor married parent adult qualifyingStudent spouse : Prop) :
    Prop :=
  (livesWithDesignatedPerson ∧ minor ∧ ¬ married ∧ ¬ parent) ∨ (adult ∧ qualifyingStudent ∧ ¬
    spouse ∧ ¬ parent)

/-- Section 3. Extends court to bodies having judicial or quasi-judicial jurisdiction. -/
def hasChapterTwoCourtStatus
    (court judicial quasiJudicial : Prop) : Prop :=
  court ∨ judicial ∨ quasiJudicial

/-- Section 3.1. Identifies beneficiaries and limits of the scheme's object. -/
def fallsWithinLegalAidObject
    (eligible serviceWithinActAndRegulations : Prop) : Prop :=
  eligible ∧ serviceWithinActAndRegulations

/-- Section 3.2. Lists the four principles as independently assessed obligations. -/
def observesManagementPrinciples
    (neededServices efficiency coordination coherentRegionalApplication : Prop) : Prop :=
  neededServices ∧ efficiency ∧ coordination ∧ coherentRegionalApplication

/-- Section 4. Distinguishes the ordinary route and the special joint review service. -/
def hasGeneralGrantRoute
    (financiallyEligible coveredService jointReviewService : Prop) : Prop :=
  (financiallyEligible ∧ coveredService) ∨ jointReviewService

/-- Section 4.0.1. Models the universal minor grant for offered services. -/
def minorReceivesFreeAid
    (minor serviceOffered : Prop) : Prop :=
  minor ∧ serviceOffered

/-- Section 4.1. Models proof of regulated limits and deemed eligibility. -/
def eligibleForFreeAid
    (demonstratedWithinPrescribedLimits receivesNonSpecialBenefit memberOfFamilyReceivingBenefit
    : Prop) : Prop :=
  demonstratedWithinPrescribedLimits ∨ receivesNonSpecialBenefit ∨
    memberOfFamilyReceivingBenefit

/-- Section 4.2. Models the residual financial eligibility route. -/
def eligibleForContributoryAid
    (eligibleForFree incomeWithinPrescribedLimits : Prop) : Prop :=
  ¬ eligibleForFree ∧ incomeWithinPrescribedLimits

/-- Section 4.3. Models committee discretion on recommendation. -/
def mayDeclareExceptionalFinancialEligibility
    (eligibleOrdinarily recommended exceptional irreparableHarm : Prop) : Prop :=
  ¬ eligibleOrdinarily ∧ recommended ∧ exceptional ∧ irreparableHarm

/-- Section 4.3.1. Tests the express exclusion from coverage of legal advice. -/
def legalAdviceCovered
    (legalAdvice expresslyExcluded : Prop) : Prop :=
  legalAdvice ∧ ¬ expresslyExcluded

/-- Section 4.4. Separates procedural settings from extent of coverage. -/
def mayCoverProceedingStage
    (permittedExtent preAction courtMatter execution : Prop) : Prop :=
  permittedExtent ∧ (preAction ∨ courtMatter ∨ execution)

/-- Section 4.5. Models defence categories and special conditions for summary and Québec penal proceedings. -/
def coveredFirstInstanceDefence
    (firstInstance federalIndictable youthProceeding adultFederalSummary quebecPenal
    custodyOrLivelihoodRisk accusedInterest exceptionalJusticeInterest
    imprisonmentOrCommittalApplication extradition : Prop) : Prop :=
  firstInstance ∧ (federalIndictable ∨ youthProceeding ∨ ((adultFederalSummary ∨ quebecPenal) ∧
    (custodyOrLivelihoodRisk ∨ accusedInterest ∨ exceptionalJusticeInterest)) ∨
    imprisonmentOrCommittalApplication ∨ extradition)

/-- Section 4.6. Separates prosecutor and accused routes for an appeal, judicial review or extraordinary remedy. -/
def coveredCriminalChallenge
    (matterUnder45 prosecutor accused serious appeal leaveGranted : Prop) : Prop :=
  matterUnder45 ∧ (prosecutor ∨ (accused ∧ (serious ∨ (appeal ∧ leaveGranted))))

/-- Section 4.7. Models listed civil categories with each category independently established. -/
def coveredCivilMatter
    (beforeOrToComeBeforeCourt familyCase jointReview supportSurvival capacityOrRepresentation
    minorNameSafety abduction youthProtection designatedBenefits seriousLibertyRestriction
    safetyLivelihoodOrNeedsThreat : Prop) : Prop :=
  beforeOrToComeBeforeCourt ∧ (familyCase ∨ jointReview ∨ supportSurvival ∨
    capacityOrRepresentation ∨ minorNameSafety ∨ abduction ∨ youthProtection ∨
    designatedBenefits ∨ seriousLibertyRestriction ∨ safetyLivelihoodOrNeedsThreat)

/-- Section 4.8. Models six exclusions including plaintiff-specific categories. -/
def excludedCivilMatter
    (plaintiffDefamation electionConsultationOrReferendum specifiedJudicialReview
    plaintiffPromiseBreach plaintiffAlienation parkingAdministrativePenalty : Prop) : Prop :=
  plaintiffDefamation ∨ electionConsultationOrReferendum ∨ specifiedJudicialReview ∨
    plaintiffPromiseBreach ∨ plaintiffAlienation ∨ parkingAdministrativePenalty

/-- Section 4.9. Models covered defence when risk or exceptional justice ground exists. -/
def coveredContemptDefence
    (beforeCourt custodyOrLivelihoodRisk exceptionalJusticeInterest : Prop) : Prop :=
  beforeCourt ∧ (custodyOrLivelihoodRisk ∨ exceptionalJusticeInterest)

/-- Section 4.10. Distinguishes the youth, administrative review and professional drafting routes. -/
def coveredSpecificService
    (minorVoluntaryMeasures youthAlternativeOrReview designatedInternalReview
    professionalDocument necessaryToProtectRightsOrWellbeing : Prop) : Prop :=
  minorVoluntaryMeasures ∨ youthAlternativeOrReview ∨ designatedInternalReview ∨
    (professionalDocument ∧ necessaryToProtectRightsOrWellbeing)

/-- Section 4.11. Models discretionary grounds and the exception to the disproportionality ground. -/
def mayRefuseOrWithdrawCivilAid
    (civil appearsUnfounded probableRightMissing veryLowChance unreasonableCost
    livelihoodOrNeedsThreat probablyUnenforceable unjustifiedRefusal : Prop) : Prop :=
  civil ∧ appearsUnfounded ∧ (probableRightMissing ∨ veryLowChance ∨ (unreasonableCost ∧ ¬
    livelihoodOrNeedsThreat) ∨ probablyUnenforceable ∨ unjustifiedRefusal)

/-- Section 4.11.1. Models the specific withdrawal trigger for joint review services. -/
def mayWithdrawJointReviewAid
    (aidForJointReview advocateNotesAgreementImpossible : Prop) : Prop :=
  aidForJointReview ∧ advocateNotesAgreementImpossible

/-- Section 4.12. Identifies excluded defence of a prosecution for a parking offence. -/
def excludedParkingDefence
    (defence parkingOffenceProsecution : Prop) : Prop :=
  defence ∧ parkingOffenceProsecution

/-- Section 4.13. Models the exceptional discretion with the bar for expressly excluded services. -/
def mayGrantExceptionalService
    (otherwiseUnavailable recommended exceptional irreparableHarm expresslyExcluded : Prop) :
    Prop :=
  otherwiseUnavailable ∧ recommended ∧ exceptional ∧ irreparableHarm ∧ ¬ expresslyExcluded

/-- Section 5. Models classes of fees and expenses subject to contribution and recovery rules. -/
def isOrdinarilyExemptCost
    (firstParagraphGrant assignedProfessional courtCost bailiffOrStenographer authorizedExpert :
    Prop) : Prop :=
  firstParagraphGrant ∧ (assignedProfessional ∨ courtCost ∨ bailiffOrStenographer ∨
    authorizedExpert)

/-- Section 5.1. Limits charges under the special joint review route. -/
def mayChargeJointReviewRecipient
    (secondParagraphGrant withinPrescribedTerms section8321Fees civilCourtTariff : Prop) : Prop
    :=
  secondParagraphGrant ∧ withinPrescribedTerms ∧ (section8321Fees ∨ civilCourtTariff)

/-- Section 6. Identifies payer and eligible provider categories. -/
def grantingBodyPaysExpenses
    (grantedByBody withinRegulations retainedExternalProfessional recipientBailiffOrStenographer
    : Prop) : Prop :=
  grantedByBody ∧ withinRegulations ∧ (retainedExternalProfessional ∨
    recipientBailiffOrStenographer)

/-- Section 8. Models the rule for taxing an adverse party's costs. -/
def costsTaxedAsWithoutAid
    (awardAgainstRecipientsOpponent opponentReceivesAid : Prop) : Prop :=
  awardAgainstRecipientsOpponent ∧ ¬ opponentReceivesAid

/-- Section 9. Identifies the condition linking exigibility to final judgment costs. -/
def interlocutoryCostsDueWithFinalCosts
    (partyReceivesAid costsTaxedDuringProceeding : Prop) : Prop :=
  partyReceivesAid ∧ costsTaxedDuringProceeding

end QuebecLaw.LegalAid.EligibilityServicesAndCosts

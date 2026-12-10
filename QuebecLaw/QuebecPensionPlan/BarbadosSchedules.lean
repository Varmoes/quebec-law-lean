import Std.Internal.Rat

namespace QuebecLaw.QuebecPensionPlan.BarbadosSchedules

/-- Verify applicability of the treaty and selected clauses for the facts and legal date. -/
structure Context where
  clauseApplies : Nat → Nat → Prop

/-- Schedule I, article 1. Québec creditable year based on a contribution or disability pension payment. -/
def quebecCreditableYear (c : Context) (contributionPaid disabilityPensionPaid : Prop) : Prop :=
  c.clauseApplies 1 1 ∧
    (contributionPaid ∨ disabilityPensionPaid)

/-- Schedule I, article 2. Four Barbados benefits covered by the listed insurance legislation. -/
def barbadosCoveredBenefit (c : Context) (oldAgeContributory invalidity survivor funeralGrant : Prop) : Prop :=
  c.clauseApplies 1 2 ∧
    (oldAgeContributory ∨ invalidity ∨ survivor ∨ funeralGrant)

/-- Schedule I, article 3. New social security field exclusion absent extension of the Understanding. -/
def newFieldOutsideUnderstanding (c : Context) (newSocialSecurityField modifiedUnderstandingIncludesField : Prop) : Prop :=
  c.clauseApplies 1 3 ∧
    (newSocialSecurityField ∧ ¬ modifiedUnderstandingIncludesField)

/-- Schedule I, article 4. Four ordinary categories within personal scope. -/
def personalScope (c : Context) (nationalOfParty qualifyingStatelessPerson subjectToPartyLaw derivesRightsFromCoveredPerson : Prop) : Prop :=
  c.clauseApplies 1 4 ∧
    (nationalOfParty ∨ qualifyingStatelessPerson ∨ subjectToPartyLaw ∨ derivesRightsFromCoveredPerson)

/-- Schedule I, article 5. Captures prohibited disadvantage solely from other-party residence. -/
def protectedCrossTerritoryBenefit (c : Context) (coveredBenefit residesInOtherTerritory disadvantageSolelyFromResidence treatyException : Prop) : Prop :=
  c.clauseApplies 1 5 ∧
    (coveredBenefit ∧ residesInOtherTerritory ∧ disadvantageSolelyFromResidence ∧ ¬ treatyException)

/-- Schedule I, article 6. Identifies case exclusively governed by ordinary residence party’s law. -/
def crossTerritorySelfEmployment (c : Context) (ordinarilyResidesInFirstParty ownAccountWorkInOtherOrBoth : Prop) : Prop :=
  c.clauseApplies 1 6 ∧
    (ordinarilyResidesInFirstParty ∧ ownAccountWorkInOtherOrBoth)

/-- Schedule I, article 7. Captures 24-month origin-law rule with approved completion extension. -/
def temporaryAssignment (c : Context) (employedAndAssignedByEmployerAcrossTerritories workForSameEmployer bothInstitutionsApprovedCompletionExtension : Prop) (months : Nat) : Prop :=
  c.clauseApplies 1 7 ∧
    (employedAndAssignedByEmployerAcrossTerritories ∧ workForSameEmployer ∧ (months ≤ 24 ∨ bothInstitutionsApprovedCompletionExtension))

/-- Schedule I, article 8. Captures Barbados residence rule and Québec fallback for dual-coverage ship or aircraft crew. -/
def crewMemberLaw (c : Context) (dualCoverageForCrew : Prop) (residentOfBarbados applicableLawIsBarbados : Bool) : Prop :=
  c.clauseApplies 1 8 ∧
    (dualCoverageForCrew ∧ applicableLawIsBarbados = residentOfBarbados)

/-- Schedule I, article 9. Captures host-law election request and approval exception. -/
def governmentEmploymentElection (c : Context) (crossTerritoryGovernmentEmployment requestedHostLaw employerPartyApproved : Prop) : Prop :=
  c.clauseApplies 1 9 ∧
    (crossTerritoryGovernmentEmployment ∧ requestedHostLaw ∧ employerPartyApproved)

/-- Schedule I, article 10. Captures common agreement modifying listed coverage provisions. -/
def coverageModification (c : Context) (competentPartiesAgreed addressesArticles6Through9 : Prop) : Prop :=
  c.clauseApplies 1 10 ∧
    (competentPartiesAgreed ∧ addressesArticles6Through9)

/-- Schedule I, article 11. Captures Barbados year admitted to Québec totalization if within contributory period and nonoverlapping. -/
def barbadosYearRecognizedInQuebec (c : Context) (noDomesticQuebecEntitlement barbadosCreditableYear withinQuebecContributoryPeriod overlapsQuebecCreditableYear : Prop) : Prop :=
  c.clauseApplies 1 11 ∧
    (noDomesticQuebecEntitlement ∧ barbadosCreditableYear ∧ withinQuebecContributoryPeriod ∧ ¬ overlapsQuebecCreditableYear)

/-- Schedule I, article 12. Captures threshold for recognizing Québec periods only as needed for specified Barbados pensions. -/
def barbadosPensionTotalizationGate (c : Context) (invalidityOrOldAgeContributoryPension domesticBarbadosEntitlement totalizationMeetsMinimum : Prop) : Prop :=
  c.clauseApplies 1 12 ∧
    (invalidityOrOldAgeContributoryPension ∧ ¬ domesticBarbadosEntitlement ∧ totalizationMeetsMinimum)

/-- Schedule I, article 13. Captures third-party period threshold. -/
def thirdPartyTotalizationGate (c : Context) (notEntitledAfterBilateralTotalization thirdPartyHasAgreementsWithBothAllowingTotalization : Prop) : Prop :=
  c.clauseApplies 1 13 ∧
    (notEntitledAfterBilateralTotalization ∧ thirdPartyHasAgreementsWithBothAllowingTotalization)

/-- Schedule I, article 14. Captures arrangement scope and designations. -/
def administrativeArrangementRequirements (c : Context) (agreedByBothParties setsConditionsForApplication designatesLiaisonAgencies : Prop) : Prop :=
  c.clauseApplies 1 14 ∧
    (agreedByBothParties ∧ setsConditionsForApplication ∧ designatesLiaisonAgencies)

/-- Schedule I, article 15. Captures no-charge assistance on treaty application matters. -/
def noChargeMutualAssistance (c : Context) (matterConcernsApplication assistanceWithoutCharge : Prop) : Prop :=
  c.clauseApplies 1 15 ∧
    (matterConcernsApplication ∧ assistanceWithoutCharge)

/-- Schedule I, article 16. Captures confidentiality and purpose limitation subject to disclosure law. -/
def confidentialInterinstitutionalInformation (c : Context) (personalInformationCommunicated legalDisclosureRequired confidential extentOfUseLimitedToTreatyAndCoveredLaw : Prop) : Prop :=
  c.clauseApplies 1 16 ∧
    (personalInformationCommunicated ∧ ¬ legalDisclosureRequired ∧ confidential ∧ extentOfUseLimitedToTreatyAndCoveredLaw)

/-- Schedule I, article 17. Captures direct payment without administrative deductions. -/
def directPaymentWithoutAdminDeduction (c : Context) (paidDirectlyToBeneficiary administrativeCostDeduction : Prop) : Prop :=
  c.clauseApplies 1 17 ∧
    (paidDirectlyToBeneficiary ∧ ¬ administrativeCostDeduction)

/-- Schedule I, article 18. Captures extension of certificate or document fee relief. -/
def extendedFeeRelief (c : Context) (reliefUnderFirstPartyLaw documentsForOtherPartyLaw reliefExtended : Prop) : Prop :=
  c.clauseApplies 1 18 ∧
    (reliefUnderFirstPartyLaw ∧ documentsForOtherPartyLaw ∧ reliefExtended)

/-- Schedule I, article 19. Captures deemed timely presentation to first party. -/
def timelyFilingViaOtherParty (c : Context) (coveredClaimNoticeOrAppeal filedWithCompetentBodyOfOtherParty withinPrescribedTime : Prop) : Prop :=
  c.clauseApplies 1 19 ∧
    (coveredClaimNoticeOrAppeal ∧ filedWithCompetentBodyOfOtherParty ∧ withinPrescribedTime)

/-- Schedule I, article 20. Captures bar on invalidation solely from other-territory production. -/
def crossTerritoryMedicalEvidence (c : Context) (producedUnderArrangement invalidOnlyBecauseProducedInOtherTerritory : Prop) : Prop :=
  c.clauseApplies 1 20 ∧
    (producedUnderArrangement ∧ ¬ invalidOnlyBecauseProducedInOtherTerritory)

/-- Schedule I, article 21. Captures bar to entitlement for a benefit period before commencement. -/
def preCommencementBenefitPeriod (c : Context) (periodBeforeEffectiveDate entitlementConferredByUnderstanding : Prop) : Prop :=
  c.clauseApplies 1 21 ∧
    (periodBeforeEffectiveDate ∧ ¬ entitlementConferredByUnderstanding)

/-- Schedule I, article 22. Captures permission to communicate in an official language. -/
def officialLanguageCommunication (c : Context) (betweenCompetentAuthoritiesOrInstitutions usesOfficialLanguage : Prop) : Prop :=
  c.clauseApplies 1 22 ∧
    (betweenCompetentAuthoritiesOrInstitutions ∧ usesOfficialLanguage)

/-- Schedule I, article 23. Captures purposes of bilateral meetings when necessary. -/
def cooperationMeeting (c : Context) (meetingNecessary resolvesApplicationProblems exploresCooperation : Prop) : Prop :=
  c.clauseApplies 1 23 ∧
    (meetingNecessary ∧ (resolvesApplicationProblems ∨ exploresCooperation))

/-- Schedule I, article 24. Captures survival of acquired rights after denunciation. -/
def acquiredRightsAfterDenunciation (c : Context) (terminatedByDenunciation rightsAlreadyAcquired rightsRemainEffective : Prop) : Prop :=
  c.clauseApplies 1 24 ∧
    (terminatedByDenunciation ∧ rightsAlreadyAcquired ∧ rightsRemainEffective)

/-- Schedule II, paragraph 1. Captures incorporation of Understanding definitions. -/
def sharedDefinitions (c : Context) (usesUnderstandingDefinitions : Prop) : Prop :=
  c.clauseApplies 2 1 ∧
    (usesUnderstandingDefinitions)

/-- Schedule II, paragraph 2. Captures both liaison designations, including possible Québec successor. -/
def liaisonDesignations (c : Context) (quebecSecretariatOrVerifiedSuccessor barbadosNationalInsuranceOffice : Prop) : Prop :=
  c.clauseApplies 2 2 ∧
    (quebecSecretariatOrVerifiedSuccessor ∧ barbadosNationalInsuranceOffice)

/-- Schedule II, paragraph 3. Captures certificate duty after employer supplies pertinent information. -/
def assignmentCertificateGate (c : Context) (assignedPersonWithinArticle7 receivedEmployerInfo issuedByApplicablePartyLiaison : Prop) : Prop :=
  c.clauseApplies 2 3 ∧
    (assignedPersonWithinArticle7 ∧ receivedEmployerInfo ∧ issuedByApplicablePartyLiaison)

/-- Schedule II, paragraph 4. Captures six-month benchmark at month granularity from commencement or engagement. -/
def governmentElectionTimeLimit (c : Context) (engagedBeforeEffectiveDate : Bool) (effectiveMonth engagementMonth electionMonth : Nat) : Prop :=
  c.clauseApplies 2 4 ∧
    (let startMonth := if engagedBeforeEffectiveDate then effectiveMonth else engagementMonth; startMonth ≤ electionMonth ∧ electionMonth ≤ startMonth + 6)

/-- Schedule II, paragraph 5. Captures both parties’ commitment as Article 9 employers. -/
def publicEmployerObligations (c : Context) (article9GovernmentEmployer compliedWithOtherPartyGeneralEmployerDuties : Prop) : Prop :=
  c.clauseApplies 2 5 ∧
    (article9GovernmentEmployer ∧ compliedWithOtherPartyGeneralEmployerDuties)

/-- Schedule II, paragraph 6. Captures filing channels for Barbados benefits from outside Barbados. -/
def barbadosClaimFilingFromAbroad (c : Context) (residesOutsideBarbados claimsBarbadosBenefit filedAtQuebecLiaison filedAtBarbadosLiaison : Prop) : Prop :=
  c.clauseApplies 2 6 ∧
    (residesOutsideBarbados ∧ claimsBarbadosBenefit ∧ (filedAtQuebecLiaison ∨ filedAtBarbadosLiaison))

/-- Schedule II, paragraph 7. Captures forwarding duty for first filing route. -/
def forwardFiledClaim (c : Context) (filedAtLiaisonUnderParagraph6 forwardedToOtherCompetentInstitution includedRequiredDocuments : Prop) : Prop :=
  c.clauseApplies 2 7 ∧
    (filedAtLiaisonUnderParagraph6 ∧ forwardedToOtherCompetentInstitution ∧ includedRequiredDocuments)

/-- Schedule II, paragraph 8. Captures duplicate liaison form requirement. -/
def duplicateLiaisonForm (c : Context) (paragraph7FirstSubparagraphTransmission : Prop) (formCopies : Nat) : Prop :=
  c.clauseApplies 2 8 ∧
    (paragraph7FirstSubparagraphTransmission ∧ formCopies = 2)

/-- Schedule II, paragraph 9. Captures decision notice, recourse information and liaison communication. -/
def notifyDecisionAndRecourse (c : Context) (decisionMade applicantNotified recourseAndDeadlinesExplained otherLiaisonInformed : Prop) : Prop :=
  c.clauseApplies 2 9 ∧
    (decisionMade ∧ applicantNotified ∧ recourseAndDeadlinesExplained ∧ otherLiaisonInformed)

/-- Schedule II, paragraph 10. Captures cost-free transmission of existing medical information. -/
def medicalInformationAlreadyHeld (c : Context) (medicalInformationAlreadyHeld sharedWithoutCharge : Prop) : Prop :=
  c.clauseApplies 2 10 ∧
    (medicalInformationAlreadyHeld ∧ sharedWithoutCharge)

/-- Schedule II, paragraph 11. Captures notice duty triggered by awareness of changed circumstances. -/
def beneficiaryChangeNotice (c : Context) (competentInstitutionAwareOfChange informedOtherCompetentInstitution : Prop) : Prop :=
  c.clauseApplies 2 11 ∧
    (competentInstitutionAwareOfChange ∧ informedOtherCompetentInstitution)

/-- Schedule II, paragraph 12. Captures agreed implementation documents with institutional approval. -/
def formsByAgreement (c : Context) (liaisonAgenciesAgreed competentInstitutionsApproved : Prop) : Prop :=
  c.clauseApplies 2 12 ∧
    (liaisonAgenciesAgreed ∧ competentInstitutionsApproved)

/-- Schedule II, paragraph 13. Captures beneficiary counts and benefit totals by category in the agreed annual exchange. -/
def annualBenefitStatistics (c : Context) (agreedForm exchangedCountsByCategory exchangedTotalsByCategory : Prop) : Prop :=
  c.clauseApplies 2 13 ∧
    (agreedForm ∧ exchangedCountsByCategory ∧ exchangedTotalsByCategory)

/-- Schedule II, paragraph 14. Captures same commencement date for both instruments. -/
def sameCommencement (c : Context) (understandingEffectiveDay arrangementEffectiveDay : Nat) : Prop :=
  c.clauseApplies 2 14 ∧
    (understandingEffectiveDay = arrangementEffectiveDay)

end QuebecLaw.QuebecPensionPlan.BarbadosSchedules

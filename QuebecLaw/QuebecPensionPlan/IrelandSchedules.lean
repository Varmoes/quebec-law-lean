namespace QuebecLaw.QuebecPensionPlan.IrelandSchedules

inductive Party where
  | quebec | ireland
  deriving DecidableEq

/-- Verify the relevant treaty or arrangement version, applicable period and article. -/
structure Context where
  understandingArticleApplies : Nat → Prop
  arrangementArticleApplies : Nat → Prop

/-- Schedule I, article 1. Definitions. -/
def isNational (c : Context)
    (party : Party)
    (canadianCitizen quebecResident irishNational : Prop)
    : Prop :=
  c.understandingArticleApplies 1 ∧
    (match party with | .quebec => canadianCitizen ∧ quebecResident | .ireland => irishNational)

/-- Schedule I, article 2. Legislation to which the understanding applies. -/
def expandedCoverage (c : Context)
    (existingSystem newCategory timelyNotification newBranch treatyAmended : Prop)
    : Prop :=
  c.understandingArticleApplies 2 ∧
    ((existingSystem ∧ newCategory ∧ ¬ newBranch ∧ ¬ timelyNotification) ∨ (newBranch ∧ treatyAmended))

/-- Schedule I, article 3. Persons to whom this understanding applies. -/
def personalScope (c : Context)
    (subjectNowOrPreviously acquiredRights treatyException : Prop)
    : Prop :=
  c.understandingArticleApplies 3 ∧
    ((subjectNowOrPreviously ∨ acquiredRights) ∧ ¬ treatyException)

/-- Schedule I, article 4. Equality of treatment. -/
def equalTreatmentRequired (c : Context)
    (article3PersonOrSurvivorOrDependant exceptionApplies : Prop)
    : Prop :=
  c.understandingArticleApplies 4 ∧
    (article3PersonOrSurvivorOrDependant ∧ ¬ exceptionApplies)

/-- Schedule I, article 5. Export of benefits. -/
def residenceReductionProhibited (c : Context)
    (benefitAcquired livesInOtherParty solelyBecauseOfResidence exceptionApplies : Prop)
    : Prop :=
  c.understandingArticleApplies 5 ∧
    (benefitAcquired ∧ livesInOtherParty ∧ solelyBecauseOfResidence ∧ ¬ exceptionApplies)

/-- Schedule I, article 6. General rule. -/
def ordinaryWorkplaceLaw (c : Context)
    (workParty : Party)
    (employedOrSelfEmployed exceptionApplies : Prop)
    (applicableParty : Party)
    : Prop :=
  c.understandingArticleApplies 6 ∧
    (employedOrSelfEmployed ∧ ¬ exceptionApplies ∧ applicableParty = workParty)

/-- Schedule I, article 7. Self-employed persons. -/
def crossBorderSelfEmploymentLaw (c : Context)
    (residenceParty applicableParty : Party)
    (selfEmployedInOtherOrBoth : Prop)
    : Prop :=
  c.understandingArticleApplies 7 ∧
    (selfEmployedInOtherOrBoth ∧ applicableParty = residenceParty)

/-- Schedule I, article 8. Detached persons. -/
def postingRetainsSendingLaw (c : Context)
    (months : Nat)
    (sameEmployer crossBorderPosting subjectToSendingLaw bothInstitutionsApprove : Prop)
    : Prop :=
  c.understandingArticleApplies 8 ∧
    (sameEmployer ∧ crossBorderPosting ∧ subjectToSendingLaw ∧ (months ≤ 24 ∨ bothInstitutionsApprove))

/-- Schedule I, article 9. Travelling personnel employed in international transport. -/
def dualCrewEmploymentLaw (c : Context)
    (irishFlag : Bool)
    (otherwiseCoveredByBoth : Prop)
    (applicableParty : Party)
    : Prop :=
  c.understandingArticleApplies 9 ∧
    (otherwiseCoveredByBoth ∧ applicableParty = (if irishFlag then .ireland else .quebec))

/-- Schedule I, article 10. Persons in government service. -/
def publicServiceHomeLawElection (c : Context)
    (employerPartyNational territorialResidenceAndGovernmentService timelyElection : Prop)
    : Prop :=
  c.understandingArticleApplies 10 ∧
    (employerPartyNational ∧ territorialResidenceAndGovernmentService ∧ timelyElection)

/-- Schedule I, article 11. Derogation from the provisions on coverage. -/
def coverageDerogationAvailable (c : Context)
    (bothCompetentAuthoritiesAgree derogationFromArticle6To10 : Prop)
    : Prop :=
  c.understandingArticleApplies 11 ∧
    (bothCompetentAuthoritiesAgree ∧ derogationFromArticle6To10)

/-- Schedule I, article 12. Acceptance of periods of insurance and totalisation. -/
def foreignPeriodTotalisable (c : Context)
    (periodsUnderBoth notDomesticallyEligible periodsNonoverlapping necessaryForEntitlement : Prop)
    : Prop :=
  c.understandingArticleApplies 12 ∧
    (periodsUnderBoth ∧ notDomesticallyEligible ∧ periodsNonoverlapping ∧ necessaryForEntitlement)

/-- Schedule I, article 13. Benefits under the legislation of québec. -/
def quebecRecognizesContributionYear (c : Context)
    (certifiedIrishWeeks : Nat)
    (notDomesticallyEligible includedInQuebecContributoryPeriod : Prop)
    : Prop :=
  c.understandingArticleApplies 13 ∧
    (notDomesticallyEligible ∧ includedInQuebecContributoryPeriod ∧ 13 ≤ certifiedIrishWeeks)

/-- Schedule I, article 14. Benefits under the legislation of ireland. -/
def irelandRecognizesFiftyTwoWeeks (c : Context)
    (year : Nat)
    (deathGrant : Bool)
    (notDomesticallyEligible certifiedQuebecPeriod : Prop)
    (recognizedWeeks : Nat)
    : Prop :=
  c.understandingArticleApplies 14 ∧
    (notDomesticallyEligible ∧ certifiedQuebecPeriod ∧ (if deathGrant then 1971 else 1966) ≤ year ∧ recognizedWeeks = 52)

/-- Schedule I, article 15. Administrative arrangement. -/
def arrangementEstablishesTerms (c : Context)
    (agreedByBoth specifiesApplicationTerms designatesBothLiaisonAgencies : Prop)
    : Prop :=
  c.understandingArticleApplies 15 ∧
    (agreedByBoth ∧ specifiesApplicationTerms ∧ designatesBothLiaisonAgencies)

/-- Schedule I, article 16. Claim for benefits. -/
def equivalentClaimDeemedFiled (c : Context)
    (filedAfterEntryIntoForce requestsOtherLegislation disclosesOtherPeriodsAtClaim : Prop)
    : Prop :=
  c.understandingArticleApplies 16 ∧
    (filedAfterEntryIntoForce ∧ (requestsOtherLegislation ∨ disclosesOtherPeriodsAtClaim))

/-- Schedule I, article 17. Payment of benefits. -/
def cashBenefitPaymentComplies (c : Context)
    (party : Party)
    (directToBeneficiary authorizedAgentAppropriate payerCurrency noPaymentDeductions : Prop)
    : Prop :=
  c.understandingArticleApplies 17 ∧
    ((directToBeneficiary ∨ (party = .ireland ∧ authorizedAgentAppropriate)) ∧ payerCurrency ∧ noPaymentDeductions)

/-- Schedule I, article 18. Delay of presentation. -/
def crossFiledSubmissionTimely (c : Context)
    (filedWithOtherCorrespondingBody withinDomesticTime : Prop)
    : Prop :=
  c.understandingArticleApplies 18 ∧
    (filedWithOtherCorrespondingBody ∧ withinDomesticTime)

/-- Schedule I, article 19. Medical reports. -/
def medicalReportArrangementsRequired (c : Context)
    (requestedByOtherCompetentInstitution residentInReceivingParty : Prop)
    : Prop :=
  c.understandingArticleApplies 19 ∧
    (requestedByOtherCompetentInstitution ∧ residentInReceivingParty)

/-- Schedule I, article 20. Exemption of fees and authentication. -/
def authenticationExempt (c : Context)
    (documentRequiredForUnderstanding : Prop)
    : Prop :=
  c.understandingArticleApplies 20 ∧
    (documentRequiredForUnderstanding)

/-- Schedule I, article 21. Protection of personal information. -/
def informationUseCompliance (c : Context)
    (crossInstitutionIdentifyingInformation disclosureRequiredByLaw confidential usedOnlyForUnderstanding : Prop)
    : Prop :=
  c.understandingArticleApplies 21 ∧
    ((crossInstitutionIdentifyingInformation ∧ ¬ disclosureRequiredByLaw) → confidential ∧ usedOnlyForUnderstanding)

/-- Schedule I, article 22. Mutual assistance. -/
def mutualAssistanceComplies (c : Context)
    (requiredInformationExchanged assistanceFree measuresAndChangesShared difficultiesNotified : Prop)
    : Prop :=
  c.understandingArticleApplies 22 ∧
    (requiredInformationExchanged ∧ assistanceFree ∧ measuresAndChangesShared ∧ difficultiesNotified)

/-- Schedule I, article 23. Reimbursement between institutions. -/
def medicalReportReimbursementRequired (c : Context)
    (reportProducedUnder19 existingInformationOnly : Prop)
    : Prop :=
  c.understandingArticleApplies 23 ∧
    (reportProducedUnder19 ∧ ¬ existingInformationOnly)

/-- Schedule I, article 24. Communication. -/
def officialLanguageCommunicationPermitted (c : Context)
    (authorizedBody communicationWithCounterpart officialLanguageOfEitherParty : Prop)
    : Prop :=
  c.understandingArticleApplies 24 ∧
    (authorizedBody ∧ communicationWithCounterpart ∧ officialLanguageOfEitherParty)

/-- Schedule I, article 25. Settlement of disputes. -/
def disputeReferralRequired (c : Context)
    (interpretationOrApplicationDispute unresolvedByAuthorities requestedByParty : Prop)
    : Prop :=
  c.understandingArticleApplies 25 ∧
    (interpretationOrApplicationDispute ∧ unresolvedByAuthorities ∧ requestedByParty)

/-- Schedule I, article 26. Transitional provisions. -/
def treatyPaymentPeriodPermitted (c : Context)
    (paymentPeriodStartsAtOrAfterEntryIntoForce : Prop)
    : Prop :=
  c.understandingArticleApplies 26 ∧
    (paymentPeriodStartsAtOrAfterEntryIntoForce)

/-- Schedule I, article 27. Coming into force and duration. -/
def denunciationPreservesAcquiredRights (c : Context)
    (terminatedByDenunciation acquiredRight : Prop)
    : Prop :=
  c.understandingArticleApplies 27 ∧
    (terminatedByDenunciation ∧ acquiredRight)

/-- Schedule II, article 1. Definitions. -/
def arrangementUsesTreatyDefinition (c : Context)
    (termOtherThanUnderstanding : Prop)
    : Prop :=
  c.arrangementArticleApplies 1 ∧
    (termOtherThanUnderstanding)

/-- Schedule II, article 2. Liaison agencies. -/
def liaisonDirectCommunicationPermitted (c : Context)
    (authorizedLiaisonAgency counterpartOrAffectedPerson : Prop)
    : Prop :=
  c.arrangementArticleApplies 2 ∧
    (authorizedLiaisonAgency ∧ counterpartOrAffectedPerson)

/-- Schedule II, article 3. Certificate of coverage. -/
def coverageCertificateRequired (c : Context)
    (underTreatyArticles7To11 worksInOtherParty remainsSubjectToHomeLaw : Prop)
    : Prop :=
  c.arrangementArticleApplies 3 ∧
    (underTreatyArticles7To11 ∧ worksInOtherParty ∧ remainsSubjectToHomeLaw)

/-- Schedule II, article 4. Old age, retirement, invalidity and survivors’ benefits. -/
def benefitClaimRecipientPermitted (c : Context)
    (claimUnderPartIII liaisonOfEitherParty competentInstitutionWhoseLawApplies : Prop)
    : Prop :=
  c.arrangementArticleApplies 4 ∧
    (claimUnderPartIII ∧ (liaisonOfEitherParty ∨ competentInstitutionWhoseLawApplies))

/-- Schedule II, article 5. Reimbursement between institutions. -/
def annualReportCostStatementRequired (c : Context)
    (calendarYearEnd reportProducedForOrAtCostOfOtherInstitution : Prop)
    : Prop :=
  c.arrangementArticleApplies 5 ∧
    (calendarYearEnd ∧ reportProducedForOrAtCostOfOtherInstitution)

/-- Schedule II, article 6. Forms. -/
def implementingFormApproved (c : Context)
    (necessaryToImplement arrangementByCommonAgreement ofCompetentInstitutionsAndAgencies : Prop)
    : Prop :=
  c.arrangementArticleApplies 6 ∧
    (necessaryToImplement ∧ arrangementByCommonAgreement ∧ ofCompetentInstitutionsAndAgencies)

/-- Schedule II, article 7. Statistics. -/
def annualStatisticsExchangeComplies (c : Context)
    (agreedForm annualData countsAndTotalsByCategory : Prop)
    : Prop :=
  c.arrangementArticleApplies 7 ∧
    (agreedForm ∧ annualData ∧ countsAndTotalsByCategory)

/-- Schedule II, article 8. Coming into force and denunciation. -/
def arrangementTreatyLinkedStatus (c : Context)
    (treatyEntry arrangementEntry : Nat)
    (treatyDenounced arrangementDenounced : Prop)
    : Prop :=
  c.arrangementArticleApplies 8 ∧
    (arrangementEntry = treatyEntry ∧ (treatyDenounced → arrangementDenounced))

/-- Schedule I, article 13(3)(b). Exact proration before any domestic rounding. -/
def quebecProratedFlatRate (c : Context) (entitledByTotalisation : Prop)
    (quebecContributionPeriods contributoryPeriod flatRate payable : Nat) : Prop :=
  c.understandingArticleApplies 13 ∧ entitledByTotalisation ∧
    0 < contributoryPeriod ∧ quebecContributionPeriods ≤ contributoryPeriod ∧
    payable * contributoryPeriod = flatRate * quebecContributionPeriods

/-- Schedule I, article 14(2)(b)(iii). Special credit for the last quarter of 1970. -/
def irelandRecognizesDeathGrantQuarter (c : Context)
    (notDomesticallyEligible certifiedQuebecQuarter : Prop) (weeks : Nat) : Prop :=
  c.understandingArticleApplies 14 ∧ notDomesticallyEligible ∧
    certifiedQuebecQuarter ∧ weeks = 13

/-- Schedule I, article 14(3)(a). Exact proration for qualifying benefit types. -/
def irishProratedBenefit (c : Context)
    (entitledByTotalisation neitherDeathGrantNorOrphansAllowance : Prop)
    (irishReckonable weeksRecognizedUnder14_2a theoreticalBenefit payable : Nat) : Prop :=
  c.understandingArticleApplies 14 ∧ entitledByTotalisation ∧
    neitherDeathGrantNorOrphansAllowance ∧
    0 < irishReckonable + weeksRecognizedUnder14_2a ∧
    payable * (irishReckonable + weeksRecognizedUnder14_2a) = theoreticalBenefit * irishReckonable

/-- Schedule I, article 14(4). The Irish obligation may be absent even though
the Québec totalisation route still considers the periods under article 13. -/
def irelandNotRequiredToAward (c : Context) (domesticWeeks : Nat)
    (domesticRight : Prop) : Prop :=
  c.understandingArticleApplies 14 ∧ domesticWeeks < 52 ∧ ¬ domesticRight

/-- Schedule I, article 26(2)(c). Protected date for a timely totalised benefit claim. -/
def earlyTotalisedClaimRightDate (c : Context)
    (partIII totalisedBenefit withinTwoYearsOfEntry qualifyingEventEstablished : Prop)
    (entryDate qualifyingEventDate rightsDate : Nat) : Prop :=
  c.understandingArticleApplies 26 ∧ partIII ∧ totalisedBenefit ∧ withinTwoYearsOfEntry ∧
    qualifyingEventEstablished ∧ rightsDate = max entryDate qualifyingEventDate

/-- Schedule II, article 3(2). Required recipients of certificate copies. -/
def coverageCertificateCopiesComply (c : Context)
    (sentToOtherAgency sentToPerson applicableEmployer sentToEmployer : Prop) : Prop :=
  c.arrangementArticleApplies 3 ∧ sentToOtherAgency ∧ sentToPerson ∧
    (applicableEmployer → sentToEmployer)

/-- Schedule II, article 4(8). Notifications and information after a decision. -/
def benefitDecisionNoticesComply (c : Context)
    (claimantNotified reconsiderationOrAppealInformation limitsIncluded
      counterpartNotifiedOnLiaisonForm : Prop) : Prop :=
  c.arrangementArticleApplies 4 ∧ claimantNotified ∧ reconsiderationOrAppealInformation ∧
    limitsIncluded ∧ counterpartNotifiedOnLiaisonForm

end QuebecLaw.QuebecPensionPlan.IrelandSchedules

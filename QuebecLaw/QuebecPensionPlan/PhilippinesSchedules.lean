import Std

namespace QuebecLaw.QuebecPensionPlan.PhilippinesSchedules

/-- The applicable agreement and arrangement must be verified for the event in question. -/
structure Applicability where
  verifiedTreatyText : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTreatyText ∧ a.verifiedTemporalScope

/-- Schedule I, Article 1. Period of insurance uses qualifying Québec years and Philippine contribution months. -/
def coveredInsurancePeriod (a : Applicability) (quebecYear contributionsPaid disabilityPensionPaid equivalentYear philippineMonth contributionPaidOrCredited : Prop) : Prop :=
  a.verified ∧ ((quebecYear ∧ (contributionsPaid ∨ disabilityPensionPaid ∨ equivalentYear)) ∨ (philippineMonth ∧ contributionPaidOrCredited))

/-- Schedule I, Article 2. Listed pensions law, later amendments and restriction on covering new social security branches. -/
def materialCoverage (a : Applicability) (quebecPensionPlan philippineRetirementDisabilityOrDeath modifiesCoveredLegislation newBranch agreementModifiedToCover : Prop) : Prop :=
  a.verified ∧ ((quebecPensionPlan ∨ philippineRetirementDisabilityOrDeath ∨ modifiesCoveredLegislation) ∧ (newBranch → agreementModifiedToCover))

/-- Schedule I, Article 3. Personal scope includes nationals, refugees, stateless persons and other insured or rights holders. -/
def personalCoverage (a : Applicability) (national recognizedRefugee recognizedStatelessPerson subjectToPartyLegislation acquiredStatutoryRights : Prop) : Prop :=
  a.verified ∧ (national ∨ recognizedRefugee ∨ recognizedStatelessPerson ∨ subjectToPartyLegislation ∨ acquiredStatutoryRights)

/-- Schedule I, Article 4. Covered persons receive national treatment subject to treaty exceptions. -/
def equalTreatment (a : Applicability) (coveredPerson treatyException treatedAsNational : Prop) : Prop :=
  a.verified ∧ (coveredPerson ∧ ¬ treatyException → treatedAsNational)

/-- Schedule I, Article 5. Benefits payable in other territory without reduction solely on account of residence or stay. -/
def exportBenefits (a : Applicability) (eligibleBenefit treatyException residenceOrSojournInOtherParty payableThere noAdverseChangeSolelyFromResidence : Prop) : Prop :=
  a.verified ∧ (eligibleBenefit ∧ ¬ treatyException ∧ residenceOrSojournInOtherParty → payableThere ∧ noAdverseChangeSolelyFromResidence)

/-- Schedule I, Article 6. Ordinary applicable law is territory of work, subject to exceptions. -/
def ordinaryCoverage (a : Applicability) (worksInParty treatyException subjectOnlyToWorkTerritory : Prop) : Prop :=
  a.verified ∧ (worksInParty ∧ ¬ treatyException → subjectOnlyToWorkTerritory)

/-- Schedule I, Article 7. Self-employed cross-border worker subject only to residence legislation. -/
def selfEmploymentCoverage (a : Applicability) (residentOfParty ownAccountWorkInOtherPartyOrBoth subjectOnlyToResidenceLaw : Prop) : Prop :=
  a.verified ∧ (residentOfParty ∧ ownAccountWorkInOtherPartyOrBoth → subjectOnlyToResidenceLaw)

/-- Schedule I, Article 8. Home jurisdiction remains applicable up to 60 months or upon approved extension. -/
def detachmentCoverage (a : Applicability) (months : Nat) (initiallySubject temporarilySent bothInstitutionsApproveExtension : Prop) : Prop :=
  a.verified ∧ (initiallySubject ∧ temporarilySent ∧ (months ≤ 60 ∨ bothInstitutionsApproveExtension))

/-- Schedule I, Article 9. Branch regime for qualifying international transport personnel subject to residence priority. -/
def travellingPersonnelBranchRule (a : Applicability) (carrierWorksInBoth byAirOrSea employedByBranchInOtherParty worksMainlyInResidenceTerritory : Prop) : Prop :=
  a.verified ∧ (carrierWorksInBoth ∧ byAirOrSea ∧ employedByBranchInOtherParty ∧ ¬ worksMainlyInResidenceTerritory)

/-- Schedule I, Article 10. Locally serving government employee may elect employer legislation if national and within statutory six months. -/
def governmentEmployeeChoice (a : Applicability) (monthsFromApplicableStart : Nat) (residentInHost locallyInOtherPartysGovernmentService nationalOfEmployingParty : Prop) : Prop :=
  a.verified ∧ (residentInHost ∧ locallyInOtherPartysGovernmentService ∧ nationalOfEmployingParty ∧ monthsFromApplicableStart ≤ 6)

/-- Schedule I, Article 11. Competent authorities may mutually depart from coverage rules for person or class. -/
def commonCoverageDerogation (a : Applicability) (bothAuthoritiesAgree coveredPersonsOrCategories rules6To10 : Prop) : Prop :=
  a.verified ∧ (bothAuthoritiesAgree ∧ coveredPersonsOrCategories ∧ rules6To10)

/-- Schedule I, Article 12. Totalize non-overlapping periods to extent necessary where domestic periods do not qualify. -/
def totalizeNonOverlappingPeriods (a : Applicability) (insuredInBoth ineligibleOnDomesticPeriods nonOverlapping necessaryForEntitlement : Prop) : Prop :=
  a.verified ∧ (insuredInBoth ∧ ineligibleOnDomesticPeriods ∧ nonOverlapping ∧ necessaryForEntitlement)

/-- Schedule I, Article 13. Québec recognizes contribution year with at least three certified Philippine months within its contributory period. -/
def quebecCreditsPhilippineYear (a : Applicability) (certifiedMonths : Nat) (independentEntitlement withinQuebecContributoryPeriod : Prop) : Prop :=
  a.verified ∧ (¬ independentEntitlement ∧ 3 ≤ certifiedMonths ∧ withinQuebecContributoryPeriod)

/-- Schedule I, Article 14. Multiply theoretical Philippine monthly pension by domestic periods over required minimum after totalization. -/
def philippinesProratedPension (a : Applicability) (theoreticalPension actualDomesticMonths minimumDomesticMonths monthlyAmount : Nat) (qualifiesByTotalization : Prop) : Prop :=
  a.verified ∧ (qualifiesByTotalization ∧ 0 < minimumDomesticMonths ∧ monthlyAmount * minimumDomesticMonths = theoreticalPension * actualDomesticMonths)

/-- Schedule I, Article 15. Third-party insurance considered if bilateral totalization insufficient and both agreements qualify. -/
def thirdPartyTotalization (a : Applicability) (notEntitledAfterBilateralTotalization instrumentsWithBothParties containTotalizationRules : Prop) : Prop :=
  a.verified ∧ (notEntitledAfterBilateralTotalization ∧ instrumentsWithBothParties ∧ containTotalizationRules)

/-- Schedule I, Article 16. Administrative arrangement agreed jointly and designates liaison agency of each party. -/
def arrangementAuthority (a : Applicability) (agreedByBothParties designatesLiaisonAgencies : Prop) : Prop :=
  a.verified ∧ (agreedByBothParties ∧ designatesLiaisonAgencies)

/-- Schedule I, Article 17. Claim deemed filed for corresponding benefit with original receipt date on either qualifying trigger. -/
def deemCrossBorderClaim (a : Applicability) (initialReceipt deemedReceipt : Nat) (postCommencement correspondingBenefit claimantRequests claimantReportsOtherPeriods : Prop) : Prop :=
  a.verified ∧ (postCommencement ∧ correspondingBenefit ∧ (claimantRequests ∨ claimantReportsOtherPeriods) ∧ deemedReceipt = initialReceipt)

/-- Schedule I, Article 18. Currency routes for Québec institution and Philippine institution by beneficiary residence. -/
def paymentCurrencyCompliance (a : Applicability) (payorQuebec payorPhilippines beneficiaryInPhilippines CanadianCurrency PhilippineCurrency freelyConvertible : Prop) : Prop :=
  a.verified ∧ (((payorQuebec ∧ CanadianCurrency) ∨ (payorPhilippines ∧ ((beneficiaryInPhilippines ∧ PhilippineCurrency) ∨ (¬ beneficiaryInPhilippines ∧ freelyConvertible)))))

/-- Schedule I, Article 19. Timely presentation to corresponding authority of other party preserves filing date. -/
def timelyCrossBorderFiling (a : Applicability) (filedDate deemedFiledDate : Nat) (appropriateOtherAuthority withinOriginalDeadline : Prop) : Prop :=
  a.verified ∧ (appropriateOtherAuthority ∧ withinOriginalDeadline ∧ deemedFiledDate = filedDate)

/-- Schedule I, Article 20. Competent institution arranges requested report for persons in its territory. -/
def medicalReportRequest (a : Applicability) (requestFromCompetentInstitution locatedInOtherTerritory requiredReport otherInstitutionArranges : Prop) : Prop :=
  a.verified ∧ (requestFromCompetentInstitution ∧ locatedInOtherTerritory ∧ requiredReport → otherInstitutionArranges)

/-- Schedule I, Article 21. Domestic relief extends to equivalent treaty certificates and documents. -/
def reciprocalDocumentFeeRelief (a : Applicability) (domesticFeeRelief equivalentTreatyDocument sameReliefGranted : Prop) : Prop :=
  a.verified ∧ (domesticFeeRelief ∧ equivalentTreatyDocument → sameReliefGranted)

/-- Schedule I, Article 22. Exchanged identifying information confidential and treaty-use only, subject to statutory disclosure. -/
def informationConfidentiality (a : Applicability) (identifyingInformation exchangedBetweenInstitutions disclosureRequiredByLaw confidential usedOnlyForUnderstanding : Prop) : Prop :=
  a.verified ∧ (identifyingInformation ∧ exchangedBetweenInstitutions ∧ ¬ disclosureRequiredByLaw → confidential ∧ usedOnlyForUnderstanding)

/-- Schedule I, Article 23. Competent authorities exchange needed information and assist without fee under this provision. -/
def mutualAdministrativeAssistance (a : Applicability) (requiredForApplication informationCommunicated assistanceFree : Prop) : Prop :=
  a.verified ∧ (requiredForApplication → informationCommunicated ∧ assistanceFree)

/-- Schedule I, Article 24. Reimburse production of Article 20 reports, excluding transmission of existing information. -/
def medicalReportReimbursement (a : Applicability) (reportProducedUnderArticle20 priorInformationOnly costsReimbursed : Prop) : Prop :=
  a.verified ∧ (reportProducedUnderArticle20 ∧ ¬ priorInformationOnly → costsReimbursed)

/-- Schedule I, Article 25. Decision may be communicated directly to a person in other territory. -/
def directCommunication (a : Applicability) (decisionOfTribunalOrInstitution recipientResidentInOtherTerritory : Prop) : Prop :=
  a.verified ∧ (decisionOfTribunalOrInstitution ∧ recipientResidentInOtherTerritory)

/-- Schedule I, Article 26. Unresolved dispute referred to ad hoc joint commission upon request of either party. -/
def referDisputeForConciliation (a : Applicability) (disputeUnderUnderstanding unresolvedByAuthorities eitherPartyRequested : Prop) : Prop :=
  a.verified ∧ (disputeUnderUnderstanding ∧ unresolvedByAuthorities ∧ eitherPartyRequested)

/-- Schedule I, Article 27. Treaty confers no payment for pre-commencement period. -/
def barPreCommencementPayment (a : Applicability) (benefitPeriodDate commencementDate : Nat) : Prop :=
  a.verified ∧ (commencementDate ≤ benefitPeriodDate)

/-- Schedule I, Article 28. Rights acquired under agreement survive termination after denunciation. -/
def acquiredRightsProtected (a : Applicability) (terminatedAfterDenunciation previouslyAcquiredRight : Prop) : Prop :=
  a.verified ∧ (terminatedAfterDenunciation ∧ previouslyAcquiredRight)

/-- Schedule II, Article 1. Terms other than the defined agreement take their treaty meanings. -/
def arrangementInterpretation (a : Applicability) (notDefinedInArrangement meaningGivenByUnderstanding : Prop) : Prop :=
  a.verified ∧ (notDefinedInArrangement ∧ meaningGivenByUnderstanding)

/-- Schedule II, Article 2. Recognize each party's designated liaison agency. -/
def liaisonDesignation (a : Applicability) (quebecNamedOrValidlyRedesignated agencyPhilippineDesignated : Prop) : Prop :=
  a.verified ∧ (quebecNamedOrValidlyRedesignated ∨ agencyPhilippineDesignated)

/-- Schedule II, Article 3. Liaison of party whose legislation applies issues certificate for qualifying cross-border coverage. -/
def certificateOfCoverage (a : Applicability) (remainsUnderFirstPartysLaw workingInOtherTerritory governedByCoverage7To11 issuerIsFirstLiaison : Prop) : Prop :=
  a.verified ∧ (remainsUnderFirstPartysLaw ∧ workingInOtherTerritory ∧ governedByCoverage7To11 → issuerIsFirstLiaison)

/-- Schedule II, Article 4. Claims may be presented to either liaison or applicable competent institution. -/
def claimPresentation (a : Applicability) (filedWithEitherLiaison filedWithApplicableCompetentInstitution : Prop) : Prop :=
  a.verified ∧ (filedWithEitherLiaison ∨ filedWithApplicableCompetentInstitution)

/-- Schedule II, Article 5. Year-end itemized costs statement and supporting documents for qualifying medical reports. -/
def reportCostsStatement (a : Applicability) (endOfCalendarYear producedReportAtOtherInstitutionsExpense statementAndDocumentsSent : Prop) : Prop :=
  a.verified ∧ (endOfCalendarYear ∧ producedReportAtOtherInstitutionsExpense → statementAndDocumentsSent)

/-- Schedule II, Article 6. Forms determined jointly by competent institutions and responsible agencies. -/
def commonForms (a : Applicability) (neededToImplementArrangement jointlyDeterminedByCompetentInstitutionsAndAgencies : Prop) : Prop :=
  a.verified ∧ (neededToImplementArrangement ∧ jointlyDeterminedByCompetentInstitutionsAndAgencies)

/-- Schedule II, Article 7. Optional annual statistics exchange includes beneficiary counts and total amounts by benefit type. -/
def exchangeAnnualStatistics (a : Applicability) (liaisonAgencies agreedForm includesBeneficiaryCountsAndAmounts byBenefitType : Prop) : Prop :=
  a.verified ∧ (liaisonAgencies ∧ agreedForm ∧ includesBeneficiaryCountsAndAmounts ∧ byBenefitType)

/-- Schedule II, Article 8. Arrangement enters into force on same date as Understanding. -/
def arrangementCommencement (a : Applicability) (understandingDate arrangementDate : Nat) : Prop :=
  a.verified ∧ (arrangementDate = understandingDate)

/-- Schedule I, Article 13(3). Prorate the Québec flat-rate component only after
qualifying by totalization, using verified periods in a common unit. -/
def quebecFlatRatePortion (a : Applicability)
    (ordinaryFlatRate quebecPeriods contributoryPeriod prorated : Nat)
    (qualifiesByTotalization : Prop) : Prop :=
  a.verified ∧ qualifiesByTotalization ∧ 0 < contributoryPeriod ∧
    quebecPeriods ≤ contributoryPeriod ∧
    prorated * contributoryPeriod = ordinaryFlatRate * quebecPeriods

/-- Schedule I, Article 14(2)(a). Each Québec-certified year yields twelve months
for the Philippine totalization route. Overlap remains governed by Article 12. -/
def philippineCreditForQuebecYear (a : Applicability)
    (creditedMonths : Nat) (quebecPeriodCertified noDomesticEntitlement : Prop) : Prop :=
  a.verified ∧ quebecPeriodCertified ∧ noDomesticEntitlement ∧ creditedMonths = 12

end QuebecLaw.QuebecPensionPlan.PhilippinesSchedules

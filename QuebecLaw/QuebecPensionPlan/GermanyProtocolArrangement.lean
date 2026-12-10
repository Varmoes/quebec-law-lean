namespace QuebecLaw.QuebecPensionPlan.GermanyProtocolArrangement

/-- Independent verification of the instrument and applicable version. -/
structure Applicability where
  verifiedInstrumentApplies : Prop

/-- Schedule 2, para. 1. Ordinary German institutional treatment of CPP periods as equivalent to QPP periods for agreement purposes. -/
def canadaPensionPlanEquivalence (law : Applicability)
    (cppInsurancePeriod treatedAsQuebecPeriodByGermanInstitution : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (cppInsurancePeriod → treatedAsQuebecPeriodByGermanInstitution)

/-- Schedule 2, para. 2. Includes nationals of States within scope of either listed regulation for German administration. -/
def coveredEuropeanNationals (law : Applicability)
    (coveredBy1408 coveredBy883 : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (coveredBy1408 ∨ coveredBy883)

/-- Schedule 2, para. 3. Deems specified Canadian residents outside Québec Québec nationals for German administration. -/
def deemedQuebecNational (law : Applicability)
    (coveredByArticle3 residesInCanada outsideQuebec : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (coveredByArticle3 ∧ residesInCanada ∧ outsideQuebec)

/-- Schedule 2, para. 4. Models one voluntary insurance route for non-Germans in Québec. -/
def ordinaryVoluntaryGermanInsurance (law : Applicability)
    (coveredPerson nonGerman livesInQuebec legacyEligibility : Prop)
    (contributionMonths : Nat) : Prop :=
  law.verifiedInstrumentApplies ∧ (coveredPerson ∧ nonGerman ∧ livesInQuebec ∧ (60 ≤ contributionMonths ∨ legacyEligibility))

/-- Schedule 2, para. 5. Models exception to agreement article 5 for the specified pensions. -/
def reducedWorkCapacityExportException (law : Applicability)
    (livesInQuebec germanReducedWorkCapacityPension healthSoleCause : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (livesInQuebec ∧ germanReducedWorkCapacityPension ∧ ¬ healthSoleCause)

/-- Schedule 2, para. 6. Applies German employment-promotion coverage to worker and employer in covered activity. -/
def employmentPromotionCoverage (law : Applicability)
    (germanLegislationApplies toWorker toEmployer : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (germanLegislationApplies → (toWorker ∧ toEmployer))

/-- Schedule 2, para. 7. Identifies persons subject to articles 6–8 by analogy. -/
def nonsalariedAnalogy (law : Applicability)
    (salaried coveredUnderArticle2Paragraph1 : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (¬ salaried ∧ coveredUnderArticle2Paragraph1)

/-- Schedule 2, para. 8. Identifies foreign activity insurance legislation preserved by the protocol. -/
def foreignActivityInsuranceSavings (law : Applicability)
    (germanForeignActivityInsurance : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (germanForeignActivityInsurance)

/-- Schedule 2, para. 9. Five stated facts denying secondment classification. -/
def excludedSecondment (law : Applicability)
    (outsideOriginalEmployerActivity noRegularNotableHomeActivity nonresidentAtRecruitment unlawfulWorkerLeasing insufficientHomeEmploymentSincePriorPosting : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (outsideOriginalEmployerActivity ∨ noRegularNotableHomeActivity ∨ nonresidentAtRecruitment ∨ unlawfulWorkerLeasing ∨ insufficientHomeEmploymentSincePriorPosting)

/-- Schedule 2, para. 10. Excludes articles 7–10 in Québec for persons usually residing elsewhere. -/
def quebecResidenceException (law : Applicability)
    (usuallyLivesOutsideQuebec : Prop)
    (article : Nat) : Prop :=
  law.verifiedInstrumentApplies ∧ (usuallyLivesOutsideQuebec ∧ 7 ≤ article ∧ article ≤ 10)

/-- Schedule 2, para. 11. Deems previous German location or competent authority seat. -/
def germanDeemedWorkLocationForArticle9 (law : Applicability)
    (worksOutsideGermany : Prop)
    (previousGermanLocation : Option Nat)
    (authoritySeat deemedLocation : Nat) : Prop :=
  law.verifiedInstrumentApplies ∧ (worksOutsideGermany ∧ deemedLocation = previousGermanLocation.getD authoritySeat)

/-- Schedule 2, para. 12. Applies the same location rule for article 10. -/
def germanDeemedWorkLocationForArticle10 (law : Applicability)
    (worksOutsideGermany : Prop)
    (previousGermanLocation : Option Nat)
    (authoritySeat deemedLocation : Nat) : Prop :=
  law.verifiedInstrumentApplies ∧ (worksOutsideGermany ∧ deemedLocation = previousGermanLocation.getD authoritySeat)

/-- Schedule 2, para. 13. Presumption against overlap when the calendar year cannot be established. -/
def presumedNonOverlap (law : Applicability)
    (cannotIdentifyExactCalendarYear presumedNonOverlapping : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (cannotIdentifyExactCalendarYear → presumedNonOverlapping)

/-- Schedule 2, para. 14. Models two legal classification branches for article 17. -/
def miningEnterpriseDefinition (law : Applicability)
    (minesMineralsOrSimilarUnderMinersRules minesRockAndEarthMainlyUnderground : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (minesMineralsOrSimilarUnderMinersRules ∨ minesRockAndEarthMainlyUnderground)

/-- Schedule 2, para. 15. Identifies items excluded from expenses and cash outlays. -/
def excludedAdministrationExpenses (law : Applicability)
    (minorCommunications regularStaff customaryAdministration : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (minorCommunications ∨ regularStaff ∨ customaryAdministration)

/-- Schedule 2, para. 16. Identifies Charter rights and freedoms as legitimate Québec interests. -/
def quebecProtectedInterests (law : Applicability)
    (quebecCharterRight canadianCharterRight : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (quebecCharterRight ∨ canadianCharterRight)

/-- Schedule 2, para. 17. Identifies more favourable German rules retained for specified persecution grounds. -/
def germanMoreFavourableProtection (law : Applicability)
    (moreBeneficialUnderGermanLaw political racial religious ideological : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (moreBeneficialUnderGermanLaw ∧ (political ∨ racial ∨ religious ∨ ideological))

/-- Schedule 3, art. 1. Uses agreement definitions in the arrangement. -/
def arrangementDefinedTerms (law : Applicability)
    (termUsed agreementMeaningUsed : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (termUsed → agreementMeaningUsed)

/-- Schedule 3, art. 2. Liaison agency status depends on designation by party and branch. -/
def liaisonAgencyDesignation (law : Applicability)
    (listedForPartyAndBranch : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (listedForPartyAndBranch)

/-- Schedule 3, art. 3. General information duty for concerned persons within competence. -/
def liaisonInformationDuty (law : Applicability)
    (withinLiaisonCompetence personConcerned informedGenerally : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ ((withinLiaisonCompetence ∧ personConcerned) → informedGenerally)

/-- Schedule 3, art. 4. Operational agreement actors and administrative scope. -/
def operationalAgreement (law : Applicability)
    (betweenLiaisonAgencies competentAuthoritiesParticipate setsAdministrativeMeasures : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (betweenLiaisonAgencies ∧ competentAuthoritiesParticipate ∧ setsAdministrativeMeasures)

/-- Schedule 3, art. 5. Required inter-agency exchange within competence and where possible. -/
def informationExchange (law : Applicability)
    (competent necessary possible transmitted : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ ((competent ∧ necessary ∧ possible) → transmitted)

/-- Schedule 3, art. 6. Caps article 7 certificates at 60 calendar months. -/
def secondmentCertificateCap (law : Applicability)
    (article7Certificate : Prop)
    (validityMonths : Nat) : Prop :=
  law.verifiedInstrumentApplies ∧ (article7Certificate ∧ validityMonths ≤ 60)

/-- Schedule 3, art. 7. Requires prompt submission to competent institution. -/
def workDisabilityCertificate (law : Applicability)
    (certificateSent toCompetentInstitution sentWithoutDelay : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (certificateSent ∧ toCompetentInstitution ∧ sentWithoutDelay)

/-- Schedule 3, art. 8. Fallback duty where the insured cannot supply a certificate. -/
def missingCertificateRequest (law : Applicability)
    (insuredCannotProvide institutionRequestedFromCompetentInstitution : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (insuredCannotProvide → institutionRequestedFromCompetentInstitution)

/-- Schedule 3, art. 9. Applies governing law and requires submission to the competent institution. -/
def industrialAccidentDeclaration (law : Applicability)
    (followsApplicablePartyLaw submittedToCompetentInstitution : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (followsApplicablePartyLaw ∧ submittedToCompetentInstitution)

/-- Schedule 3, art. 10. Three permitted claim submission channels. -/
def benefitClaimChannels (law : Applicability)
    (competentInstitution liaisonAgency authorizedDomesticAgency : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (competentInstitution ∨ liaisonAgency ∨ authorizedDomesticAgency)

/-- Schedule 3, art. 11. Annual compilation and exchange of cross-border benefits statistics. -/
def annualBenefitStatistics (law : Applicability)
    (compiledByAuthorizedAgency exchanged : Prop) : Prop :=
  law.verifiedInstrumentApplies ∧ (compiledByAuthorizedAgency ∧ exchanged)

/-- Schedule 3, art. 12. Arrangement follows agreement's effective date and duration. -/
def synchronizedArrangementTerm (law : Applicability)
    (agreementStart arrangementStart agreementDuration arrangementDuration : Nat) : Prop :=
  law.verifiedInstrumentApplies ∧ (agreementStart = arrangementStart ∧ agreementDuration = arrangementDuration)

end QuebecLaw.QuebecPensionPlan.GermanyProtocolArrangement

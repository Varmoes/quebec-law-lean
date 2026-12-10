namespace QuebecLaw.MunicipalTaxation.Provisions001To040


/-- Section 1. Basic immovable definition and special restrictions on attached movables, with thermal production and school body rules. -/
def immovableForAssessment
    (civilCodeArticle900Immovable permanentlyAttachedWithinDefinition specialSection204Category ensuresUtility usedForEnterpriseOrActivities : Prop) : Prop :=
  civilCodeArticle900Immovable ∨ (permanentlyAttachedWithinDefinition ∧ (specialSection204Category → ensuresUtility ∧ ¬ usedForEnterpriseOrActivities))

/-- Section 1.1. Quebec-wide local application, village exclusion subject to specific statutes. -/
def actAppliesInMunicipality
    (quebecLocalMunicipality northernCreeOrNaskapiVillage applicableVillageOverride : Prop) : Prop :=
  quebecLocalMunicipality ∧ (¬ northernCreeOrNaskapiVillage ∨ applicableVillageOverride)

/-- Section 2. Default treatment for part of immovable, movable, establishment or assessment unit. -/
def partTreatedAsWholeForProvision
    (coveredKind onlyRelevantPartInScope contraryContext : Prop) : Prop :=
  coveredKind ∧ onlyRelevantPartInScope ∧ ¬ contraryContext

/-- Section 3. Prejudice or express nullity needed for omission-based challenge. -/
def formalityChallengeThreshold
    (coveredAct omission actualPrejudice expresslyNullifiesProceeding : Prop) : Prop :=
  coveredAct ∧ omission ∧ (actualPrejudice ∨ expresslyNullifiesProceeding)

/-- Section 5. Ordinary regional jurisdiction, historical and Municipal Code routes and rural priority. -/
def ordinaryRegionalAssessmentJurisdiction
    (localInsideRcm citiesAndTownsActApplies entireMunicipalityPreviouslyUnderCountyCorporation municipalCodeRoute supersedingRuralRule : Prop) : Prop :=
  localInsideRcm ∧ ¬ supersedingRuralRule ∧ (¬ citiesAndTownsActApplies ∨ entireMunicipalityPreviouslyUnderCountyCorporation ∨ municipalCodeRoute)

/-- Section 5.1. Rural regional assessment jurisdiction, bar on withdrawal and qualifying delegation to local body. -/
def ruralRegionalAssessmentJurisdiction
    (designatedRuralRcm localMunicipalityIncluded : Prop) : Prop :=
  designatedRuralRcm ∧ localMunicipalityIncluded

/-- Section 6. Local competence and regional council acting locally on its unorganized territory. -/
def localAssessmentJurisdiction
    (localMunicipality notUnderRcmAssessmentJurisdiction rcmActsLocallyForOwnUnorganizedTerritory : Prop) : Prop :=
  (localMunicipality ∧ notUnderRcmAssessmentJurisdiction) ∨ rcmActsLocallyForOwnUnorganizedTerritory

/-- Section 7. Whole-area jurisdiction transfer by mutual agreement or Commission procedure. -/
def assessmentTransferTermsRoute
    (territorialAmalgamationOrAnnexation wholeLocalTerritoryChangesAssessmentBody mutuallyAgreed commissionDeterminesAtPartyRequest : Prop) : Prop :=
  territorialAmalgamationOrAnnexation ∧ wholeLocalTerritoryChangesAssessmentBody ∧ (mutuallyAgreed ∨ (¬ mutuallyAgreed ∧ commissionDeterminesAtPartyRequest))

/-- Section 8. Applicable by-law criterion or standardized property-value default. -/
def assessmentExpenseAllocationCompliant
    (allocationBylaw usesBylawCriterion usesStandardizedValues : Prop) : Prop :=
  (allocationBylaw ∧ usesBylawCriterion) ∨ (¬ allocationBylaw ∧ usesStandardizedValues)

/-- Section 14. Triennial preparation and three consecutive fiscal years. -/
def ordinaryAssessmentRollCycleCompliant
    (preparedByAssessor : Prop) (yearsBetweenRolls fiscalYearsCovered : Nat) : Prop :=
  preparedByAssessor ∧ yearsBetweenRolls = 3 ∧ fiscalYearsCovered = 3

/-- Section 14.2. Extension for justified combined workload with agreement and notices. -/
def assessmentRollExtensionAvailable
    (currentOrNextRoll oneAssessmentBody reasonedRequest provesSimultaneousRollOverload allMunicipalitiesAgreed statutoryPublicNoticeProvided respectsAgglomerationSection81 : Prop) : Prop :=
  currentOrNextRoll ∧ oneAssessmentBody ∧ reasonedRequest ∧ provesSimultaneousRollOverload ∧ allMunicipalitiesAgreed ∧ statutoryPublicNoticeProvided ∧ respectsAgglomerationSection81

/-- Section 15. Statutory daytime assessor visit window, duty context and identification. -/
def assessorVisitCompliant
    (assessorOrRepresentative performingDuties propertyInsideMunicipality mondayThroughSaturday holiday carriesRequiredPhotoCard cardRequested cardShown : Prop) (minuteOfDay : Nat) : Prop :=
  assessorOrRepresentative ∧ performingDuties ∧ propertyInsideMunicipality ∧ mondayThroughSaturday ∧ ¬ holiday ∧ carriesRequiredPhotoCard ∧ (cardRequested → cardShown) ∧ 480 ≤ minuteOfDay ∧ minuteOfDay ≤ 1260

/-- Section 16. Unjustified refusal or hindrance and fine range. -/
def assessorObstructionFineCompliant
    (ownerOrOccupant refusedAccessOrHindered assessorActingUnder15 legitimateReason : Prop) (fineDollars : Nat) : Prop :=
  ownerOrOccupant ∧ refusedAccessOrHindered ∧ assessorActingUnder15 ∧ ¬ legitimateReason ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 50000

/-- Section 18. Mandatory production or availability of required property information. -/
def assessmentInformationDuty
    (ownerOccupantOrMandatary informationAboutProperty assessorRequiresForDuties : Prop) : Prop :=
  ownerOccupantOrMandatary ∧ informationAboutProperty ∧ assessorRequiresForDuties

/-- Section 18.1. Method mandatory when covered owner has received proper advance notice. -/
def prescribedAssessmentMethodMandatory
    (immovableCoveredBy262Ten registeredMailNotice includesRequiredMethodAndSections beforeSeptemberOneTwoFiscalYearsPrior : Prop) : Prop :=
  immovableCoveredBy262Ten ∧ registeredMailNotice ∧ includesRequiredMethodAndSections ∧ beforeSeptemberOneTwoFiscalYearsPrior

/-- Section 18.2. Prior-year communication of cost new and differentiated depreciation with quantification methods. -/
def valuationDetailNoticeCompliant
    (priorSection18OneNotice registeredMail sentBeforeFebruaryFifteenPriorFiscalYear costNewCalculatedUnderRegulation depreciationBreakdownAndMethods : Prop) : Prop :=
  priorSection18OneNotice → registeredMail ∧ sentBeforeFebruaryFifteenPriorFiscalYear ∧ costNewCalculatedUnderRegulation ∧ depreciationBreakdownAndMethods

/-- Section 18.3. Owner's timely registered-mail competing information. -/
def ownerValuationDisagreementTimely
    (disagreesWith18TwoData registeredMailToAssessor beforeJuneOnePriorFiscalYear includesOwnersRequiredValuationData : Prop) : Prop :=
  disagreesWith18TwoData ∧ registeredMailToAssessor ∧ beforeJuneOnePriorFiscalYear ∧ includesOwnersRequiredValuationData

/-- Section 18.4. Undisputed assessor figures exclusive, and separate assessor and owner bounds in dispute. -/
def undisputedAssessorDataExclusive
    (methodMandatory ownerTimelyDisagreed laterSection46Event : Prop) : Prop :=
  methodMandatory ∧ ¬ ownerTimelyDisagreed ∧ ¬ laterSection46Event

/-- Section 18.5. Assessor must meet owner or mandatary before deposit upon timely request. -/
def assessmentOwnerMeetingDue
    (ownerReceived18OneNotice timelyRegisteredMailRequestBeforeJuneOne : Prop) : Prop :=
  ownerReceived18OneNotice ∧ timelyRegisteredMailRequestBeforeJuneOne

/-- Section 18.6. Owner for notice regime and concurrent Minister rights and obligations. -/
def assessmentNoticeRightsHolder
    (personNamedOnRoll minister governmentPaysUnderSpecifiedSections : Prop) : Prop :=
  personNamedOnRoll ∨ (minister ∧ governmentPaysUnderSpecifiedSections)

/-- Section 19. Deputy can exercise officer assessor powers in enumerated cases. -/
def deputyAssessorCanAct
    (assessmentBodyAppointedDeputy assessorIsOfficer absenceInabilityRefusalOrVacancy : Prop) : Prop :=
  assessmentBodyAppointedDeputy ∧ assessorIsOfficer ∧ absenceInabilityRefusalOrVacancy

/-- Section 20. Incorporates listed C-19 officer provisions subject to section 27. -/
def assessorOfficerIncorporatedLawApplies
    (assessorIsOfficer section27Exception : Prop) : Prop :=
  assessorIsOfficer ∧ ¬ section27Exception

/-- Section 21. Entity acts through designated qualified partners, directors or employees. -/
def entityAssessorRepresentativePermitted
    (assessorPartnershipOrLegalPerson representativePartnerDirectorOrEmployee designatedByEntity meetsSection22 : Prop) : Prop :=
  assessorPartnershipOrLegalPerson ∧ representativePartnerDirectorOrEmployee ∧ designatedByEntity ∧ meetsSection22

/-- Section 22. Professional order membership for individual assessor or deputy. -/
def individualAssessorQualification
    (naturalPerson memberOfQuebecCharteredAppraisersOrder : Prop) : Prop :=
  naturalPerson ∧ memberOfQuebecCharteredAppraisersOrder

/-- Section 27. Definitive legal forfeiture dismisses officer and bars designated labour complaint. -/
def officerAssessorDismissalDue
    (assessorIsOfficer definitiveForfeitureOfRight : Prop) : Prop :=
  assessorIsOfficer ∧ definitiveForfeitureOfRight

/-- Section 28. Forfeiture automatically ends contract and suspension may justify termination. -/
def contractAssessorTerminationAvailable
    (naturalPersonNotOfficer forfeitedRight suspendedRight bodyConsidersUnableToFulfilContract : Prop) : Prop :=
  naturalPersonNotOfficer ∧ (forfeitedRight ∨ (suspendedRight ∧ bodyConsidersUnableToFulfilContract))

/-- Section 1. The statutory classification is specific to private thermal-power production. -/
def electricityGenerationDeemedIndustrial (thermalPlant privateSectorEnterprise : Prop) : Prop :=
  thermalPlant ∧ privateSectorEnterprise

/-- Section 1. The Montréal island school tax committee is deemed a school service centre. -/
def schoolServiceCentreForMunicipalTaxation (ordinarySchoolServiceCentre
    montrealIslandSchoolTaxCommittee : Prop) : Prop :=
  ordinarySchoolServiceCentre ∨ montrealIslandSchoolTaxCommittee

/-- Section 5.1. Prior local assessment with an officer assessor is evaluated
the day before the rural designation takes effect. -/
def ruralAssessmentDelegationEligible (ruralRcm coveredLocalMunicipality
    priorLocalAssessmentBodyWithOfficerAssessor : Prop) : Prop :=
  ruralRcm ∧ coveredLocalMunicipality ∧ priorLocalAssessmentBodyWithOfficerAssessor

/-- Section 14.2. Interested persons may file written objections during 30 days. -/
def assessmentRollExtensionObjectionTimely (writtenToMinister : Prop) (elapsedDays : Nat) :
    Prop :=
  writtenToMinister ∧ elapsedDays ≤ 30

/-- Section 18.4. Disputed figures are bounded against previously communicated values.
Depreciation comparisons apply to each applicable amount. -/
def assessorDisputedValuationWithinBounds (earlierCost assessorCost earlierDepreciation
    assessorDepreciation : Nat) : Prop :=
  assessorCost ≤ earlierCost ∧ earlierDepreciation ≤ assessorDepreciation

def ownerDisputedValuationWithinBounds (earlierCost ownerCost earlierDepreciation
    ownerDepreciation : Nat) : Prop :=
  earlierCost ≤ ownerCost ∧ ownerDepreciation ≤ earlierDepreciation

/-- Section 28. Forfeiture terminates a natural-person nonofficer's contract by operation of law. -/
def contractAssessorAutomaticallyTerminated (naturalPersonNotOfficer forfeitedRight : Prop) :
    Prop :=
  naturalPersonNotOfficer ∧ forfeitedRight

end QuebecLaw.MunicipalTaxation.Provisions001To040

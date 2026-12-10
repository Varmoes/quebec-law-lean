namespace QuebecLaw.Engineers.Provisions001To038

/-- Verify the statutory edition, commencement and case-specific applicability. -/
structure Context where
  sectionApplies : String → Prop

inductive ReservedActivity
  | engineeringConceptsParametersEquationsOrModels
  | engineeringBasedTestsOrCalculations
  | supervision
  | inspection
  | preparationModificationOrAuthenticationOfDocuments
  | professionalOpinion


/-- Section 1. Engineer and member status depend on permit and roll within applicable context. -/
def statutoryEngineerStatus (c : Context) (permitIssuedByOrder enteredOnRoll contextCompatible :
    Prop) : Prop :=
  c.sectionApplies "1" ∧ permitIssuedByOrder ∧ enteredOnRoll ∧ contextCompatible

/-- Section 1.1. Practice includes qualifying professional activities across project stages and coordination. -/
def activityInPracticeOfEngineering (c : Context) (coveredEngineeringActivityOrCoordination :
    Prop) : Prop :=
  c.sectionApplies "1.1" ∧ coveredEngineeringActivityOrCoordination

/-- Section 2. Six activity categories reserved when related to qualifying work. -/
def activityReservedToEngineer (c : Context) (_activity : ReservedActivity)
    (partOfEngineeringPractice qualifyingSection3Work : Prop) : Prop :=
  c.sectionApplies "2" ∧ partOfEngineeringPractice ∧ qualifyingSection3Work

/-- Section 3. Work categories and exclusions, including separate threshold examples. -/
def workFallsWithinReservedScope (c : Context) (statutoryWorkCategory applicableExclusion : Prop)
    : Prop :=
  c.sectionApplies "3" ∧ statutoryWorkCategory ∧ ¬ applicableExclusion

/-- Section 3.1. Statutory work classification definitions used as verified predicates. -/
def section3DefinitionSatisfied (c : Context)
    (verifiedAgriculturalOccupancyAreaDwellingOrIndustrialDefinition : Prop) : Prop :=
  c.sectionApplies "3.1" ∧ verifiedAgriculturalOccupancyAreaDwellingOrIndustrialDefinition

/-- Section 3.2. Regulatory inclusions and exclusions after Office and Order consultation. -/
def governmentMayAlterReservedWorkScope (c : Context) (governmentRegulation officeConsulted
    orderConsulted : Prop) : Prop :=
  c.sectionApplies "3.2" ∧ governmentRegulation ∧ officeConsulted ∧ orderConsulted

/-- Section 3.3. Engineer must sign and seal covered documents the engineer prepared. -/
def engineerDocumentAuthenticationRequired (c : Context) (plansOrSpecificationsPreparedByEngineer
    relatedToSection3Work : Prop) : Prop :=
  c.sectionApplies "3.3" ∧ plansOrSpecificationsPreparedByEngineer ∧ relatedToSection3Work

/-- Section 4. Architect collaboration for covered building documents unless existing form unchanged. -/
def architectCollaborationRequired (c : Context) (listedPreparationOrModification
    coveredBuildingWork existingBuilding formUnaltered : Prop) : Prop :=
  c.sectionApplies "4" ∧ listedPreparationOrModification ∧ coveredBuildingWork ∧ ¬
    (existingBuilding ∧ formUnaltered)

/-- Section 5. Preserves enumerated professional rights and lawful activities. -/
def preservedExceptionAvailable (c : Context) (verifiedStatutoryRightOrActivityConditions : Prop)
    : Prop :=
  c.sectionApplies "5" ∧ verifiedStatutoryRightOrActivityConditions

/-- Section 6. Professional Order consists of persons qualified to practise in Québec. -/
def professionalOrderComposedOfQualifiedPersons (c : Context)
    (qualifiedToPractiseEngineeringInQuebec : Prop) : Prop :=
  c.sectionApplies "6" ∧ qualifiedToPractiseEngineeringInQuebec

/-- Section 7. Professional Code applies subject to the Engineers Act. -/
def professionalCodeGovernsOrderOrMember (c : Context) (orderOrMember subjectToEngineersAct :
    Prop) : Prop :=
  c.sectionApplies "7" ∧ orderOrMember ∧ subjectToEngineersAct

/-- Section 8. Québec head office fixed by regulation. -/
def orderHeadOfficeLocationComplies (c : Context) (inQuebec locationSetByApplicableRegulation :
    Prop) : Prop :=
  c.sectionApplies "8" ∧ inQuebec ∧ locationSetByApplicableRegulation

/-- Section 9. Order administration by a board under the Professional Code. -/
def orderBoardAdministrationMeetsRequirements (c : Context) (administeredByOrderBoard
    boardConstitutedUnderProfessionalCode : Prop) : Prop :=
  c.sectionApplies "9" ∧ administeredByOrderBoard ∧ boardConstitutedUnderProfessionalCode

/-- Section 10. Regulation required for reserved activities exercisable by qualified technologists. -/
def technologistRegulationRequired (c : Context) (regulationUnderProfessionalCode94H
    identifiesActivitiesForEngineeringTechnologists : Prop) : Prop :=
  c.sectionApplies "10" ∧ regulationUnderProfessionalCode94H ∧
    identifiesActivitiesForEngineeringTechnologists

/-- Section 12. Order representation, proceedings, investigations and awards. -/
def boardMayActForOrder (c : Context) (withinDuties verifiedEnumeratedOrderPower : Prop) : Prop :=
  c.sectionApplies "12" ∧ withinDuties ∧ verifiedEnumeratedOrderPower

/-- Section 13. Duty to dispose within reasonable time after five consecutive years of nonuse. -/
def unusedQuebecImmovableDispositionRequired (c : Context) (immovableInQuebec : Prop)
    (consecutiveYearsUnusedForObjects : Nat) : Prop :=
  c.sectionApplies "13" ∧ immovableInQuebec ∧ 5 ≤ consecutiveYearsUnusedForObjects

/-- Section 16. Discretionary character-based refusal independent of admission method. -/
def boardMayRefuseForCharacter (c : Context) (candidate cannotProveCharacterToBoardSatisfaction :
    Prop) : Prop :=
  c.sectionApplies "16" ∧ candidate ∧ cannotProveCharacterToBoardSatisfaction

/-- Section 18. Renewable temporary permit for specific project, up to one year per term. -/
def temporaryPermitMayIssue (c : Context) (specificWorkAndProject recognizedDegreeOrEquivalent
    recognizedAssociationMembership boardConditionsMet : Prop) (termMonths : Nat) : Prop :=
  c.sectionApplies "18" ∧ specificWorkAndProject ∧ (recognizedDegreeOrEquivalent ∨
    recognizedAssociationMembership) ∧ boardConditionsMet ∧ termMonths ≤ 12

/-- Section 22. Restrictions on unauthorized reserved work, titles and representations. -/
def nonEngineerConductFallsWithinProhibition (c : Context) (nonEngineer
    reservedWorkOrProtectedTitleOrRepresentation statutoryException : Prop) : Prop :=
  c.sectionApplies "22" ∧ nonEngineer ∧ reservedWorkOrProtectedTitleOrRepresentation ∧ ¬
    statutoryException

/-- Section 24. Signature and seal requirement and foreign-component and regulatory exceptions. -/
def plansOrSpecificationsMayBeUsed (c : Context) (section3Work signedAndSealedByEngineer
    preparedOutsideQuebec integratedComponentSpecifiedInEngineerDocument
    compliantProfessionalCodeRegulation : Prop) : Prop :=
  c.sectionApplies "24" ∧ section3Work ∧ (signedAndSealedByEngineer ∨ (preparedOutsideQuebec ∧
    integratedComponentSpecifiedInEngineerDocument) ∨ compliantProfessionalCodeRegulation)

/-- Section 24.1. Three-year knowledge period, seven-year outer bar, Professional Code penalty. -/
def penalProceedingWithinTime (c : Context) (section22_24Or26Contravention
    withinThreeYearsOfKnowledge fewerThanSevenYearsFromOffence : Prop) : Prop :=
  c.sectionApplies "24.1" ∧ section22_24Or26Contravention ∧ withinThreeYearsOfKnowledge ∧
    fewerThanSevenYearsFromOffence

/-- Section 25. Reasonable-hour entry for compliance verification. -/
def inspectorEntryAuthorityAvailable (c : Context) (designatedInspector reasonableHour
    coveredPlace verificationPurpose : Prop) : Prop :=
  c.sectionApplies "25" ∧ designatedInspector ∧ reasonableHour ∧ coveredPlace ∧
    verificationPurpose

/-- Section 25.1. Relevant information demand with prescribed mode and reasonable time. -/
def inspectorInformationRequestMeetsRequirements (c : Context) (inspector
    requestedRelevantInformationOrDocument registeredMailOrPersonalService reasonableTimeSpecified
    : Prop) : Prop :=
  c.sectionApplies "25.1" ∧ inspector ∧ requestedRelevantInformationOrDocument ∧
    registeredMailOrPersonalService ∧ reasonableTimeSpecified

/-- Section 25.2. Good-faith immunity from prosecution during duties. -/
def inspectorImmunityApplies (c : Context) (designatedInspector actsWithinDuties goodFaith : Prop)
    : Prop :=
  c.sectionApplies "25.2" ∧ designatedInspector ∧ actsWithinDuties ∧ goodFaith

/-- Section 25.3. Hindering or attempting to hinder inspector constitutes offence. -/
def inspectorObstructionOffenceApplies (c : Context) (hindersOrAttemptsToHinder
    inCourseOfInspectorDuties : Prop) : Prop :=
  c.sectionApplies "25.3" ∧ hindersOrAttemptsToHinder ∧ inCourseOfInspectorDuties

/-- Section 26. Restricted firm names with grandfathering and Professional Code exceptions. -/
def firmNameProhibitionApplies (c : Context) (activitiesOrAdvertisingInQuebec restrictedFirmName
    grandfatheredLegalPerson authorizedProfessionalEntity : Prop) : Prop :=
  c.sectionApplies "26" ∧ activitiesOrAdvertisingInQuebec ∧ restrictedFirmName ∧ ¬
    grandfatheredLegalPerson ∧ ¬ authorizedProfessionalEntity

/-- Section 27. No court recovery of fees for unauthorized engineering services. -/
def unauthorizedEngineerCannotRecoverFees (c : Context) (engineeringServicesRendered
    notEntitledToPractise : Prop) : Prop :=
  c.sectionApplies "27" ∧ engineeringServicesRendered ∧ notEntitledToPractise

/-- Section 28. Rebuttable proof by Order certificate. -/
def orderCertificateIsProof (c : Context) (authorizedIssuedSealedCertificate
    certifiedMembershipOrSuspensionOnSpecifiedDate contraryProof : Prop) : Prop :=
  c.sectionApplies "28" ∧ authorizedIssuedSealedCertificate ∧
    certifiedMembershipOrSuspensionOnSpecifiedDate ∧ ¬ contraryProof

/-- Section 28.1. Legacy company transition before and after first regulation. -/
def pre2001CompanyPracticeTransitionMet (c : Context)
    (companyConstitutedForPracticeBeforeJune21_2001 firstRegulationInForce
    compliesWithRegulationOrApplicableTransition : Prop) : Prop :=
  c.sectionApplies "28.1" ∧ companyConstitutedForPracticeBeforeJune21_2001 ∧
    (firstRegulationInForce → compliesWithRegulationOrApplicableTransition)

/-- Section 3. Exact illustrated building thresholds use mm and whole square metres. -/
def agriculturalOccupancyExcluded (c : Context)
    (agriculturalOccupancy siloOrLivestockWasteStorage : Prop)
    (storeys studHeightMm areaSqM heightMm : Nat) : Prop :=
  c.sectionApplies "3" ∧ agriculturalOccupancy ∧ ¬ siloOrLivestockWasteStorage ∧
    ((storeys ≤ 1 ∧ studHeightMm ≤ 3600 ∧ areaSqM ≤ 600 ∧ heightMm ≤ 6000) ∨
      (storeys ≤ 2 ∧ areaSqM ≤ 150))

def part9BuildingExcluded (c : Context)
    (industrialOccupancy completePart9AcceptableSolutionsApplied : Prop) : Prop :=
  c.sectionApplies "3" ∧ ¬ industrialOccupancy ∧ completePart9AcceptableSolutionsApplied

/-- Section 25. Credentials must be presented on request. -/
def inspectionCredentialsRequirementMet (c : Context)
    (credentialsRequested identified signedAuthorityCertificateProduced : Prop) : Prop :=
  c.sectionApplies "25" ∧ (credentialsRequested → identified ∧ signedAuthorityCertificateProduced)

def licensedAircraftMaintenanceTitlePermitted (c : Context)
    (transportCanadaLicensedAircraftTechnician usesEnglishAircraftMaintenanceEngineerTitle : Prop) :
    Prop :=
  c.sectionApplies "26" ∧ transportCanadaLicensedAircraftTechnician ∧
    usesEnglishAircraftMaintenanceEngineerTitle

end QuebecLaw.Engineers.Provisions001To038

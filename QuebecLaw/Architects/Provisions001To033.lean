namespace QuebecLaw.Architects.Provisions001To033

/-- A-21 s. 1. Definition of architect or Order member. -/
def architectUnderAct (holdsOrderPermit enteredOnRoll : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (holdsOrderPermit ∧ enteredOnRoll)

/-- A-21 s. 2. Statutory constituency of the Order. -/
def orderMembershipScope (qualifiedToPractiseArchitectureInQuebec : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifiedToPractiseArchitectureInQuebec)

/-- A-21 s. 3. Professional Code governance subject to the Architects Act. -/
def professionalCodeGovernanceApplies (orderOrMember specificArchitectsActRuleDisplaces : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (orderOrMember ∧ ¬ specificArchitectsActRuleDisplaces)

/-- A-21 s. 4. Montréal default or other Québec location fixed by authorized regulation. -/
def orderHeadOfficeLocationComplies (inMontreal otherQuebecLocation validBoardRegulation : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (inMontreal ∨ (otherQuebecLocation ∧ validBoardRegulation))

/-- A-21 s. 5. Board governance and incorporated constitution requirements. -/
def boardGovernanceComplies (boardOfDirectorsGoverns constitutedUnderProfessionalCode : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardOfDirectorsGoverns ∧ constitutedUnderProfessionalCode)

/-- A-21 s. 5.1. Regulation duty. -/
def technologistRegulationDutyComplies (boardMakesC26Section94hRegulation
    specifiesAuthorizedReservedArchitecturalActivities forArchitecturalTechnologyTechnologists :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardMakesC26Section94hRegulation ∧
    specifiesAuthorizedReservedArchitecturalActivities ∧ forArchitecturalTechnologyTechnologists)

/-- A-21 s. 10. Ordinary permit application, diploma, training, examination and statutory
    formalities. -/
def applicantEntitledToOrdinaryPermit (applied recognizedOrEquivalentDiploma trainingComplete
    examinationsPassed conditionsAndFormalitiesMet : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (applied ∧ recognizedOrEquivalentDiploma ∧ trainingComplete ∧
    examinationsPassed ∧ conditionsAndFormalitiesMet)

/-- A-21 s. 11. Nine-year clerkship route. -/
def clerkshipPermitDiscretionAvailable (years : Nat) (clerkshipWithRecognizedPrincipal
    survivingApplicableSection10Conditions clerkshipRouteAvailable : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (9 ≤ years ∧ clerkshipWithRecognizedPrincipal ∧
    survivingApplicableSection10Conditions ∧ clerkshipRouteAvailable)

/-- A-21 s. 12. Temporary professor permit and duration of engagement. -/
def temporaryProfessorPermitAvailable (engagedProfessor
    quebecArchitectureSchoolRecognizedByGovernment boardConditionsMet withinEngagement : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (engagedProfessor ∧
    quebecArchitectureSchoolRecognizedByGovernment ∧ boardConditionsMet ∧ withinEngagement)

/-- A-21 s. 13. Independent review, approval and consultation gates, and commencement floor. -/
def recognitionRegulationSafeguardsSatisfied (refusalReviewedByDifferentPersons officeApproval
    requiredMinisterialConsultations governmentDeclaredBound : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (refusalReviewedByDifferentPersons ∧ officeApproval ∧
    requiredMinisterialConsultations ∧ governmentDeclaredBound)

/-- A-21 s. 13.1. Order documentation required by the Office for agreement administration. -/
def recognitionAgreementInformationRequestAuthorized (officeRequest
    coveredAgreementApplicationInformation timeAndMannerSpecified : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (officeRequest ∧ coveredAgreementApplicationInformation ∧
    timeAndMannerSpecified)

/-- A-21 s. 13.2. Triggers for government amendment, suspension or repeal. -/
def governmentMayAlterRecognitionRegulation (qualifyingInstrumentAmendment
    qualifyingChangeInApplication : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingInstrumentAmendment ∨ qualifyingChangeInApplication)

/-- A-21 s. 14. Reserved conduct and representation prohibition subject to listed exceptions. -/
def unauthorizedArchitecturalConductProhibited (architect coveredReservedActivityOrRepresentation
    applicableStatutoryException : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (¬ architect ∧ coveredReservedActivityOrRepresentation ∧ ¬
    applicableStatutoryException)

/-- A-21 s. 15. Core professional activity. -/
def architecturalPracticeCore (analysisDesignOrAdvice buildingConstructionEnlargementOrAlteration
    concernsSitingEnvelopeLayoutMaterialsOrMethods : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (analysisDesignOrAdvice ∧
    buildingConstructionEnlargementOrAlteration ∧ concernsSitingEnvelopeLayoutMaterialsOrMethods)

/-- A-21 s. 16. Interior layout deeming conditions. -/
def interiorConfigurationCountsAsBuildingWork (interiorConfiguration changesUse
    affectsStructureWallsFirewallsEnvelopeOrExitAccess : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (interiorConfiguration ∧ (changesUse ∨
    affectsStructureWallsFirewallsEnvelopeOrExitAccess))

/-- A-21 s. 16.1(1). The ratio represents post-work gross area in square metres. -/
def detachedDwellingException (basementStoreys buildingHeightStoreys : Nat) (areaNumerator areaDenominator : Nat)
    (detachedSingleFamilyDwelling : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (detachedSingleFamilyDwelling ∧ basementStoreys ≤ 1 ∧
    buildingHeightStoreys ≤ 2 ∧ 0 < areaDenominator ∧ areaNumerator < 600 * areaDenominator)

/-- A-21 s. 16.1(2). The occupancy classification includes any dwelling-unit limit. -/
def smallerDwellingOrCommercialException (basementStoreys buildingHeightStoreys : Nat)
    (areaNumerator areaDenominator : Nat) (listedDwellingOrOccupancy : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ listedDwellingOrOccupancy ∧ basementStoreys ≤ 1 ∧
    buildingHeightStoreys ≤ 2 ∧ 0 < areaDenominator ∧ areaNumerator < 300 * areaDenominator

/-- A-21 s. 16.1(3). The facilities have no dimensional threshold in this paragraph. -/
def agriculturalFacilityException (silo livestockWasteStorage feedStoragePlatform : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (silo ∨ livestockWasteStorage ∨ feedStoragePlatform)

/-- A-21 s. 16.1(4) and second paragraph. Dimensions are those after the work. -/
def agriculturalOccupancyException (storeys : Nat) (areaNumerator areaDenominator : Nat)
    (agriculturalOccupancy newConstruction enlargementOrAlteration : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ agriculturalOccupancy ∧ 0 < areaDenominator ∧
    ((storeys = 2 ∧ areaNumerator < 300 * areaDenominator) ∨
      (storeys ≤ 1 ∧ ((newConstruction ∧ areaNumerator < 750 * areaDenominator) ∨
        (enlargementOrAlteration ∧ areaNumerator < 1050 * areaDenominator))))

/-- A-21 s. 16.1.1. Signature for covered prepared plans and specifications, plus seal when final.
    -/
def architectPlanExecutionComplies (architectPreparedCoveredPlansOrSpecifications finalDocument
    architectSigned architectSealed : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (architectPreparedCoveredPlansOrSpecifications → architectSigned
    ∧ (finalDocument → architectSealed))

/-- A-21 s. 16.2. Dwelling unit classification. -/
def dwellingUnitCore (providesSleepingAccommodation
    usedForHousingOrDetentionOfPersonsRequiringMedicalCare usedForInvoluntaryDetention : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (providesSleepingAccommodation ∧ ¬
    usedForHousingOrDetentionOfPersonsRequiringMedicalCare ∧ ¬ usedForInvoluntaryDetention)

/-- A-21 s. 17. Signing and sealing in covered work, including compliance via regulation. -/
def coveredPlansMayBeUsed (section16Applies finalDocument architectSigned architectSealed
    technologistRegulationCompliedWith : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (section16Applies ∧ ((architectSigned ∧ (finalDocument →
    architectSealed)) ∨ technologistRegulationCompliedWith))

/-- A-21 s. 17.1. Both prosecution clocks. -/
def penalProceedingTimely (offenceUnderSection14Or17 lessThanThreeYearsFromProsecutorAwareness
    lessThanSevenYearsFromCommission : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (offenceUnderSection14Or17 ∧
    lessThanThreeYearsFromProsecutorAwareness ∧ lessThanSevenYearsFromCommission)

/-- A-21 s. 18. Entry for covered planned, ongoing or completed work at reasonable hours. -/
def inspectionEntryAuthorized (boardDesignatedInspector reasonableHour coveredProjectPlace
    complianceVerificationPurpose : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardDesignatedInspector ∧ reasonableHour ∧ coveredProjectPlace
    ∧ complianceVerificationPurpose)

/-- A-21 s. 19. Document or information demand and deadline. -/
def inspectorInformationRequestAuthorized (inspector requestByRegisteredMailOrPersonalService
    actRelatedInformation specifiedReasonableTime : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (inspector ∧ requestByRegisteredMailOrPersonalService ∧
    actRelatedInformation ∧ specifiedReasonableTime)

/-- A-21 s. 19.1. Protection from prosecution for good-faith acts in inspector functions. -/
def inspectorProsecutionImmunity (boardDesignatedInspector actedWithinFunctions goodFaith : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardDesignatedInspector ∧ actedWithinFunctions ∧ goodFaith)

/-- A-21 s. 19.2. Obstruction or attempted obstruction. -/
def inspectionInterferenceOffence (inspectorExercisingFunctions hindersOrAttemptsToHinder : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (inspectorExercisingFunctions ∧ hindersOrAttemptsToHinder)

/-- A-21 s. 20. Preservation of engineer rights against sections 14 and 16. -/
def engineerStatutoryRightsPreserved (engineersOrderMember rightConferredByLaw : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (engineersOrderMember ∧ rightConferredByLaw)

/-- A-21 s. 21. Rebuttable evidentiary effect. -/
def architectOathReceivesEvidentiaryEffect (architectOath aboutServiceRequestNatureOrDuration :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (architectOath ∧ aboutServiceRequestNatureOrDuration)

/-- A-21 s. 22. Procedural priority for actions to recover fees. -/
def architectFeeActionReceivesPriority (architectBroughtAction recoveryOfProfessionalFees : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (architectBroughtAction ∧ recoveryOfProfessionalFees)

end QuebecLaw.Architects.Provisions001To033

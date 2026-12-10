namespace QuebecLaw.InuitNaskapiHealthServices.Provisions1061To1278

/-- Evidence of enactment, controlling version, and temporal applicability in a concrete case. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 530.90. Models default application to Naskapi institutions subject to this Part. -/
def publicInstitutionRulesApplyWithSpecialOverrides (c : Context)
    (institutionUnder53089 publicInstitutionRule noSpecialPartOverride : Prop)
    : Prop :=
  c.sectionApplies "530.90" ∧
    (institutionUnder53089 ∧ publicInstitutionRule ∧ noSpecialPartOverride)

/-- Section 530.91. Models ability to file the out-of-territory services complaint locally. -/
def outsideInstitutionServicesComplaintAccepted (c : Context)
    (complaintByUser filedWith53089Institution servicesFromInstitutionHeadquarteredOutsideTerritory : Prop)
    : Prop :=
  c.sectionApplies "530.91" ∧
    (complaintByUser ∧ filedWith53089Institution ∧ servicesFromInstitutionHeadquarteredOutsideTerritory)

/-- Section 530.91.1. Models eligibility pool for appointing the review committee chair. -/
def reviewCommitteeChairFromSpecifiedMembers (c : Context)
    (appointmentForSection51 memberElectedUnder53094Paragraph1 : Prop)
    : Prop :=
  c.sectionApplies "530.91.1" ∧
    (appointmentForSection51 ∧ memberElectedUnder53094Paragraph1)

/-- Section 530.92. Models duty to have the assistance of the Government-appointed Naskapi beneficiary. -/
def naskapiComplaintRequiresAppointedAssistant (c : Context)
    (agencyOrOmbudsmanExaminesComplaint naskapiBeneficiaryComplainant domicileWithin53089Territory : Prop)
    : Prop :=
  c.sectionApplies "530.92" ∧
    (agencyOrOmbudsmanExaminesComplaint ∧ naskapiBeneficiaryComplainant ∧ domicileWithin53089Territory)

/-- Section 530.93. Models duty to send the report also to the Council of the Naskapi Nation of Kawawachikamach. -/
def complaintReportCopiedToCouncil (c : Context)
    (institutionUnder53089 reportTransmittedUnder7610 : Prop)
    : Prop :=
  c.sectionApplies "530.93" ∧
    (institutionUnder53089 ∧ reportTransmittedUnder7610)

/-- Section 530.94. Models the three elected Nation seats and demographic eligibility conditions. -/
def naskapiElectedBoardComposition (c : Context)
    (nationQualifiedElectorsElectedByNation excludesMatimekoshDomicile includesWoman includesMan includesPersonAge50OrOlder : Prop)
    (electedSeats : Nat)
    : Prop :=
  c.sectionApplies "530.94" ∧
    (nationQualifiedElectorsElectedByNation ∧ excludesMatimekoshDomicile ∧ includesWoman ∧ includesMan ∧ includesPersonAge50OrOlder ∧ electedSeats = 3)

/-- Section 530.95. Models routing the specified selections to prescribed rules. -/
def specifiedBoardSelectionRulesByRegulation (c : Context)
    (seatUnder53094Paragraph1Or3Or4 applicableSelectionRegulation : Prop)
    : Prop :=
  c.sectionApplies "530.95" ∧
    (seatUnder53094Paragraph1Or3Or4 ∧ applicableSelectionRegulation)

/-- Section 530.96. Models early vacancy filling by the original election or appointment rules. -/
def earlyBoardVacancyUsesOriginalSelection (c : Context)
    (boardVacancy : Prop)
    (elapsedMonths : Nat)
    : Prop :=
  c.sectionApplies "530.96" ∧
    (boardVacancy ∧ elapsedMonths ≤ 18)

/-- Section 530.97. Models standing and forum. -/
def interestedPersonMayContestBoardElection (c : Context)
    (interestedPerson boardMemberElection applicationToAdministrativeTribunal : Prop)
    : Prop :=
  c.sectionApplies "530.97" ∧
    (interestedPerson ∧ boardMemberElection ∧ applicationToAdministrativeTribunal)

/-- Section 530.97.1. Models the covered candidates. -/
def watchdogCommitteeMembersSelectedFromListedBoardSeats (c : Context)
    (section18102Selection eligibleBoardMemberFromListedSeats : Prop)
    : Prop :=
  c.sectionApplies "530.97.1" ∧
    (section18102Selection ∧ eligibleBoardMemberFromListedSeats)

/-- Section 530.99. Models mandatory prior consultation with the Council. -/
def consultCouncilBeforePrioritiesOrEthicsCode (c : Context)
    (coveredInstitution establishing171PrioritiesOr233EthicsCode : Prop)
    : Prop :=
  c.sectionApplies "530.99" ∧
    (coveredInstitution ∧ establishing171PrioritiesOr233EthicsCode)

/-- Section 530.99.1. Models the obligation to conclude the agreement and include its mission. -/
def ministerialAccountabilityAgreementMissionClause (c : Context)
    (coveredInstitution agreementWithMinister missionDefined : Prop)
    : Prop :=
  c.sectionApplies "530.99.1" ∧
    (coveredInstitution ∧ agreementWithMinister ∧ missionDefined)

/-- Section 530.99.2. Models Ministerial authority despite the staffing ceiling. -/
def exceptionalStaffingPrivilegesAuthorization (c : Context)
    (coveredInstitution physicianOrDentistPrivilegeApplication exceptionalCircumstance staffingCeilingReached : Prop)
    : Prop :=
  c.sectionApplies "530.99.2" ∧
    (coveredInstitution ∧ physicianOrDentistPrivilegeApplication ∧ exceptionalCircumstance ∧ staffingCeilingReached)

/-- Section 530.100. Models additional Council consultation for covered institutional acts. -/
def listedInstitutionalActsRequireCouncilAdvice (c : Context)
    (coveredInstitution listedActSubjectToAdviceRequirement : Prop)
    : Prop :=
  c.sectionApplies "530.100" ∧
    (coveredInstitution ∧ listedActSubjectToAdviceRequirement)

/-- Section 530.101. Models the specific exclusion. -/
def section266ExcludedForInstitution (c : Context)
    (institutionUnderPart applyingSection266 : Prop)
    : Prop :=
  c.sectionApplies "530.101" ∧
    (institutionUnderPart ∧ applyingSection266)

/-- Section 530.102. Models duty to copy documents or information to the Council. -/
def section272ReportingCouncilCopies (c : Context)
    (coveredInstitution informationFurnishedToAgencyUnderCitedProvision : Prop)
    : Prop :=
  c.sectionApplies "530.102" ∧
    (coveredInstitution ∧ informationFurnishedToAgencyUnderCitedProvision)

/-- Section 530.103. Models duty to supply requested assistance-use information. -/
def councilRequestedAssistanceUseInformation (c : Context)
    (coveredInstitution councilRequestsInformation informationConcernsUseOfAssistance : Prop)
    : Prop :=
  c.sectionApplies "530.103" ∧
    (coveredInstitution ∧ councilRequestsInformation ∧ informationConcernsUseOfAssistance)

/-- Section 530.104. Models the annual report transmission requirement to Council within statutory time. -/
def annualReportCouncilCopyDue (c : Context)
    (coveredInstitution reportUnderSection278 withinSection278TimeLimit : Prop)
    : Prop :=
  c.sectionApplies "530.104" ∧
    (coveredInstitution ∧ reportUnderSection278 ∧ withinSection278TimeLimit)

/-- Section 530.105. Models Council access to the listed bureau records on request. -/
def agencyRecordsCouncilCopyOnRequest (c : Context)
    (coveredInstitution councilRequestsCopy recordsFurnishedToAgencyUnder279 : Prop)
    : Prop :=
  c.sectionApplies "530.105" ∧
    (coveredInstitution ∧ councilRequestsCopy ∧ recordsFurnishedToAgencyUnder279)

/-- Section 530.106. Models the duty to seek Council advice before agency submission. -/
def councilAdviceBeforeBudgetBalancingSubmission (c : Context)
    (coveredInstitution requiredBudgetBalancingSubmission : Prop)
    : Prop :=
  c.sectionApplies "530.106" ∧
    (coveredInstitution ∧ requiredBudgetBalancingSubmission)

/-- Section 530.107. Models duplicate report transmission. -/
def agencySection288ReportAlsoToCouncil (c : Context)
    (coveredInstitution reportTransmittedToAgencyUnder288 : Prop)
    : Prop :=
  c.sectionApplies "530.107" ∧
    (coveredInstitution ∧ reportTransmittedToAgencyUnder288)

/-- Section 530.108. Models prior advice requirement on auditor selection. -/
def consultCouncilBeforeAuditorSelection (c : Context)
    (coveredInstitution appointingAuditorOrFillingAuditorVacancy : Prop)
    : Prop :=
  c.sectionApplies "530.108" ∧
    (coveredInstitution ∧ appointingAuditorOrFillingAuditorVacancy)

/-- Section 530.109. Models simultaneous submission of the auditor’s report to Council. -/
def auditorReportSimultaneouslyToCouncil (c : Context)
    (auditorReportSubmittedToBoard coveredInstitution : Prop)
    : Prop :=
  c.sectionApplies "530.109" ∧
    (auditorReportSubmittedToBoard ∧ coveredInstitution)

/-- Section 530.110. Models annual financial report transmission. -/
def annualFinancialReportRequiredToCouncil (c : Context)
    (coveredInstitution financialReportPreparedUnder295 : Prop)
    : Prop :=
  c.sectionApplies "530.110" ∧
    (coveredInstitution ∧ financialReportPreparedUnder295)

/-- Section 530.111. Models mandatory prior advice. -/
def councilAdviceBeforeFinancialAuthorization (c : Context)
    (coveredInstitution seekingCoveredFinancialAuthorization : Prop)
    : Prop :=
  c.sectionApplies "530.111" ∧
    (coveredInstitution ∧ seekingCoveredFinancialAuthorization)

/-- Section 530.112. Models contemporaneous Council disclosure for the covered information. -/
def financialPositionInformationAlsoToCouncil (c : Context)
    (coveredInstitution financialPositionInformationSentToStatutoryRecipient : Prop)
    : Prop :=
  c.sectionApplies "530.112" ∧
    (coveredInstitution ∧ financialPositionInformationSentToStatutoryRecipient)

/-- Section 530.112.0.1. Models duty to develop an English-language access program. -/
def englishAccessProgramRequired (c : Context)
    (coveredInstitution identifiedCentre englishSpeakingPopulationServed : Prop)
    : Prop :=
  c.sectionApplies "530.112.0.1" ∧
    (coveredInstitution ∧ identifiedCentre ∧ englishSpeakingPopulationServed)

/-- Section 530.112.0.2. Models submission of access criteria to the Minister for approval. -/
def serviceAccessCriteriaMinisterialApproval (c : Context)
    (coveredInstitution admissionOrDischargeOrOtherAccessCriteria : Prop)
    : Prop :=
  c.sectionApplies "530.112.0.2" ∧
    (coveredInstitution ∧ admissionOrDischargeOrOtherAccessCriteria)

/-- Section 530.112.1. Models displacement of section 433.3. -/
def section4333ExcludedForPart (c : Context)
    (institutionUnderPart applyingSection4333 : Prop)
    : Prop :=
  c.sectionApplies "530.112.1" ∧
    (institutionUnderPart ∧ applyingSection4333)

/-- Section 530.113. Models necessary Council consent for specified changes to an institution’s constituting instrument. -/
def constitutingInstrumentRequiresCouncilConsent (c : Context)
    (coveredInstitution listedConstitutingInstrumentAction councilConsent : Prop)
    : Prop :=
  c.sectionApplies "530.113" ∧
    (coveredInstitution ∧ listedConstitutingInstrumentAction ∧ councilConsent)

/-- Section 530.114. Models necessary Council consent before amalgamation. -/
def amalgamationRequiresCouncilConsent (c : Context)
    (coveredInstitution institutionAmalgamation councilConsent : Prop)
    : Prop :=
  c.sectionApplies "530.114" ∧
    (coveredInstitution ∧ institutionAmalgamation ∧ councilConsent)

/-- Section 530.115. Models necessary Council consent for integration of the full estate. -/
def wholeEstateIntegrationRequiresCouncilConsent (c : Context)
    (coveredInstitution wholePropertyRightsAndObligationsIntegration councilConsent : Prop)
    : Prop :=
  c.sectionApplies "530.115" ∧
    (coveredInstitution ∧ wholePropertyRightsAndObligationsIntegration ∧ councilConsent)

/-- Section 530.116. Models matching deadline for copies to Council. -/
def communityActivityReportsAlsoToCouncil (c : Context)
    (communityOrganizationActiveIn53089Territory section338ReportAndFinancialStatement : Prop)
    : Prop :=
  c.sectionApplies "530.116" ∧
    (communityOrganizationActiveIn53089Territory ∧ section338ReportAndFinancialStatement)

/-- Section 530.116.1. Models the pre-rule consultation for operating and capital expenditure budget rules. -/
def annualInstitutionBudgetRulesAfterConsultation (c : Context)
    (annualRulesForCoveredInstitution institutionConsulted : Prop)
    : Prop :=
  c.sectionApplies "530.116.1" ∧
    (annualRulesForCoveredInstitution ∧ institutionConsulted)

/-- Section 530.116.2. Models annual special budget rules covering management and subsidies. -/
def specialInstitutionBudgetRulesRequired (c : Context)
    (annualAdministration coveredInstitution managementOrSubsidyBudgetRule : Prop)
    : Prop :=
  c.sectionApplies "530.116.2" ∧
    (annualAdministration ∧ coveredInstitution ∧ managementOrSubsidyBudgetRule)

/-- Section 530.116.3. Models replacement by sections 530.116.1 and 530.116.2, represented by their final number. -/
def specialBudgetCrossReferenceReplacement (c : Context)
    (withinSection466Or475 : Prop)
    (original replacement : Nat)
    : Prop :=
  c.sectionApplies "530.116.3" ∧
    (withinSection466Or475 ∧ ((original = 464 ∧ replacement = 1) ∨ (original = 465 ∧ replacement = 2)))

/-- Section 530.117. Models the requirement to constitute a public institution for the territory. -/
def naskapiPublicInstitutionConstitutionRequired (c : Context)
    (ministerAction section53089Territory statutoryConstitutionPhase : Prop)
    : Prop :=
  c.sectionApplies "530.117" ∧
    (ministerAction ∧ section53089Territory ∧ statutoryConstitutionPhase)

/-- Section 531. Models offence trigger for a listed contravention. -/
def listedContraventionOffence (c : Context)
    (contravenedProvisionListedIn531 : Prop)
    : Prop :=
  c.sectionApplies "531" ∧
    (contravenedProvisionListedIn531)

/-- Section 531.0.1. Models ordinary natural-person fine range. -/
def sections92Or161ContraventionFineNaturalPerson (c : Context)
    (contravened92Or161 naturalPerson : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "531.0.1" ∧
    (contravened92Or161 ∧ naturalPerson ∧ 250 ≤ fine ∧ fine ≤ 1250)

/-- Section 531.1. Models certification-related offence trigger. -/
def uncertifiedResidenceOrLodgingOffence (c : Context)
    (operatesCoveredSeniorsResidenceOrLodging requiredCertificationAbsent : Prop)
    : Prop :=
  c.sectionApplies "531.1" ∧
    (operatesCoveredSeniorsResidenceOrLodging ∧ requiredCertificationAbsent)

/-- Section 531.1.1. Models offence scope for the listed residence requirements. -/
def listedResidenceRequirementsContraventionOffence (c : Context)
    (contravened346051OrPrescribedRegulatoryProvision : Prop)
    : Prop :=
  c.sectionApplies "531.1.1" ∧
    (contravened346051OrPrescribedRegulatoryProvision)

/-- Section 531.1.2. Models the failure-to-fulfill-condition offence gate. -/
def residenceOperatorBreachesAgencyCondition (c : Context)
    (privateSeniorsResidenceOperator failedAgencyConditionUnder346012 : Prop)
    : Prop :=
  c.sectionApplies "531.1.2" ∧
    (privateSeniorsResidenceOperator ∧ failedAgencyConditionUnder346012)

/-- Section 531.1.3. Models offence trigger for the listed persons and provision. -/
def residenceOperatorOrNewLessorContravenesRule (c : Context)
    (coveredResidenceOperatorOrNewLessor contravened3460171 : Prop)
    : Prop :=
  c.sectionApplies "531.1.3" ∧
    (coveredResidenceOperatorOrNewLessor ∧ contravened3460171)

/-- Section 531.2. Models the specialized centre offence trigger. -/
def specializedCentrePermitsProhibitedPhysicianOffence (c : Context)
    (operatorOfListedSpecializedCentre allowsPhysicianSubjectToProhibition : Prop)
    : Prop :=
  c.sectionApplies "531.2" ∧
    (operatorOfListedSpecializedCentre ∧ allowsPhysicianSubjectToProhibition)

/-- Section 531.3. Models scope of the enumerated offences. -/
def specializedCentreStatutoryContraventionOffence (c : Context)
    (specializedCentreOperator contravenedListedRequirement : Prop)
    : Prop :=
  c.sectionApplies "531.3" ∧
    (specializedCentreOperator ∧ contravenedListedRequirement)

/-- Section 531.4. Models the primary offence route with statutory excluded persons. -/
def placementAgencyRegulatoryOffenceScope (c : Context)
    (violatedDesignatedRegulation notPublicInstitution notMemberOfPlacementAgencyPersonnel : Prop)
    : Prop :=
  c.sectionApplies "531.4" ∧
    (violatedDesignatedRegulation ∧ notPublicInstitution ∧ notMemberOfPlacementAgencyPersonnel)

/-- Section 532. Models the omission or refusal offence. -/
def requiredInformationNotProvidedOffence (c : Context)
    (requiredInformationOrReportOrDocument omittedOrRefusedToProvide : Prop)
    : Prop :=
  c.sectionApplies "532" ∧
    (requiredInformationOrReportOrDocument ∧ omittedOrRefusedToProvide)

/-- Section 533. Models the knowledge and disclosure gates. -/
def knowinglyFalseRequiredDocumentOffence (c : Context)
    (requiredDisclosure knowinglyFalseInformation providedToCoveredRecipient : Prop)
    : Prop :=
  c.sectionApplies "533" ∧
    (requiredDisclosure ∧ knowinglyFalseInformation ∧ providedToCoveredRecipient)

/-- Section 534. Models recordkeeping offence trigger. -/
def requiredRegisterOrEntryOmissionOffence (c : Context)
    (requiredBookRegisterOrEntry omissionOrRefusal : Prop)
    : Prop :=
  c.sectionApplies "534" ∧
    (requiredBookRegisterOrEntry ∧ omissionOrRefusal)

/-- Section 535. Models obstruction offence scope. -/
def obstructingInspectionInvestigationOrExaminationOffence (c : Context)
    (lawfulInspectionInvestigationOrExamination hindersPerformanceOfDuties : Prop)
    : Prop :=
  c.sectionApplies "535" ∧
    (lawfulInspectionInvestigationOrExamination ∧ hindersPerformanceOfDuties)

/-- Section 536. Models one route for individuals associated with convicted legal persons. -/
def corporateActorOffenceAuthorization (c : Context)
    (legalPersonGuiltyUnder531To535 individualIsDirectorEmployeeOrAgent individualPrescribedOrAuthorizedAct : Prop)
    : Prop :=
  c.sectionApplies "536" ∧
    (legalPersonGuiltyUnder531To535 ∧ individualIsDirectorEmployeeOrAgent ∧ individualPrescribedOrAuthorizedAct)

/-- Section 537. Models knowing aid liability. -/
def knowingAidMayLeadToConviction (c : Context)
    (aidedByActOrOmission knewAidWouldFacilitateOffence : Prop)
    : Prop :=
  c.sectionApplies "537" ∧
    (aidedByActOrOmission ∧ knewAidWouldFacilitateOffence)

/-- Section 538. Models conviction as principal for inducement. -/
def inducingOffenceMayLeadToConviction (c : Context)
    (offenceCommitted inducedByEncouragementAdviceOrOrder : Prop)
    : Prop :=
  c.sectionApplies "538" ∧
    (offenceCommitted ∧ inducedByEncouragementAdviceOrOrder)

/-- Section 540. Models the applicable corporate succession scope. -/
def formerEstablishmentCorporateContinuity (c : Context)
    (legalPersonConstitutedUnderLegacyS5OrCoveredConsolidation coveredContinuationEvent : Prop)
    : Prop :=
  c.sectionApplies "540" ∧
    (legalPersonConstitutedUnderLegacyS5OrCoveredConsolidation ∧ coveredContinuationEvent)

/-- Section 541. Models conversion of corporate object to the designated hospital activities. -/
def formerShortStayHospitalObjectDeemed (c : Context)
    (continuedEstablishmentOperatedShortStayHospital continuationOccurred : Prop)
    : Prop :=
  c.sectionApplies "541" ∧
    (continuedEstablishmentOperatedShortStayHospital ∧ continuationOccurred)

/-- Section 542. Models corresponding object deeming. -/
def formerLongStayHospitalOrShelterObjectDeemed (c : Context)
    (continuedEstablishmentOperatedLongStayHospitalOrShelter continuationOccurred : Prop)
    : Prop :=
  c.sectionApplies "542" ∧
    (continuedEstablishmentOperatedLongStayHospitalOrShelter ∧ continuationOccurred)

/-- Section 543. Models rehabilitation activities as a deemed corporate object. -/
def formerRehabilitationCentreObjectDeemed (c : Context)
    (continuedEstablishmentOperatedRehabilitationCentre continuationOccurred : Prop)
    : Prop :=
  c.sectionApplies "543" ∧
    (continuedEstablishmentOperatedRehabilitationCentre ∧ continuationOccurred)

/-- Section 544. Models the object deeming. -/
def formerSocialServiceCentreObjectDeemed (c : Context)
    (continuedEstablishmentOperatedSocialServiceCentre continuationOccurred : Prop)
    : Prop :=
  c.sectionApplies "544" ∧
    (continuedEstablishmentOperatedSocialServiceCentre ∧ continuationOccurred)

/-- Section 545. Models issuance to implement the statutory changes. -/
def continuationSupplementaryLettersPatentIssued (c : Context)
    (changesResultFromSections541To544 coveredSection3Procedure : Prop)
    : Prop :=
  c.sectionApplies "545" ∧
    (changesResultFromSections541To544 ∧ coveredSection3Procedure)

/-- Section 546. Models continued activities from October 1, 1992 using YYYYMMDD. -/
def legacyPublicInstitutionContinuesFromOctober1992 (c : Context)
    (legacyPublicInstitutionUnder981 : Prop)
    (date : Nat)
    : Prop :=
  c.sectionApplies "546" ∧
    (legacyPublicInstitutionUnder981 ∧ 19921001 ≤ date)

/-- Section 547. Models inoperability of conflicting terms. -/
def inconsistentConstitutingInstrumentTermDisplaced (c : Context)
    (institutionUnder546 inconsistentConstitutingInstrumentProvision : Prop)
    : Prop :=
  c.sectionApplies "547" ∧
    (institutionUnder546 ∧ inconsistentConstitutingInstrumentProvision)

/-- Section 548. Models authorization to modify the constituting instrument. -/
def registrarMayAlterFormerInstitutionConstitutingInstrument (c : Context)
    (institutionUnder546 institutionApplies ministerialWrittenConsent : Prop)
    : Prop :=
  c.sectionApplies "548" ∧
    (institutionUnder546 ∧ institutionApplies ∧ ministerialWrittenConsent)

/-- Section 549. Models requirement for inclusion in the annual statutes compilation. -/
def specialActInstitutionModificationPublished (c : Context)
    (institutionUnder548 constitutedBySpecialAct coveredModification : Prop)
    : Prop :=
  c.sectionApplies "549" ∧
    (institutionUnder548 ∧ constitutedBySpecialAct ∧ coveredModification)

/-- Section 550. Models both signatures. -/
def institutionRegistrarApplicationTwoSignatures (c : Context)
    (section548Application signedByExecutiveDirector signedByBoardChair : Prop)
    : Prop :=
  c.sectionApplies "550" ∧
    (section548Application ∧ signedByExecutiveDirector ∧ signedByBoardChair)

/-- Section 551. Models grandfathering route. -/
def legacyNonprofitInstitutionStatusPreserved (c : Context)
    (permitHeldOctober11992 nonProfitConstitutedBeforeJanuary11974 coveredStatus : Prop)
    : Prop :=
  c.sectionApplies "551" ∧
    (permitHeldOctober11992 ∧ nonProfitConstitutedBeforeJanuary11974 ∧ coveredStatus)

/-- Section 552. Models cessation of predecessor board administration. -/
def legacyPublicInstitutionBoardAdministrationEnds (c : Context)
    (publicInstitution formerS5Board atOctober11992 : Prop)
    : Prop :=
  c.sectionApplies "552" ∧
    (publicInstitution ∧ formerS5Board ∧ atOctober11992)

/-- Section 554. Models regional board succession scope. -/
def formerRegionalCouncilSucceeded (c : Context)
    (qualifiedPreOctober1992Council coveredRegionOrPart : Prop)
    : Prop :=
  c.sectionApplies "554" ∧
    (qualifiedPreOctober1992Council ∧ coveredRegionOrPart)

/-- Section 555. Models transfer of assigned statutory functions. -/
def successorBoardExercisesAssignedFunctions (c : Context)
    (regionalBoardSuccessorUnder554 functionsAssignedByAct : Prop)
    : Prop :=
  c.sectionApplies "555" ∧
    (regionalBoardSuccessorUnder554 ∧ functionsAssignedByAct)

/-- Section 595. Models subjection of ordinary board formation to transitional rules. -/
def firstPublicInstitutionBoardSpecialRules (c : Context)
    (firstPublicInstitutionBoard coveredSpecificDivisionRule : Prop)
    : Prop :=
  c.sectionApplies "595" ∧
    (firstPublicInstitutionBoard ∧ coveredSpecificDivisionRule)

/-- Section 596. Models substitution for specified powers. -/
def councilExercisesListedFirstBoardPowers (c : Context)
    (coveredLegacyCouncil powerUnder119Or125Or127Or128 : Prop)
    : Prop :=
  c.sectionApplies "596" ∧
    (coveredLegacyCouncil ∧ powerUnder119Or125Or127Or128)

/-- Section 597. Models applicability of first-board election or selection procedures. -/
def firstBoardSelectionProcedureDetermination (c : Context)
    (coveredFirstBoardElectionOrAppointment applicableProcedureEstablished : Prop)
    : Prop :=
  c.sectionApplies "597" ∧
    (coveredFirstBoardElectionOrAppointment ∧ applicableProcedureEstablished)

/-- Section 598. Models the date-setting duty. -/
def ministerSetsFirstBoardElectionDates (c : Context)
    (coveredElectionOrAppointmentUnder135Or137 : Prop)
    : Prop :=
  c.sectionApplies "598" ∧
    (coveredElectionOrAppointmentUnder135Or137)

/-- Section 599. Models the predecessor board’s invitation duty. -/
def formerBoardInvitesPopulationToFirstMeeting (c : Context)
    (coveredPublicMeetingUnder135 formerBoardInOffice : Prop)
    : Prop :=
  c.sectionApplies "599" ∧
    (coveredPublicMeetingUnder135 ∧ formerBoardInOffice)

/-- Section 600. Models membership deeming for the relevant transition. -/
def legacyBeneficiariesCommitteeContinuesForFirstBoard (c : Context)
    (memberOfLegacyS5BeneficiariesCommittee coveredFirstBoardSelection : Prop)
    : Prop :=
  c.sectionApplies "600" ∧
    (memberOfLegacyS5BeneficiariesCommittee ∧ coveredFirstBoardSelection)

/-- Section 601. Models special first composition route. -/
def formerElectedBoardMembersAffectFirstComposition (c : Context)
    (publicInstitution coveredLegacyElectionMembership : Prop)
    : Prop :=
  c.sectionApplies "601" ∧
    (publicInstitution ∧ coveredLegacyElectionMembership)

/-- Section 601.1. Models the deemed status continuation. -/
def designatedLegalPersonStatusContinues (c : Context)
    (deemedDesignatedUnder601 remainingContinuationConditions : Prop)
    : Prop :=
  c.sectionApplies "601.1" ∧
    (deemedDesignatedUnder601 ∧ remainingContinuationConditions)

/-- Section 602. Models temporary substitution for the regional board. -/
def ministerExercisesRegionalBoardAppointmentPower (c : Context)
    (appointmentCaseUnder147 : Prop)
    : Prop :=
  c.sectionApplies "602" ∧
    (appointmentCaseUnder147)

/-- Section 603. Models term extension despite section 149. -/
def firstBoardTermExtended (c : Context)
    (firstBoardMember coveredElectionOrAppointment : Prop)
    : Prop :=
  c.sectionApplies "603" ∧
    (firstBoardMember ∧ coveredElectionOrAppointment)

/-- Section 604. Models reading regional board as health and social services council for the stated purposes. -/
def regionalBoardMeansCouncilForListedRules (c : Context)
    (paragraph1505OrFirstParagraph151Purpose : Prop)
    : Prop :=
  c.sectionApplies "604" ∧
    (paragraph1505OrFirstParagraph151Purpose)

/-- Section 605. Models the cross-reference substitution. -/
def formerActReferenceForSpecifiedBoardGrounds (c : Context)
    (referenceUnder150Paragraph5Or6 correspondingLegacyS5Provision : Prop)
    : Prop :=
  c.sectionApplies "605" ∧
    (referenceUnder150Paragraph5Or6 ∧ correspondingLegacyS5Provision)

/-- Section 606. Models purpose-limited commencement deeming. -/
def listedProvisionsDeemedInForceForFirstBoardDivision (c : Context)
    (divisionPurpose provisionInListedGroup : Prop)
    : Prop :=
  c.sectionApplies "606" ∧
    (divisionPurpose ∧ provisionInListedGroup)

/-- Section 606.1. Models application standing and forum. -/
def interestedPersonMayContestFirstBoardElection (c : Context)
    (interestedPerson coveredDivisionElection applicationToAdministrativeTribunal : Prop)
    : Prop :=
  c.sectionApplies "606.1" ∧
    (interestedPerson ∧ coveredDivisionElection ∧ applicationToAdministrativeTribunal)

/-- Section 614. Models continuity in office. -/
def servingInstitutionExecutiveDirectorContinues (c : Context)
    (directorOnOctober11992 coveredInstitutionUnder126 replacementNotYetEffective : Prop)
    : Prop :=
  c.sectionApplies "614" ∧
    (directorOnOctober11992 ∧ coveredInstitutionUnder126 ∧ replacementNotYetEffective)

/-- Section 614.1. Models continuity for the predecessor executive director. -/
def servingRegionalCouncilDirectorContinues (c : Context)
    (directorOnOctober11992 regionalCouncilSucceededUnder554 coveredTransitionPeriod : Prop)
    : Prop :=
  c.sectionApplies "614.1" ∧
    (directorOnOctober11992 ∧ regionalCouncilSucceededUnder554 ∧ coveredTransitionPeriod)

/-- Section 614.2. Models appointment duty. -/
def listedInstitutionBoardsExecutiveAppointmentDuty (c : Context)
    (coveredBoardUnder119To125 notExcludedUnder614 : Prop)
    : Prop :=
  c.sectionApplies "614.2" ∧
    (coveredBoardUnder119To125 ∧ notExcludedUnder614)

/-- Section 614.3. Models scope of the temporary use of executive employment standards. -/
def executiveEmploymentStandardsTransitionalScope (c : Context)
    (governmentRegulationUnder507 coveredExecutiveEmploymentIssue : Prop)
    : Prop :=
  c.sectionApplies "614.3" ∧
    (governmentRegulationUnder507 ∧ coveredExecutiveEmploymentIssue)

/-- Section 615. Models rulemaking authority on covered functions. -/
def governmentMayAssignCouncilExecutiveDirections (c : Context)
    (regulationUnder507 councilUnder596 coveredExecutiveEmploymentFunctions : Prop)
    : Prop :=
  c.sectionApplies "615" ∧
    (regulationUnder507 ∧ councilUnder596 ∧ coveredExecutiveEmploymentFunctions)

/-- Section 616. Models scope of the limited commencement deeming. -/
def listedProvisionsDeemedInForceForExecutiveDivision (c : Context)
    (executiveDivisionPurpose listedProvision : Prop)
    : Prop :=
  c.sectionApplies "616" ∧
    (executiveDivisionPurpose ∧ listedProvision)

/-- Section 617. Models authority for regulatory transition corrections. -/
def governmentMayCorrectTransitionOmissions (c : Context)
    (governmentRegulation neededToRectifyOmissionForChapterApplication : Prop)
    : Prop :=
  c.sectionApplies "617" ∧
    (governmentRegulation ∧ neededToRectifyOmissionForChapterApplication)

/-- Section 618. Models Ministerial determination of funds. -/
def ministerDeterminesTransitionSums (c : Context)
    (fundsRequiredToCarryOutChapter : Prop)
    : Prop :=
  c.sectionApplies "618" ∧
    (fundsRequiredToCarryOutChapter)

/-- Section 619. Models the routing for section 20 override. -/
def insuranceRegulationTransitionScope (c : Context)
    (regulationUnderSpecifiedHealthInsurancePower coveredTransitionalPeriod : Prop)
    : Prop :=
  c.sectionApplies "619" ∧
    (regulationUnderSpecifiedHealthInsurancePower ∧ coveredTransitionalPeriod)

/-- Section 619.1. Models the former S-5 reference default, using its version before the referring provision came into force. -/
def generalHealthServicesReferenceMeansFormerS5 (c : Context)
    (referenceWithinChapter noContraryIndication : Prop)
    : Prop :=
  c.sectionApplies "619.1" ∧
    (referenceWithinChapter ∧ noContraryIndication)

/-- Section 619.2. Models the transitional deadline for covered actors. -/
def transitionComplaintRulesImplementationDeadline (c : Context)
    (coveredInstitutionBoardOrCommissioner withinApril11993OrLaterGovernmentDate : Prop)
    : Prop :=
  c.sectionApplies "619.2" ∧
    (coveredInstitutionBoardOrCommissioner ∧ withinApril11993OrLaterGovernmentDate)

/-- Section 619.3. Models the conformity deadline window. -/
def professionalServiceContractConformityWindow (c : Context)
    (publicInstitution coveredLegacyProfessionalContract withinThreeMonthsOfApplicableDate : Prop)
    : Prop :=
  c.sectionApplies "619.3" ∧
    (publicInstitution ∧ coveredLegacyProfessionalContract ∧ withinThreeMonthsOfApplicableDate)

/-- Section 619.4. Models cessation of legacy affiliation contracts on the specified date (YYYYMMDD). -/
def legacyEducationAffiliationEndsOctober1993 (c : Context)
    (contractUnderFormer125 : Prop)
    (date : Nat)
    : Prop :=
  c.sectionApplies "619.4" ∧
    (contractUnderFormer125 ∧ date = 19931001)

/-- Section 619.5. Models designation before affiliation. -/
def ministerMayDesignateBeforeAffiliation (c : Context)
    (coveredUniversityCentreOrInstitute noSection110ContractAtDesignation : Prop)
    : Prop :=
  c.sectionApplies "619.5" ∧
    (coveredUniversityCentreOrInstitute ∧ noSection110ContractAtDesignation)

/-- Section 619.6. Models scope of the university’s transitional role. -/
def designatedUniversityCentreTriggersUniversityRole (c : Context)
    (ministerDesignatedUniversityHospitalOrInstitute affiliatedUniversity : Prop)
    : Prop :=
  c.sectionApplies "619.6" ∧
    (ministerDesignatedUniversityHospitalOrInstitute ∧ affiliatedUniversity)

/-- Section 619.7. Models continuity of status despite the specified facility circumstance. -/
def listedLegalPersonsRetainPublicInstitutionStatus (c : Context)
    (legalPersonListedIn6197 coveredFacilityChange : Prop)
    : Prop :=
  c.sectionApplies "619.7" ∧
    (legalPersonListedIn6197 ∧ coveredFacilityChange)

/-- Section 619.8. Models continuity of institutional organization plans until revision. -/
def legacyOrganizationPlanDeemedPlanUntilRevised (c : Context)
    (legacyPlanUnder69To7001 notRevisedUnder183To187 : Prop)
    : Prop :=
  c.sectionApplies "619.8" ∧
    (legacyPlanUnder69To7001 ∧ notRevisedUnder183To187)

/-- Section 619.9. Models transition of administrative resource-use rules. -/
def legacyClinicalResourceRulesContinueUntilRevised (c : Context)
    (existingResourceRuleUnder711 notRevisedUnder189 : Prop)
    : Prop :=
  c.sectionApplies "619.9" ∧
    (existingResourceRuleUnder711 ∧ notRevisedUnder189)

/-- Section 619.10. Models interim continuation under the predecessor rules. -/
def directorNursingFunctionsContinue (c : Context)
    (coveredInstitutionNursingDirector applicableLegacyPeriod : Prop)
    : Prop :=
  c.sectionApplies "619.10" ∧
    (coveredInstitutionNursingDirector ∧ applicableLegacyPeriod)

/-- Section 619.11. Models temporary deeming under section 209. -/
def legacyBeneficiariesCommitteeDeemedUsersCommittee (c : Context)
    (committeeEstablishedUnderFormer1181 beforeApplicableApril1993OrLaterDate : Prop)
    : Prop :=
  c.sectionApplies "619.11" ∧
    (committeeEstablishedUnderFormer1181 ∧ beforeApplicableApril1993OrLaterDate)

/-- Section 619.12. Models interim succession of the professional council. -/
def legacyProfessionalCouncilDeemedNewCouncil (c : Context)
    (councilEstablishedUnderFormer111 beforeApplicableApril1993OrLaterDate : Prop)
    : Prop :=
  c.sectionApplies "619.12" ∧
    (councilEstablishedUnderFormer111 ∧ beforeApplicableApril1993OrLaterDate)

/-- Section 619.13. Models the transition formation duty. -/
def requiredNursingAndMultidisciplinaryBodiesEstablished (c : Context)
    (publicInstitution coveredCouncilsAndCommittee applicableTransitionDeadline : Prop)
    : Prop :=
  c.sectionApplies "619.13" ∧
    (publicInstitution ∧ coveredCouncilsAndCommittee ∧ applicableTransitionDeadline)

/-- Section 619.14. Models institutional plan scope. -/
def developmentPlanDutyDuringTransition (c : Context)
    (publicOrPrivateInstitutionUnderAgreement coveredPersonnelDevelopmentPlan : Prop)
    : Prop :=
  c.sectionApplies "619.14" ∧
    (publicOrPrivateInstitutionUnderAgreement ∧ coveredPersonnelDevelopmentPlan)

/-- Section 619.15. Models code adoption duty. -/
def legacyInstitutionMustAdoptEthicsCode (c : Context)
    (coveredInstitution adoptionOfSection233Code transitionDeadlineApplies : Prop)
    : Prop :=
  c.sectionApplies "619.15" ∧
    (coveredInstitution ∧ adoptionOfSection233Code ∧ transitionDeadlineApplies)

/-- Section 619.16. Models the grandfathering scope for professional appointments, status and privileges. -/
def professionalAppointmentsAndPrivilegesContinuity (c : Context)
    (coveredLegacyAppointmentStatusOrPrivilege applicableTransitionScope : Prop)
    : Prop :=
  c.sectionApplies "619.16" ∧
    (coveredLegacyAppointmentStatusOrPrivilege ∧ applicableTransitionScope)

/-- Section 619.17. Models the scope of the special transitional appointment rule. -/
def professionalAppointmentsTransitionUsesSpecialRule (c : Context)
    (coveredProfessionalAppointmentOrRenewal applicableTransitionPeriod : Prop)
    : Prop :=
  c.sectionApplies "619.17" ∧
    (coveredProfessionalAppointmentOrRenewal ∧ applicableTransitionPeriod)

/-- Section 619.18. Models deeming of the corresponding consultation request. -/
def legacyRegionalCouncilConsultationRequestContinues (c : Context)
    (requestToRegionalCouncilUnderFormer72 : Prop)
    : Prop :=
  c.sectionApplies "619.18" ∧
    (requestToRegionalCouncilUnderFormer72)

/-- Section 619.19. Models continued effect as a delegation deed under section 261. -/
def treasuryDelegationHasSection261Effect (c : Context)
    (delegationUnderCT168454AndFormer731 : Prop)
    : Prop :=
  c.sectionApplies "619.19" ∧
    (delegationUnderCT168454AndFormer731)

/-- Section 619.20. Models routing of a legacy authorization request. -/
def legacyRegionalCouncilAuthorizationRequestContinues (c : Context)
    (requestUnderFormer72Paragraph2Or3 : Prop)
    : Prop :=
  c.sectionApplies "619.20" ∧
    (requestUnderFormer72Paragraph2Or3)

/-- Section 619.21. Models continued predecessor rules before the transition date. -/
def propertyRulesDeferredUntilApplicableAprilDate (c : Context)
    (coveredMatterUnder268To273 beforeApril11993OrLaterGovernmentDate : Prop)
    : Prop :=
  c.sectionApplies "619.21" ∧
    (coveredMatterUnder268To273 ∧ beforeApril11993OrLaterGovernmentDate)

/-- Section 619.22. Models the historic gift exception (YYYYMMDD). -/
def preOctober1992GiftExemptFromSection277 (c : Context)
    (recipientListedIn277 gift : Prop)
    (date : Nat)
    : Prop :=
  c.sectionApplies "619.22" ∧
    (recipientListedIn277 ∧ gift ∧ date < 19921001)

/-- Section 619.23. Models temporal applicability of the specified financial provisions. -/
def financialRulesApplyFromDesignatedFiscalYear (c : Context)
    (listedFinancialProvision qualifiedFiscalYear : Prop)
    : Prop :=
  c.sectionApplies "619.23" ∧
    (listedFinancialProvision ∧ qualifiedFiscalYear)

/-- Section 619.24. Models scope of continued capital or equipment functions. -/
def capitalExpenditureOrderTransitionScope (c : Context)
    (regionalEntityUnderOrder110387 coveredCapitalOrEquipmentFunction : Prop)
    : Prop :=
  c.sectionApplies "619.24" ∧
    (regionalEntityUnderOrder110387 ∧ coveredCapitalOrEquipmentFunction)

/-- Section 619.25. Models continuing use of earlier law for covered borrowings. -/
def preOctober1992BorrowingsEarlierAct (c : Context)
    (coveredBorrowingByInstitutionOrRegionalBody beforeOctober11992 : Prop)
    : Prop :=
  c.sectionApplies "619.25" ∧
    (coveredBorrowingByInstitutionOrRegionalBody ∧ beforeOctober11992)

/-- Section 619.26. Models successor agreement deeming. -/
def legacy176Or177AgreementDeeming (c : Context)
    (contractOrAgreementUnderFormer176Or177 : Prop)
    : Prop :=
  c.sectionApplies "619.26" ∧
    (contractOrAgreementUnderFormer176Or177)

/-- Section 619.27. Models scope of the interim intermediate resource provisions. -/
def intermediateResourcesLegacyTransitionWindow (c : Context)
    (intermediateResourceGovernedByAct beforeApril11994OrLaterGovernmentDate : Prop)
    : Prop :=
  c.sectionApplies "619.27" ∧
    (intermediateResourceGovernedByAct ∧ beforeApril11994OrLaterGovernmentDate)

/-- Section 619.28. Models scope of legacy treatment before the specified financial rules. -/
def priorRegionalCostRulesBeforeNewFiscalRegime (c : Context)
    (matterUnderSections336To338 beforeApril11994OrLaterGovernmentDate : Prop)
    : Prop :=
  c.sectionApplies "619.28" ∧
    (matterUnderSections336To338 ∧ beforeApril11994OrLaterGovernmentDate)

/-- Section 619.29. Models continuity of the legacy English-language plan. -/
def legacyEnglishLanguageAccessProgramDeemedNewProgram (c : Context)
    (programUnderFormer1801 notRevisedUnder348 : Prop)
    : Prop :=
  c.sectionApplies "619.29" ∧
    (programUnderFormer1801 ∧ notRevisedUnder348)

/-- Section 619.30. Models interim admission system or criteria continuity. -/
def legacyAdmissionSystemContinuesUntilReplacement (c : Context)
    (systemOrCriteriaUnderFormer181 sameTerritoryOrInstitution notReplacedByApplicableNewSystem : Prop)
    : Prop :=
  c.sectionApplies "619.30" ∧
    (systemOrCriteriaUnderFormer181 ∧ sameTerritoryOrInstitution ∧ notReplacedByApplicableNewSystem)

/-- Section 619.31. Models deadline for submitting admission criteria and user-transfer policy (YYYYMMDD). -/
def admissionCriteriaSubmissionDeadline (c : Context)
    (institutionUnder359 : Prop)
    (submitted : Nat)
    : Prop :=
  c.sectionApplies "619.31" ∧
    (institutionUnder359 ∧ submitted ≤ 19930401)

/-- Section 619.32. Models interim maintenance duty. -/
def formerCommunityHealthDepartmentMaintained (c : Context)
    (hospitalWithLegacyCommunityHealthDepartment withinItsJurisdiction statutoryTransitionPeriod : Prop)
    : Prop :=
  c.sectionApplies "619.32" ∧
    (hospitalWithLegacyCommunityHealthDepartment ∧ withinItsJurisdiction ∧ statutoryTransitionPeriod)

/-- Section 619.33. Models prerequisite for program change. -/
def communityDepartmentProgramChangeRequiresAuthorization (c : Context)
    (coveredDepartmentUnder61932 inTransitionPeriod proposedProgramModification regionalBoardAuthorized : Prop)
    : Prop :=
  c.sectionApplies "619.33" ∧
    (coveredDepartmentUnder61932 ∧ inTransitionPeriod ∧ proposedProgramModification ∧ regionalBoardAuthorized)

/-- Section 619.34. Models default replacement by the public health director or regional board. -/
def legacyCommunityDepartmentDocumentReference (c : Context)
    (coveredFormerExpression documentWithinListedClasses noDifferentContext : Prop)
    : Prop :=
  c.sectionApplies "619.34" ∧
    (coveredFormerExpression ∧ documentWithinListedClasses ∧ noDifferentContext)

/-- Section 619.35. Models scope of the pre-existing regional medical and dental staffing plan. -/
def legacyRegionalStaffingPlanTransition (c : Context)
    (legacyPlanUnderFormer7002 withinApplicableTransitionPeriod : Prop)
    : Prop :=
  c.sectionApplies "619.35" ∧
    (legacyPlanUnderFormer7002 ∧ withinApplicableTransitionPeriod)

/-- Section 619.36. Models status of a qualifying representative legal person. -/
def pre1992RegionalInstitutionAssociationContinuation (c : Context)
    (nonprofitFormedBeforeOctober11992 stillRepresentsCoveredRegionAtThatDate : Prop)
    : Prop :=
  c.sectionApplies "619.36" ∧
    (nonprofitFormedBeforeOctober11992 ∧ stillRepresentsCoveredRegionAtThatDate)

/-- Section 619.37. Models continuity scope for committee-creating bylaws. -/
def legacyRegionalCouncilCommitteeBylawsContinue (c : Context)
    (bylawMadeUnderFormer17 applicableTransitionConditions : Prop)
    : Prop :=
  c.sectionApplies "619.37" ∧
    (bylawMadeUnderFormer17 ∧ applicableTransitionConditions)

/-- Section 619.38. Models continuing validity until original expiry. -/
def legacyInstitutionPermitContinuesUntilExpiry (c : Context)
    (permitIssuedUnderFormerAct notExpired : Prop)
    : Prop :=
  c.sectionApplies "619.38" ∧
    (permitIssuedUnderFormerAct ∧ notExpired)

/-- Section 619.39. Models transition scope for provisional administration. -/
def formerProvisionalAdministrationTransition (c : Context)
    (ministerAssumedAdministrationUnderFormer163Or1631 coveredInstitutionOrCouncil : Prop)
    : Prop :=
  c.sectionApplies "619.39" ∧
    (ministerAssumedAdministrationUnderFormer163Or1631 ∧ coveredInstitutionOrCouncil)

/-- Section 619.40. Models continuing order under section 503 or 504. -/
def legacyGovernmentOrderDeemedWithinNewPowers (c : Context)
    (orderMadeUnderFormer31 purposeNotFulfilled notReplaced : Prop)
    : Prop :=
  c.sectionApplies "619.40" ∧
    (orderMadeUnderFormer31 ∧ purposeNotFulfilled ∧ notReplaced)

/-- Section 619.41. Models continuation of compatible legacy measures. -/
def formerStatutoryInstrumentsContinueIfCompatible (c : Context)
    (coveredOldInstrumentOrDecision compatibleWithAct notRepealedOrReplaced noSpecialOverride : Prop)
    : Prop :=
  c.sectionApplies "619.41" ∧
    (coveredOldInstrumentOrDecision ∧ compatibleWithAct ∧ notRepealedOrReplaced ∧ noSpecialOverride)

/-- Section 619.42. Models interim continuity until the instrument is updated. -/
def compatibleOtherActInstrumentsContinue (c : Context)
    (instrumentOfOtherAct appliesToGovernedPersonOrBody compatibleWithAct notYetConformed : Prop)
    : Prop :=
  c.sectionApplies "619.42" ∧
    (instrumentOfOtherAct ∧ appliesToGovernedPersonOrBody ∧ compatibleWithAct ∧ notYetConformed)

/-- Section 619.43. Models duty to make necessary concordance regulation or bylaw. -/
def competentAuthorityMustConformTerminology (c : Context)
    (necessaryConcordance competentAuthority afterOctober11992 : Prop)
    : Prop :=
  c.sectionApplies "619.43" ∧
    (necessaryConcordance ∧ competentAuthority ∧ afterOctober11992)

/-- Section 619.44. Models section 508 designation deeming. -/
def legacyEnglishServicesDesignationPreserved (c : Context)
    (designatedUnderFormer173Paragraph2 requiredToMakeServicesAvailableInEnglish : Prop)
    : Prop :=
  c.sectionApplies "619.44" ∧
    (designatedUnderFormer173Paragraph2 ∧ requiredToMakeServicesAvailableInEnglish)

/-- Section 619.45. Models continuity of allocated ministerial functions on contributions. -/
def legacyMinisterialOrderAppliesToSuccessorFunctions (c : Context)
    (coveredFunctionsUnderOrder63687 correspondingSuccessorFunction : Prop)
    : Prop :=
  c.sectionApplies "619.45" ∧
    (coveredFunctionsUnderOrder63687 ∧ correspondingSuccessorFunction)

/-- Section 619.46. Models the historical earliest permissible start date (YYYYMMDD). -/
def twoYearLodgingLookbackMayNotPrecedeJune1992 (c : Context)
    (purposeSection516FirstParagraph : Prop)
    (periodStart : Nat)
    : Prop :=
  c.sectionApplies "619.46" ∧
    (purposeSection516FirstParagraph ∧ 19920623 ≤ periodStart)

/-- Section 619.47. Models scope of the first-appointment version. -/
def firstReferenceCentreAppointmentReading (c : Context)
    (firstAppointment applyingSection523Paragraph1Or5 : Prop)
    : Prop :=
  c.sectionApplies "619.47" ∧
    (firstAppointment ∧ applyingSection523Paragraph1Or5)

/-- Section 619.48. Models cessation of out-of-region functions when the successor is ready. -/
def predecessorYouthCentreCeasesWhenSuccessorReady (c : Context)
    (coveredContinuedYouthCentreOutsideJurisdiction newSection318InstitutionEstablished newInstitutionCanServeWithoutInterruption : Prop)
    : Prop :=
  c.sectionApplies "619.48" ∧
    (coveredContinuedYouthCentreOutsideJurisdiction ∧ newSection318InstitutionEstablished ∧ newInstitutionCanServeWithoutInterruption)

/-- Section 619.49. Models obligation for rights and obligations and personnel plans. -/
def youthCentreTransitionPlansRequired (c : Context)
    (newInstitutionAndContinuedInstitutionUnder544 functionsDevolveOnNewInstitution : Prop)
    : Prop :=
  c.sectionApplies "619.49" ∧
    (newInstitutionAndContinuedInstitutionUnder544 ∧ functionsDevolveOnNewInstitution)

/-- Section 619.50. Models ministerial assistance duty. -/
def ministerAssistsYouthCentrePlanExecution (c : Context)
    (institutionsConcernedBy61949Plans informationAndAssistanceNecessary : Prop)
    : Prop :=
  c.sectionApplies "619.50" ∧
    (institutionsConcernedBy61949Plans ∧ informationAndAssistanceNecessary)

/-- Section 619.51. Models the scoped transfer. -/
def newYouthInstitutionSucceedsAtTransferDate (c : Context)
    (dateAgreedOrFixedByMinister rightsOrObligationsWithin61949Plan : Prop)
    : Prop :=
  c.sectionApplies "619.51" ∧
    (dateAgreedOrFixedByMinister ∧ rightsOrObligationsWithin61949Plan)

/-- Section 619.52. Models the default personnel election route and deadline. -/
def newInstitutionPersonnelElectionWindow (c : Context)
    (staffMemberElectedByStaff withinThreeMonthsOf61951Date : Prop)
    : Prop :=
  c.sectionApplies "619.52" ∧
    (staffMemberElectedByStaff ∧ withinThreeMonthsOf61951Date)

/-- Section 619.53. Models continued effect as an authorization under section 553. -/
def formerAuthorizationDeemed553IfStillUseful (c : Context)
    (authorizationUnderFormer76Paragraph2 stillServesPurpose : Prop)
    : Prop :=
  c.sectionApplies "619.53" ∧
    (authorizationUnderFormer76Paragraph2 ∧ stillServesPurpose)

/-- Section 619.54. Models one regional board definition. -/
def newRegionalBoardDefinedBySection339 (c : Context)
    (purposeSections61955To61960 newBoardEstablishedForTerritoryUnder339 : Prop)
    : Prop :=
  c.sectionApplies "619.54" ∧
    (purposeSections61955To61960 ∧ newBoardEstablishedForTerritoryUnder339)

/-- Section 619.55. Models the handoff threshold. -/
def outgoingRegionalBoardCeasesWhenSuccessorReady (c : Context)
    (outgoingRegionalBoardOutsideOrdinaryTerritory newBoardReadyToServeWithoutInterruption : Prop)
    : Prop :=
  c.sectionApplies "619.55" ∧
    (outgoingRegionalBoardOutsideOrdinaryTerritory ∧ newBoardReadyToServeWithoutInterruption)

/-- Section 619.56. Models authorized requests for staff assistance. -/
def newRegionalBoardMayRequestPersonnelAssistance (c : Context)
    (necessaryOrganizationalPreliminarySteps legacyRegionalBoardAuthorization : Prop)
    : Prop :=
  c.sectionApplies "619.56" ∧
    (necessaryOrganizationalPreliminarySteps ∧ legacyRegionalBoardAuthorization)

/-- Section 619.57. Models duty to prepare property and personnel transition plans. -/
def regionalBoardApportionmentAndStaffPlans (c : Context)
    (legacyAndNewRegionalBoard functionsToDevolve : Prop)
    : Prop :=
  c.sectionApplies "619.57" ∧
    (legacyAndNewRegionalBoard ∧ functionsToDevolve)

/-- Section 619.58. Models prerequisite for validity of qualifying continuing obligations. -/
def extendedRegionalObligationRequiresSuccessorAuthorization (c : Context)
    (concernsDevolvingFunctions takesEffectOrContinuesBeyondTransferDate authorizedByNewBoard : Prop)
    : Prop :=
  c.sectionApplies "619.58" ∧
    (concernsDevolvingFunctions ∧ takesEffectOrContinuesBeyondTransferDate ∧ authorizedByNewBoard)

/-- Section 619.59. Models ministerial assistance duty. -/
def ministerAssistsRegionalBoardPlanExecution (c : Context)
    (boardsConcernedBy61957Plans necessaryInformationAndAssistance : Prop)
    : Prop :=
  c.sectionApplies "619.59" ∧
    (boardsConcernedBy61957Plans ∧ necessaryInformationAndAssistance)

/-- Section 619.60. Models scoped transfer on the applicable date. -/
def newRegionalBoardSucceedsAtTransferDate (c : Context)
    (april11993OrMinisterFixedDate rightsOrObligationsWithin61957Plan : Prop)
    : Prop :=
  c.sectionApplies "619.60" ∧
    (april11993OrMinisterFixedDate ∧ rightsOrObligationsWithin61957Plan)

/-- Section 619.61. Models hiring duty under the Minister’s procedure. -/
def regionalBoardMustHireTransferredFunctionEmployees (c : Context)
    (employeeWithTransferredFunctions applicableMinisterialConditions : Prop)
    : Prop :=
  c.sectionApplies "619.61" ∧
    (employeeWithTransferredFunctions ∧ applicableMinisterialConditions)

/-- Section 619.62. Models the Minister’s regulation-making duty. -/
def nonunionEmployeeTransferConditionsByRegulation (c : Context)
    (nonunionMinistryEmployeeHiredByRegionalBoard coveredTransfer : Prop)
    : Prop :=
  c.sectionApplies "619.62" ∧
    (nonunionMinistryEmployeeHiredByRegionalBoard ∧ coveredTransfer)

/-- Section 619.63. Models access to mobility routes. -/
def transferredEmployeePublicServiceMobility (c : Context)
    (employeeUnder61961 transferApplicationOrPromotionProcess section61968ConditionsMet : Prop)
    : Prop :=
  c.sectionApplies "619.63" ∧
    (employeeUnder61961 ∧ transferApplicationOrPromotionProcess ∧ section61968ConditionsMet)

/-- Section 619.64. Models option to request the Chair’s classification opinion. -/
def transferredEmployeeMayRequestClassificationOpinion (c : Context)
    (employeeUnder61961 appliedForTransferOrEnteredPromotionSelection : Prop)
    : Prop :=
  c.sectionApplies "619.64" ∧
    (employeeUnder61961 ∧ appliedForTransferOrEnteredPromotionSelection)

/-- Section 619.65. Models eligibility for public service reserve. -/
def regionalBoardEmployeeEntitledToReserve (c : Context)
    (employeeUnder61961 boardActivitiesCeaseOrLackOfWork section61968ConditionsMet : Prop)
    : Prop :=
  c.sectionApplies "619.65" ∧
    (employeeUnder61961 ∧ boardActivitiesCeaseOrLackOfWork ∧ section61968ConditionsMet)

/-- Section 619.66. Models continuation of board employment while awaiting placement. -/
def employeeOnReserveRetainsRegionalBoardEmployment (c : Context)
    (placedOnReserveUnder61965 notYetPlacedByChair : Prop)
    : Prop :=
  c.sectionApplies "619.66" ∧
    (placedOnReserveUnder61965 ∧ notYetPlacedByChair)

/-- Section 619.67. Models access to the applicable dismissal recourse. -/
def dismissedRegionalBoardEmployeeRecourse (c : Context)
    (employeeUnder61961 dismissed collectiveAgreementRecourseCleared section61968ConditionsMet : Prop)
    : Prop :=
  c.sectionApplies "619.67" ∧
    (employeeUnder61961 ∧ dismissed ∧ collectiveAgreementRecourseCleared ∧ section61968ConditionsMet)

/-- Section 619.68. Models the eligibility requirement and temporary employee exclusion. -/
def regionalMobilityPrivilegesRequirePermanentContinuousWork (c : Context)
    (permanentDepartmentEmployee continuouslyWorkedForRegionalBoard : Prop)
    : Prop :=
  c.sectionApplies "619.68" ∧
    (permanentDepartmentEmployee ∧ continuouslyWorkedForRegionalBoard)

/-- Section 619.69. Models scope of transition at expiration. -/
def predecessorExecutiveContractExpiryScope (c : Context)
    (executiveUnder614Or6141 employmentContractExpired : Prop)
    : Prop :=
  c.sectionApplies "619.69" ∧
    (executiveUnder614Or6141 ∧ employmentContractExpired)

/-- Section 619.70. Models trigger for board action under the alternate executive route. -/
def otherExecutiveContractExpiryScope (c : Context)
    (executiveUnder6142Or6143 employmentContractExpired : Prop)
    : Prop :=
  c.sectionApplies "619.70" ∧
    (executiveUnder6142Or6143 ∧ employmentContractExpired)

/-- Section 619.71. Models power to correct omissions by regulation. -/
def governmentMayCorrectActTransitionOmissions (c : Context)
    (governmentRegulation requiredToCorrectTransitionOmissions : Prop)
    : Prop :=
  c.sectionApplies "619.71" ∧
    (governmentRegulation ∧ requiredToCorrectTransitionOmissions)

/-- Section 619.72. Models extension with necessary modifications. -/
def listedTransitionalRulesExtendToTerritorialBodies (c : Context)
    (institutionUnder5301OrBoardUnder53025 provisionInListedSet : Prop)
    : Prop :=
  c.sectionApplies "619.72" ∧
    (institutionUnder5301OrBoardUnder53025 ∧ provisionInListedSet)

/-- Section 619.73. Models the commencement threshold for compatible measures (YYYYMMDD). -/
def compatibleActMeasuresApplyInPartIV1 (c : Context)
    (forPartIV1Territory compatibleWithPartIV1 instrumentUnderAct : Prop)
    (date : Nat)
    : Prop :=
  c.sectionApplies "619.73" ∧
    (forPartIV1Territory ∧ compatibleWithPartIV1 ∧ instrumentUnderAct ∧ 19950501 ≤ date)

/-- Section 620. Models replacement except for preserved Cree territorial application. -/
def formerS5ReplacedOutsideCreeTerritoryException (c : Context)
    (applicationOfFormerS5 outsideSpecifiedCreeBoardTerritoryScope : Prop)
    : Prop :=
  c.sectionApplies "620" ∧
    (applicationOfFormerS5 ∧ outsideSpecifiedCreeBoardTerritoryScope)

/-- Section 621. Models the core statutory administration designation. -/
def ministerResponsibleForAdministration (c : Context)
    (minister : String)
    : Prop :=
  c.sectionApplies "621" ∧
    (minister = "Minister of Health and Social Services")

end QuebecLaw.InuitNaskapiHealthServices.Provisions1061To1278

namespace QuebecLaw.PublicHealth.Provisions097To144

/-- Evidence of enactment, controlling version, and temporal applicability in a concrete case. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 91. Models mandatory cessation on certification following consultation, including where a court ordered the isolation. -/
def isolationMustEndOnConsultedPhysicianCertificate (c : Context)
    (personIsolated attendingPhysicianConsultedRegionalDirector certificateOfNoRemainingRisk : Prop)
    : Prop :=
  c.sectionApplies "91" ∧
    (personIsolated ∧ attendingPhysicianConsultedRegionalDirector ∧ certificateOfNoRemainingRisk)

/-- Section 92. Models notice duty to a regional or national director. -/
def publicBodyMustReportPopulationHealthThreat (c : Context)
    (coveredDepartmentBodyOrMunicipality knowsThreat reasonableGroundsOfThreat : Prop)
    : Prop :=
  c.sectionApplies "92" ∧
    (coveredDepartmentBodyOrMunicipality ∧ (knowsThreat ∨ reasonableGroundsOfThreat))

/-- Section 93. Models the professional or coroner’s duty. -/
def professionalOrCoronerMustNotifyRegionalDirector (c : Context)
    (authorizedHealthProfessionalOrCoroner suspectsPopulationHealthThreat : Prop)
    : Prop :=
  c.sectionApplies "93" ∧
    (authorizedHealthProfessionalOrCoroner ∧ suspectsPopulationHealthThreat)

/-- Section 94. Models the director’s reporting permission. -/
def workOrLivingEnvironmentDirectorMayReportThreat (c : Context)
    (directorOfCoveredEnvironment reasonToBelieveThreatToPersonsPresent : Prop)
    : Prop :=
  c.sectionApplies "94" ∧
    (directorOfCoveredEnvironment ∧ reasonToBelieveThreatToPersonsPresent)

/-- Section 95. Models the restriction on disclosure where a report alone is the asserted authority. -/
def reportDoesNotAuthorizePersonalDisclosure (c : Context)
    (chapterReport concernsPersonalOrConfidentialInformation authorityEvaluatedAndRequiresUnderChapterXI : Prop)
    : Prop :=
  c.sectionApplies "95" ∧
    (chapterReport ∧ concernsPersonalOrConfidentialInformation ∧ ¬ authorityEvaluatedAndRequiresUnderChapterXI)

/-- Section 96. Models the reasonable-grounds threshold. -/
def directorMayOpenEpidemiologicalInvestigation (c : Context)
    (publicHealthDirector reasonableGroundsPopulationHealthIsOrCouldBeThreatened : Prop)
    : Prop :=
  c.sectionApplies "96" ∧
    (publicHealthDirector ∧ reasonableGroundsPopulationHealthIsOrCouldBeThreatened)

/-- Section 97. Models invocation of the regional plan and duty of affected institutions to comply. -/
def regionalResourceMobilizationAndCompliance (c : Context)
    (duringInvestigation directorCannotInterveneEffectivelyOrInTime includedRegionalMobilizationPlan : Prop)
    : Prop :=
  c.sectionApplies "97" ∧
    (duringInvestigation ∧ directorCannotInterveneEffectivelyOrInTime ∧ includedRegionalMobilizationPlan)

/-- Section 98. Models notification and request to proceed where another authority has jurisdiction. -/
def otherAuthorityJurisdictionRequiresReferral (c : Context)
    (inInvestigation otherAuthorityHasAndCanExerciseNecessaryPowers : Prop)
    : Prop :=
  c.sectionApplies "98" ∧
    (inInvestigation ∧ otherAuthorityHasAndCanExerciseNecessaryPowers)

/-- Section 99. Models institutional and national notification trigger. -/
def institutionOriginThreatRequiresNotice (c : Context)
    (inInvestigation apparentFacilityOriginOrDeficientPracticeInInstitution : Prop)
    : Prop :=
  c.sectionApplies "99" ∧
    (inInvestigation ∧ apparentFacilityOriginOrDeficientPracticeInInstitution)

/-- Section 100. Models the shared legal threshold for enumerated powers. -/
def investigationPowersSubjectToReferral (c : Context)
    (inInvestigation requiredInInvestigation section98RestrictionCleared listedStatutoryPower : Prop)
    : Prop :=
  c.sectionApplies "100" ∧
    (inInvestigation ∧ requiredInInvestigation ∧ section98RestrictionCleared ∧ listedStatutoryPower)

/-- Section 101. Models prior consent or judicial authorization as a necessary safeguard. -/
def investigationPrivateResidenceConsentOrOrder (c : Context)
    (exerciseOf100Paragraph4 privateResidence occupantConsents courtOrderAuthorizes : Prop)
    : Prop :=
  c.sectionApplies "101" ∧
    (exerciseOf100Paragraph4 ∧ privateResidence ∧ (occupantConsents ∨ courtOrderAuthorizes))

/-- Section 102. Models the consent or court-order requirement. -/
def paragraph9PowerRequiresConsentOrCourtOrder (c : Context)
    (exerciseOf100Paragraph9 personConsents obtainedCourtOrder : Prop)
    : Prop :=
  c.sectionApplies "102" ∧
    (exerciseOf100Paragraph9 ∧ (personConsents ∨ obtainedCourtOrder))

/-- Section 103. Models the legal qualifying exposure assessment and 72-hour limit on the initial order. -/
def precautionaryIsolationOrderTimeLimit (c : Context)
    (inInvestigation qualifyingReasonableGrounds : Prop)
    (hours : Nat)
    : Prop :=
  c.sectionApplies "103" ∧
    (inInvestigation ∧ qualifyingReasonableGrounds ∧ hours ≤ 72)

/-- Section 104. Models reasonable assistance and necessary information duties. -/
def ownerPossessorOrOccupantMustCooperate (c : Context)
    (coveredOwnerPossessorOrOccupant directorRequestsAssistanceAndInformation : Prop)
    : Prop :=
  c.sectionApplies "104" ∧
    (coveredOwnerPossessorOrOccupant ∧ directorRequestsAssistanceAndInformation)

/-- Section 105. Models grounds for judicial application. -/
def directorMayApplyForCourtOrderOnNoncooperation (c : Context)
    (section135RestrictionCleared neglectsOrRefusesCooperation objectsToSection100Power refusesSection103Directive : Prop)
    : Prop :=
  c.sectionApplies "105" ∧
    (section135RestrictionCleared ∧ (neglectsOrRefusesCooperation ∨ objectsToSection100Power ∨ refusesSection103Directive))

/-- Section 106. Models the shared legal threshold for the specified categories. -/
def directorProtectiveOrderThreshold (c : Context)
    (duringInvestigation directorOpinionsRealPopulationHealthThreat listedProtectiveOrderCategory section107RestrictionCleared : Prop)
    : Prop :=
  c.sectionApplies "106" ∧
    (duringInvestigation ∧ directorOpinionsRealPopulationHealthThreat ∧ listedProtectiveOrderCategory ∧ section107RestrictionCleared)

/-- Section 107. Models the director’s restraint where another authority can exercise the same power. -/
def sameAvailablePowerDisplacesDirectorPower (c : Context)
    (otherAuthorityHasSamePower otherAuthorityAbleToExercise proposedSection106ProtectiveAction : Prop)
    : Prop :=
  c.sectionApplies "107" ∧
    (otherAuthorityHasSamePower ∧ otherAuthorityAbleToExercise ∧ proposedSection106ProtectiveAction)

/-- Section 108. Models the immediate notice safeguards. -/
def personSubjectToOrderReceivesReasonsDestinationAndCounselNotice (c : Context)
    (apprehendedUnderCoveredOrder immediatelyInformedOfReasons immediatelyInformedOfDestination immediatelyInformedOfRightToCommunicateWithAdvocate : Prop)
    : Prop :=
  c.sectionApplies "108" ∧
    (apprehendedUnderCoveredOrder ∧ immediatelyInformedOfReasons ∧ immediatelyInformedOfDestination ∧ immediatelyInformedOfRightToCommunicateWithAdvocate)

/-- Section 109. Models the consent or court prerequisite beyond 72 hours. -/
def directorIsolationBeyond72HoursRequiresConsentOrOrder (c : Context)
    (underDirectorOrder consents courtOrder : Prop)
    (hours : Nat)
    : Prop :=
  c.sectionApplies "109" ∧
    (underDirectorOrder ∧ 72 < hours ∧ (consents ∨ courtOrder))

/-- Section 110. Models the court enforcement gate for the ordinary order route. -/
def refusedSection106OrderCourtEnforcementGate (c : Context)
    (coveredOrderOutsideSection106Paragraph7 personRefuses judgeFindsThreat judgeFindsOrderAppropriate : Prop)
    : Prop :=
  c.sectionApplies "110" ∧
    (coveredOrderOutsideSection106Paragraph7 ∧ personRefuses ∧ judgeFindsThreat ∧ judgeFindsOrderAppropriate)

/-- Section 111. Models filing authority and service safeguard. -/
def courtApplicationServiceOrDispensation (c : Context)
    (coveredApplication applicantAuthorized served judicialDispensation : Prop)
    : Prop :=
  c.sectionApplies "111" ∧
    (coveredApplication ∧ applicantAuthorized ∧ (served ∨ judicialDispensation))

/-- Section 112. Models the additional-address requirement and responsibility for compliance. -/
def minorOrderMustAlsoAddressResponsiblePerson (c : Context)
    (minorSubjectToDirectorOrder additionalRecipientIsProperParentTutorOrCustodian : Prop)
    : Prop :=
  c.sectionApplies "112" ∧
    (minorSubjectToDirectorOrder ∧ additionalRecipientIsProperParentTutorOrCustodian)

/-- Section 113. Models scope of personal and delegated exercise. -/
def investigationPowerExercisedByDirectorOrDelegate (c : Context)
    (listedDivisionPower exercisedPersonally specificallyAuthorizedDelegateAndPower : Prop)
    : Prop :=
  c.sectionApplies "113" ∧
    (listedDivisionPower ∧ (exercisedPersonally ∨ specificallyAuthorizedDelegateAndPower))

/-- Section 114. Models legal accompaniment authority. -/
def directorMayRequestPeaceOfficerAccompaniment (c : Context)
    (investigation directorRequestsAccompaniment : Prop)
    : Prop :=
  c.sectionApplies "114" ∧
    (investigation ∧ directorRequestsAccompaniment)

/-- Section 115. Models presentation of identification and capacity certificate on request. -/
def requestedIdentificationAndCapacityCertificate (c : Context)
    (requestForIdentification directorOrAuthorizedPerson identityProvided capacityCertificateIssuedByProperAuthorityShown : Prop)
    : Prop :=
  c.sectionApplies "115" ∧
    (requestForIdentification ∧ directorOrAuthorizedPerson ∧ identityProvided ∧ capacityCertificateIssuedByProperAuthorityShown)

/-- Section 116. Models one trigger for ministerial coordination or exercise of powers. -/
def ministerMayCoordinateCrossRegionalThreat (c : Context)
    (ministerInformed realOrApprehendedThreatToTwoOrMoreRegions : Prop)
    : Prop :=
  c.sectionApplies "116" ∧
    (ministerInformed ∧ realOrApprehendedThreatToTwoOrMoreRegions)

/-- Section 117. Models mobilization authority and affected institutions’ duty to comply. -/
def ministerEmergencyResourceMobilization (c : Context)
    (requestByRegionalOrNationalDirector ministerConsidersInstitutionResourcesNecessary respondingToPublicHealthEmergency : Prop)
    : Prop :=
  c.sectionApplies "117" ∧
    (requestByRegionalOrNationalDirector ∧ ministerConsidersInstitutionResourcesNecessary ∧ respondingToPublicHealthEmergency)

/-- Section 118. Models the emergency declaration threshold for all or part of Québec. -/
def governmentEmergencyDeclarationGate (c : Context)
    (seriousPopulationHealthThreatRealOrImminent immediateSection123MeasuresRequired protectPopulationHealth : Prop)
    : Prop :=
  c.sectionApplies "118" ∧
    (seriousPopulationHealthThreatRealOrImminent ∧ immediateSection123MeasuresRequired ∧ protectPopulationHealth)

/-- Section 119. Models the renewal limits. -/
def governmentEmergencyRenewalDuration (c : Context)
    (renewedAtExpiry assemblyConsents : Prop)
    (days : Nat)
    : Prop :=
  c.sectionApplies "119" ∧
    (renewedAtExpiry ∧ (days ≤ 10 ∨ (assemblyConsents ∧ days ≤ 30)))

/-- Section 120. Models required declaration particulars. -/
def emergencyDeclarationRequiredParticulars (c : Context)
    (declaredEmergency specifiesNatureOfThreat specifiesArea specifiesEffectivePeriod : Prop)
    : Prop :=
  c.sectionApplies "120" ∧
    (declaredEmergency ∧ specifiesNatureOfThreat ∧ specifiesArea ∧ specifiesEffectivePeriod)

/-- Section 121. Models immediate effectiveness. -/
def publicHealthEmergencyEffectiveImmediately (c : Context)
    (declarationOrRenewal atTimeOfDeclarationOrRenewal : Prop)
    : Prop :=
  c.sectionApplies "121" ∧
    (declarationOrRenewal ∧ atTimeOfDeclarationOrRenewal)

/-- Section 122. Models immediate effect on that day. -/
def assemblyDisallowanceEffectiveOnVote (c : Context)
    (assemblyPassedDisallowanceMotionUnderRules dayMotionPassed : Prop)
    : Prop :=
  c.sectionApplies "122" ∧
    (assemblyPassedDisallowanceMotionUnderRules ∧ dayMotionPassed)

/-- Section 123. Models the shared authority and purpose gates. -/
def emergencyActionsRequireAuthorityAndProtectivePurpose (c : Context)
    (emergencyInEffect governmentActs ministerEmpowered protectivePurpose listedAction : Prop)
    : Prop :=
  c.sectionApplies "123" ∧
    (emergencyInEffect ∧ (governmentActs ∨ ministerEmpowered) ∧ protectivePurpose ∧ listedAction)

/-- Section 124. Models ministerial assistance requirement. -/
def ministerActsWithNationalDirectorDuringEmergency (c : Context)
    (emergencyInEffect ministerExercisingEmergencyFunctions nationalDirectorAssists : Prop)
    : Prop :=
  c.sectionApplies "124" ∧
    (emergencyInEffect ∧ ministerExercisingEmergencyFunctions ∧ nationalDirectorAssists)

/-- Section 125. Models obligation to make covered services available and bear costs. -/
def ministerMustFundRequiredVaccinationServices (c : Context)
    (compulsoryVaccinationOrderedUnder123 requiredHealthServicesForOrder : Prop)
    : Prop :=
  c.sectionApplies "125" ∧
    (compulsoryVaccinationOrderedUnder123 ∧ requiredHealthServicesForOrder)

/-- Section 126. Models legal scope of the initial judicial order. -/
def courtMayOrderComplianceWithVaccinationOrder (c : Context)
    (section123VaccinationOrder personFailedToSubmit judgeOfCourtOfQuebec : Prop)
    : Prop :=
  c.sectionApplies "126" ∧
    (section123VaccinationOrder ∧ personFailedToSubmit ∧ judgeOfCourtOfQuebec)

/-- Section 127. Models applicant standing. -/
def vaccinationJudicialOrderApplicationStanding (c : Context)
    (orderUnder126 publicHealthAuthority authorizedApplicant : Prop)
    : Prop :=
  c.sectionApplies "127" ∧
    (orderUnder126 ∧ (publicHealthAuthority ∨ authorizedApplicant))

/-- Section 128. Models termination authority. -/
def governmentMayEndUnnecessaryEmergency (c : Context)
    (governmentActor governmentConsidersEmergencyNoLongerNecessary : Prop)
    : Prop :=
  c.sectionApplies "128" ∧
    (governmentActor ∧ governmentConsidersEmergencyNoLongerNecessary)

/-- Section 129. Models tabling within 15 ordinal days of resumption. -/
def emergencyReportDeadlineAfterResumption (c : Context)
    (assemblyNotInSession : Prop)
    (resumed tabled : Nat)
    : Prop :=
  c.sectionApplies "129" ∧
    (assemblyNotInSession ∧ resumed ≤ tabled ∧ tabled ≤ resumed + 15)

/-- Section 130. Models statutory funding source. -/
def emergencyExpenditureFromConsolidatedRevenueFund (c : Context)
    (requiredSums exercisesGovernmentOrMinisterPowersUnderDivision : Prop)
    : Prop :=
  c.sectionApplies "130" ∧
    (requiredSums ∧ exercisesGovernmentOrMinisterPowersUnderDivision)

/-- Section 130.1. Models the administrative proposal and consultation gates. -/
def governmentVectorPlanAuthorization (c : Context)
    (qualifyingPublicHealthThreat jointProposalByThreeListedMinisters consultedMunicipalAffairsMinister : Prop)
    : Prop :=
  c.sectionApplies "130.1" ∧
    (qualifyingPublicHealthThreat ∧ jointProposalByThreeListedMinisters ∧ consultedMunicipalAffairsMinister)

/-- Section 130.2. Models the statutory necessity condition. -/
def pesticidePlanRequiresInsufficientAlternatives (c : Context)
    (coveredGovernmentPlan plansChemicalPesticides otherAvailableMeasuresConsideredInsufficient : Prop)
    : Prop :=
  c.sectionApplies "130.2" ∧
    (coveredGovernmentPlan ∧ plansChemicalPesticides ∧ otherAvailableMeasuresConsideredInsufficient)

/-- Section 130.3. Models duty of prior notification and provision of safety information. -/
def plannedMeasureRequiresPriorPublicAndMunicipalNotice (c : Context)
    (governmentPlanContemplatesPesticideUse municipalitiesAndPublicConcerned : Prop)
    : Prop :=
  c.sectionApplies "130.3" ∧
    (governmentPlanContemplatesPesticideUse ∧ municipalitiesAndPublicConcerned)

/-- Section 130.4. Models legal non-obstruction duty. -/
def nonObstructionOfGovernmentPlan (c : Context)
    (measureUnderGovernmentPlan : Prop)
    : Prop :=
  c.sectionApplies "130.4" ∧
    (measureUnderGovernmentPlan)

/-- Section 130.5. Models the legislative committee’s duty to allow written submissions. -/
def publicPlanTriggersOpportunityForWrittenSubmissions (c : Context)
    (governmentPlanMadePublic interestedPersonGroupOrOrganization : Prop)
    : Prop :=
  c.sectionApplies "130.5" ∧
    (governmentPlanMadePublic ∧ interestedPersonGroupOrOrganization)

/-- Section 130.6. Models 30-day public-release timing with ordinal days. -/
def ministerialVectorMeasuresReportPublicationDeadline (c : Context)
    (coveredReportReceived : Prop)
    (received published : Nat)
    : Prop :=
  c.sectionApplies "130.6" ∧
    (coveredReportReceived ∧ received ≤ published ∧ published ≤ received + 30)

/-- Section 131. Models the confidentiality obligation of the designated bodies. -/
def healthAuthoritiesMustProtectConfidentialInformation (c : Context)
    (listedHealthAuthority personalOrConfidentialInformationFromListedFunctions : Prop)
    : Prop :=
  c.sectionApplies "131" ∧
    (listedHealthAuthority ∧ personalOrConfidentialInformationFromListedFunctions)

/-- Section 132. Models disclosure permission under paragraph 2 only. -/
def necessaryInterregionalDisclosureGate (c : Context)
    (applicableVersionVerified publicHealthDirectorOrDepartmentalPersonnel informationUnder131Necessary otherRegionalDirectorRecipient realOrApprehendedThreatLikelyAffectsRecipientRegion : Prop)
    : Prop :=
  c.sectionApplies "132" ∧
    (applicableVersionVerified ∧ publicHealthDirectorOrDepartmentalPersonnel ∧ informationUnder131Necessary ∧ otherRegionalDirectorRecipient ∧ realOrApprehendedThreatLikelyAffectsRecipientRegion)

end QuebecLaw.PublicHealth.Provisions097To144

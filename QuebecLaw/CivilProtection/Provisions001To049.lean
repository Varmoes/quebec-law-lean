namespace QuebecLaw.CivilProtection.Provisions001To049

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 1. Statutory protection purpose through risk management and response. -/
def fallsWithinCivilProtectionPurpose (c : Context) (protectsPersonsOrProperty managesDisasterRiskOrRespondsToDisaster : Prop) : Prop :=
  c.applicableEditionVerified ∧ (protectsPersonsOrProperty ∧ managesDisasterRiskOrRespondsToDisaster)

/-- Section 2. Four elements of disaster definition. -/
def eventQualifiesAsDisaster (c : Context) (eventFromHazard harmToPersonsOrSubstantialPropertyDamage interferesWithCommunityFunction requiresExceptionalMeasures : Prop) : Prop :=
  c.applicableEditionVerified ∧ (eventFromHazard ∧ harmToPersonsOrSubstantialPropertyDamage ∧ interferesWithCommunityFunction ∧ requiresExceptionalMeasures)

/-- Section 3. Complementary application of other civil protection provisions. -/
def otherCivilProtectionProvisionRemainsApplicable (c : Context) (otherProvisionAppliesOnOwnTerms concernsCivilProtection : Prop) : Prop :=
  c.applicableEditionVerified ∧ (otherProvisionAppliesOnOwnTerms ∧ concernsCivilProtection)

/-- Section 4. Act binds State. -/
def stateBound (c : Context) (partyIsState : Prop) : Prop :=
  c.applicableEditionVerified ∧ (partyIsState)

/-- Section 5. Personal prudence and compliance with responsible authorities' instructions. -/
def personalCivilProtectionDutiesMet (c : Context) (prudentAndForesighted responsibleForOwnSafetyAndProperty disasterOrImminence directionsFollowed : Prop) : Prop :=
  c.applicableEditionVerified ∧ (prudentAndForesighted ∧ responsibleForOwnSafetyAndProperty ∧ (disasterOrImminence → directionsFollowed))

/-- Section 6. Joint planning and citizen participation by local and regional authorities. -/
def municipalPlanningDutySatisfied (c : Context) (regionalAndLocalAuthoritiesCollaborate planAndImplementRiskMeasures promoteCitizenParticipation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (regionalAndLocalAuthoritiesCollaborate ∧ planAndImplementRiskMeasures ∧ promoteCitizenParticipation)

/-- Section 7. Local coordination, designated coordinator and current plan. -/
def localPreparednessDutiesMet (c : Context) (coordinationStructure designatedCoordinator emergencyPlan planMaintained : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coordinationStructure ∧ designatedCoordinator ∧ emergencyPlan ∧ planMaintained)

/-- Section 10. Government regulation power over listed planning and preparedness matters. -/
def governmentRegulationWithinPlanningScope (c : Context) (concernsEnumeratedPlanningOrPreparednessMatter : Prop) : Prop :=
  c.applicableEditionVerified ∧ (concernsEnumeratedPlanningOrPreparednessMatter)

/-- Section 11. Designated classes must file risk report in relevant municipal territory. -/
def riskReportRequired (c : Context) (propertyOrActivityInMunicipality regulatedSourceOfDisasterRisk : Prop) : Prop :=
  c.applicableEditionVerified ∧ (propertyOrActivityInMunicipality ∧ regulatedSourceOfDisasterRisk)

/-- Section 12. Risk reporting by-law power subject to consistency with superior enactments. -/
def municipalRiskReportingBylawMayOperate (c : Context) (localBylaw territorialDisasterRisk subjectToReport inconsistentWithHigherLaw : Prop) : Prop :=
  c.applicableEditionVerified ∧ (localBylaw ∧ territorialDisasterRisk ∧ subjectToReport ∧ ¬ inconsistentWithHigherLaw)

/-- Section 13. Inspector designation for local regulatory compliance. -/
def localInspectorMayBeDesignated (c : Context) (localMunicipality verifyingSection11RegulationOrSection12Bylaw : Prop) : Prop :=
  c.applicableEditionVerified ∧ (localMunicipality ∧ verifyingSection11RegulationOrSection12Bylaw)

/-- Section 14. Municipal response duty from actual or imminent local disaster. -/
def municipalDisasterResponseRequired (c : Context) (localMunicipality disasterInTerritoryOrImminent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (localMunicipality ∧ disasterInTerritoryOrImminent)

/-- Section 15. Legal gate for obtaining information from eligible sources. -/
def emergencyInformationDemandAuthorized (c : Context) (municipallyDesignatedPerson lifeHealthOrIntegrityThreatened disasterInTerritoryOrImminent authorizedInformationSource relevantInformation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (municipallyDesignatedPerson ∧ lifeHealthOrIntegrityThreatened ∧ disasterInTerritoryOrImminent ∧ authorizedInformationSource ∧ relevantInformation)

/-- Section 16. Requesting municipality bears assistance cost when response capacity is exceeded. -/
def requestingMunicipalityAssumesAssistanceCost (c : Context) (localDisasterOrImminence exceedsAvailableResponseCapabilities requestedAnotherMunicipalAuthority : Prop) : Prop :=
  c.applicableEditionVerified ∧ (localDisasterOrImminence ∧ exceedsAvailableResponseCapabilities ∧ requestedAnotherMunicipalAuthority)

/-- Section 17. Local report to region and Minister within six months of deployment. -/
def municipalDisasterReportTimely (c : Context) (afterDeployment communicatedToRegionalMunicipality communicatedToMinister withinSixMonths : Prop) : Prop :=
  c.applicableEditionVerified ∧ (afterDeployment ∧ communicatedToRegionalMunicipality ∧ communicatedToMinister ∧ withinSixMonths)

/-- Section 18. Ministerial response authority where local municipality cannot or does not act. -/
def ministerMayOrderMunicipalDisasterResponse (c : Context) (localDisasterOrImminence municipalityUnableOrFailedToAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (localDisasterOrImminence ∧ municipalityUnableOrFailedToAct)

/-- Section 19. Emergency declaration and pre-expiry renewal threshold and ten-day cap. -/
def municipalEmergencyPeriodPermitted (c : Context) (disasterInTerritoryOrImminent ordinaryRulesInadequate extraordinaryPowersDeemedNecessary declarationOrPreExpiryRenewal : Prop) (days : Nat) : Prop :=
  c.applicableEditionVerified ∧ (disasterInTerritoryOrImminent ∧ ordinaryRulesInadequate ∧ extraordinaryPowersDeemedNecessary ∧ declarationOrPreExpiryRenewal ∧ days ≤ 10)

/-- Section 20. Mayor's alternative authority with forty-eight-hour cap. -/
def mayoralEmergencyPeriodPermitted (c : Context) (councilCannotMeetInTime section19GroundsMet : Prop) (hours : Nat) : Prop :=
  c.applicableEditionVerified ∧ (councilCannotMeetInTime ∧ section19GroundsMet ∧ hours ≤ 48)

/-- Section 21. Information required in declaration and renewal. -/
def emergencyDeclarationOrRenewalFormComplies (c : Context) (nature territory duration requiredPowers reasons : Prop) : Prop :=
  c.applicableEditionVerified ∧ (nature ∧ territory ∧ duration ∧ requiredPowers ∧ reasons)

/-- Section 22. Core meeting rules and twelve-hour member notice preserved. -/
def emergencyCouncilMeetingComplies (c : Context) (forDeclarationOrDuringEmergency publicMeeting questionPeriod quorum votingRules membersNotified : Prop) (noticeHours : Nat) : Prop :=
  c.applicableEditionVerified ∧ (forDeclarationOrDuringEmergency ∧ publicMeeting ∧ questionPeriod ∧ quorum ∧ votingRules ∧ membersNotified ∧ 12 ≤ noticeHours)

/-- Section 23. Common legal gate for authorized municipal extraordinary powers. -/
def municipalExtraordinaryPowerGate (c : Context) (stateOfEmergencyEffective authorizedMunicipalityOrPerson protectsLifeHealthOrIntegrity respectsOverridingHealthMeasures selectedPowerWithinLegalScope : Prop) : Prop :=
  c.applicableEditionVerified ∧ (stateOfEmergencyEffective ∧ authorizedMunicipalityOrPerson ∧ protectsLifeHealthOrIntegrity ∧ respectsOverridingHealthMeasures ∧ selectedPowerWithinLegalScope)

/-- Section 24. Municipality must lift emergency when section 19 conditions cease. -/
def municipalityMustLiftEmergency (c : Context) (stateOfEmergencyEffective section19GroundsContinue : Prop) : Prop :=
  c.applicableEditionVerified ∧ (stateOfEmergencyEffective ∧ ¬ section19GroundsContinue)

/-- Section 25. Authorized person's report deadline by first qualifying council meeting. -/
def extraordinaryPowerReportTimely (c : Context) (authorizedToExerciseExtraordinaryPowers substantiatedReportToCouncil submittedByFirstMeetingAtLeast60DaysAfterEnd : Prop) : Prop :=
  c.applicableEditionVerified ∧ (authorizedToExerciseExtraordinaryPowers ∧ substantiatedReportToCouncil ∧ submittedByFirstMeetingAtLeast60DaysAfterEnd)

/-- Section 26. Report due within six months subject to Ministerial extension. -/
def municipalEmergencyReportTimely (c : Context) (declaredEmergency reportFiled withinSixMonthsOrAuthorizedExtension : Prop) : Prop :=
  c.applicableEditionVerified ∧ (declaredEmergency ∧ reportFiled ∧ withinSixMonthsOrAuthorizedExtension)

/-- Section 27. One-year prescription, pre-disaster valuation and three-month grant deadline. -/
def compensationGrantedTimely (c : Context) (qualifyingServiceOrRequisition appliedWithinPrescriptiveYear basedOnPredisasterPrice grantedWithinThreeMonthsOfApplication : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingServiceOrRequisition ∧ appliedWithinPrescriptiveYear ∧ basedOnPredisasterPrice ∧ grantedWithinThreeMonthsOfApplication)

/-- Section 28. Minister's power to declare or renew for a municipality unable to act. -/
def ministerMayDeclareOrRenewInStead (c : Context) (municipalityUnableToAct section19Situation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (municipalityUnableToAct ∧ section19Situation)

/-- Section 29. Minister's civil protection coordination mandate. -/
def ministerCoordinatesCivilProtection (c : Context) (functionWithinCivilProtectionCoordination : Prop) : Prop :=
  c.applicableEditionVerified ∧ (functionWithinCivilProtectionCoordination)

/-- Section 30. Guidelines to municipal and government authorities. -/
def ministerMayIssueCivilProtectionGuidelines (c : Context) (addressedToMunicipalOrGovernmentAuthority relatesToCivilProtection : Prop) : Prop :=
  c.applicableEditionVerified ∧ (addressedToMunicipalOrGovernmentAuthority ∧ relatesToCivilProtection)

/-- Section 31. Financial, technical or informational support within framework for listed purposes. -/
def ministerMayProvideSupport (c : Context) (withinMinisterialFramework coveredStatutorySupportPurpose : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinMinisterialFramework ∧ coveredStatutorySupportPurpose)

/-- Section 32. External agreement authority for qualifying counterparties. -/
def ministerMayConcludeExternalAgreement (c : Context) (withinFunctions lawful qualifyingGovernmentOrInternationalCounterparty : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinFunctions ∧ lawful ∧ qualifyingGovernmentOrInternationalCounterparty)

/-- Section 33. Minister may conduct or commission civil protection research. -/
def ministerMayConductCivilProtectionResearch (c : Context) (subjectRelatedToCivilProtection : Prop) : Prop :=
  c.applicableEditionVerified ∧ (subjectRelatedToCivilProtection)

/-- Section 34. Ministerial records demand for compliance or plan effectiveness. -/
def ministerialInspectorMayRequireMunicipalRecords (c : Context) (ministerOrDesignatedInspector complianceOrPlanEffectivenessPurpose municipalAuthority addressedRequestWithinStatutoryScope : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerOrDesignatedInspector ∧ complianceOrPlanEffectivenessPurpose ∧ municipalAuthority ∧ addressedRequestWithinStatutoryScope)

/-- Section 35. Corrective order gate with assessment, observations and public-safety judgment. -/
def ministerMayOrderCorrectiveMeasures (c : Context) (municipalNoncomplianceOrPlanDeficiency overallAssessment opportunityToSubmitObservations publicSafetyRequires : Prop) : Prop :=
  c.applicableEditionVerified ∧ (municipalNoncomplianceOrPlanDeficiency ∧ overallAssessment ∧ opportunityToSubmitObservations ∧ publicSafetyRequires)

/-- Section 36. Investigation authority and statutory subject scope. -/
def civilProtectionInvestigationAuthorized (c : Context) (ministerOrDesignate matterRelatedToApplication : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerOrDesignate ∧ matterRelatedToApplication)

/-- Section 37. Civil protection associate deputy minister acts as coordinator. -/
def governmentCivilProtectionCoordinatorIdentified (c : Context) (associateDeputyMinisterResponsibleForCivilProtection : Prop) : Prop :=
  c.applicableEditionVerified ∧ (associateDeputyMinisterResponsibleForCivilProtection)

/-- Section 38. Government committee formation, framework and liaison. -/
def committeeGovernanceComplies (c : Context) (formedByGovernment operatingFrameworkSet coordinatorStrategicAdvisorAndLiaison : Prop) : Prop :=
  c.applicableEditionVerified ∧ (formedByGovernment ∧ operatingFrameworkSet ∧ coordinatorStrategicAdvisorAndLiaison)

/-- Section 39. Committee advice to government authorities on civil protection. -/
def committeeMayAdviseGovernmentAuthorities (c : Context) (subjectRelatesToCivilProtection : Prop) : Prop :=
  c.applicableEditionVerified ∧ (subjectRelatesToCivilProtection)

/-- Section 40. Constitution and chair of provincial civil protection organization. -/
def governmentOrganizationConstitutionComplies (c : Context) (formedByGovernment designatedGovernmentAuthorities coordinatorChairs frameworkDetermined : Prop) : Prop :=
  c.applicableEditionVerified ∧ (formedByGovernment ∧ designatedGovernmentAuthorities ∧ coordinatorChairs ∧ frameworkDetermined)

/-- Section 41. Government-level planning and response coordination role. -/
def organizationGovernmentPlanningRole (c : Context) (governmentCivilProtectionPlanningOrDisasterResponseCoordination : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governmentCivilProtectionPlanningOrDisasterResponseCoordination)

/-- Section 42. Regional organization composition and coordination. -/
def regionalCivilProtectionOrganizationComplies (c : Context) (regionalRepresentativesOfMemberAuthorities regionalDirectorCoordinates : Prop) : Prop :=
  c.applicableEditionVerified ∧ (regionalRepresentativesOfMemberAuthorities ∧ regionalDirectorCoordinates)

/-- Section 43. Ministerial coordination of continuous national-interest disaster risk management. -/
def governmentRiskManagementProcessComplies (c : Context) (ministerCoordinates continuousImprovement addressesNationalInterestRisks plansPreventionAndPreparation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerCoordinates ∧ continuousImprovement ∧ addressesNationalInterestRisks ∧ plansPreventionAndPreparation)

/-- Section 44. Five-year governmental approval cycle. -/
def nationalPlanApprovalCycleComplies (c : Context) (submittedToGovernmentForApproval : Prop) (cycleYears : Nat) : Prop :=
  c.applicableEditionVerified ∧ (submittedToGovernmentForApproval ∧ cycleYears = 5)

/-- Section 45. Minister's role in establishing government response plan. -/
def governmentResponsePlanRequired (c : Context) (ministerChargedWithEstablishingPlan : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerChargedWithEstablishingPlan)

/-- Section 46. Public posting of both plans after required confidentiality review. -/
def nationalPlansPublicationComplies (c : Context) (protectedInformationRemoved publishedOnMinistryWebsite : Prop) : Prop :=
  c.applicableEditionVerified ∧ (protectedInformationRemoved ∧ publishedOnMinistryWebsite)

/-- Section 47. Coordinator oversees assigned measures of both plans. -/
def coordinatorOverseesPlanMeasures (c : Context) (measureInEitherGovernmentPlan assignedToGovernmentAuthority : Prop) : Prop :=
  c.applicableEditionVerified ∧ (measureInEitherGovernmentPlan ∧ assignedToGovernmentAuthority)

/-- Section 48. Essential-service authorities must take mitigation measures accounting for hazards and climate change. -/
def essentialServiceMitigationDuty (c : Context) (governmentAuthorityProvidesEssentialGoodsOrServices : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governmentAuthorityProvidesEssentialGoodsOrServices)

/-- Section 49. Minister may join cooperation with authorities outside Québec for covered disaster response. -/
def ministerMayJoinExternalResponseCooperation (c : Context) (authoritiesResourcesCalledOnUnderPlan outsideQuebecAuthority coveredResponseCooperation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (authoritiesResourcesCalledOnUnderPlan ∧ outsideQuebecAuthority ∧ coveredResponseCooperation)

end QuebecLaw.CivilProtection.Provisions001To049

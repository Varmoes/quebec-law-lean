namespace QuebecLaw.EconomyInnovationEnergyMinistry.Provisions001To082

/-- M-14.1, s. 1. -/
def ministryDirection (verifiedApplicableVersion : Prop)
    (ministerAppointedUnderExecutivePowerAct directsDepartment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAppointedUnderExecutivePowerAct ∧ directsDepartment)

/-- M-14.1, s. 2. -/
def economyInnovationEnergyMission (verifiedApplicableVersion : Prop)
    (economicDevelopmentMission innovationMission energyMission : Prop) : Prop :=
  verifiedApplicableVersion ∧ (economicDevelopmentMission ∧ innovationMission ∧ energyMission)

/-- M-14.1, s. 3. -/
def economicPolicyAndSimplificationDuty (verifiedApplicableVersion : Prop)
    (developsAndProposesPolicies recommendsSimplifications : Prop) : Prop :=
  verifiedApplicableVersion ∧ (developsAndProposesPolicies ∧ recommendsSimplifications)

/-- M-14.1, s. 4. -/
def ministerialStrategyDevelopmentDuty (verifiedApplicableVersion : Prop)
    (setsObjectives developsPoliciesStrategiesAndPrograms promotesCoordination : Prop) : Prop :=
  verifiedApplicableVersion ∧ (setsObjectives ∧ developsPoliciesStrategiesAndPrograms ∧ promotesCoordination)

/-- M-14.1, s. 5. -/
def investmentQuebecImplementationMandate (verifiedApplicableVersion : Prop)
    (implementationEntrusted toInvestissementQuebec byMandate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (implementationEntrusted → toInvestissementQuebec ∧ byMandate)

/-- M-14.1, s. 6. -/
def assignedMinisterialResponsibility (verifiedApplicableVersion : Prop)
    (assignedActAdministered otherGovernmentResponsibilityAssumed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assignedActAdministered ∧ otherGovernmentResponsibilityAssumed)

/-- M-14.1, s. 6.1. -/
def indigenousConsultationInterpretiveDuty (verifiedApplicableVersion : Prop)
    (consistentWithDutyToConsult circumstancesWarrantSeparateConsultation groupsConsultedSeparately : Prop) : Prop :=
  verifiedApplicableVersion ∧ (consistentWithDutyToConsult ∧ (circumstancesWarrantSeparateConsultation → groupsConsultedSeparately))

/-- M-14.1, s. 7. -/
def ministerialInterdepartmentalInformationPower (verifiedApplicableVersion : Prop)
    (fromGovernmentDepartmentOrBody ministerConsidersInformationNecessary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fromGovernmentDepartmentOrBody ∧ ministerConsidersInformationNecessary)

/-- M-14.1, s. 8. -/
def ministerialFeeRegulationSubject (verifiedApplicableVersion : Prop)
    (actOrDocumentFee serviceFeeCostOrCompensation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (actOrDocumentFee ∨ serviceFeeCostOrCompensation)

/-- M-14.1, s. 8.1. -/
def burdenReductionAmendmentGate (verifiedApplicableVersion : Prop)
    (governmentAmendment reducesEnterpriseRegulatoryOrAdministrativeBurden ministerRecommends afterFavourableOpinionOfResponsibleMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentAmendment ∧ reducesEnterpriseRegulatoryOrAdministrativeBurden ∧ ministerRecommends ∧ afterFavourableOpinionOfResponsibleMinister)

/-- M-14.1, s. 9. -/
def ministryAnnualReportTablingDuty (verifiedApplicableVersion : Prop)
    (assemblySitting tabledWithinFourMonthsOfFiscalYearEnd tabledWithinFifteenDaysOfResumption : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((assemblySitting → tabledWithinFourMonthsOfFiscalYearEnd) ∧ (¬ assemblySitting → tabledWithinFifteenDaysOfResumption))

/-- M-14.1, s. 10. -/
def quebecEnterpriseTradeMission (verifiedApplicableVersion : Prop)
    (fostersCanadianInternalTradeParticipation fostersInternationalTradeParticipation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fostersCanadianInternalTradeParticipation ∧ fostersInternationalTradeParticipation)

/-- M-14.1, s. 11. -/
def tradeAndInvestmentDeploymentPlanDuty (verifiedApplicableVersion : Prop)
    (establishesPlanCollaboratively coordinatesInternationalTradeAndForeignInvestmentProspecting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (establishesPlanCollaboratively ∧ coordinatesInternationalTradeAndForeignInvestmentProspecting)

/-- M-14.1, s. 12. -/
def internationalDeploymentPlanIntegration (verifiedApplicableVersion : Prop)
    (preparedJointlyWithInternationalRelationsMinister incorporatedIntoInternationalDeploymentPlan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (preparedJointlyWithInternationalRelationsMinister ∧ incorporatedIntoInternationalDeploymentPlan)

/-- M-14.1, s. 13. -/
def tradeDisputeInformationRequirementGate (verifiedApplicableVersion : Prop)
    (targetGovernmentDepartmentOrBody informationOrDocumentUsefulForTradeDisputes : Prop) : Prop :=
  verifiedApplicableVersion ∧ (targetGovernmentDepartmentOrBody ∧ informationOrDocumentUsefulForTradeDisputes)

/-- M-14.1, s. 14. -/
def innovationMissionResearchSupport (verifiedApplicableVersion : Prop)
    (promotesResearchScienceInnovationAndTechnology fostersConcertedAction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (promotesResearchScienceInnovationAndTechnology ∧ fostersConcertedAction)

/-- M-14.1, s. 14.1. -/
def energyMissionSupportAndReliability (verifiedApplicableVersion : Prop)
    (supportsEnergyProductionAndNewSystems contributesToReliabilityAndResilience : Prop) : Prop :=
  verifiedApplicableVersion ∧ (supportsEnergyProductionAndNewSystems ∧ contributesToReliabilityAndResilience)

/-- M-14.1, s. 14.2. -/
def integratedEnergyPlanPlanningCycle (verifiedApplicableVersion : Prop)
    (cycleYears horizonYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (cycleYears = 6 ∧ horizonYears = 25)

/-- M-14.1, s. 14.3. -/
def integratedEnergyPlanPolicyCompliance (verifiedApplicableVersion : Prop)
    (compliesWithEconomicPolicyDirections observesClimatePolicyPrinciplesAndObjectives : Prop) : Prop :=
  verifiedApplicableVersion ∧ (compliesWithEconomicPolicyDirections ∧ observesClimatePolicyPrinciplesAndObjectives)

/-- M-14.1, s. 14.4. -/
def integratedEnergyPlanApprovalAndPublication (verifiedApplicableVersion : Prop)
    (governmentApproved ministerPublishedApprovedPlan ministerImplementsPlan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentApproved ∧ ministerPublishedApprovedPlan ∧ ministerImplementsPlan)

/-- M-14.1, s. 14.5. -/
def integratedEnergyPlanAmendmentDuty (verifiedApplicableVersion : Prop)
    (exceptionalCircumstancesMakeRevisionNecessary ministerAmends section14Point4Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (exceptionalCircumstancesMakeRevisionNecessary → ministerAmends ∧ section14Point4Applies)

/-- M-14.1, s. 15. -/
def deputyMinisterAppointment (verifiedApplicableVersion : Prop)
    (appointedByGovernment compliesWithPublicServiceAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appointedByGovernment ∧ compliesWithPublicServiceAct)

/-- M-14.1, s. 16. -/
def deputyMinisterAdministrativeRole (verifiedApplicableVersion : Prop)
    (administersUnderMinisterDirection performsAssignedFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (administersUnderMinisterDirection ∧ performsAssignedFunctions)

/-- M-14.1, s. 17. -/
def deputyMinisterAuthority (verifiedApplicableVersion : Prop)
    (deputyExercisingOfficialFunctions hasMinisterAuthority : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deputyExercisingOfficialFunctions → hasMinisterAuthority)

/-- M-14.1, s. 18. -/
def deputyMinisterDelegationGate (verifiedApplicableVersion : Prop)
    (writtenDelegation specifiesScope publicServantOrPositionHolder : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writtenDelegation ∧ specifiesScope ∧ publicServantOrPositionHolder)

/-- M-14.1, s. 19. -/
def ministryPersonnelAppointmentDuty (verifiedApplicableVersion : Prop)
    (coveredPublicServant appointedUnderPublicServiceAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPublicServant → appointedUnderPublicServiceAct)

/-- M-14.1, s. 20. -/
def bindingMinisterialDocumentSignature (verifiedApplicableVersion : Prop)
    (documentBindsOrIsAttributedToMinister signedByAuthorizedSignatoryWithinScope : Prop) : Prop :=
  verifiedApplicableVersion ∧ (documentBindsOrIsAttributedToMinister → signedByAuthorizedSignatoryWithinScope)

/-- M-14.1, s. 21. -/
def automatedSignatureAuthorization (verifiedApplicableVersion : Prop)
    (authorizedByRegulation applicableConditionsSatisfied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedByRegulation ∧ applicableConditionsSatisfied)

/-- M-14.1, s. 22. -/
def ministryDocumentAuthenticity (verifiedApplicableVersion : Prop)
    (documentOrReproductionFromMinistryOrRecords signedOrCertifiedTrueByAuthorizedPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (documentOrReproductionFromMinistryOrRecords ∧ signedOrCertifiedTrueByAuthorizedPerson)

/-- M-14.1, s. 22.1. -/
def chiefScientistOrdinaryAppointmentGate (verifiedApplicableVersion : Prop)
    (governmentAppoints candidateCommitteeApproved committeeMajorityFromResearchOrHigherEducation : Prop) (termYears approvedCandidateCount committeeSize : Nat) : Prop :=
  verifiedApplicableVersion ∧ (governmentAppoints ∧ candidateCommitteeApproved ∧ committeeMajorityFromResearchOrHigherEducation ∧ termYears ≤ 5 ∧ 3 ≤ approvedCandidateCount ∧ 3 ≤ committeeSize)

/-- M-14.1, s. 22.2. -/
def chiefScientistAdvisoryRole (verifiedApplicableVersion : Prop)
    (advisesMinisterOnResearchScienceAndDiplomacy advisesExecutiveCouncilOnScientificMatters : Prop) : Prop :=
  verifiedApplicableVersion ∧ (advisesMinisterOnResearchScienceAndDiplomacy ∧ advisesExecutiveCouncilOnScientificMatters)

/-- M-14.1, s. 22.3. -/
def chiefScientistExOfficioExecutiveRole (verifiedApplicableVersion : Prop)
    (chiefScientist fullTime fundPresidentAndChiefExecutiveOfficer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chiefScientist → fullTime ∧ fundPresidentAndChiefExecutiveOfficer)

/-- M-14.1, s. 22.4. -/
def temporaryFundExecutiveDesignationGate (verifiedApplicableVersion : Prop)
    (chiefScientistAbsentOrUnable fundBoardDesignates scientificDirectorOrOtherFundOfficer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (chiefScientistAbsentOrUnable ∧ fundBoardDesignates ∧ scientificDirectorOrOtherFundOfficer)

/-- M-14.1, s. 22.5. -/
def quebecResearchFundEstablishment (verifiedApplicableVersion : Prop)
    (statutoryEntityIsFondsDeRechercheDuQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statutoryEntityIsFondsDeRechercheDuQuebec)

/-- M-14.1, s. 22.6. -/
def researchFundOwnNameEffect (verifiedApplicableVersion : Prop)
    (fundActsInOwnName bindsOnlyItself : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fundActsInOwnName → bindsOnlyItself)

/-- M-14.1, s. 22.7. -/
def researchFundLocationAllocation (verifiedApplicableVersion : Prop)
    (headOfficeAtPlaceSetByGovernment otherOfficesAtPlacesSetByFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (headOfficeAtPlaceSetByGovernment ∧ otherOfficesAtPlacesSetByFund)

/-- M-14.1, s. 22.8. -/
def researchFundMissionSector (verifiedApplicableVersion : Prop)
    (natureAndTechnologies health societyAndCulture : Prop) : Prop :=
  verifiedApplicableVersion ∧ (natureAndTechnologies ∨ health ∨ societyAndCulture)

/-- M-14.1, s. 22.9. -/
def researchFundSupportForInvestigatorResearch (verifiedApplicableVersion : Prop)
    (investigatorInitiatedResearch researchWithinStatutorySector withinPublicResearchOrHigherEducationInstitution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (investigatorInitiatedResearch ∧ researchWithinStatutorySector ∧ withinPublicResearchOrHigherEducationInstitution)

/-- M-14.1, s. 22.10. -/
def researchInFrenchSupportDuty (verifiedApplicableVersion : Prop)
    (fundExercisingFunctions supportsAndEnhancesResearchAndScienceInFrench : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fundExercisingFunctions → supportsAndEnhancesResearchAndScienceInFrench)

/-- M-14.1, s. 22.11. -/
def researchFundAnnualActionPlanDuty (verifiedApplicableVersion : Prop)
    (sentAtFiscalYearStartByMinisterDeadline sentForMinisterApproval separatelyStatesRequiredAmounts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sentAtFiscalYearStartByMinisterDeadline ∧ sentForMinisterApproval ∧ separatelyStatesRequiredAmounts)

/-- M-14.1, s. 22.12. -/
def researchFundGrantOrBursaryGate (verifiedApplicableVersion : Prop)
    (withinStrategicPlan compliesWithGovernmentConditions grantOrBursary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinStrategicPlan ∧ compliesWithGovernmentConditions ∧ grantOrBursary)

/-- M-14.1, s. 22.13. -/
def researchSupportProgramContentAndApproval (verifiedApplicableVersion : Prop)
    (setsApplicationRequirements setsAwardTermsAndAssessmentCriteria setsSupportScalesAndLimits ministerApprovesTermsCriteriaScalesAndLimits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (setsApplicationRequirements ∧ setsAwardTermsAndAssessmentCriteria ∧ setsSupportScalesAndLimits ∧ ministerApprovesTermsCriteriaScalesAndLimits)

/-- M-14.1, s. 22.14. -/
def researchSupportApplicationCommitteeGate (verifiedApplicableVersion : Prop)
    (committeeFormedByFund assessesFinancialSupportApplications : Prop) : Prop :=
  verifiedApplicableVersion ∧ (committeeFormedByFund ∧ assessesFinancialSupportApplications)

/-- M-14.1, s. 22.15. -/
def researchFundExternalAgreementGate (verifiedApplicableVersion : Prop)
    (coveredExternalPublicCounterparty compliesWithLaw servesFundFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredExternalPublicCounterparty ∧ compliesWithLaw ∧ servesFundFunctions)

/-- M-14.1, s. 22.16. -/
def researchFundComplaintPolicyDuty (verifiedApplicableVersion : Prop)
    (fundEstablishesPolicyToExamineAndHandleActivityComplaints : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fundEstablishesPolicyToExamineAndHandleActivityComplaints)

/-- M-14.1, s. 22.17. -/
def researchFundEntrustedProgramDuty (verifiedApplicableVersion : Prop)
    (programEntrustedByAct separatelyEntrustedWithGovernmentAuthorizationAndConditions fundImplementsEntrustedProgram : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((programEntrustedByAct ∨ separatelyEntrustedWithGovernmentAuthorizationAndConditions) → fundImplementsEntrustedProgram)

/-- M-14.1, s. 22.18. -/
def researchFundMinisterialOpinionDuty (verifiedApplicableVersion : Prop)
    (ministerSubmitsMatterWithinCompetence fundGivesOpinion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerSubmitsMatterWithinCompetence → fundGivesOpinion)

/-- M-14.1, s. 22.19. -/
def researchFundTransactionApprovalGate (verifiedApplicableVersion : Prop)
    (exceedsBorrowingOrContractLimit governmentAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (exceedsBorrowingOrContractLimit → governmentAuthorized)

/-- M-14.1, s. 22.20. -/
def researchFundContributionConditions (verifiedApplicableVersion : Prop)
    (acceptedContribution conditionsCompatibleWithMission : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acceptedContribution → conditionsCompatibleWithMission)

/-- M-14.1, s. 22.21. -/
def researchFundBoardSize (verifiedApplicableVersion : Prop)
    (allAppointedByGovernment includesChairAndChiefExecutive : Prop) (members : Nat) : Prop :=
  verifiedApplicableVersion ∧ (allAppointedByGovernment ∧ includesChairAndChiefExecutive ∧ 15 ≤ members ∧ members ≤ 19)

/-- M-14.1, s. 22.22. -/
def researchFundBoardVacancyDuty (verifiedApplicableVersion : Prop)
    (vacancyFilled followedBoardAppointmentRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (vacancyFilled → followedBoardAppointmentRules)

/-- M-14.1, s. 22.23. -/
def researchFundBoardQuorum (verifiedApplicableVersion : Prop)
    (chairOrChiefExecutivePresent : Prop) (members present : Nat) : Prop :=
  verifiedApplicableVersion ∧ (chairOrChiefExecutivePresent ∧ present ≤ members ∧ members < 2 * present)

/-- M-14.1, s. 22.24. -/
def researchFundBoardMinutesAuthenticity (verifiedApplicableVersion : Prop)
    (minutesApprovedByBoard certifiedByAuthorizedPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (minutesApprovedByBoard ∧ certifiedByAuthorizedPerson)

/-- M-14.1, s. 22.25. -/
def researchFundBindingDocumentSignature (verifiedApplicableVersion : Prop)
    (fundBoundByDocument properSignatoryWithinAuthority : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fundBoundByDocument → properSignatoryWithinAuthority)

/-- M-14.1, s. 22.26. -/
def ordinaryScientificDirectorAppointment (verifiedApplicableVersion : Prop)
    (governmentAppoints recommendedByBoard fromPublicResearchOrHigherEducationInstitution onePerSector : Prop) (directorCount termYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (governmentAppoints ∧ recommendedByBoard ∧ fromPublicResearchOrHigherEducationInstitution ∧ onePerSector ∧ directorCount = 3 ∧ termYears ≤ 5)

/-- M-14.1, s. 22.27. -/
def researchFundPersonnelStaffingDuty (verifiedApplicableVersion : Prop)
    (personnelAppointed followsBoardStaffingPlan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (personnelAppointed → followsBoardStaffingPlan)

/-- M-14.1, s. 22.28. -/
def researchAdvisoryCommitteeSizeAndTerm (verifiedApplicableVersion : Prop)
    (fundAppointsNonrenewableTerm : Prop) (members termYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (fundAppointsNonrenewableTerm ∧ 10 ≤ members ∧ members ≤ 15 ∧ termYears ≤ 3)

/-- M-14.1, s. 22.29. -/
def scientificCommitteeAdvisorySubjects (verifiedApplicableVersion : Prop)
    (activeOrEmergingResearch financialSupportProgram strategicPlanning : Prop) : Prop :=
  verifiedApplicableVersion ∧ (activeOrEmergingResearch ∨ financialSupportProgram ∨ strategicPlanning)

/-- M-14.1, s. 22.30. -/
def governmentFundFinancingPower (verifiedApplicableVersion : Prop)
    (coveredGuarantee authorizedNecessaryFinanceMinisterAdvance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredGuarantee ∨ authorizedNecessaryFinanceMinisterAdvance)

/-- M-14.1, s. 22.31. -/
def researchFundYearEnd (verifiedApplicableVersion : Prop)
    (monthDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (monthDay = 331)

/-- M-14.1, s. 22.32. -/
def researchFundAnnualReportDuty (verifiedApplicableVersion : Prop)
    (filedWithMinisterForPriorYear : Prop) (filedMonthDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (filedWithMinisterForPriorYear ∧ filedMonthDay ≤ 731)

/-- M-14.1, s. 22.33. -/
def researchFundReportTablingDuty (verifiedApplicableVersion : Prop)
    (assemblySitting tabledWithinThirtyDaysOfReceipt tabledWithinThirtyDaysOfResumption : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((assemblySitting → tabledWithinThirtyDaysOfReceipt) ∧ (¬ assemblySitting → tabledWithinThirtyDaysOfResumption))

/-- M-14.1, s. 22.34. -/
def researchFundAuditDuty (verifiedApplicableVersion : Prop)
    (annualAuditorGeneralAudit auditedWhenGovernmentOrders auditReportAccompaniesAnnualReport : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annualAuditorGeneralAudit ∧ auditedWhenGovernmentOrders ∧ auditReportAccompaniesAnnualReport)

/-- M-14.1, s. 22.35. -/
def falseResearchFundingInformationFine (verifiedApplicableVersion : Prop)
    (gaveFalseOrMisleadingInformationToObtainCoveredFunding : Prop) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (gaveFalseOrMisleadingInformationToObtainCoveredFunding ∧ fineDollars ≤ 5000)

/-- M-14.1, s. 22.36. -/
def postConvictionResearchFundingDisqualification (verifiedApplicableVersion : Prop)
    (qualifyingFindingOfGuilt withinTwoYearPeriodAfterFinding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingFindingOfGuilt ∧ withinTwoYearPeriodAfterFinding)

/-- M-14.1, s. 22.37. -/
def scienceEthicsCommissionEstablishment (verifiedApplicableVersion : Prop)
    (statutoryEntityIsCommissionEthicsScienceTechnology : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statutoryEntityIsCommissionEthicsScienceTechnology)

/-- M-14.1, s. 22.38. -/
def ethicsCommissionSecretariatLocationDuty (verifiedApplicableVersion : Prop)
    (governmentDeterminesLocation initialOrChangedLocationPublishedInGazette : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentDeterminesLocation ∧ initialOrChangedLocationPublishedInGazette)

/-- M-14.1, s. 22.39. -/
def ethicsCommissionMembershipCount (verifiedApplicableVersion : Prop)
    (governmentAppoints includesPresident : Prop) (members : Nat) : Prop :=
  verifiedApplicableVersion ∧ (governmentAppoints ∧ includesPresident ∧ members = 13)

/-- M-14.1, s. 22.40. -/
def ethicsCommissionOrdinaryTermLimit (verifiedApplicableVersion : Prop)
    (termYears consecutiveRenewals : Nat) : Prop :=
  verifiedApplicableVersion ∧ (termYears ≤ 3 ∧ consecutiveRenewals ≤ 1)

/-- M-14.1, s. 22.41. -/
def ethicsCommissionVacancyAppointmentDuty (verifiedApplicableVersion : Prop)
    (vacancyDuringTerm filledUsingSection22Point39Procedure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (vacancyDuringTerm → filledUsingSection22Point39Procedure)

/-- M-14.1, s. 22.42. -/
def ethicsCommissionPresidentManagement (verifiedApplicableVersion : Prop)
    (presidentManagesCommission supervisesPersonnel : Prop) : Prop :=
  verifiedApplicableVersion ∧ (presidentManagesCommission ∧ supervisesPersonnel)

/-- M-14.1, s. 22.43. -/
def ethicsCommissionMemberRemuneration (verifiedApplicableVersion : Prop)
    (memberOtherThanPresident remunerationPaid governmentException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberOtherThanPresident ∧ remunerationPaid → governmentException)

/-- M-14.1, s. 22.44. -/
def ethicsCommissionMeetingDutyAndQuorum (verifiedApplicableVersion : Prop)
    (meetingHeldInCamera : Prop) (presentMembers : Nat) : Prop :=
  verifiedApplicableVersion ∧ (meetingHeldInCamera ∧ 6 ≤ presentMembers)

/-- M-14.1, s. 22.45. -/
def ethicsCommissionStaffAppointmentDuty (verifiedApplicableVersion : Prop)
    (coveredStaffAppointment compliesWithPublicServiceAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredStaffAppointment → compliesWithPublicServiceAct)

/-- M-14.1, s. 22.46. -/
def ethicsCommissionAdvisoryRole (verifiedApplicableVersion : Prop)
    (advisesMinisterOnScienceAndTechnologyEthics promotesReflectionOnThoseIssues : Prop) : Prop :=
  verifiedApplicableVersion ∧ (advisesMinisterOnScienceAndTechnologyEthics ∧ promotesReflectionOnThoseIssues)

/-- M-14.1, s. 22.47. -/
def ministerialEthicsReferralOpinionDuty (verifiedApplicableVersion : Prop)
    (ministerSubmitsCoveredEthicalIssue commissionProvidesOpinion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerSubmitsCoveredEthicalIssue → commissionProvidesOpinion)

/-- M-14.1, s. 22.48. -/
def ethicsCommissionWorkingGroupDuty (verifiedApplicableVersion : Prop)
    (ministerRequestsWorkingGroup formedForSpecifiedMatter : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerRequestsWorkingGroup → formedForSpecifiedMatter)

/-- M-14.1, s. 22.49. -/
def ethicsCommissionBylawDuty (verifiedApplicableVersion : Prop)
    (bylawsAdopted consistentWithStateOwnedEnterpriseGovernancePrinciples : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bylawsAdopted ∧ consistentWithStateOwnedEnterpriseGovernancePrinciples)

/-- M-14.1, s. 22.50. -/
def ethicsCommissionAnnualReportDuty (verifiedApplicableVersion : Prop)
    (sentPriorYearActivityReportToMinister : Prop) (filingMonthDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sentPriorYearActivityReportToMinister ∧ filingMonthDay ≤ 731)

/-- M-14.1, s. 23. -/
def formerMinistryReferenceSubstitutionGate (verifiedApplicableVersion : Prop)
    (coveredFormerReference contextIndicatesOtherwise excludedTaxationActReference : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFormerReference ∧ ¬ contextIndicatesOtherwise ∧ ¬ excludedTaxationActReference)

/-- M-14.1, s. 24. -/
def formerSigningRegulationContinuity (verifiedApplicableVersion : Prop)
    (coveredFormerSigningRegulation replacedOrRepealedUnderThisAct remainsInForce : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFormerSigningRegulation ∧ ¬ replacedOrRepealedUnderThisAct → remainsInForce)

/-- M-14.1, s. 25. -/
def formerMinistryActReplacement (verifiedApplicableVersion : Prop)
    (formerChapter : String) : Prop :=
  verifiedApplicableVersion ∧ (formerChapter = "M-30.01")

end QuebecLaw.EconomyInnovationEnergyMinistry.Provisions001To082

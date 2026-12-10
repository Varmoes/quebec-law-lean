namespace QuebecLaw.MontrealCharter.Provisions201To250

/-- C-11.4, s. 110. -/
def ChiefDismissal110
    (governmentActs ministerRecommends councilAndPublicSafetyCommitteeConsulted committeeHeardChief : Prop) : Prop :=
  governmentActs ∧
    ministerRecommends ∧ councilAndPublicSafetyCommitteeConsulted ∧ committeeHeardChief

/-- C-11.4, s. 111. -/
def TemporaryPoliceChiefDesignation111
    (chiefAbsentOrUnable governmentDesignates ministerRecommends : Prop) : Prop :=
  chiefAbsentOrUnable ∧ governmentDesignates ∧ ministerRecommends

/-- C-11.4, s. 112. -/
def PoliceChiefOath112
    (policeActScheduleAOath policeActScheduleBOath takenBeforeMayor beforeTakingOffice : Prop) : Prop :=
  policeActScheduleAOath ∧ policeActScheduleBOath ∧ takenBeforeMayor ∧ beforeTakingOffice

/-- C-11.4, s. 113. -/
def PoliceActivityReport113
    (submittedToCouncil inFormAndMannerDeterminedByCouncil meetsScheduleAtLeastEveryOtherMonth : Prop) : Prop :=
  submittedToCouncil ∧ inFormAndMannerDeterminedByCouncil ∧ meetsScheduleAtLeastEveryOtherMonth

/-- C-11.4, s. 114. -/
def ChiefManagementResponsibility114 (chiefOfPolice conductWithinStatutoryScope : Prop) : Prop :=
  chiefOfPolice ∧ conductWithinStatutoryScope

/-- C-11.4, s. 115. -/
def CouncilPoliceAuthority115
    (authorityComparableToOtherCityDepartments compliesWithPoliceAct : Prop) : Prop :=
  authorityComparableToOtherCityDepartments ∧ compliesWithPoliceAct

/-- C-11.4, s. 118. -/
def PoliceDiscipline118
    (officerOutsideLabourCodeEmployeeDefinition councilRules chiefRecommends : Prop) : Prop :=
  officerOutsideLabourCodeEmployeeDefinition ∧ councilRules ∧ chiefRecommends

/-- C-11.4, s. 119. -/
def OfficialActionReviewBar119
    (judicialReviewOrInjunction againstCityOrCouncilMemberForOfficialActUnderSubdivision attorneyGeneralAuthorizes : Prop) : Prop :=
  judicialReviewOrInjunction ∧
    againstCityOrCouncilMemberForOfficialActUnderSubdivision ∧ ¬ attorneyGeneralAuthorizes

/-- C-11.4, s. 120. -/
def SummaryAnnulment120
    (applicationToCourtOfAppealJudge decisionOrderOrInjunctionContravenes119 : Prop) : Prop :=
  applicationToCourtOfAppealJudge ∧ decisionOrderOrInjunctionContravenes119

/-- C-11.4, s. 121. -/
def NonEmployeePoliceDismissal121
    (outsideLabourCodeEmployeeDefinition councilDismisses chiefRecommends policeActProcedureFollowed : Prop) : Prop :=
  outsideLabourCodeEmployeeDefinition ∧
    councilDismisses ∧ chiefRecommends ∧ policeActProcedureFollowed

/-- C-11.4, s. 123. -/
def MunicipalTowingBylaw123
    (withinCity territoryCoveredByGovernmentRegulation concernsRoadServiceOrVehicleTowing : Prop) : Prop :=
  withinCity ∧ ¬ territoryCoveredByGovernmentRegulation ∧ concernsRoadServiceOrVehicleTowing

/-- C-11.4, s. 124. -/
def MunicipalTowingContract124
    (territoryNotCoveredByGovernmentRegulation publicRoadVehicleObstructsOrCreatesHazard localBylawInForce appropriatePermitHeld : Prop) : Prop :=
  territoryNotCoveredByGovernmentRegulation ∧
    publicRoadVehicleObstructsOrCreatesHazard ∧ (localBylawInForce → appropriatePermitHeld)

/-- C-11.4, s. 125. -/
def TowingInspectionAuthority125
    (inspectorResponsibleFor123Bylaw actingInDuties reasonableTime vehicleOrEquipmentCovered : Prop) : Prop :=
  inspectorResponsibleFor123Bylaw ∧ actingInDuties ∧ reasonableTime ∧ vehicleOrEquipmentCovered

/-- C-11.4, s. 126. -/
def InspectorCredentials126
    (identificationDemanded producedIdentification producedAppropriatelySignedAppointmentCertificate : Prop) : Prop :=
  identificationDemanded → producedIdentification ∧
    producedAppropriatelySignedAppointmentCertificate

/-- C-11.4, s. 127. -/
def UnauthorizedContractService127
    (providesRoadServiceOrTowingCoveredBy124 authorizedUnderSuchContract : Prop) : Prop :=
  providesRoadServiceOrTowingCoveredBy124 ∧ ¬ authorizedUnderSuchContract

/-- C-11.4, s. 128. -/
def BylawPenalty128
    (bylawPrescribesPenalty offenceUnder126Or127 : Prop) (penalty statutoryMaximum : Nat) : Prop :=
  bylawPrescribesPenalty ∧ offenceUnder126Or127 ∧ penalty ≤ statutoryMaximum

/-- C-11.4, s. 129. -/
def BoroughRecommendations129
    (concernsBudgetPrioritiesOrPlanning otherMatterSubmittedByCityCouncil : Prop) : Prop :=
  concernsBudgetPrioritiesOrPlanning ∨ otherMatterSubmittedByCityCouncil

/-- C-11.4, s. 130. -/
def BoroughJurisdiction130
    (withinBorough listedJurisdiction authorizedByActOrOrderUnder9 : Prop) : Prop :=
  withinBorough ∧ listedJurisdiction ∧ authorizedByActOrOrderUnder9

/-- C-11.4, s. 130.1. -/
def DevelopmentPlanPropertyTransaction130_1
    (coveredImmovableTransactionImplementsSection91Plan conformsToPlanObjectives : Prop) : Prop :=
  coveredImmovableTransactionImplementsSection91Plan ∧ conformsToPlanObjectives

/-- C-11.4, s. 130.2. -/
def BoroughLitigationCapacity130_2
    (withinBoroughJurisdiction alsoConcernsCityAuthority executiveCommitteeConsidersTransferInCityInterest : Prop) (eventDateYYYYMMDD : Nat) : Prop :=
  withinBoroughJurisdiction ∧
    20031217 < eventDateYYYYMMDD ∧ ¬ alsoConcernsCityAuthority ∧ ¬ executiveCommitteeConsidersTransferInCityInterest

/-- C-11.4, s. 130.3. -/
def ConcurrentPlanningAmendment130_3
    (planningProgramAmendment amendsComplementaryDocument requiredForSection89Project : Prop) : Prop :=
  planningProgramAmendment ∧ ¬ amendsComplementaryDocument ∧ ¬ requiredForSection89Project

/-- C-11.4, s. 131. -/
def BoroughZoningSubdivision131
    (zoningSubdivisionOrListedRelatedMatter subjectToExcluded117_1Through117_16 : Prop) : Prop :=
  zoningSubdivisionOrListedRelatedMatter ∧ ¬ subjectToExcluded117_1Through117_16

/-- C-11.4, s. 132. -/
def AdvisoryPlanningCommittee132
    (establishedByBoroughCouncil adaptedLandUsePlanningRulesMet : Prop) : Prop :=
  establishedByBoroughCouncil ∧ adaptedLandUsePlanningRulesMet

/-- C-11.4, s. 133. -/
def PlanningConformity133
    (boroughBylawAdoptedUnder131 subjectToPlanningProgramComplianceReview : Prop) : Prop :=
  boroughBylawAdoptedUnder131 ∧ subjectToPlanningProgramComplianceReview

/-- C-11.4, s. 133.1. -/
def BoroughChildcareJurisdiction133_1 (cityCompetenceUnderChildcareAct134 : Prop) : Prop :=
  cityCompetenceUnderChildcareAct134

/-- C-11.4, s. 134. -/
def BoroughConversionException134
    (exceptionToDividedCoownershipConversionProhibition tribunalActConditionsSatisfied : Prop) : Prop :=
  exceptionToDividedCoownershipConversionProhibition ∧ tribunalActConditionsSatisfied

/-- C-11.4, s. 135. -/
def BoroughEmergencyPlanning135
    (participatesByRecommendations promotesBoroughImplementation : Prop) : Prop :=
  participatesByRecommendations ∧ promotesBoroughImplementation

/-- C-11.4, s. 136. -/
def BoroughResidualMaterials136
    (removal transportationAndDeposit depositAtLocationDeterminedByCityCouncil : Prop) : Prop :=
  removal ∨ (transportationAndDeposit ∧ depositAtLocationDeterminedByCityCouncil)

/-- C-11.4, s. 136.1. -/
def BoroughNuisanceOrPesticideJurisdiction136_1
    (passesOrAppliesNuisanceBylaw appliesPesticideBylaw : Prop) : Prop :=
  passesOrAppliesNuisanceBylaw ∨ appliesPesticideBylaw

/-- C-11.4, s. 137. -/
def BoroughLocalDevelopmentAid137
    (bodyCarriesOnActivitiesInBorough qualifyingLocalDevelopmentMission : Prop) : Prop :=
  bodyCarriesOnActivitiesInBorough ∧ qualifyingLocalDevelopmentMission

/-- C-11.4, s. 141. -/
def BoroughRecreationJurisdiction141
    (parkOrCoveredFacilityInBorough identifiedInScheduleDOrExcludedBySection94Decision : Prop) : Prop :=
  parkOrCoveredFacilityInBorough ∧ ¬ identifiedInScheduleDOrExcludedBySection94Decision

/-- C-11.4, s. 142. -/
def BoroughStreets142
    (streetOrRoadAssignedUnder105 underRoadTrafficOrParkingAuthority followsSecondParagraphStandards : Prop) : Prop :=
  streetOrRoadAssignedUnder105 ∧
    underRoadTrafficOrParkingAuthority ∧ followsSecondParagraphStandards

/-- C-11.4, s. 143. -/
def AnnualBoroughAllotment143 (determinedByCity formulaFactorsIncludeEqualization : Prop) : Prop :=
  determinedByCity ∧ formulaFactorsIncludeEqualization

/-- C-11.4, s. 143.1. -/
def CityBudgetIncludesBoroughs143_1
    (executiveCommitteeSubmitsAnnualBudget includesEveryBoroughBudget : Prop) : Prop :=
  executiveCommitteeSubmitsAnnualBudget ∧ includesEveryBoroughBudget

/-- C-11.4, s. 143.2. -/
def BoroughBudget143_2
    (sentToExecutiveCommitteeOnTime accountsForClaimsSettlementsAndJudgments : Prop) (revenue expenditure : Nat) : Prop :=
  sentToExecutiveCommitteeOnTime ∧
    accountsForClaimsSettlementsAndJudgments ∧ expenditure ≤ revenue

/-- C-11.4, s. 144. -/
def BoroughBudgetAmendment144
    (amendmentForCoveredUnexpectedFunds informsTreasurerAndExecutiveCommittee : Prop) (daysAfterAmendment : Nat) : Prop :=
  amendmentForCoveredUnexpectedFunds ∧
    informsTreasurerAndExecutiveCommittee ∧ daysAfterAmendment ≤ 5

/-- C-11.4, s. 144.1. -/
def ExclusiveBoroughSurplus144_1
    (scheduleC186ConditionsMet : Prop) (revenue expenditure : Nat) : Prop :=
  scheduleC186ConditionsMet ∧ expenditure < revenue

/-- C-11.4, s. 144.2. -/
def SupplementaryBoroughBudgetAdoption144_2
    (scheduleC186ConditionsMet anticipatedDeficit accompanyingValuationBasedSpecialTaxOnAllBoroughTaxableImmovables : Prop) (possibleTaxBillDaysBeforeYearEnd : Nat) : Prop :=
  scheduleC186ConditionsMet ∧
    anticipatedDeficit ∧ accompanyingValuationBasedSpecialTaxOnAllBoroughTaxableImmovables ∧ 30 ≤ possibleTaxBillDaysBeforeYearEnd

/-- C-11.4, s. 144.3. -/
def JudgmentShortfallFunding144_3
    (covered130_2Judgment insufficientBudget judgmentNotificationOccurred specialTaxByResolutionOrLoanBylaw : Prop) : Prop :=
  covered130_2Judgment ∧
    insufficientBudget ∧ judgmentNotificationOccurred ∧ specialTaxByResolutionOrLoanBylaw

/-- C-11.4, s. 144.4. -/
def CityCapitalProgram144_4
    (preparedByExecutiveCommittee includesEveryBoroughCapitalProgram submittedToCityCouncil : Prop) : Prop :=
  preparedByExecutiveCommittee ∧ includesEveryBoroughCapitalProgram ∧ submittedToCityCouncil

/-- C-11.4, s. 144.5. -/
def BoroughCapitalProgram144_5
    (boroughCouncilPreparesProgram sentToExecutiveCommitteeByItsDeadline : Prop) : Prop :=
  boroughCouncilPreparesProgram ∧ sentToExecutiveCommitteeByItsDeadline

/-- C-11.4, s. 144.6. -/
def NoticeOfBoroughBudgetMeeting144_6
    (secretaryGivesPublicNotice exclusiveBudgetOrCapitalProgramDiscussion : Prop) (daysBeforeMeeting : Nat) : Prop :=
  secretaryGivesPublicNotice ∧ exclusiveBudgetOrCapitalProgramDiscussion ∧ 8 ≤ daysBeforeMeeting

/-- C-11.4, s. 144.7. -/
def BoroughSeptemberFinancialReport144_7
    (boroughMayorReportsAtRegularSeptemberSitting coversResultsAndApplicableAuditReports disseminatedAsBoroughCouncilDetermines : Prop) : Prop :=
  boroughMayorReportsAtRegularSeptemberSitting ∧
    coversResultsAndApplicableAuditReports ∧ disseminatedAsBoroughCouncilDetermines

/-- C-11.4, s. 144.8. -/
def BoroughWorkingFund144_8
    (boroughCouncilConstitutesWorkingFund adaptedCitiesAndTownsActRulesMet : Prop) : Prop :=
  boroughCouncilConstitutesWorkingFund ∧ adaptedCitiesAndTownsActRulesMet

end QuebecLaw.MontrealCharter.Provisions201To250

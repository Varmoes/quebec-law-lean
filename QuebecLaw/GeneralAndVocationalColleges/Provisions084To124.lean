namespace QuebecLaw.GeneralAndVocationalColleges.Provisions084To124

inductive RegionalGovernorClass where
  | appointedUnderAThroughD
  | electedParent
  | appointedStudent
  | electedStaff

def regionalGovernorTermComplies : RegionalGovernorClass → Nat → Prop
  | .appointedUnderAThroughD, years => 0 < years ∧ years ≤ 3
  | .electedParent, years => years = 2
  | .appointedStudent, years => years = 1
  | .electedStaff, years => years = 3

inductive ConstituentGovernorClass where
  | appointedUnderAOrB
  | electedParent
  | appointedStudent
  | electedStaff

def constituentGovernorTermComplies : ConstituentGovernorClass → Nat → Prop
  | .appointedUnderAOrB, years => 0 < years ∧ years ≤ 3
  | .electedParent, years => years = 2
  | .appointedStudent, years => years = 1
  | .electedStaff, years => years = 3

/-- Shared initial appointment conditions in sections 39 and 66, for terms in whole years.
The consultation exception is for the first director of the relevant college. -/
def directorInitialAppointmentConditionsMet
    (firstDirectorOfCollege requiredConsultationsCompleted : Prop)
    (termYears : Nat) : Prop :=
  3 ≤ termYears ∧ termYears ≤ 5 ∧
    (firstDirectorOfCollege ∨ requiredConsultationsCompleted)

/-- C-29, s. 33. -/
def regionalCollegeTerritorialRepresentativeAppointmentsCompliant
    (verifiedEditionApplicability : Prop) (eachConstituentTerritoryHasOneMinisterAppointee ministerConsultedLocalSocioEconomicGroups : Prop) : Prop :=
  verifiedEditionApplicability ∧ (eachConstituentTerritoryHasOneMinisterAppointee ∧ ministerConsultedLocalSocioEconomicGroups)

/-- C-29, s. 33, second paragraph. -/
def regionalCollegeDirectorsBelongToBoard
    (verifiedEditionApplicability directorGeneralOrAnyConstituentDirector : Prop) : Prop :=
  verifiedEditionApplicability ∧ directorGeneralOrAnyConstituentDirector

/-- C-29, s. 34. -/
def regionalCollegeRepresentationRequirementsSatisfied
    (verifiedEditionApplicability : Prop) (withinSections33StudentGraduateAndStaffSeatNumbers eachConstituentRepresentedByStudentOrGraduate eachConstituentRepresentedByAssignedStaff : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinSections33StudentGraduateAndStaffSeatNumbers ∧
    eachConstituentRepresentedByStudentOrGraduate ∧ eachConstituentRepresentedByAssignedStaff)

/-- C-29, s. 35. -/
def regionalCollegeBoardTermAndRenewalCompliant
    (verifiedEditionApplicability : Prop) (position : RegionalGovernorClass) (termYears consecutiveRenewals : Nat) : Prop :=
  verifiedEditionApplicability ∧ (regionalGovernorTermComplies position termYears ∧ consecutiveRenewals ≤ 1)

/-- C-29, s. 36. -/
def regionalGovernorRulesApply
    (verifiedEditionApplicability : Prop) (regionalBoardOrChair applicableAdaptedSection10To15Or21 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regionalBoardOrChair ∧ applicableAdaptedSection10To15Or21)

/-- C-29, s. 37. -/
def regionalExecutiveCommitteeCompositionCompliant
    (verifiedEditionApplicability : Prop) (boardMembersOnCommittee : Nat) (directorGeneralIncludedAsChair eachConstituentDirectorIncluded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (5 ≤ boardMembersOnCommittee ∧ directorGeneralIncludedAsChair ∧ eachConstituentDirectorIncluded)

/-- C-29, s. 38. -/
def regionalExecutiveCommitteeAuthority
    (verifiedEditionApplicability : Prop) (ordinaryRegionalCollegeAdministration functionOrPowerDelegatedByBoardByLaw : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ordinaryRegionalCollegeAdministration ∨ functionOrPowerDelegatedByBoardByLaw)

/-- C-29, s. 39. -/
def regionalDirectorGeneralInitialAppointmentCompliant
    (verifiedEditionApplicability : Prop) (firstDirectorGeneralOfRegionalCollege boardsAndAcademicCouncilsOfAllConstituentsConsulted : Prop) (termYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ (directorInitialAppointmentConditionsMet firstDirectorGeneralOfRegionalCollege boardsAndAcademicCouncilsOfAllConstituentsConsulted termYears)

/-- C-29, s. 40. -/
def actingRegionalDirectorGeneralDesignationRequired (verifiedEditionApplicability : Prop) (directorGeneralAbsentOrUnable : Prop) : Prop :=
  verifiedEditionApplicability ∧ (directorGeneralAbsentOrUnable)

/-- C-29, s. 41. -/
def regionalDirectorGeneralAdaptedRulesApply
    (verifiedEditionApplicability : Prop) (directorGeneralOfRegionalCollege adaptedSection201Or202 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (directorGeneralOfRegionalCollege ∧ adaptedSection201Or202)

/-- C-29, s. 42. -/
def regionalCollegeInstructionOrganizationDutySatisfied
    (verifiedEditionApplicability : Prop) (generalAndVocationalInstructionOrganized cooperationAndComplementarityFostered : Prop) : Prop :=
  verifiedEditionApplicability ∧ (generalAndVocationalInstructionOrganized ∧ cooperationAndComplementarityFostered)

/-- C-29, s. 43. -/
def regionalCollegePowerCrossApplication
    (verifiedEditionApplicability : Prop) (powerUnderSection6ParagraphOneBToH conditionsUnderSection6ParagraphsTwoAndThreeMet optionalPowerUnderSection61Or7 : Prop) : Prop :=
  verifiedEditionApplicability ∧ ((powerUnderSection6ParagraphOneBToH ∧
    conditionsUnderSection6ParagraphsTwoAndThreeMet) ∨ optionalPowerUnderSection61Or7)

/-- C-29, s. 43.1. -/
def regionalCollegeImmovableUseCancellationEffective
    (verifiedEditionApplicability : Prop) (contractAllowsUseOfCollegeImmovable reasonablyThreateningBehaviourDuringUse cancellationNoticeReceivedByOtherParty : Prop) : Prop :=
  verifiedEditionApplicability ∧ (contractAllowsUseOfCollegeImmovable ∧
    reasonablyThreateningBehaviourDuringUse ∧ cancellationNoticeReceivedByOtherParty)

/-- C-29, s. 44. -/
def regionalCollegeByLawWithinAuthority
    (verifiedEditionApplicability : Prop) (concernsEnumeratedByLawSubject respectsActAndApplicableRegulations : Prop) : Prop :=
  verifiedEditionApplicability ∧ (concernsEnumeratedByLawSubject ∧ respectsActAndApplicableRegulations)

/-- C-29, s. 45. -/
def regionalCollegeMayTakeComplianceAction
    (verifiedEditionApplicability : Prop) (constituentFailedLegalOrRegulatoryOrByLawDuty formallyDemandedCompliance nonComplianceContinues : Prop) : Prop :=
  verifiedEditionApplicability ∧ (constituentFailedLegalOrRegulatoryOrByLawDuty ∧
    formallyDemandedCompliance ∧ nonComplianceContinues)

/-- C-29, s. 46. -/
def regionalCollegeStrategicPlanRequirementsSatisfied
    (verifiedEditionApplicability : Prop) (includedConstituentSuccessPlans constituentsConsultedOnDraft : Prop) : Prop :=
  verifiedEditionApplicability ∧ (includedConstituentSuccessPlans ∧ constituentsConsultedOnDraft)

/-- C-29, s. 47. -/
def constituentCollegeMissionSatisfied
    (verifiedEditionApplicability : Prop) (implementsAssignedPrograms contributesToLocalSocialAndCulturalDevelopment : Prop) : Prop :=
  verifiedEditionApplicability ∧ (implementsAssignedPrograms ∧ contributesToLocalSocialAndCulturalDevelopment)

/-- C-29, s. 48. -/
def constituentCollegeGoverningBoardCoreCompositionSatisfied
    (verifiedEditionApplicability : Prop) (governingBoardEstablished constituentDirectorAndTerritorialRepresentativeIncluded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governingBoardEstablished ∧ constituentDirectorAndTerritorialRepresentativeIncluded)

/-- C-29, s. 49. -/
def constituentBoardCompositionChangeAvailable
    (verifiedEditionApplicability : Prop) (governorsTotal governorsApproving parentStaffStudentSeats otherSeats : Nat) (governingBoardConsulted eachGroupRetainsMinimum : Prop) : Prop :=
  verifiedEditionApplicability ∧ (0 < governorsTotal ∧
    governorsApproving ≤ governorsTotal ∧ 2 * governorsTotal ≤ 3 * governorsApproving ∧ governingBoardConsulted ∧ parentStaffStudentSeats + otherSeats ≤ 21 ∧ parentStaffStudentSeats ≤ otherSeats ∧ eachGroupRetainsMinimum)

/-- C-29, s. 50. -/
def constituentBoardTermAndRenewalCompliant
    (verifiedEditionApplicability : Prop) (position : ConstituentGovernorClass) (termYears consecutiveRenewals : Nat) : Prop :=
  verifiedEditionApplicability ∧ (constituentGovernorTermComplies position termYears ∧ consecutiveRenewals ≤ 1)

/-- C-29, s. 51. -/
def constituentCollegeSuccessPlanCompliant
    (verifiedEditionApplicability : Prop) (planEstablishedForInclusionInRegionalPlan siteConditionsAndMinistryStrategyConsidered annuallyReviewed updatedWhenNecessary : Prop) : Prop :=
  verifiedEditionApplicability ∧ (planEstablishedForInclusionInRegionalPlan ∧
    siteConditionsAndMinistryStrategyConsidered ∧ annuallyReviewed ∧ updatedWhenNecessary)

/-- C-29, s. 52. -/
def constituentAcademicCouncilEstablishedCompliantly
    (verifiedEditionApplicability : Prop) (governingBoardEstablishedCouncil compositionAndRulesDetermined adaptedSection17ParagraphTwoSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governingBoardEstablishedCouncil ∧
    compositionAndRulesDetermined ∧ adaptedSection17ParagraphTwoSatisfied)

/-- C-29, s. 53. -/
def constituentAcademicCouncilAdaptedRulesApply
    (verifiedEditionApplicability : Prop) (constituentAcademicCouncil adaptedSection1701Or1702Or21 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (constituentAcademicCouncil ∧ adaptedSection1701Or1702Or21)

/-- C-29, s. 54. -/
def constituentGoverningBoardRegulationApplicationApprovalDuty
    (verifiedEditionApplicability : Prop) (section18RegulationApplicationConditionsOrRequiredPolicy : Prop) : Prop :=
  verifiedEditionApplicability ∧ (section18RegulationApplicationConditionsOrRequiredPolicy)

/-- C-29, s. 55. -/
def constituentGoverningBoardProgramImplementationApprovalDuty
    (verifiedEditionApplicability : Prop) (assignedCollegeProgram withinDelegatedRegulatoryExtent objectivesStandardsActivitiesOrImplementationConditions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (assignedCollegeProgram ∧
    withinDelegatedRegulatoryExtent ∧ objectivesStandardsActivitiesOrImplementationConditions)

/-- C-29, s. 56. -/
def constituentStudentActivityRulesEstablished
    (verifiedEditionApplicability : Prop) (organizationAndAdministrationRulesSetByGoverningBoard : Prop) : Prop :=
  verifiedEditionApplicability ∧ (organizationAndAdministrationRulesSetByGoverningBoard)

/-- C-29, s. 57. -/
def constituentGoverningBoardSpecialPowerAvailable
    (verifiedEditionApplicability : Prop) (classifiedSection601Or171Or172Power reservedMinisterialApplication requiresRegionalAuthorization regionalAuthorizationGranted : Prop) : Prop :=
  verifiedEditionApplicability ∧ (classifiedSection601Or171Or172Power ∧
    ¬ reservedMinisterialApplication ∧ (requiresRegionalAuthorization → regionalAuthorizationGranted))

/-- C-29, s. 58. -/
def constituentProcurementAuthority
    (verifiedEditionApplicability : Prop) (inRegionalCollegeName withinRegionalBudget procurementUnderSection57 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inRegionalCollegeName ∧ withinRegionalBudget ∧ procurementUnderSection57)

/-- C-29, s. 59. -/
def constituentVoluntaryContributionSolicitationPermitted
    (verifiedEditionApplicability : Prop) (inRegionalCollegeName supportsConstituentMission incompatiblyConditioned : Prop) : Prop :=
  verifiedEditionApplicability ∧ (inRegionalCollegeName ∧ supportsConstituentMission ∧ ¬ incompatiblyConditioned)

/-- C-29, s. 60. -/
def constituentBudgetEstimatesBalance (verifiedEditionApplicability : Prop) (expenditures regionalAllocation ownRevenue : Nat) : Prop :=
  verifiedEditionApplicability ∧ (expenditures = regionalAllocation + ownRevenue)

/-- C-29, s. 61. -/
def constituentGoverningBoardAdviceDuty
    (verifiedEditionApplicability : Prop) (mandatoryReferral matterLikelyToAidConstituentOrImproveRegionalServices : Prop) : Prop :=
  verifiedEditionApplicability ∧ (mandatoryReferral ∨ matterLikelyToAidConstituentOrImproveRegionalServices)

/-- C-29, s. 62. -/
def constituentBoardConsultationRequired (verifiedEditionApplicability : Prop) (regionalByLawPolicyOrBudget : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regionalByLawPolicyOrBudget)

/-- C-29, s. 63. -/
def constituentBoardInformationFurnishingSatisfied
    (verifiedEditionApplicability : Prop) (informationRequiredForRegionalFunctions suppliedInSpecifiedFormOnSpecifiedDate : Prop) : Prop :=
  verifiedEditionApplicability ∧ (informationRequiredForRegionalFunctions → suppliedInSpecifiedFormOnSpecifiedDate)

/-- C-29, s. 64. -/
def constituentBoardDelegationCompliant
    (verifiedEditionApplicability : Prop) (delegateIsRegionalCollege agreementOnPeriod ministerInformedByRegionalCollege : Prop) : Prop :=
  verifiedEditionApplicability ∧ (delegateIsRegionalCollege ∧ agreementOnPeriod ∧ ministerInformedByRegionalCollege)

/-- C-29, s. 65. -/
def constituentAnnualActivityReportCompliant
    (verifiedEditionApplicability : Prop) (boardPreparedAnnualReport copyForwardedByRegionalCollegeDate : Prop) : Prop :=
  verifiedEditionApplicability ∧ (boardPreparedAnnualReport ∧ copyForwardedByRegionalCollegeDate)

/-- C-29, s. 66. -/
def constituentDirectorInitialAppointmentCompliant
    (verifiedEditionApplicability : Prop) (firstDirectorOfConstituentCollege governingBoardAndAcademicCouncilConsulted : Prop) (termYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ (directorInitialAppointmentConditionsMet firstDirectorOfConstituentCollege governingBoardAndAcademicCouncilConsulted termYears)

/-- C-29, s. 67. -/
def actingConstituentDirectorDesignationRequired (verifiedEditionApplicability : Prop) (directorAbsentOrUnableToAct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (directorAbsentOrUnableToAct)

/-- C-29, s. 68. -/
def constituentDirectorInterestTriggersForfeiture
    (verifiedEditionApplicability : Prop) (enterpriseInterestConflicts acquiredBySuccessionOrGift renouncedOrDisposedOfWithDispatch : Prop) : Prop :=
  verifiedEditionApplicability ∧ (enterpriseInterestConflicts ∧ ¬ (acquiredBySuccessionOrGift ∧ renouncedOrDisposedOfWithDispatch))

/-- C-29, s. 69. -/
def constituentDirectorCoreFunctionsSatisfied
    (verifiedEditionApplicability : Prop) (underRegionalDirectorGeneralAuthority directsAcademicsAndAdministration ensuresGoverningProvisionsImplemented : Prop) : Prop :=
  verifiedEditionApplicability ∧ (underRegionalDirectorGeneralAuthority ∧
    directsAcademicsAndAdministration ∧ ensuresGoverningProvisionsImplemented)

/-- C-29, s. 70. -/
def constituentDirectorDelegatedPowerApplies (verifiedEditionApplicability : Prop) (functionOrPowerDelegatedByRegionalBoard : Prop) : Prop :=
  verifiedEditionApplicability ∧ (functionOrPowerDelegatedByRegionalBoard)

/-- C-29, s. 71. -/
def unauthorizedCollegeDesignationProhibited
    (verifiedEditionApplicability : Prop) (usesReservedTermOrCreatesCoveredImpression collegeEstablishedUnderAct ministerAuthorized : Prop) : Prop :=
  verifiedEditionApplicability ∧ (usesReservedTermOrCreatesCoveredImpression ∧ ¬ (collegeEstablishedUnderAct ∨ ministerAuthorized))

/-- C-29, s. 72. -/
def collegesActAdministeringMinister
    (verifiedEditionApplicability : Prop) (ministerOfHigherEducationResearchScienceAndTechnology : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerOfHigherEducationResearchScienceAndTechnology)

end QuebecLaw.GeneralAndVocationalColleges.Provisions084To124

import Std

namespace QuebecLaw.HealthMinistry.Provisions001To042

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 1. Minister holds general direction, administration and implementing responsibilities, subject to separately verified allocations of functions. -/
def ministryDirectionAndAdministration (a : Applicability) (healthAndSocialServicesMinister directsAndAdministersDepartment administersHealthAndSocialServicesEnactments : Prop) : Prop :=
  a.verified ∧ (healthAndSocialServicesMinister ∧ directsAndAdministersDepartment ∧ administersHealthAndSocialServicesEnactments)

/-- Section 2. Policy preparation, proposal, implementation oversight and coordination. -/
def ministryPolicyFunction (a : Applicability) (preparesHealthAndSocialServicesPolicies proposesPoliciesToGovernment overseesAndCoordinatesImplementation : Prop) : Prop :=
  a.verified ∧ (preparesHealthAndSocialServicesPolicies ∧ proposesPoliciesToGovernment ∧ overseesAndCoordinatesImplementation)

/-- Section 3. Selected general duties on public health protection, health improvement and research promotion. -/
def healthProtectionAndResearchFunctions (a : Applicability) (takesNecessaryPublicHealthProtectionSteps improvesIndividualAndPopulationHealth promotesStudyAndResearch : Prop) : Prop :=
  a.verified ∧ (takesNecessaryPublicHealthProtectionSteps ∧ improvesIndividualAndPopulationHealth ∧ promotesStudyAndResearch)

/-- Section 4. Government appointment and Deputy Minister's supervision and management under ministerial direction. -/
def deputyMinisterAppointmentAndAdministration (a : Applicability) (governmentAppointedDeputy actsUnderMinisterialDirection supervisesStaff administersDailyBusiness : Prop) : Prop :=
  a.verified ∧ (governmentAppointedDeputy ∧ actsUnderMinisterialDirection ∧ supervisesStaff ∧ administersDailyBusiness)

/-- Section 5. Deputy Minister's official signature gives effect to departmental documents within jurisdiction. -/
def deputyMinisterSignatureEffect (a : Applicability) (officiallySignedByDeputyMinister documentWithinDepartmentJurisdiction : Prop) : Prop :=
  a.verified ∧ (officiallySignedByDeputyMinister ∧ documentWithinDepartmentJurisdiction)

/-- Section 5.1. Director must be a physician with the specified specialty certificate or at least five years of relevant experience. -/
def nationalPublicHealthDirectorQualifications (a : Applicability) (relevantYears : Nat) (physician specialistCertificateInPublicHealthAndPreventiveMedicine : Prop) : Prop :=
  a.verified ∧ (physician ∧ (specialistCertificateInPublicHealthAndPreventiveMedicine ∨ 5 ≤ relevantYears))

/-- Section 5.1.1. Government appointment, position and youth-protection advisory function. -/
def nationalYouthProtectionDirectorRole (a : Applicability) (governmentAppointed holdsAssistantDeputyMinisterPosition advisesAndAssistsMinisterAndDeputyOnYouthProtection : Prop) : Prop :=
  a.verified ∧ (governmentAppointed ∧ holdsAssistantDeputyMinisterPosition ∧ advisesAndAssistsMinisterAndDeputyOnYouthProtection)

/-- Section 5.1.2. Statutory prerequisites for defining information asset guidelines and standards. -/
def healthNetworkInformationStandardsAuthority (a : Applicability) (necessary considersG1_03Standards consultedDigitalTechnologyMinister concernsNetworkManagementInformationAssets : Prop) : Prop :=
  a.verified ∧ (necessary ∧ considersG1_03Standards ∧ consultedDigitalTechnologyMinister ∧ concernsNetworkManagementInformationAssets)

/-- Section 6. Covered departmental staff appointments follow Public Service Act. -/
def departmentStaffAppointmentGate (a : Applicability) (officerOrEmployeeNeededForProperAdministration appointedUnderPublicServiceAct : Prop) : Prop :=
  a.verified ∧ (officerOrEmployeeNeededForProperAdministration ∧ appointedUnderPublicServiceAct)

/-- Section 7. Minister determines remaining staff duties. -/
def ministerDeterminesResidualStaffDuties (a : Applicability) (departmentalOfficerOrEmployee dutiesExpresslyDefinedByLawOrGovernment : Prop) : Prop :=
  a.verified ∧ (departmentalOfficerOrEmployee ∧ ¬ dutiesExpresslyDefinedByLawOrGovernment)

/-- Section 8. Ordinary departmental instrument signature by Minister, Deputy or officer within published regulatory authority. -/
def ordinaryDepartmentalSignatureAuthority (a : Applicability) (signedByMinister signedByDeputy signedByOfficer authorizedOfficerSignatureByPublishedRegulation : Prop) : Prop :=
  a.verified ∧ (signedByMinister ∨ signedByDeputy ∨ (signedByOfficer ∧ authorizedOfficerSignatureByPublishedRegulation))

/-- Section 9. Certified true departmental copy has force of original if certified by an authorized office. -/
def certifiedDepartmentRecordAuthenticity (a : Applicability) (copyOfDepartmentalRecord certifiedByMinister certifiedByDeputy certifiedByAssistantDeputy : Prop) : Prop :=
  a.verified ∧ (copyOfDepartmentalRecord ∧ (certifiedByMinister ∨ certifiedByDeputy ∨ certifiedByAssistantDeputy))

/-- Section 9.2. Government authorization and agreement required for delegation of covered functions. -/
def delegationToOrganizationByAgreement (a : Applicability) (governmentAuthorized ministerDelegatesByAgreement delegatedFunctionAssignedUnderAdministeredAct : Prop) : Prop :=
  a.verified ∧ (governmentAuthorized ∧ ministerDelegatesByAgreement ∧ delegatedFunctionAssignedUnderAdministeredAct)

/-- Section 10. Reciprocal agreement route for access to covered services subject to commencement and conditions. -/
def reciprocalServicesAgreementGate (a : Applicability) (qualifyingGovernmentalOrInternationalCounterparty lawfulAgreement reciprocalCoverage underAgreedTimingAndConditions : Prop) : Prop :=
  a.verified ∧ (qualifyingGovernmentalOrInternationalCounterparty ∧ lawfulAgreement ∧ reciprocalCoverage ∧ underAgreedTimingAndConditions)

/-- Section 10.1. Minister may allow nonresidents access under stipulated conditions. -/
def nonresidentMinisterialServicesPermission (a : Applicability) (nonresidentWithinApplicableAct ministerAllows conditionsDeterminedByMinisterMet : Prop) : Prop :=
  a.verified ∧ (nonresidentWithinApplicableAct ∧ ministerAllows ∧ conditionsDeterminedByMinisterMet)

/-- Section 10.2. Ministerial order designates eligible institutions to receive persons detained under penal law. -/
def designationOfInstitutionsToReceiveDetainees (a : Applicability) (institutionUnderProtectiveConfinementAct6Or9 ministerialOrder publishedInGazette : Prop) : Prop :=
  a.verified ∧ (institutionUnderProtectiveConfinementAct6Or9 ∧ ministerialOrder ∧ publishedInGazette)

/-- Section 10.4. Covered program or regulation requires Treasury Board approval before commencement. -/
def privateMedicalProgramCommencementPrerequisite (a : Applicability) (programOrRegulationWithin10_4 treasuryBoardApproved : Prop) : Prop :=
  a.verified ∧ (programOrRegulationWithin10_4 ∧ treasuryBoardApproved)

/-- Section 10.5. Supported private health facility must promote full practice of professions represented at facility. -/
def supportedPrivateFacilityPracticeDuty (a : Applicability) (operatorReceivesProgramOrOtherPublicSupport professionalPractisesAtFacility promotesFullPracticeOfProfession : Prop) : Prop :=
  a.verified ∧ (operatorReceivesProgramOrOtherPublicSupport ∧ professionalPractisesAtFacility ∧ promotesFullPracticeOfProfession)

/-- Section 11. Government may establish advisory bodies subject to functions assigned to statutory bodies elsewhere. -/
def governmentAdvisoryCommitteeAuthority (a : Applicability) (advisesHealthOrSocialServices respectsFunctionsAssignedByOtherAct : Prop) : Prop :=
  a.verified ∧ (advisesHealthOrSocialServices ∧ respectsFunctionsAssignedByOtherAct)

/-- Section 11.1. Research scholarship powers may be delegated to designated Fund with Government authorization. -/
def researchScholarshipDelegationGate (a : Applicability) (governmentAuthorized ministerDelegatesToFondsDeRechercheDuQuebec scholarshipPowerUnderHealthInsuranceActDivisionXII : Prop) : Prop :=
  a.verified ∧ (governmentAuthorized ∧ ministerDelegatesToFondsDeRechercheDuQuebec ∧ scholarshipPowerUnderHealthInsuranceActDivisionXII)

/-- Section 12. Department activity report tabled within six months after fiscal year ends. -/
def ministryAnnualActivityReportDeadline (a : Applicability) (monthsAfterFiscalYearEnd : Nat) (reportOnDepartmentOperations tabledInAssembly : Prop) : Prop :=
  a.verified ∧ (reportOnDepartmentOperations ∧ tabledInAssembly ∧ monthsAfterFiscalYearEnd ≤ 6)

/-- Section 12.1. Annual accounts tabled by following December 31 or within fifteen days after resumption if Assembly is not sitting. -/
def healthAccountsTablingGate (a : Applicability) (tablingDay december31 resumptionDay : Nat) (annualAccounts assemblySittingAtDeadline : Prop) : Prop :=
  a.verified ∧ (annualAccounts ∧ ((assemblySittingAtDeadline ∧ tablingDay ≤ december31) ∨ (¬ assemblySittingAtDeadline ∧ resumptionDay ≤ tablingDay ∧ tablingDay ≤ resumptionDay + 15)))

/-- Section 12.2. Health accounts include financial and performance information, workforce data and service indicators. -/
def healthAccountsSpecifiedContents (a : Applicability) (explainsPerformanceAndFinancialPosition statesRevenueAndExpenditure providesWorkforceSizeAndComposition reportsCareVolumeAndNatureIndicators : Prop) : Prop :=
  a.verified ∧ (explainsPerformanceAndFinancialPosition ∧ statesRevenueAndExpenditure ∧ providesWorkforceSizeAndComposition ∧ reportsCareVolumeAndNatureIndicators)

end QuebecLaw.HealthMinistry.Provisions001To042

namespace QuebecLaw.LongueuilCharter.Provisions083To123

/-- C-11.3 s. 54.19. Authorized official expenses reimbursable.. -/
def officeExpensesReimbursable
    (presidentOrCommissioner authorizedByOffice incurredInFunctions : Prop) : Prop :=
  presidentOrCommissioner ∧ authorizedByOffice ∧ incurredInFunctions

/-- C-11.3 s. 54.20. Office treasurer is city treasurer or designated assistant. -/
def officeTreasurerRoleEligible (cityTreasurer assistantDesignatedByTreasurer : Prop) : Prop :=
  cityTreasurer ∨ assistantDesignatedByTreasurer

/-- C-11.3 s. 54.21. City audit and 120-day reporting period. -/
def officeAuditReportTimely
    (daysAfterFiscalYearEnd : Nat) (cityAuditorAuditedStatements submittedReportToCouncil : Prop) :
      Prop :=
  daysAfterFiscalYearEnd ≤ 120 ∧ cityAuditorAuditedStatements ∧ submittedReportToCouncil

/-- C-11.3 s. 54.22. Council provides funds necessary for Office functions.. -/
def cityCouncilOfficeFundingComplies (necessaryFundsMadeAvailable : Prop) : Prop :=
  necessaryFundsMadeAvailable

/-- C-11.3 s. 54.23. Selected requested activity function. -/
def participationOfficeMayHoldRequestedActivity
    (requestByCityCouncilOrExecutive projectOrMatterDesignated activityWithinCity : Prop) : Prop :=
  requestByCityCouncilOrExecutive ∧ projectOrMatterDesignated ∧ activityWithinCity

/-- Positive vote count and the two-thirds threshold on votes cast. -/
def twoThirdsOfVotesCast (votesFor votesCast : Nat) : Prop :=
  0 < votesCast ∧ votesFor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesFor

/-- C-11.3 s. 54.24. Two-thirds vote and specified borough consultation mandate.. -/
def boroughConsultationMandateApproved
    (votesFor votesCast : Nat) (bylaw boroughRequest
      consultationUnderPlanningActWithinBoroughJurisdiction : Prop) : Prop :=
  twoThirdsOfVotesCast votesFor votesCast ∧ bylaw ∧ boroughRequest ∧
    consultationUnderPlanningActWithinBoroughJurisdiction

/-- C-11.3 s. 54.25. Agglomeration mandate and prerequisite criteria by-law.. -/
def agglomerationConsultationMandateEffective
    (agglomerationBylaw projectWithinAgglomerationJurisdiction section69ExpenseCriteriaBylaw : Prop)
      : Prop :=
  agglomerationBylaw ∧ projectWithinAgglomerationJurisdiction ∧ section69ExpenseCriteriaBylaw

/-- C-11.3 s. 54.26. Office consultation replaces statutory consultation.. -/
def officeConsultationReplacesStatutoryConsultation
    (officeHeldPublicConsultationProvidedForByAct : Prop) : Prop :=
  officeHeldPublicConsultationProvidedForByAct

/-- C-11.3 s. 54.27. Annual and requested reports. -/
def officeActivityReportingComplies
    (reportedAtLeastAnnually councilRequested reportProvidedOnRequest : Prop) : Prop :=
  reportedAtLeastAnnually ∧ (councilRequested → reportProvidedOnRequest)

/-- C-11.3 s. 54.28. Section 464 benefit route. -/
def officeBenefitsProvisionApplicable
    (coveredOfficePerson councilUsesSection464ForPensionOrInsurance : Prop) : Prop :=
  coveredOfficePerson ∧ councilUsesSection464ForPensionOrInsurance

/-- C-11.3 s. 55. General local jurisdiction subject to Charter and order.. -/
def cityLocalJurisdictionApplies
    (withinLocalMunicipalJurisdiction charterOrSection9OrderOverride : Prop) : Prop :=
  withinLocalMunicipalJurisdiction ∧ ¬ charterOrSection9OrderOverride

/-- C-11.3 s. 55.1. City council exclusively submits covered questions. -/
def consultativeReferendumSubmissionAuthorized
    (submittedByCityCouncil cityOrBoroughJurisdiction qualifiedVotersInRelevantTerritory : Prop) :
      Prop :=
  submittedByCityCouncil ∧ cityOrBoroughJurisdiction ∧ qualifiedVotersInRelevantTerritory

/-- C-11.3 s. 56. Reciprocal city–borough service resolutions, each subject to two-thirds vote.. -/
def cityBoroughServiceOfferEffective
    (serviceRelatedToRecipientJurisdiction offerProperlyApproved acceptanceProperlyApproved : Prop)
      : Prop :=
  serviceRelatedToRecipientJurisdiction ∧ offerProperlyApproved ∧ acceptanceProperlyApproved

/-- C-11.3 s. 56.1. Service jurisdiction and two-thirds decision rule. -/
def interBoroughServiceDecisionApproved
    (votesFor votesCast : Nat) (serviceWithinOfferingBoroughJurisdiction : Prop) : Prop :=
  twoThirdsOfVotesCast votesFor votesCast ∧ serviceWithinOfferingBoroughJurisdiction

/-- C-11.3 s. 56.2. Recovery of all or part of grant diverted from its purpose.. -/
def cityMayDemandMisusedGrant
    (nonProfit grantFromCityOrBoroughCouncil spentForOtherPurpose : Prop) : Prop :=
  nonProfit ∧ grantFromCityOrBoroughCouncil ∧ spentForOtherPurpose

/-- C-11.3 s. 57. City by-law prevails on incompatibility.. -/
def cityBylawPrevailsOverBoroughBylaw (incompatibility : Prop) : Prop :=
  incompatibility

/-- C-11.3 s. 58. Six special jurisdiction fields under Charter or order.. -/
def citySpecialJurisdictionField
    (planning development cultureRecreationParks socialHousing arterialSystem municipalCourt
      withinCharterOrOrderScope : Prop) : Prop :=
  withinCharterOrOrderScope ∧ (planning ∨ development ∨ cultureRecreationParks ∨ socialHousing ∨
    arterialSystem ∨ municipalCourt)

/-- C-11.3 s. 58.1. Supplemental rules and minimum constraint. -/
def planningSupplementConstrainsDelegatedBylaws
    (includedRulesAndCriteria boroughBylawsMustBeAtLeastAsConstraining : Prop) : Prop :=
  includedRulesAndCriteria ∧ boroughBylawsMustBeAtLeastAsConstraining

/-- C-11.3 s. 58.2. Enumerated categories, including strict floor-area threshold. -/
def cityProjectBylawSubjectEligible
    (floorArea : Nat) (collectiveOrInstitutionalFacility majorInfrastructure
      residentialCommercialOrIndustrial specializedHousing qualifyingHeritageProject : Prop) : Prop
      :=
  collectiveOrInstitutionalFacility ∨ majorInfrastructure ∨ (residentialCommercialOrIndustrial ∧
    25000 < floorArea) ∨ specializedHousing ∨ qualifyingHeritageProject

/-- C-11.3 s. 58.3. Draft consultation, public hearings and report. -/
def specialProjectConsultationComplies
    (officeConductedConsultation publicHearingHeld officeReported : Prop) : Prop :=
  officeConductedConsultation ∧ publicHearingHeld ∧ officeReported

/-- C-11.3 s. 58.3.1. Substitutes agglomeration council and extends borough reference as specified. -/
def specialProjectAgglomerationAdaptationsApply (decisionWithinAgglomerationPower : Prop) : Prop :=
  decisionWithinAgglomerationPower

/-- C-11.3 s. 58.3.2. Approval exclusion when the city policy complies. -/
def compliantParticipationPolicyDisappliesReferendumApproval
    (cityInstrumentOtherwiseSubject compliantPolicy : Prop) : Prop :=
  cityInstrumentOtherwiseSubject ∧ compliantPolicy

/-- C-11.3 s. 58.4. Specified exemption from compliance review.. -/
def boroughBylawPlanningExaminationMayBeOmitted (cityBylawSpecifiesCase : Prop) : Prop :=
  cityBylawSpecifiesCase

/-- C-11.3 s. 59. Officer assignment to each borough.. -/
def boroughPermitOfficerAssignmentComplies
    (eachBoroughAssignedOfficerWhoIssuesPermitsAndCertificates : Prop) : Prop :=
  eachBoroughAssignedOfficerWhoIssuesPermitsAndCertificates

/-- C-11.3 s. 60. Development plan objectives and eligible support rules.. -/
def cityDevelopmentPlanContents
    (communityEconomicCulturalSocialObjectives rulesForEligibleBoroughFinancialSupport : Prop) :
      Prop :=
  communityEconomicCulturalSocialObjectives ∧ rulesForEligibleBoroughFinancialSupport

/-- C-11.3 s. 60.1. Contracting and audit oversight for created entity. -/
def economicDevelopmentPersonOversight
    (createdUnder601 appliesMunicipalContractingAct cityChiefAuditorAudits : Prop) : Prop :=
  createdUnder601 → appliesMunicipalContractingAct ∧ cityChiefAuditorAudits

/-- C-11.3 s. 61. Identification of city or borough authority over parks and cultural or recreational equipment.. -/
def parkAndEquipmentAuthorityIdentified (cityAndBoroughParksAndEquipmentAssigned : Prop) : Prop :=
  cityAndBoroughParksAndEquipmentAssigned

/-- C-11.3 s. 68. Establishment and minimum annual funding. -/
def socialHousingFundContributionComplies
    (annualAmount basicRequiredContribution : Nat) (fundEstablished : Prop) : Prop :=
  fundEstablished ∧ basicRequiredContribution ≤ annualAmount

/-- C-11.3 s. 69. Classification and minimum standards. -/
def roadSystemBasicGovernanceComplies
    (arterialAndBoroughRoadSystemsIdentified minimumManagementStandardsEstablished : Prop) : Prop :=
  arterialAndBoroughRoadSystemsIdentified ∧ minimumManagementStandardsEstablished

/-- C-11.3 s. 70. Subjects of borough advice.. -/
def boroughAdviceSubjectEligible
    (budgetOrBudgetPriorities planningProgramOrBylaws otherMatterReferredByCity : Prop) : Prop :=
  budgetOrBudgetPriorities ∨ planningProgramOrBylaws ∨ otherMatterReferredByCity

/-- C-11.3 s. 71. Borough powers and exceptions. -/
def boroughPowerOnCityBehalfAllowed
    (withinBoroughAndStatutoryScope constitutesExecutive borrows taxes suesOrIsSued : Prop) : Prop
      :=
  withinBoroughAndStatutoryScope ∧ ¬ constitutesExecutive ∧ ¬ borrows ∧ ¬ taxes ∧ ¬ suesOrIsSued

/-- C-11.3 s. 72. Ordinary zoning and subdivision jurisdiction. -/
def boroughOrdinaryZoningSubdivisionPower
    (zoningOrSubdivision reservedSection1171Or11716 : Prop) : Prop :=
  zoningOrSubdivision ∧ ¬ reservedSection1171Or11716

/-- C-11.3 s. 73. Advisory committee power under adapted planning rules.. -/
def boroughPlanningCommitteeAuthorized
    (establishedByBoroughCouncil meetsAdaptedChapterVRules : Prop) : Prop :=
  establishedByBoroughCouncil ∧ meetsAdaptedChapterVRules

/-- C-11.3 s. 74. Adapted sections 137.2–137.8 for conformity. -/
def boroughBylawConformityProcedureApplies (boroughBylawUnder72 : Prop) : Prop :=
  boroughBylawUnder72

end QuebecLaw.LongueuilCharter.Provisions083To123

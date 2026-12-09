namespace QuebecLaw.ConstructionLabour

def section1DefaultDefinitionsApply (contextRequiresDifferentMeaning : Bool) : Bool :=
  !contextRequiresDifferentMeaning

inductive ConstructionEmployeeOrganization where
  | constructionProfessionalUnion
  | unincorporatedConstructionEmployeeGroup
  | tradesCouncil
  | provincialTradesCouncil
  | federationOrConfederationOfQualifyingOrganizations
  | other
  deriving DecidableEq

def section1Association (organization : ConstructionEmployeeOrganization)
    (economicSocialAndEducationalObjects provinceWideJurisdictionOverAllTradesAndEmployments :
      Bool) : Bool :=
  decide (organization ≠ .other) && economicSocialAndEducationalObjects &&
    provinceWideJurisdictionOverAllTradesAndEmployments

def section1RepresentativeAssociation (association issuedSection34Certificate : Bool) : Bool :=
  association && issuedSection34Certificate

def section1EmployersAssociationName : String := "Association des entrepreneurs en construction du Québec"

inductive ContractorAssociation where
  | professionnelsDeLaConstructionEtHabitationDuQuebec
  | constructionDuQuebec
  | constructeursDeRoutesEtGrandsTravauxDuQuebec
  | maitresElectriciensDuQuebec
  | maitresMecaniciensEnTuyauterieDuQuebec
  deriving DecidableEq

def section1ContractorAssociations : List ContractorAssociation :=
  [.professionnelsDeLaConstructionEtHabitationDuQuebec, .constructionDuQuebec,
    .constructeursDeRoutesEtGrandsTravauxDuQuebec, .maitresElectriciensDuQuebec,
    .maitresMecaniciensEnTuyauterieDuQuebec]

inductive ConstructionSector where
  | residential
  | institutionalAndCommercial
  | industrial
  | civilEngineeringAndRoads
  deriving DecidableEq

def section1SectorEmployerAssociation : ConstructionSector → ContractorAssociation
  | .residential => .professionnelsDeLaConstructionEtHabitationDuQuebec
  | .institutionalAndCommercial | .industrial => .constructionDuQuebec
  | .civilEngineeringAndRoads => .constructeursDeRoutesEtGrandsTravauxDuQuebec

def section1VocationalTrainingCommitteeName : String :=
  "Comité sur la formation professionnelle dans l’industrie de la construction"

inductive ConstructionWorkClass where
  | foundationErectionMaintenanceRenewalRepairAlterationDemolitionOrPreparatoryGroundWork
  | machineryOrEquipmentInstallationRepairOrMaintenance
  | workPartlyOnSiteAndPartlyInShop
  | movingBuildings
  | transportingEmployees
  | dredging
  | turfing
  | cuttingOrPruningTreesOrShrubs
  | layingOutGolfCourses
  | other
  deriving DecidableEq

def section1Construction (work : ConstructionWorkClass)
    (buildingOrCivilEngineeringWorkOnSiteOrVicinity caseDeterminedByRegulation : Bool) : Bool :=
  match work with
  | .foundationErectionMaintenanceRenewalRepairAlterationDemolitionOrPreparatoryGroundWork =>
    buildingOrCivilEngineeringWorkOnSiteOrVicinity
  | .other => false
  | _ => caseDeterminedByRegulation

def section1CollectiveAgreement
    (written concernsEmploymentConditions madeForSectorBetweenSectorNegotiatingParties : Bool) :
    Bool :=
  written && concernsEmploymentConditions && madeForSectorBetweenSectorNegotiatingParties

def section1Dispute (disagreementOnNegotiationOrRenewal disagreementOnRevisionUnderExpressClause :
    Bool) : Bool :=
  disagreementOnNegotiationOrRenewal || disagreementOnRevisionUnderExpressClause

def section1RecognizedClient
    (clientEnterpriseOrAssociationOfClientEnterprises recognizedForSection41_2_1Consultation
      consultedEconomyInnovationAndEnergyMinister : Bool) : Bool :=
  clientEnterpriseOrAssociationOfClientEnterprises && recognizedForSection41_2_1Consultation &&
    consultedEconomyInnovationAndEnergyMinister

def section1Employer (hasWorkDoneByAnEmployee : Bool) : Bool :=
  hasWorkDoneByAnEmployee

def section1ProfessionalEmployer (employer constructionMainActivity habituallyEmploysForWorkSubjectToAgreement :
    Bool) : Bool :=
  employer && constructionMainActivity && habituallyEmploysForWorkSubjectToAgreement

inductive SpecializedContractorLicence where
  | heavyEquipmentOrExcavationAndEarthwork
  | otherSpecializedLicence
  | none
  deriving DecidableEq

def section1IndependentContractor (licence : SpecializedContractorLicence)
    (forOthers withoutEmployeeAssistance personallyByLicenseeOrQualifyingDirectorShareholderOrPartner
      constructionWork maintenanceRepairOrMinorRenovationWork : Bool) : Bool :=
  forOthers && withoutEmployeeAssistance && personallyByLicenseeOrQualifyingDirectorShareholderOrPartner &&
    match licence with
    | .heavyEquipmentOrExcavationAndEarthwork => constructionWork
    | .otherSpecializedLicence => maintenanceRepairOrMinorRenovationWork
    | .none => false

def section1AgriculturalExploitation (farm habituallyDevelopedByFarmer : Bool)
    (habituallyDevelopedThroughEmployees : Bool) (fullTimeEmployees : Nat) : Bool :=
  farm && (habituallyDevelopedByFarmer ||
    (habituallyDevelopedThroughEmployees && decide (fullTimeEmployees < 3)))

def section1Strike (concertedWorkCessationByGroupOfEmployees : Bool) : Bool :=
  concertedWorkCessationByGroupOfEmployees

def section1Grievance (disagreementAboutSection62Matter : Bool) : Bool :=
  disagreementAboutSection62Matter

def section1Lockout (employerDeniedWorkToEmployeeGroup toCompelAcceptanceOfEmploymentConditions :
    Bool) : Bool :=
  employerDeniedWorkToEmployeeGroup && toCompelAcceptanceOfEmploymentConditions

def section1Minister : String := "Minister of Labour"

def section1Occupation (activityWithinTradeUnderSection123_1Paragraph2Regulation : Bool) : Bool :=
  !activityWithinTradeUnderSection123_1Paragraph2Regulation

def section1Immigrant (permanentResident foreignNational : Bool) : Bool :=
  permanentResident || foreignNational

def section1RepresentsQuebecSocietyDiversity
    (indigenous visibleOrEthnicMinority immigrant hasDisability : Bool) : Bool :=
  indigenous || visibleOrEthnicMinority || immigrant || hasDisability

def section1Wage (remunerationInCurrency pecuniaryIndemnityOrBenefit fixedInCollectiveAgreement :
    Bool) : Bool :=
  fixedInCollectiveAgreement && (remunerationInCurrency || pecuniaryIndemnityOrBenefit)

def section1Employee (listedWorkerCategory worksForEmployer entitledToWages : Bool) : Bool :=
  listedWorkerCategory && worksForEmployer && entitledToWages

def section1PermanentEmployee (employee habitualBuildingOrCivilEngineeringMaintenance
    doesProductionWorkInEstablishment : Bool) (productionMonths : Nat) : Bool :=
  employee && (habitualBuildingOrCivilEngineeringMaintenance ||
    (doesProductionWorkInEstablishment && decide (6 ≤ productionMonths)))

def section1ComplementarySocialBenefitsPlan
    (socialSecurityPlan establishedByCollectiveAgreementOrImplementingRegulation : Bool) : Bool :=
  socialSecurityPlan && establishedByCollectiveAgreementOrImplementingRegulation

def section1CivilEngineeringAndRoadsSector (constructionOfUtilityWorksInGeneralInterest : Bool) :
    Bool :=
  constructionOfUtilityWorksInGeneralInterest

def section1IndustrialSector (buildingReservedPrimarilyForMineralDevelopmentProcessingOrProduction :
    Bool) : Bool :=
  buildingReservedPrimarilyForMineralDevelopmentProcessingOrProduction

def section1ResidentialSector (buildingOrAdjoiningBuildingComplex newBuilding : Bool)
    (residentialArea nonParkingArea greatestAbovegroundStoreyCountExcludingBasement : Nat) : Bool :=
  buildingOrAdjoiningBuildingComplex &&
    decide (0 < nonParkingArea ∧ residentialArea ≤ nonParkingArea ∧
      85 * nonParkingArea ≤ 100 * residentialArea ∧
      greatestAbovegroundStoreyCountExcludingBasement ≤ (if newBuilding then 6 else 8))

def section1InstitutionalAndCommercialSector
    (buildingReservedPrimarilyForInstitutionalOrCommercialPurpose
      constructionOutsideResidentialIndustrialAndCivilEngineeringSectors : Bool) : Bool :=
  buildingReservedPrimarilyForInstitutionalOrCommercialPurpose ||
    constructionOutsideResidentialIndustrialAndCivilEngineeringSectors

def section1SectorDefinitionsDetermineActScope : Bool := false

def section1_1ResilientFloorCoveringAlwaysIncluded
    (laysResilientFloorCoveringIntegralToBuilding : Bool) : Bool :=
  laysResilientFloorCoveringIntegralToBuilding

def section2CommissionName : String := "Commission de la construction du Québec"

def section3CommissionIsLegalPerson : Bool := true

inductive CommissionPropertyPower where
  | acquireHoldImproveLeaseOrAlienateForValue
  | borrow
  | hypothecateOrTransferPropertyToSecureIssuedBondsOrSecurities
  | acceptGiftLegacyOrLiberality (entirelyGratuitous unconditional : Bool)

def section3PowerAvailable : CommissionPropertyPower → Bool
  | .acceptGiftLegacyOrLiberality gratuitous unconditional => gratuitous && unconditional
  | _ => true

def section3_1HeadOfficeComplies (governmentDeterminedLocation publishedNoticeInGazette : Bool) :
    Bool :=
  governmentDeterminedLocation && publishedNoticeInGazette

def section3_1SittingLocationPermitted (inQuebec : Bool) : Bool :=
  inQuebec

structure CommissionBoardComposition where
  totalMembers : Nat
  includesChairAndCEO : Bool
  employerAssociationConsultedSeats : Nat
  contractorAssociationConsultedSeats : Nat
  representativeAssociationConsultedSeats : Nat
  independentSeatsApartFromChair : Nat
  approvedExpertiseAndExperienceProfilesConsidered : Bool

def section3_2BoardCompositionComplies (board : CommissionBoardComposition) : Bool :=
  board.includesChairAndCEO && board.approvedExpertiseAndExperienceProfilesConsidered &&
    decide (board.totalMembers = 17 ∧ board.employerAssociationConsultedSeats = 1 ∧
      board.contractorAssociationConsultedSeats = 4 ∧ board.representativeAssociationConsultedSeats = 5 ∧
      board.independentSeatsApartFromChair = 5)

def section3_2ConsultationInvitationComplies (minimumCandidates : Nat)
    (invitesAtLeastOneWomanCandidate : Bool) : Bool :=
  decide (3 ≤ minimumCandidates) && invitesAtLeastOneWomanCandidate

def section3_2GovernmentMayAppointAfterAssociationDefault
    (failedToComplyWithinReasonableTime associationNotified : Bool) : Bool :=
  failedToComplyWithinReasonableTime && associationNotified

structure BoardIndependenceFacts where
  relationOrInterestLikelyToImpairDecisions : Bool
  commissionEmploymentCurrentOrWithinPriorThreeYears : Bool
  employedByGovernmentOrCoveredGovernmentAgency : Bool
  listedOrAffiliatedAssociationRoleCurrentOrWithinPriorThreeYears : Bool
  immediateFamilyMemberIsCommissionSeniorOfficer : Bool

def section3_2IndependentMember (facts : BoardIndependenceFacts) : Bool :=
  !(facts.relationOrInterestLikelyToImpairDecisions ||
    facts.commissionEmploymentCurrentOrWithinPriorThreeYears ||
    facts.employedByGovernmentOrCoveredGovernmentAgency ||
    facts.listedOrAffiliatedAssociationRoleCurrentOrWithinPriorThreeYears ||
    facts.immediateFamilyMemberIsCommissionSeniorOfficer)

def section3_2GovernmentMaySetIndependencePolicy : Bool := true

def section3_2IndependenceDisclosureComplies
    (independentMember situationMayAffectStatus disclosedInWritingToBoardAndMinister : Bool) :
    Bool :=
  !(independentMember && situationMayAffectStatus) || disclosedInWritingToBoardAndMinister

inductive CommissionBoardOffice where
  | chair
  | ceo
  | other
  deriving DecidableEq

def section3_3AppointmentComplies (office : CommissionBoardOffice)
    (termYears : Nat) (governmentAppointed independentChair : Bool) : Bool :=
  match office with
  | .chair => governmentAppointed && independentChair && decide (termYears ≤ 5)
  | .ceo => governmentAppointed && decide (termYears ≤ 5)
  | .other => decide (termYears ≤ 3)

def section3_3MemberHoldsOver (termExpired replacedOrReappointed : Bool) : Bool :=
  termExpired && !replacedOrReappointed

def section3_3RenewalPermitted (office : CommissionBoardOffice) (previousReappointments : Nat) :
    Bool :=
  decide (office = .ceo ∨ previousReappointments < 3)

def section3_3_1WomenRepresentationComplies (womenMembers membersSitting : Nat) : Bool :=
  decide (0 < membersSitting ∧ womenMembers ≤ membersSitting ∧
    2 * membersSitting ≤ 5 * womenMembers)

def section3_3_2AgeRepresentationComplies (agesAtAppointment : List Nat) : Bool :=
  agesAtAppointment.any (fun age => decide (age ≤ 35))

def section3_3_3DiversityRepresentationComplies
    (atLeastOneMemberGovernmentConsidersRepresentativeOfQuebecDiversity : Bool) : Bool :=
  atLeastOneMemberGovernmentConsidersRepresentativeOfQuebecDiversity

def section3_4VacancyAppointmentComplies (followedPrescribedModeForVacantOffice : Bool) : Bool :=
  followedPrescribedModeForVacantOffice

def section3_5ChairReplacementPermitted
    (chairAbsentOrUnable boardDesignatedChairOfSection3_13Committee : Bool) : Bool :=
  chairAbsentOrUnable && boardDesignatedChairOfSection3_13Committee

def section3_5DesignatedChairReplacementHasSamePowersAndDuties (actingAsChairReplacement : Bool) :
    Bool :=
  actingAsChairReplacement

def section3_5OtherMemberInterimReplacementPermitted
    (nonChairMemberUnable governmentAppointedByPrescribedMode meetsGovernmentConditions : Bool) :
    Bool :=
  nonChairMemberUnable && governmentAppointedByPrescribedMode && meetsGovernmentConditions

def section3_6CEOResponsibilitiesComply
    (carriesOutBoardDecisions administersAndManagesWithinRegulationsAndGuidelines servesFullTime :
      Bool) : Bool :=
  carriesOutBoardDecisions && administersAndManagesWithinRegulationsAndGuidelines && servesFullTime

def section3_7GovernmentDeterminesCEOSalaryAndTerms : Bool := true

def section3_7NonCEORemunerationPermitted (withinCasesConditionsAndExtentDeterminedByGovernment :
    Bool) : Bool :=
  withinCasesConditionsAndExtentDeterminedByGovernment

def section3_7NonCEOExpenseReimbursement
    (incurredInPerformanceOfDuties withinGovernmentConditionsAndExtent : Bool) : Bool :=
  incurredInPerformanceOfDuties && withinGovernmentConditionsAndExtent

def section3_7CommissionPaysAmountsRequired : Bool := true

def section3_8CEOForfeitureApplies
    (directOrIndirectConflictingInterest inheritedOrGift promptlyRenouncedOrDisposed : Bool) : Bool :=
  directOrIndirectConflictingInterest && !(inheritedOrGift && promptlyRenouncedOrDisposed)

def section3_8NonCEOConflictComplies (office : CommissionBoardOffice)
    (conflictingInterest wroteToChair wroteToMinisterAndSection3_5Designee
      undertakingMatterDebated abstainedFromSittingDiscussionAndDecision : Bool) : Bool :=
  !conflictingInterest ||
    ((if office = .chair then wroteToMinisterAndSection3_5Designee else wroteToChair) &&
      (!undertakingMatterDebated || abstainedFromSittingDiscussionAndDecision))

def section3_8_1DualBoardMembershipProhibited
    (managesAssociationListedInSection1AThroughC_2 memberOfConstructionCommissionBoard
      memberOfLabourStandardsPayEquityAndHealthSafetyCommissionBoard : Bool) : Bool :=
  managesAssociationListedInSection1AThroughC_2 && memberOfConstructionCommissionBoard &&
    memberOfLabourStandardsPayEquityAndHealthSafetyCommissionBoard

def section3_9Quorum (appointedMembers appointedMembersPresent : Nat) (chairOrCEOPresent : Bool) :
    Bool :=
  chairOrCEOPresent &&
    decide (appointedMembersPresent ≤ appointedMembers ∧ appointedMembers < 2 * appointedMembersPresent)

def section3_9ChairMayVote (tieVote : Bool) : Bool :=
  tieVote

def section3_9_0_1DeputyMinisterOrDelegateParticipates : Bool := true

def section3_9_0_1DeputyMinisterOrDelegateMayVote : Bool := false

def section3_9_1RepresentationFailureAloneInvalidatesActDocumentOrDecision : Bool := false

end QuebecLaw.ConstructionLabour

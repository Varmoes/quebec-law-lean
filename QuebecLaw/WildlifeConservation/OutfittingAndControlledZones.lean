namespace QuebecLaw.WildlifeConservation.OutfittingAndControlledZones

/-- C-61.1, s. 72. Identification and origin disclosure are required on an authorized request. -/
def originDisclosureRequired (transportsOrPossessesCoveredWildlife officerOrAssistantRequests : Prop) : Prop :=
  transportsOrPossessesCoveredWildlife ∧ officerOrAssistantRequests

/-- C-61.1, s. 73. Government regulation under an enumerated head. -/
def aquacultureRulemakingWithinScope (governmentRegulation authorizedHead : Prop) : Prop :=
  governmentRegulation ∧ authorizedHead

/-- C-61.1, s. 73.1. Authority and collaboration gate for a territorial plan. -/
def territorialPlanAuthority (chapterIVTerritory qualifyingCollaborator : Prop) : Prop :=
  chapterIVTerritory ∧ qualifyingCollaborator

/-- C-61.1, s. 74. Ministerial inspection power at a reasonable time. -/
def premisesInspectionAvailable (ministerOrdered coveredPremises reasonableTime : Prop) : Prop :=
  ministerOrdered ∧ coveredPremises ∧ reasonableTime

/-- C-61.1, s. 75. Licence holder subject to a valid order. -/
def licensedPremisesOrderDuty (coveredLicensee validMinisterialOrder : Prop) : Prop :=
  coveredLicensee ∧ validMinisterialOrder

/-- C-61.1, s. 76. Authority to arrange compliance at the offender’s expense after refusal. -/
def ministerMayArrangeComplianceAtExpense (requiredMeasure refusedWithinPrescribedTime : Prop) : Prop :=
  requiredMeasure ∧ refusedWithinPrescribedTime

/-- C-61.1, s. 77. Ministerial establishment and operation power. -/
def researchEstablishmentWithinAuthority (establishmentForKeepingAnimalsOrFish : Prop) : Prop :=
  establishmentForKeepingAnimalsOrFish

/-- C-61.1, s. 78. Ministerial agreement for management or development. -/
def establishmentAgreementAvailable (withinSection77 agreementForManagementOrDevelopment : Prop) : Prop :=
  withinSection77 ∧ agreementForManagementOrDevelopment

/-- C-61.1, s. 78.1. Definition by payment, lodging, services or equipment and recreational purpose. -/
def outfittingOperation (forPayment suppliesLodging suppliesServicesOrEquipment recreationalActivity : Prop) : Prop :=
  forPayment ∧ suppliesLodging ∧ suppliesServicesOrEquipment ∧ recreationalActivity

/-- C-61.1, s. 78.2. Territorial service restriction with transport exception. -/
def outfittingTerritorialBar (licensedOutfitter serviceOutsideLicensedTerritory relatedService transportService : Prop) : Prop :=
  licensedOutfitter ∧ serviceOutsideLicensedTerritory ∧ relatedService ∧ ¬ transportService

/-- C-61.1, s. 78.5. Use of protected designation requires a recognized licence. -/
def outfitterDesignationProhibited (coveredDesignation holdsRecognizedLicence : Prop) : Prop :=
  coveredDesignation ∧ ¬ holdsRecognizedLicence

/-- C-61.1, s. 78.6. Ministerial regulation limited to operative heads. -/
def outfitterRulemakingWithinScope (ministerRegulation coversOperativeHead : Prop) : Prop :=
  ministerRegulation ∧ coversOperativeHead

/-- C-61.1, s. 78.7. Regulatory designation and enforcement functions. -/
def outfitterEnforcementDesignationAvailable (governmentRegulation concernsOutfittingEnforcement : Prop) : Prop :=
  governmentRegulation ∧ concernsOutfittingEnforcement

/-- C-61.1, s. 79. Indemnity gate for injured licence holder or successors. -/
def licenceHolderAccidentIndemnityGate (qualifyingLicence qualifyingRecreationalAccidentInQuebec injuryOrDeath : Prop) : Prop :=
  qualifyingLicence ∧ qualifyingRecreationalAccidentInQuebec ∧ injuryOrDeath

/-- C-61.1, s. 80. Statutory subrogation on third-party fault. -/
def ministerSubrogated (paidSection79Indemnity thirdPartyFault : Prop) : Prop :=
  paidSection79Indemnity ∧ thirdPartyFault

/-- C-61.1, s. 81. Ministerial contribution gate for eligible third-party damages. -/
def thirdPartyDamagesContributionGate (liableHunterOrTrapper directRecreationalAccidentInQuebec damagesExceedInsurersObligation : Prop) : Prop :=
  liableHunterOrTrapper ∧ directRecreationalAccidentInQuebec ∧ damagesExceedInsurersObligation

/-- C-61.1, s. 82. Notice prerequisite to payment of third-party damages. -/
def thirdPartyDamagesNoticeGate (writtenNoticeGivenForthwith givenByCoveredPerson : Prop) : Prop :=
  writtenNoticeGivenForthwith ∧ givenByCoveredPerson

/-- C-61.1, s. 83. Government regulation for administering the indemnity division. -/
def indemnityRegulationWithinScope (governmentRegulation concernsAdministrationOfDivision : Prop) : Prop :=
  governmentRegulation ∧ concernsAdministrationOfDivision

/-- C-61.1, s. 84. Indemnities drawn from the Consolidated Revenue Fund. -/
def indemnitiesPaidFromConsolidatedRevenue (paidUnderThisDivision : Prop) : Prop :=
  paidUnderThisDivision

/-- C-61.1, s. 84.1. Ordinary wildlife zone or listed statutory territory. -/
def areaDelimitationWithinAuthority (qualifyingWildlifeArea statutoryPurposeTerritory : Prop) : Prop :=
  qualifyingWildlifeArea ∨ statutoryPurposeTerritory

/-- C-61.1, s. 84.2. Consultation prerequisite to delimiting aquaculture areas. -/
def aquacultureAreaAuthority (agricultureFisheriesAndFoodMinisterConsulted : Prop) : Prop :=
  agricultureFisheriesAndFoodMinisterConsulted

/-- C-61.1, s. 84.3. Gazette publication with plan and later date if specified. -/
def delimitationOrderEffective (publishedWithPlan specifiedLaterDateReached : Prop) : Prop :=
  publishedWithPlan ∧ specifiedLaterDateReached

/-- C-61.1, s. 85. State-land order, accompanying plan and effective date. -/
def stateLandAreaOrderEffective (coveredStateLandPurpose gazettePublicationWithPlan specifiedLaterDateReached : Prop) : Prop :=
  coveredStateLandPurpose ∧ gazettePublicationWithPlan ∧ specifiedLaterDateReached

/-- C-61.1, s. 86. Two territorial routes for exclusive leases. -/
def exclusiveLeaseWithinAuthority (section85Land coveredTrappingLeaseInControlledZoneOrSanctuary : Prop) : Prop :=
  section85Land ∨ coveredTrappingLeaseInControlledZoneOrSanctuary

/-- C-61.1, s. 86.1. Tender selection and first-refusal safeguard. -/
def exclusiveLeaseTenderGate (callForTenders mostAdvantageousBid firstRefusalSatisfied : Prop) : Prop :=
  callForTenders ∧ mostAdvantageousBid ∧ firstRefusalSatisfied

/-- C-61.1, s. 86.2. Revocation where the exclusive lease goes to another person. -/
def outfitterLicenceRevocationGrounds (originallyWithoutExclusiveLease newlyDelimitedCoveredLand exclusiveLeaseGrantedToAnother : Prop) : Prop :=
  originallyWithoutExclusiveLease ∧ newlyDelimitedCoveredLand ∧ exclusiveLeaseGrantedToAnother

/-- C-61.1, s. 88. Written authorization for improvements on assigned land. -/
def exclusiveLesseeBuildingAuthority (exclusiveLessee onAssignedLand ministerWrittenAuthorization coveredPurpose : Prop) : Prop :=
  exclusiveLessee ∧ onAssignedLand ∧ ministerWrittenAuthorization ∧ coveredPurpose

/-- C-61.1, s. 89. Revocation or amendment duty after delimitation changes. -/
def exclusiveLeaseMustBeAdjusted (delimitingInstrumentChanged territoryAffected : Prop) : Prop :=
  delimitingInstrumentChanged ∧ territoryAffected

/-- C-61.1, s. 90. Breach and fraud grounds for discretionary lease restrictions. -/
def exclusiveLeaseDiscretionGrounds (leaseConditionsBreached obtainedByFraudulentDeclaration : Prop) : Prop :=
  leaseConditionsBreached ∨ obtainedByFraudulentDeclaration

/-- C-61.1, s. 90.1. Conviction-based lease action gate and lookback. -/
def priorConvictionLeaseGrounds (coveredPerson coveredOffence withinThreeYears : Prop) : Prop :=
  coveredPerson ∧ coveredOffence ∧ withinThreeYears

/-- C-61.1, s. 91. Loss compensation gate absent a satisfactory replacement. -/
def formerLesseeCompensationGate (section89Revocation nonRenewalOtherThanSection93 mutuallySatisfactoryReplacementLease : Prop) : Prop :=
  (section89Revocation ∨ nonRenewalOtherThanSection93) ∧ ¬ mutuallySatisfactoryReplacementLease

/-- C-61.1, s. 92. Duty after compensation to remove structures or secure occupation authority. -/
def compensatedLesseeMustRemoveOrRegularize (revocationOrAmendmentUnder89 compensatedForDecreaseInValue : Prop) : Prop :=
  revocationOrAmendmentUnder89 ∧ compensatedForDecreaseInValue

/-- C-61.1, s. 93. Successor acquisition duty for buildings and structures. -/
def newLesseeAcquisitionDuty (specifiedRevocationNonrenewalOrOptOut succeedingLessee : Prop) : Prop :=
  specifiedRevocationNonrenewalOrOptOut ∧ succeedingLessee

/-- C-61.1, s. 94. Statutory appraisal on qualifying disagreement. -/
def assessorAppointmentRequired (disagreementOverCoveredRealValue : Prop) : Prop :=
  disagreementOverCoveredRealValue

/-- C-61.1, s. 95. Exception to purchase duty for exclusively trapping leases. -/
def trappingLeasePurchaseException (exclusiveTrappingOnly buildingValueExceedsRegulatoryMax refusesSaleAtRegulatoryMax : Prop) : Prop :=
  exclusiveTrappingOnly ∧ buildingValueExceedsRegulatoryMax ∧ refusesSaleAtRegulatoryMax

/-- C-61.1, s. 96. Exclusive activity requires lessee authorization. -/
def exclusiveActivityProhibited (coveredActivityOnExclusiveLand lesseeAuthorizes : Prop) : Prop :=
  coveredActivityOnExclusiveLand ∧ ¬ lesseeAuthorizes

/-- C-61.1, s. 97. Regulatory authority over enumerated aspects of exclusive leases. -/
def exclusiveLeaseRegulationWithinScope (governmentRegulation coversListedLeaseHead : Prop) : Prop :=
  governmentRegulation ∧ coversListedLeaseHead

/-- C-61.1, s. 104. Public land or privately owned land with agreement. -/
def controlledZoneLandEligible (stateLand privateLand ownerAgrees : Prop) : Prop :=
  stateLand ∨ (privateLand ∧ ownerAgrees)

/-- C-61.1, s. 104.1. Regulatory continuity after transfer without owner agreement. -/
def transferredLandRetainsControlForSpecifiedRules (formerlyStateLand inControlledZone soldOrTransferred : Prop) : Prop :=
  formerlyStateLand ∧ inControlledZone ∧ soldOrTransferred

/-- C-61.1, s. 105. Protected ZEC wording and authorization. -/
def controlledZoneNameProhibited (usesProtectedDesignation ministerWrittenAuthorization : Prop) : Prop :=
  usesProtectedDesignation ∧ ¬ ministerWrittenAuthorization

/-- C-61.1, s. 106. Memorandum, directives and four principles for agency by-laws. -/
def controlledZoneByLawsComply (compliesWithAgreement compliesWithPoliciesAndDirectives equitableAccess citizenParticipation conservation selfFinancing : Prop) : Prop :=
  compliesWithAgreement ∧ compliesWithPoliciesAndDirectives ∧ equitableAccess ∧ citizenParticipation ∧ conservation ∧ selfFinancing

/-- C-61.1, s. 106.0.0.1. Approval notice or elapsed thirty days after submission. -/
def byLawRatificationAvailable (sentToMinister approvalNoticeReceived thirtyDaysElapsed : Prop) : Prop :=
  sentToMinister ∧ (approvalNoticeReceived ∨ thirtyDaysElapsed)

/-- C-61.1, s. 106.0.0.2. Corrective order for serious breach with reasons. -/
def controlledZoneCorrectiveOrderGrounds (ministerFindsSeriousBreach reasonsStated : Prop) : Prop :=
  ministerFindsSeriousBreach ∧ reasonsStated

/-- C-61.1, s. 106.0.0.3. Unremedied breach, prior observations and ninety-day cap. -/
def provisionalAdministrationWithinPower (days : Nat) (failedToRemedy opportunityForObservations : Prop) : Prop :=
  failedToRemedy ∧ opportunityForObservations ∧ days ≤ 90

/-- C-61.1, s. 106.0.0.4. Suspension of board powers and transfer to designated administrator. -/
def provisionalAdministratorExercisesBoardPowers (agencyUnderProvisionalAdministration : Prop) : Prop :=
  agencyUnderProvisionalAdministration

end QuebecLaw.WildlifeConservation.OutfittingAndControlledZones

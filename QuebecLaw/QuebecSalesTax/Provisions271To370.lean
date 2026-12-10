namespace QuebecLaw.QuebecSalesTax.Provisions271To370

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- T-0.1, s. 75.3. Ordinary qualifying foreign-bank supply window. -/
def foreignBankOrdinarySupplyPeriod (supplyDate : Nat) : Prop :=
  19990627 < supplyDate ∧ supplyDate < 20080622

/-- T-0.1, s. 75.4. Deems each property and service a separate supply on qualifying joint election. -/
def foreignBankSeparateSupplyDeeming (qualifyingSupply validJointElection : Prop) : Prop :=
  qualifyingSupply ∧ validJointElection

/-- T-0.1, s. 75.5. Nonpayment rule for eligible components of a qualifying elected supply. -/
def electedForeignBankTaxRelief (validForeignBankElection taxableException : Prop) : Prop :=
  validForeignBankElection ∧ ¬ taxableException

/-- T-0.1, s. 75.6. Threshold for substituting supplier history in basic tax content. -/
def foreignBankBasicTaxCarryover (validElection immediatelyPriorSupplierCapitalProperty noTaxUnder75_5 : Prop) : Prop :=
  validElection ∧ immediatelyPriorSupplierCapitalProperty ∧ noTaxUnder75_5

/-- T-0.1, s. 75.7. Net deduction calculation for qualifying pre-November 17, 2005 paid tax. -/
def earlyElectionDeductibleAmount (taxPaid recoverableAmounts : Int) : Int :=
  taxPaid - recoverableAmounts

/-- T-0.1, s. 75.8. Later date from which special four-year reassessment period runs. -/
def specialReassessmentBaseDate (electionFiled supplyMade : Nat) : Nat :=
  max electionFiled supplyMade

/-- T-0.1, s. 75.9. Three necessary conditions for valid foreign-bank election. -/
def foreignBankElectionValidity (prescribedFormTimely withinOneYearFromFirstElectedSupply no75_1Election : Prop) : Prop :=
  prescribedFormTimely ∧ withinOneYearFromFirstElectedSupply ∧ no75_1Election

/-- T-0.1, s. 76. Qualifying merger or amalgamation excluding specified purchase or distribution. -/
def newCorporationContinuityGate (qualifyingMergerOrAmalgamation assetPurchaseOrDistribution : Prop) : Prop :=
  qualifyingMergerOrAmalgamation ∧ ¬ assetPurchaseOrDistribution

/-- T-0.1, s. 77. 90% ownership threshold per class immediately before winding-up. -/
def windupOwnershipThreshold (parentShares issuedShares : Nat) : Prop :=
  90 * issuedShares ≤ 100 * parentShares

/-- T-0.1, s. 79.1. Tax relief for qualifying road vehicle succession supply. -/
def successionVehicleTaxRelief (deceasedVehicle registrableByRecipient successionSupplyUnderWillLawOrMarriage : Prop) : Prop :=
  deceasedVehicle ∧ registrableByRecipient ∧ successionSupplyUnderWillLawOrMarriage

/-- T-0.1, s. 80. No-tax election on eligible succession business property transfer. -/
def successionBusinessPropertyElection (businessPropertyAtDeath qualifyingRegistrantBeneficiary commercialUse jointElection : Prop) : Prop :=
  businessPropertyAtDeath ∧ qualifyingRegistrantBeneficiary ∧ commercialUse ∧ jointElection

/-- T-0.1, s. 80.1. Road vehicle tax relief for related gift or marriage-rights settlement. -/
def relatedVehicleGiftOrSettlement (vehicleMustBeRegistered relatedIndividualsGift interIndividualMarriageSettlement : Prop) : Prop :=
  vehicleMustBeRegistered ∧ (relatedIndividualsGift ∨ interIndividualMarriageSettlement)

/-- T-0.1, s. 80.1.2. No tax on qualifying intercorporate used vehicle sale tied to statutory transfer. -/
def statutoryCorporateVehicleTransfer (usedRoadVehicle soldBetweenTwoNonBusinessCorporations transferUnderLaw : Prop) : Prop :=
  usedRoadVehicle ∧ soldBetweenTwoNonBusinessCorporations ∧ transferUnderLaw

/-- T-0.1, s. 80.3. Tax relief on eligible convention site rental to nonresident. -/
def nonresidentConventionImmovableRelief (conferenceSponsor eligibleLeaseLikeSupply nonQuebecResident exclusivePromotionAtConvention : Prop) : Prop :=
  conferenceSponsor ∧ eligibleLeaseLikeSupply ∧ nonQuebecResident ∧ exclusivePromotionAtConvention

/-- T-0.1, s. 81. Identifies federal Schedule VII section 1 category for section 17(4)(2). -/
def federalScheduleGoodsCategory (goodReferredToScheduleVIISection1 : Prop) : Prop :=
  goodReferredToScheduleVIISection1

/-- T-0.1, s. 82. Earlier of payment or due date for ordinary taxable supply. -/
def ordinaryTaxPayableDate (paidDate dueDate : Nat) : Nat :=
  min paidDate dueDate

/-- T-0.1, s. 82.1. Section 20.1 supply tax payable when supply made. -/
def specialSupplyTaxPayableDate (supplyDate : Nat) : Nat :=
  supplyDate

/-- T-0.1, s. 82.2. Covered retail motor vehicle tax payable on registration. -/
def retailVehicleTaxPayableDate (registrationDate : Nat) : Nat :=
  registrationDate

/-- T-0.1, s. 83. Earliest applicable invoice or contractual due date when all dates supplied. -/
def ordinaryConsiderationDueDate (invoiceIssue invoiceDate noUndueDelay writtenAgreementDue : Nat) : Nat :=
  min (min invoiceIssue invoiceDate) (min noUndueDelay writtenAgreementDue)

/-- T-0.1, s. 84. Non-monetary consideration deemed paid or to be paid as applicable. -/
def nonmonetaryConsiderationDeemedPayment (nonMonetaryConsiderationGivenOrRequired : Prop) : Prop :=
  nonMonetaryConsiderationGivenOrRequired

/-- T-0.1, s. 85. Apply earlier of pay and due dates separately per instalment. -/
def taxPayableDateByInstalment (partPaidDate partDueDate : Nat) : Nat :=
  min partPaidDate partDueDate

/-- T-0.1, s. 86. Tax on outstanding part due at end of next month after qualifying event. -/
def monthFollowingPaymentBackstop (taxableSupply statutoryDeliveryOrCompletionEvent unpaidNotYetDueAtBackstop : Prop) : Prop :=
  taxableSupply ∧ statutoryDeliveryOrCompletionEvent ∧ unpaidNotYetDueAtBackstop

/-- T-0.1, s. 87. Continuous property delivery exception to section 86. -/
def continuousConduitSupplyException (continuousConduitDelivery regularOrPeriodicInvoicing : Prop) : Prop :=
  continuousConduitDelivery ∧ regularOrPeriodicInvoicing

/-- T-0.1, s. 88. Earlier of transfer of ownership or possession on ordinary immovable sale. -/
def ordinaryImmovableTaxPayableDate (ownershipDate possessionDate : Nat) : Nat :=
  min ownershipDate possessionDate

/-- T-0.1, s. 89. Special tax timing when consideration cannot then be ascertained. -/
def unascertainableAmountDefers (taxDateUnder86Or88 valueNotAscertainable : Prop) : Prop :=
  taxDateUnder86Or88 ∧ valueNotAscertainable

/-- T-0.1, s. 90. Tax on qualifying holdback due at earlier of payment and due date. -/
def constructionHoldbackTaxPayableDate (holdbackPaymentDate holdbackDueDate : Nat) : Nat :=
  min holdbackPaymentDate holdbackDueDate

/-- T-0.1, s. 91. Combination deemed immovable supply for covered timing rules absent dominant element. -/
def combinedSupplyFallbackImmovable (considerationNotSeparated noDominantElement includesImmovable : Prop) : Prop :=
  considerationNotSeparated ∧ noDominantElement ∧ includesImmovable

/-- T-0.1, s. 92. Deposit counts as paid only when applied as consideration. -/
def depositCountsOnApplication (supplierAppliedDepositAsConsideration : Prop) : Prop :=
  supplierAppliedDepositAsConsideration

/-- T-0.1, s. 94. Non-builder home sale exemption subject to credit and repurchase exceptions. -/
def nonBuilderResidentialSaleExemption (residentialComplexSale nonBuilder inputRefundClaimed relatedRepurchaseException : Prop) : Prop :=
  residentialComplexSale ∧ nonBuilder ∧ ¬ inputRefundClaimed ∧ ¬ relatedRepurchaseException

/-- T-0.1, s. 95. Individual-builder sale exemption based on qualifying residence. -/
def individualBuilderHomeSaleGate (individualBuilder qualifyingPersonalOccupation excludedCircumstances : Prop) : Prop :=
  individualBuilder ∧ qualifyingPersonalOccupation ∧ ¬ excludedCircumstances

/-- T-0.1, s. 96. Deemed receipt branch of builder single-unit sale exemption. -/
def singleUnitBuilderDeemedSaleGate (builder eligibleSingleUnitOrCoownershipSale qualifyingDeemedReceipt : Prop) : Prop :=
  builder ∧ eligibleSingleUnitOrCoownershipSale ∧ qualifyingDeemedReceipt

/-- T-0.1, s. 97. Deemed supply route for builder sale of multiple-unit complex. -/
def multipleUnitBuilderDeemedSaleGate (builderOfComplexOrAddition eligibleMultiunitSale qualifyingDeemedReceipt : Prop) : Prop :=
  builderOfComplexOrAddition ∧ eligibleMultiunitSale ∧ qualifyingDeemedReceipt

/-- T-0.1, s. 97.1. Specified classifications apply around earlier ownership/possession event. -/
def buildingPartSaleTimingGate (statutoryConditionsImmediatelyBefore statutoryConditionsImmediatelyAfter : Prop) : Prop :=
  statutoryConditionsImmediatelyBefore ∧ statutoryConditionsImmediatelyAfter

/-- T-0.1, s. 97.2. Qualifying residential land tax exemption threshold at transfer. -/
def residentialLandSaleTimingGate (residentialComplexLand coveredSale qualifyingBeforeEarlierTransfer : Prop) : Prop :=
  residentialComplexLand ∧ coveredSale ∧ qualifyingBeforeEarlierTransfer

/-- T-0.1, s. 97.3. Prior exempt or deemed supply limb of trailer park sale exemption. -/
def trailerParkPriorSupplyGate (priorExemptSupply qualifyingDeemedSupply : Prop) : Prop :=
  priorExemptSupply ∨ qualifyingDeemedSupply

/-- T-0.1, s. 98. Ordinary continuous residential occupancy exemption with one-month minimum. -/
def ordinaryResidentialUseExemption (residentialLeaseLikeSupply residentialPurpose sameOccupantOneMonth : Prop) : Prop :=
  residentialLeaseLikeSupply ∧ residentialPurpose ∧ sameOccupantOneMonth

/-- T-0.1, s. 99. Property and supply type thresholds for residential subletting exemption. -/
def residentialSublettingThreshold (eligibleProperty leaseLicenceOrSimilar : Prop) : Prop :=
  eligibleProperty ∧ leaseLicenceOrSimilar

/-- T-0.1, s. 99.0.1. Threshold property and lease classification. -/
def residentialComplexLeaseThreshold (residentialComplexOrExpectedPart leaseLicenceOrSimilar : Prop) : Prop :=
  residentialComplexOrExpectedPart ∧ leaseLicenceOrSimilar

/-- T-0.1, s. 99.1. Meal exemption for qualifying residential lessor’s supply to occupant. -/
def mealsWithResidentialOccupancyGate (supplierMakes98_1Supply mealsToOccupant qualifyingMealLocation : Prop) : Prop :=
  supplierMakes98_1Supply ∧ mealsToOccupant ∧ qualifyingMealLocation

/-- T-0.1, s. 100. Minimum one-month occupation for qualifying residential land or trailer site arrangements. -/
def residentialSiteLeaseThreshold (eligibleRecipient consistentResidentialUse : Prop) (continuousMonths : Nat) : Prop :=
  eligibleRecipient ∧ consistentResidentialUse ∧ 1 ≤ continuousMonths

/-- T-0.1, s. 101. Parking sale associated with eligible residential co-ownership sale. -/
def condominiumParkingCompanionSale (spaceSubjectToRegisteredCoownership coveredCompanionSaleSameTimeOrSupply : Prop) : Prop :=
  spaceSubjectToRegisteredCoownership ∧ coveredCompanionSaleSameTimeOrSupply

/-- T-0.1, s. 101.1. One-month minimum for qualifying parking letting exemption. -/
def parkingOccupancyPeriod (months : Nat) : Prop :=
  1 ≤ months

/-- T-0.1, s. 101.1.1. Decedent is settlor for section 102 purposes. -/
def testamentaryTrustSettlorDeeming (trustConstitutedOnDeathOfIndividual : Prop) : Prop :=
  trustConstitutedOnDeathOfIndividual

/-- T-0.1, s. 102. General exemption subject to statutory exceptions. -/
def individualOrTrustImmovableSaleExemption (individualOrPersonalTrust saleOfImmovable statutoryException : Prop) : Prop :=
  individualOrPersonalTrust ∧ saleOfImmovable ∧ ¬ statutoryException

/-- T-0.1, s. 103. Threshold for family farmland sale exemption. -/
def farmFamilySaleThreshold (individualSeller individualRelatedOrFormerSpouseBuyer formerlyUsedInFarmingBusiness : Prop) : Prop :=
  individualSeller ∧ individualRelatedOrFormerSpouseBuyer ∧ formerlyUsedInFarmingBusiness

/-- T-0.1, s. 104. Threshold for deemed farmland supply exemption. -/
def deemedFarmlandSupplyThreshold (individual deemedSupplyUnder221Or261 formerlyUsedInFarmingBusiness : Prop) : Prop :=
  individual ∧ deemedSupplyUnder221Or261 ∧ formerlyUsedInFarmingBusiness

/-- T-0.1, s. 105. Supplier and recipient gates for farmland sale. -/
def entityFarmlandSupplyThreshold (partnershipTrustOrCorporation eligibleIndividualRelatedOrFormerSpouseRecipient : Prop) : Prop :=
  partnershipTrustOrCorporation ∧ eligibleIndividualRelatedOrFormerSpouseRecipient

/-- T-0.1, s. 106. Syndicate and residential unit occupant threshold. -/
def coownershipSupplyThreshold (corporationOrSyndicateEstablishedByRegisteredDeclaration ownerOrLesseeOfCoveredResidentialUnit : Prop) : Prop :=
  corporationOrSyndicateEstablishedByRegisteredDeclaration ∧ ownerOrLesseeOfCoveredResidentialUnit

/-- T-0.1, s. 106.1. Housing cooperative and qualifying occupancy link. -/
def cooperativeHousingSupplyThreshold (cooperativeHousingCorporation occupancyRightThroughShareOrLease : Prop) : Prop :=
  cooperativeHousingCorporation ∧ occupancyRightThroughShareOrLease

/-- T-0.1, s. 106.2. One-month floating home mooring or wharf exemption gate. -/
def floatingHomeMooringGate (eligibleFloatingHomeOccupant forUseAndEnjoyment : Prop) (months : Nat) : Prop :=
  eligibleFloatingHomeOccupant ∧ forUseAndEnjoyment ∧ 1 ≤ months

/-- T-0.1, s. 106.3. Exemption for consumer use rights to shared residential laundry machines. -/
def commonLaundryRightExemption (consumer residentialCommonArea washerOrDryerUseRight : Prop) : Prop :=
  consumer ∧ residentialCommonArea ∧ washerOrDryerUseRight

/-- T-0.1, s. 106.4. Exempt common-area laundry letting used for covered machine supplies. -/
def commonLaundryAreaArrangement (leaseLicenceOrSimilar commonAreaLaundry recipientMakes106_3Supplies : Prop) : Prop :=
  leaseLicenceOrSimilar ∧ commonAreaLaundry ∧ recipientMakes106_3Supplies

/-- T-0.1, s. 107. Referenced self-supply sections deemed always in force for listed exemptions. -/
def deemedHistoricResidentialSupplyRules (appliesFor96_97_97_2Or97_3 : Prop) : Prop :=
  appliesFor96_97_97_2Or97_3

/-- T-0.1, s. 108. Cosmetic supply definition for health care division. -/
def cosmeticServiceClassification (cosmeticPurpose medicalOrReconstructive : Prop) : Prop :=
  cosmeticPurpose ∧ ¬ medicalOrReconstructive

/-- T-0.1, s. 108.1. Deemed exclusion for cosmetic supplies outside section 116 exception. -/
def cosmeticExcludedFromDivision (cosmeticOrRelatedNonMedical exceptedSection116 : Prop) : Prop :=
  cosmeticOrRelatedNonMedical ∧ ¬ exceptedSection116

/-- T-0.1, s. 108.2. Excludes nonqualifying health care outside listed sections. -/
def nonqualifyingHealthCareExcluded (qualifyingHealthCare exceptedSection : Prop) : Prop :=
  ¬ qualifyingHealthCare ∧ ¬ exceptedSection

/-- T-0.1, s. 109. Exemption for institutional care rendered to patient or resident by operator. -/
def institutionalHealthCareExemption (institutionOperator institutionalHealthCare toPatientOrResident : Prop) : Prop :=
  institutionOperator ∧ institutionalHealthCare ∧ toPatientOrResident

/-- T-0.1, s. 110. Exempts qualifying medical equipment or supplies lease. -/
def orderedMedicalEquipmentLeaseExemption (institutionOperator leaseMedicalEquipmentOrSupplies consumer writtenMedicalOrder : Prop) : Prop :=
  institutionOperator ∧ leaseMedicalEquipmentOrSupplies ∧ consumer ∧ writtenMedicalOrder

/-- T-0.1, s. 111. Ambulance service exemption with covered air ambulance exclusion. -/
def ambulanceSupplyExemption (ambulanceBusiness ambulanceService airAmbulanceUnder197_1 : Prop) : Prop :=
  ambulanceBusiness ∧ ambulanceService ∧ ¬ airAmbulanceUnder197_1

/-- T-0.1, s. 112. Medical practitioner’s health care rendered to individual exempt. -/
def practitionerMedicalServiceExemption (medicalPractitioner serviceIsCoveredHealthCare renderedToIndividual : Prop) : Prop :=
  medicalPractitioner ∧ serviceIsCoveredHealthCare ∧ renderedToIndividual

/-- T-0.1, s. 113. Nursing service exemption for professional patient relationship. -/
def nursingServiceExemption (nurseOrNursingAssistant renderedToIndividual nursePatientRelationship : Prop) : Prop :=
  nurseOrNursingAssistant ∧ renderedToIndividual ∧ nursePatientRelationship

/-- T-0.1, s. 114. Listed practitioner services rendered to individual. -/
def listedPractitionerServiceGate (listedService practitionerOfService renderedToIndividual : Prop) : Prop :=
  listedService ∧ practitionerOfService ∧ renderedToIndividual

/-- T-0.1, s. 114.1. Dietetic services exemption for statutory recipients or delivery. -/
def dieteticExemptionGate (renderedByPractitioner renderedToIndividual publicSectorBody institutionalBranch : Prop) : Prop :=
  renderedByPractitioner ∧ (renderedToIndividual ∨ publicSectorBody ∨ institutionalBranch)

/-- T-0.1, s. 114.2. Social work exemption requires a professional relationship, covered support purpose and Québec practice credential. -/
def socialWorkExemptionGate (socialWorkPractice individualProfessionalClientRelationship coveredSupportPurpose licensedOrCertifiedInQuebec : Prop) : Prop :=
  socialWorkPractice ∧ individualProfessionalClientRelationship ∧ coveredSupportPurpose ∧ licensedOrCertifiedInQuebec

/-- T-0.1, s. 114.3. Professional pharmacy exemption outside section 174(3), with patient relationship and health purpose. -/
def pharmacyProfessionalServiceGate (pharmacyPractice notSection174Para3 pharmacistPatientRelationship coveredHealthPurpose entitledToPractiseInListedJurisdiction : Prop) : Prop :=
  pharmacyPractice ∧ notSection174Para3 ∧ pharmacistPatientRelationship ∧ coveredHealthPurpose ∧ entitledToPractiseInListedJurisdiction

/-- T-0.1, s. 114.4. Exemption for two or more supplied independently eligible services with substantially all consideration attributable. -/
def combinedHealthServiceExemption (renderedInSupply independentlyCovered considerationSubstantiallyAttributable : Prop) (coveredServiceCount : Nat) : Prop :=
  2 ≤ coveredServiceCount ∧ renderedInSupply ∧ independentlyCovered ∧ considerationSubstantiallyAttributable

/-- T-0.1, s. 115. Dental hygienist service exemption. -/
def dentalHygienistExemption (dentalHygienistService : Prop) : Prop :=
  dentalHygienistService

/-- T-0.1, s. 116. Exemption to extent of qualifying public reimbursement, excluding zero-rated supply. -/
def publicHealthReimbursementExemption (zeroRated coveredPublicHealthPayment : Prop) : Prop :=
  ¬ zeroRated ∧ coveredPublicHealthPayment

/-- T-0.1, s. 117. Exemption for prescribed care delivered on authorized order. -/
def prescribedOrderedHealthServiceExemption (toIndividual prescribedHealthService qualifyingOrder : Prop) : Prop :=
  toIndividual ∧ prescribedHealthService ∧ qualifyingOrder

/-- T-0.1, s. 118. Regular institutional meal supply on qualifying contract exempt. -/
def institutionalMealContractExemption (foodBeveragesOrCatering toInstitutionOperator regularMealsContractForPatientsOrResidents : Prop) : Prop :=
  foodBeveragesOrCatering ∧ toInstitutionOperator ∧ regularMealsContractForPatientsOrResidents

/-- T-0.1, s. 119.1. Government-supplied residential home care exemption branch. -/
def governmentHomeCareBranch (homeCareAtIndividualResidence supplierGovernment : Prop) : Prop :=
  homeCareAtIndividualResidence ∧ supplierGovernment

/-- T-0.1, s. 119.2. Threshold for disability training and design exemption. -/
def specialTrainingScope (trainingOrPlan speciallyDesignedForDisorderOrDisability excludedSupply : Prop) : Prop :=
  trainingOrPlan ∧ speciallyDesignedForDisorderOrDisability ∧ ¬ excludedSupply

/-- T-0.1, s. 120. School student definition based on eligible enrollment. -/
def elementarySecondaryStudentClassification (elementaryEducationBySchoolAuthority secondaryEducationBySchoolAuthority otherEnumeratedStudy : Prop) : Prop :=
  elementaryEducationBySchoolAuthority ∨ secondaryEducationBySchoolAuthority ∨ otherEnumeratedStudy

/-- T-0.1, s. 121. School authority’s elementary or secondary education exemption. -/
def schoolEducationalServicesExemption (supplierSchoolAuthority educationPrimarilyForElementarySecondaryStudents : Prop) : Prop :=
  supplierSchoolAuthority ∧ educationPrimarilyForElementarySecondaryStudents

/-- T-0.1, s. 122. School authority supply in an authorized extracurricular activity. -/
def schoolExtracurricularSupplyExemption (schoolAuthority specifiedSupply primarilyToElementarySecondaryStudents authorizedSchoolActivity : Prop) : Prop :=
  schoolAuthority ∧ specifiedSupply ∧ primarilyToElementarySecondaryStudents ∧ authorizedSchoolActivity

/-- T-0.1, s. 123. Services performed by student or instructor in program exempt. -/
def schoolProgramStudentServiceExemption (schoolAuthority studentOrInstructorPerformed duringStudentProgram : Prop) : Prop :=
  schoolAuthority ∧ studentOrInstructorPerformed ∧ duringStudentProgram

/-- T-0.1, s. 124. Exempts covered school transport supplied to non-school authority. -/
def schoolStudentTransportExemption (supplierSchoolAuthority recipientSchoolAuthority qualifyingStudentTransport : Prop) : Prop :=
  supplierSchoolAuthority ∧ ¬ recipientSchoolAuthority ∧ qualifyingStudentTransport

/-- T-0.1, s. 125. Exempts professional accreditation education and related examination/certificate absent election. -/
def accreditationEducationalSupplyExemption (eligibleSupplier accreditationEducationExamOrCertificate supplierElection : Prop) : Prop :=
  eligibleSupplier ∧ accreditationEducationExamOrCertificate ∧ ¬ supplierElection

/-- T-0.1, s. 126. Exemption for coursework or examination toward diploma credit. -/
def diplomaCreditEducationExemption (schoolCollegeOrUniversity educationOrExam diplomaCreditAvailable : Prop) : Prop :=
  schoolCollegeOrUniversity ∧ educationOrExam ∧ diplomaCreditAvailable

/-- T-0.1, s. 126.1. Required ancillary service or membership exempt. -/
def requiredAncillaryStudentSupplyExemption (serviceOrMembership considerationRequiredBecauseOf126Supply : Prop) : Prop :=
  serviceOrMembership ∧ considerationRequiredBecauseOf126Supply

/-- T-0.1, s. 127. Vocational certification education/exam exemption absent supplier election. -/
def vocationalEducationExemption (eligibleSupplier notZeroRated competenceAttestingEducationOrExam supplierElection : Prop) : Prop :=
  eligibleSupplier ∧ notZeroRated ∧ competenceAttestingEducationOrExam ∧ ¬ supplierElection

/-- T-0.1, s. 128. Approved school course, prescribed equivalent or mandatory prerequisite exemption. -/
def schoolCurriculumInstructionExemption (approvedCurriculumOrCredit prescribedEquivalent mandatoryPrerequisite : Prop) : Prop :=
  approvedCurriculumOrCredit ∨ prescribedEquivalent ∨ mandatoryPrerequisite

/-- T-0.1, s. 130. Second-language course and examination exemption threshold. -/
def secondLanguageProgramExemptionGate (englishOrFrenchSecondLanguageProgram instructionOrExam qualifyingSupplier : Prop) : Prop :=
  englishOrFrenchSecondLanguageProgram ∧ instructionOrExam ∧ qualifyingSupplier

/-- T-0.1, s. 131. School food/beverage exemption excluding private events. -/
def schoolCafeteriaExemption (schoolCafeteria primarilySchoolStudents privateEvent : Prop) : Prop :=
  schoolCafeteria ∧ primarilySchoolStudents ∧ ¬ privateEvent

/-- T-0.1, s. 132. Qualifying meal plan requires month and ten weekly meals. -/
def collegeMealPlanExemption (enrolledStudent singleConsiderationOnlyQualifyingMeals : Prop) (months mealsPerWeek : Nat) : Prop :=
  enrolledStudent ∧ singleConsiderationOnlyQualifyingMeals ∧ 1 ≤ months ∧ 10 ≤ mealsPerWeek

/-- T-0.1, s. 133. Qualifying institutional school food contract exemption. -/
def educationInstitutionFoodContractGate (foodBeverageOrCaterer eligibleInstitution contractForEligibleMeals : Prop) : Prop :=
  foodBeverageOrCaterer ∧ eligibleInstitution ∧ contractForEligibleMeals

/-- T-0.1, s. 134. School authority lease of movable property to student exempt. -/
def schoolMovableLeaseExemption (schoolAuthority corporealOrIncorporealMovableLease elementaryOrSecondaryStudent : Prop) : Prop :=
  schoolAuthority ∧ corporealOrIncorporealMovableLease ∧ elementaryOrSecondaryStudent

/-- T-0.1, s. 135. Exempts eligible instruction or exams within approved programs of two or more courses, with recreational exclusion. -/
def approvedMulticourseProgramExemption (coveredInstitution instructionOrExam programReviewedAndApproved primarilyRecreational : Prop) (courseCount : Nat) : Prop :=
  coveredInstitution ∧ instructionOrExam ∧ programReviewedAndApproved ∧ 2 ≤ courseCount ∧ ¬ primarilyRecreational

/-- T-0.1, s. 136. Child-care exemption and linked taxable transport exclusion. -/
def ordinaryChildCareExemption (primarilyCareAndSupervision age14OrUnder normallyUnder24HoursDaily taxableTransportSupervision : Prop) : Prop :=
  primarilyCareAndSupervision ∧ age14OrUnder ∧ normallyUnder24HoursDaily ∧ ¬ taxableTransportSupervision

/-- T-0.1, s. 137. Exempts institutional care, supervision and residence for qualifying people. -/
def institutionalCareResidenceExemption (careSupervisionAndResidence qualifiedPopulation institutionOperatedForPurpose : Prop) : Prop :=
  careSupervisionAndResidence ∧ qualifiedPopulation ∧ institutionOperatedForPurpose

/-- T-0.1, s. 137.1. Exemption threshold for supervision of a person with limited self-care capacity. -/
def limitedCapacityCareThreshold (limitedSelfCareDueToCondition eligibleCareAndSupervision primarilyAtQualifyingLocation : Prop) : Prop :=
  limitedSelfCareDueToCondition ∧ eligibleCareAndSupervision ∧ primarilyAtQualifyingLocation

/-- T-0.1, s. 138. Exempts statutory program legal aid services. -/
def legalAidServiceExemption (professionalLegalAid authorizedQuebecProgram statutoryAdministeringCorporation : Prop) : Prop :=
  professionalLegalAid ∧ authorizedQuebecProgram ∧ statutoryAdministeringCorporation

/-- T-0.1, s. 138.1. Default charity supply exemption subject to listed exceptions. -/
def ordinaryCharitySupplyExemption (charitySupply listedException : Prop) : Prop :=
  charitySupply ∧ ¬ listedException

end QuebecLaw.QuebecSalesTax.Provisions271To370

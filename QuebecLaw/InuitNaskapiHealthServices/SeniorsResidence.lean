namespace QuebecLaw.InuitNaskapiHealthServices.SeniorsResidence

/-- Validate the applicable historical version and facts before applying a rule. -/
def inHistoricalEdition (verifiedHistoricalApplicability scopedRule : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ scopedRule

/-- S-4.2, r. 5.01, s. 1. Accident definition requires realized risk with possible or actual effects. -/
def section1 (riskRealized potentialOrActualHealthOrWellbeingConsequences : Prop) : Prop :=
  riskRealized ∧ potentialOrActualHealthOrWellbeingConsequences

/-- S-4.2, r. 5.01, s. 2. The regulation distinguishes independent and semi-independent residence categories. -/
def section2 (independentServices semiIndependentServices : Prop) : Prop :=
  independentServices ∨ semiIndependentServices

/-- S-4.2, r. 5.01, s. 3. Dual-category residence applies the relevant requirements to each category. -/
def section3 (residenceBothCategories appliesRequirementsToEachCategory : Prop) : Prop :=
  residenceBothCategories → appliesRequirementsToEachCategory

/-- S-4.2, r. 5.01, s. 4. Entire regulation and specified statutory subdivision excluded for fewer than six related persons exclusively. -/
def section4 (residents : Nat) (relatedPersonsOnly : Prop) : Prop :=
  residents < 6 ∧ relatedPersonsOnly

/-- S-4.2, r. 5.01, s. 5. Whole-section exemptions for fewer than six residents. -/
def section5 (residents sectionNumber : Nat) : Prop :=
  residents < 6 ∧ (sectionNumber = 3 ∨ sectionNumber = 14 ∨ sectionNumber = 21 ∨ sectionNumber = 48 ∨ sectionNumber = 55 ∨ sectionNumber = 63 ∨ sectionNumber = 68)

/-- S-4.2, r. 5.01, s. 6. Smaller independent residence exemption gateway for the call system. -/
def section6 (residents roomsOrApartments : Nat) (independentServices : Prop) : Prop :=
  6 ≤ residents ∧ roomsOrApartments < 10 ∧ independentServices

/-- S-4.2, r. 5.01, s. 7. The agency collects and updates prescribed additional registry information. -/
def section7 (agencyCollectsAndUpdatesAdditionalRegisterInformation : Prop) : Prop :=
  agencyCollectsAndUpdatesAdditionalRegisterInformation

/-- S-4.2, r. 5.01, s. 8. Protected Schedule I name requires permanent or temporary certification. -/
def section8 (containsScheduleIProtectedWords holdsEitherCertificate : Prop) : Prop :=
  containsScheduleIProtectedWords → holdsEitherCertificate

/-- S-4.2, r. 5.01, s. 9. Operator responsible for regulation compliance at the residence. -/
def section9 (operatorEnsuresRegulatoryComplianceAtResidence : Prop) : Prop :=
  operatorEnsuresRegulatoryComplianceAtResidence

/-- S-4.2, r. 5.01, s. 10. Additional eligibility conditions for applicants. -/
def section10 (temporaryCertificateApplicant meetsAdditionalEligibilityRequirements : Prop) : Prop :=
  temporaryCertificateApplicant → meetsAdditionalEligibilityRequirements

/-- S-4.2, r. 5.01, s. 11. Application package filed with the agency. -/
def section11 (seeksTemporaryCertificate givesRequiredInformationAndDocumentsToAgency : Prop) : Prop :=
  seeksTemporaryCertificate → givesRequiredInformationAndDocumentsToAgency

/-- S-4.2, r. 5.01, s. 12. Written lease signed before receiving resident. -/
def section12 (receivesResident writtenLeaseSignedInAdvance : Prop) : Prop :=
  receivesResident → writtenLeaseSignedInAdvance

/-- S-4.2, r. 5.01, s. 13. Current liability coverage under Schedule II requirements. -/
def section13 (holdsLiabilityInsurance keepsCoverageCurrent meetsScheduleMinimum : Prop) : Prop :=
  holdsLiabilityInsurance ∧ keepsCoverageCurrent ∧ meetsScheduleMinimum

/-- S-4.2, r. 5.01, s. 14. Each resident must have a call-for-help system when the rule applies. -/
def section14 (appliesToResidence eachResidentHasCallSystemAtAllTimes : Prop) : Prop :=
  appliesToResidence → eachResidentHasCallSystemAtAllTimes

/-- S-4.2, r. 5.01, s. 15. Keep a current fire safety plan. -/
def section15 (establishesFireSafetyPlan keepsPlanCurrent : Prop) : Prop :=
  establishesFireSafetyPlan ∧ keepsPlanCurrent

/-- S-4.2, r. 5.01, s. 16. Secure locked storage requirement for dangerous products. -/
def section16 (dangerousProductsPresent securedUnderLock : Prop) : Prop :=
  dangerousProductsPresent → securedUnderLock

/-- S-4.2, r. 5.01, s. 17. Adopt, publicize and enforce prescribed emergency procedures. -/
def section17 (establishesRequiredProcedures publicizesProcedures enforcesProcedures : Prop) : Prop :=
  establishesRequiredProcedures ∧ publicizesProcedures ∧ enforcesProcedures

/-- S-4.2, r. 5.01, s. 18. Operator must inform staff about the named public health guide. -/
def section18 (staffInformedOfDesignatedGuide : Prop) : Prop :=
  staffInformedOfDesignatedGuide

/-- S-4.2, r. 5.01, s. 19. Staff attest in writing to knowing the required procedures and guide. -/
def section19 (staffWrittenAttestation knowsRequiredProceduresAndGuide : Prop) : Prop :=
  staffWrittenAttestation ∧ knowsRequiredProceduresAndGuide

/-- S-4.2, r. 5.01, s. 20. Regulated activity performed by a professional member in good standing. -/
def section20 (regulatedProfessionalActivity memberInGoodStanding : Prop) : Prop :=
  regulatedProfessionalActivity → memberInGoodStanding

/-- S-4.2, r. 5.01, s. 21. New employees must receive the required onboarding program. -/
def section21 (newEmployee coveredInductionProgramApplied : Prop) : Prop :=
  newEmployee → coveredInductionProgramApplied

/-- S-4.2, r. 5.01, s. 22. Required recognized attestation by the applicable one-year deadline. -/
def section22 (credentialDate requiredOneYearDeadline : Nat) (recognizedAttestation : Prop) : Prop :=
  credentialDate ≤ requiredOneYearDeadline ∧ recognizedAttestation

/-- S-4.2, r. 5.01, s. 23. Recognized diploma or competency proof by the applicable one-year deadline. -/
def section23 (credentialDate requiredOneYearDeadline : Nat) (recognizedDiplomaOrAlternateProof : Prop) : Prop :=
  credentialDate ≤ requiredOneYearDeadline ∧ recognizedDiplomaOrAlternateProof

/-- S-4.2, r. 5.01, s. 24. Applicability of the offence-history restriction for staff and volunteers. -/
def section24 (staffOrVolunteer outstandingChargeOrConviction relevantToDuties : Prop) : Prop :=
  staffOrVolunteer ∧ outstandingChargeOrConviction ∧ relevantToDuties

/-- S-4.2, r. 5.01, s. 25. Prospective staff and volunteers supply declaration before work. -/
def section25 (prospectiveStaffOrVolunteer declarationSuppliedBeforeWork : Prop) : Prop :=
  prospectiveStaffOrVolunteer → declarationSuppliedBeforeWork

/-- S-4.2, r. 5.01, s. 26. Reverification triggered by new charge or conviction. -/
def section26 (staffOrVolunteer newChargeOrConviction recordVerificationRepeated : Prop) : Prop :=
  staffOrVolunteer ∧ newChargeOrConviction → recordVerificationRepeated

/-- S-4.2, r. 5.01, s. 27. Operator promptly informs agency about specified charge or conviction. -/
def section27 (coveredChargeOrConviction promptAgencyNotification : Prop) : Prop :=
  coveredChargeOrConviction → promptAgencyNotification

/-- S-4.2, r. 5.01, s. 28. Declarations and consents retained at the residence. -/
def section28 (retainsRequiredDeclarationsAndConsents atResidence : Prop) : Prop :=
  retainsRequiredDeclarationsAndConsents ∧ atResidence

/-- S-4.2, r. 5.01, s. 29. Outsourcing does not remove the specified regulatory safeguards. -/
def section29 (usesSubcontractorOrThirdParty verifiedComplianceWithRequiredConditions : Prop) : Prop :=
  usesSubcontractorOrThirdParty → verifiedComplianceWithRequiredConditions

/-- S-4.2, r. 5.01, s. 30. Minimum independent-category adult staffing floor of one below 200 units and two otherwise. -/
def section30 (roomsOrApartments : Nat) : Nat :=
  if roomsOrApartments < 200 then 1 else 2

/-- S-4.2, r. 5.01, s. 31. Safeguard duty for residents prone to wandering. -/
def section31 (coveredResidence residentProneToWandering legalSafeguardInPlace : Prop) : Prop :=
  coveredResidence ∧ residentProneToWandering → legalSafeguardInPlace

/-- S-4.2, r. 5.01, s. 32. Limits who can lawfully provide the regulated care. -/
def section32 (coveredRegulatedCare legallyAuthorizedProvider : Prop) : Prop :=
  coveredRegulatedCare → legallyAuthorizedProvider

/-- S-4.2, r. 5.01, s. 33. Semi-independent staffing floor at unit thresholds 100 and 200. -/
def section33 (roomsOrApartments : Nat) : Nat :=
  if roomsOrApartments < 100 then 1 else if roomsOrApartments < 200 then 2 else 3

/-- S-4.2, r. 5.01, s. 34. Additional competency proof for attendants in the covered category. -/
def section34 (attendantInCoveredCategory competencyDocumentMeetsAdditionalRequirement : Prop) : Prop :=
  attendantInCoveredCategory → competencyDocumentMeetsAdditionalRequirement

/-- S-4.2, r. 5.01, s. 35. Enforces residents’ rights to dignity, autonomy and fair treatment. -/
def section35 (treatsWithCourtesyFairnessUnderstanding respectsDignityAutonomyNeeds : Prop) : Prop :=
  treatsWithCourtesyFairnessUnderstanding ∧ respectsDignityAutonomyNeeds

/-- S-4.2, r. 5.01, s. 36. Operator adopts code for the covered personnel. -/
def section36 (adoptsCodeOfConduct coversStaffDirectorsVolunteersAndOtherWorkers : Prop) : Prop :=
  adoptsCodeOfConduct ∧ coversStaffDirectorsVolunteersAndOtherWorkers

/-- S-4.2, r. 5.01, s. 37. Maintain lease-listed services throughout lease term. -/
def section37 (listedLeaseService duringLeaseTerm serviceMaintained : Prop) : Prop :=
  listedLeaseService ∧ duringLeaseTerm → serviceMaintained

/-- S-4.2, r. 5.01, s. 38. Agency receives enterprise-register update declaration. -/
def section38 (registeredOperator filedUpdatingDeclaration sendsDeclarationToAgency : Prop) : Prop :=
  registeredOperator ∧ filedUpdatingDeclaration → sendsDeclarationToAgency

/-- S-4.2, r. 5.01, s. 39. Required service agreement with local authority. -/
def section39 (signsAgreementWithLocalAuthority agreementAddressesHealthAndSocialServices : Prop) : Prop :=
  signsAgreementWithLocalAuthority ∧ agreementAddressesHealthAndSocialServices

/-- S-4.2, r. 5.01, s. 40. At least three years’ retention of covered records after departure. -/
def section40 (yearsRetainedAfterDeparture : Nat) : Prop :=
  3 ≤ yearsRetainedAfterDeparture

/-- S-4.2, r. 5.01, s. 41. Residents may receive visitors at all times. -/
def section41 (residentsMayReceiveVisitorsAtAllTimes : Prop) : Prop :=
  residentsMayReceiveVisitorsAtAllTimes

/-- S-4.2, r. 5.01, s. 42. Access for qualifying professionals and workers. -/
def section42 (residentChosenProfessionalOrCoveredWorker accessAllowed : Prop) : Prop :=
  residentChosenProfessionalOrCoveredWorker → accessAllowed

/-- S-4.2, r. 5.01, s. 43. Individual files with required resident particulars. -/
def section43 (fileForEveryResident includesRequiredParticulars : Prop) : Prop :=
  fileForEveryResident ∧ includesRequiredParticulars

/-- S-4.2, r. 5.01, s. 44. Listed information must be kept separately in resident files for quick consultation. -/
def section44 (informationWithinListedCategories storedSeparatelyForQuickConsultation : Prop) : Prop :=
  informationWithinListedCategories → storedSeparatelyForQuickConsultation

/-- S-4.2, r. 5.01, s. 45. Resident records stored at residence and accessible promptly for lawful purposes. -/
def section45 (recordsKeptAtResidence rapidlyAvailableForAuthorizedAccess : Prop) : Prop :=
  recordsKeptAtResidence ∧ rapidlyAvailableForAuthorizedAccess

/-- S-4.2, r. 5.01, s. 46. Permitted access to personal information constrained by law. -/
def section46 (disclosureOfPersonalInformation legallyPermitted : Prop) : Prop :=
  disclosureOfPersonalInformation → legallyPermitted

/-- S-4.2, r. 5.01, s. 47. Operator informs residents of their statutory complaint right. -/
def section47 (residentsInformedOfComplaintRight : Prop) : Prop :=
  residentsInformedOfComplaintRight

/-- S-4.2, r. 5.01, s. 48. Operator gives prescribed information before signing lease. -/
def section48 (leaseSigned requiredInformationPreviouslyProvided : Prop) : Prop :=
  leaseSigned → requiredInformationPreviouslyProvided

/-- S-4.2, r. 5.01, s. 49. Identify prospective resident needs before lease execution. -/
def section49 (leaseSigned prospectiveResidentNeedsPreviouslyIdentified : Prop) : Prop :=
  leaseSigned → prospectiveResidentNeedsPreviouslyIdentified

/-- S-4.2, r. 5.01, s. 50. Contravention of listed laws must not endanger resident health or safety. -/
def section50 (operatorContravenesEnumeratedLaw therebyEndangersResidents : Prop) : Prop :=
  operatorContravenesEnumeratedLaw ∧ therebyEndangersResidents

/-- S-4.2, r. 5.01, s. 51. Keep specified orders and remedial notices at least three years on-site. -/
def section51 (yearsRetained : Nat) (recordsKeptAtResidence : Prop) : Prop :=
  3 ≤ yearsRetained ∧ recordsKeptAtResidence

/-- S-4.2, r. 5.01, s. 52. Regular housekeeping without compromising residents’ health or safety. -/
def section52 (regularHousekeeping avoidsRiskToResidents : Prop) : Prop :=
  regularHousekeeping ∧ avoidsRiskToResidents

/-- S-4.2, r. 5.01, s. 53. Residence must maintain accessible mobile first-aid kits. -/
def section53 (mobileFirstAidKits maintainedStocked accessibleToStaff : Prop) : Prop :=
  mobileFirstAidKits ∧ maintainedStocked ∧ accessibleToStaff

/-- S-4.2, r. 5.01, s. 54. Operator must not sell medication or make it available to residents. -/
def section54 (operatorSellsOrMakesMedicationAvailable : Prop) : Prop :=
  ¬ operatorSellsOrMakesMedicationAvailable

/-- S-4.2, r. 5.01, s. 55. Register resident incidents and accidents. -/
def section55 (residentIncidentOrAccident entryInRegister : Prop) : Prop :=
  residentIncidentOrAccident → entryInRegister

/-- S-4.2, r. 5.01, s. 56. Prompt written reporting by covered personnel. -/
def section56 (coveredStaffOrProfessional verifiedReportableIncidentOrAccident promptlyReportedInWriting : Prop) : Prop :=
  coveredStaffOrProfessional ∧ verifiedReportableIncidentOrAccident → promptlyReportedInWriting

/-- S-4.2, r. 5.01, s. 57. Register keeper’s prompt notice to operator. -/
def section57 (registerKeeper reportableEvent informsOperatorPromptly : Prop) : Prop :=
  registerKeeper ∧ reportableEvent → informsOperatorPromptly

/-- S-4.2, r. 5.01, s. 58. Accident disclosure to resident and representative where applicable. -/
def section58 (residentAccident disclosureToResidentAndRepresentativeAsApplicable : Prop) : Prop :=
  residentAccident → disclosureToResidentAndRepresentativeAsApplicable

/-- S-4.2, r. 5.01, s. 59. Observations that trigger operator notification obligations. -/
def section59 (observesAbnormalOrPotentiallyHarmfulBehaviour observesLossOfAutonomy : Prop) : Prop :=
  observesAbnormalOrPotentiallyHarmfulBehaviour ∨ observesLossOfAutonomy

/-- S-4.2, r. 5.01, s. 60. Governs operator’s participation in identifying loss of autonomy. -/
def section60 (identifiesLossOfAutonomy compliesWithIdentificationAuthorityRequirements : Prop) : Prop :=
  identifiesLossOfAutonomy → compliesWithIdentificationAuthorityRequirements

/-- S-4.2, r. 5.01, s. 61. Care beyond capacity or safety risk triggers resident protection duties. -/
def section61 (careBeyondCapacity riskToResidentSafeguards : Prop) : Prop :=
  careBeyondCapacity ∨ riskToResidentSafeguards

/-- S-4.2, r. 5.01, s. 62. Meal services must use varied menus consistent with the referenced guide. -/
def section62 (mealService offeredVariedMenus consistentWithApplicableGuide : Prop) : Prop :=
  mealService → offeredVariedMenus ∧ consistentWithApplicableGuide

/-- S-4.2, r. 5.01, s. 63. Residents receive varied organized activities adapted to resident profile. -/
def section63 (offersRecreation variedAndAdaptedToResidents : Prop) : Prop :=
  offersRecreation ∧ variedAndAdaptedToResidents

/-- S-4.2, r. 5.01, s. 64. Staff must be present in numbers sufficient to respond to needs. -/
def section64 (sufficientStaffPresentAtAllTimes : Prop) : Prop :=
  sufficientStaffPresentAtAllTimes

/-- S-4.2, r. 5.01, s. 65. Current individual staff records maintained at residence. -/
def section65 (filesForEachStaffMember keptCurrent keptAtResidence : Prop) : Prop :=
  filesForEachStaffMember ∧ keptCurrent ∧ keptAtResidence

/-- S-4.2, r. 5.01, s. 66. Admission prohibition for specified constant-supervision needs absent truly independent third-party supervision. -/
def section66 (coveredCategory preExistingCognitiveDisorder needsConstantSupervision independentThirdPartySupervisor : Prop) : Prop :=
  coveredCategory ∧ preExistingCognitiveDisorder ∧ needsConstantSupervision ∧ ¬ independentThirdPartySupervisor

/-- S-4.2, r. 5.01, s. 67. Prohibits specified restraints and chemical control measures in covered category. -/
def section67 (coveredCategory controlMeasureUsed : Prop) : Prop :=
  coveredCategory → ¬ controlMeasureUsed

/-- S-4.2, r. 5.01, s. 68. Additional pre-lease information for prospective residents of covered category. -/
def section68 (coveredCategory prospectiveResidentReceivesSupplementaryDisclosure : Prop) : Prop :=
  coveredCategory → prospectiveResidentReceivesSupplementaryDisclosure

/-- S-4.2, r. 5.01, s. 69. Additional required content of local service agreement. -/
def section69 (coveredLocalAgreement requiredAdditionalMattersIncluded : Prop) : Prop :=
  coveredLocalAgreement → requiredAdditionalMattersIncluded

/-- S-4.2, r. 5.01, s. 70. Additional documents in resident file. -/
def section70 (coveredCategory individualResidentFileIncludesAdditionalItems : Prop) : Prop :=
  coveredCategory → individualResidentFileIncludesAdditionalItems

/-- S-4.2, r. 5.01, s. 71. When autonomy assessed, communicate identified needs in writing. -/
def section71 (autonomyAssessed identifiedNeedsCommunicatedInWriting : Prop) : Prop :=
  autonomyAssessed → identifiedNeedsCommunicatedInWriting

/-- S-4.2, r. 5.01, s. 72. Legal requirement of safe compliant equipment use. -/
def section72 (coveredDevicesUsed safeAndConsistentWithManufacturerDirections : Prop) : Prop :=
  coveredDevicesUsed → safeAndConsistentWithManufacturerDirections

/-- S-4.2, r. 5.01, s. 73. Priority to resident self-administration under applicable protections. -/
def section73 (coveredCategory selfAdministrationGivenPriority : Prop) : Prop :=
  coveredCategory → selfAdministrationGivenPriority

/-- S-4.2, r. 5.01, s. 74. Operator must designate staff supervision for covered service. -/
def section74 (medicationDistributionOrAdministrationService designatesStaffSupervisor : Prop) : Prop :=
  medicationDistributionOrAdministrationService → designatesStaffSupervisor

/-- S-4.2, r. 5.01, s. 75. Recipient identity and authorization check. -/
def section75 (medicationDistributed verifiesResidentIdentity confirmsMedicationIntendedForResident : Prop) : Prop :=
  medicationDistributed → verifiesResidentIdentity ∧ confirmsMedicationIntendedForResident

/-- S-4.2, r. 5.01, s. 76. Strict rights and necessity constraints on emergency control measures. -/
def section76 (coveredCategory emergency imminentInjury lastResort temporary leastConstraining chemicalControl : Prop) : Prop :=
  coveredCategory ∧ emergency ∧ imminentInjury ∧ lastResort ∧ temporary ∧ leastConstraining ∧ ¬ chemicalControl

/-- S-4.2, r. 5.01, s. 77. Immediate required-contact notification under alternative-control branch. -/
def section77 (alternativeControlApplied promptlyNotifiesRequiredContacts : Prop) : Prop :=
  alternativeControlApplied → promptlyNotifiesRequiredContacts

/-- S-4.2, r. 5.01, s. 78. Immediate required-contact notification under emergency-control branch. -/
def section78 (controlMeasureUnder76 promptlyNotifiesRequiredContacts : Prop) : Prop :=
  controlMeasureUnder76 → promptlyNotifiesRequiredContacts

/-- S-4.2, r. 5.01, s. 79. Submit required documents when agency starts renewal. -/
def section79 (renewalProcessBegins documentsSentToAgency : Prop) : Prop :=
  renewalProcessBegins → documentsSentToAgency

/-- S-4.2, r. 5.01, s. 80. Application requirements for approval of certificate transfer. -/
def section80 (requestsCertificateTransfer permissionApplicationMeetsRequirements : Prop) : Prop :=
  requestsCertificateTransfer → permissionApplicationMeetsRequirements

/-- S-4.2, r. 5.01, s. 81. Two pathways to regulatory offence based on the cited sections or paragraphs. -/
def section81 (verifiedEnumeratedDirectViolation verifiedOperatorViolationUnderSection9 : Prop) : Prop :=
  verifiedEnumeratedDirectViolation ∨ verifiedOperatorViolationUnderSection9

/-- S-4.2, r. 5.01, s. 82. Former adverse certification event during prior year requires denial. -/
def section82 (qualifyingPriorRefusalOrAdverseCertificateDecision withinPriorYear : Prop) : Prop :=
  qualifyingPriorRefusalOrAdverseCertificateDecision ∧ withinPriorYear

/-- S-4.2, r. 5.01, s. 83. Transitional deadline keyed to verified amending or replacement regulation commencement. -/
def section83 (complianceDate nextRegulationCommencement : Nat) : Prop :=
  complianceDate ≤ nextRegulationCommencement

/-- S-4.2, r. 5.01, s. 84. Delayed call system requirement for small independent residences. -/
def section84 (roomsOrApartments : Nat) (independentServices successorEnteredIntoForce : Prop) : Prop :=
  roomsOrApartments < 50 ∧ independentServices ∧ ¬ successorEnteredIntoForce

/-- S-4.2, r. 5.01, s. 85. Delayed ordinary staffing requirement for small independent residences. -/
def section85 (roomsOrApartments : Nat) (independentServices successorEnteredIntoForce : Prop) : Prop :=
  roomsOrApartments < 50 ∧ independentServices ∧ ¬ successorEnteredIntoForce

/-- S-4.2, r. 5.01, s. 86. Historical attestation rule before November 1, 2015 for covered supervisory staff. -/
def section86 (evaluationDate : Nat) (providesCoveredSupervision : Prop) : Prop :=
  evaluationDate < 20151101 ∧ providesCoveredSupervision

/-- S-4.2, r. 5.01, s. 87. Original regulation replaced S-4.2, r. 5. -/
def section87 (replacedInstrument : String) : Prop :=
  replacedInstrument = "S-4.2, r. 5"


/-- Schedule I terms must be checked in the language of the proposed name. -/
def scheduleIUseAllowed (usesProtectedWording holdsCertificate : Prop) : Prop :=
  usesProtectedWording → holdsCertificate

/-- Schedule II, paragraph 1. Room counts are positive for covered residences. -/
def scheduleIIGeneralMinimum (roomsOrApartments : Nat) : Nat :=
  if roomsOrApartments < 10 then 1000000
  else if roomsOrApartments ≤ 50 then 2000000
  else 5000000

/-- Schedule II, paragraphs 2 and 3. Use the classification verified for the service. -/
def scheduleIIProfessionalMinimum (semiIndependent : Bool) : Nat :=
  if semiIndependent then 1000000 else 500000

/-- Schedule III, clause 1. Notification and record obligations only. -/
def scheduleIIILifeDangerDocumentation
    (emergencyServicesNotified contactsNotifiedAsRequired recorded operatorNotified : Prop) : Prop :=
  emergencyServicesNotified ∧ contactsNotifiedAsRequired ∧ recorded ∧ operatorNotified

/-- Schedule IV, clause 1. Recognized first aid and CPR provider alternatives. -/
def scheduleIVFirstAidAttestationProvider
    (stJohnAmbulance heartAndStrokeFoundationOfQuebec canadianRedCross
      contractedByCNESSTForFirstAid : Prop) : Prop :=
  stJohnAmbulance ∨ heartAndStrokeFoundationOfQuebec ∨ canadianRedCross ∨
    contractedByCNESSTForFirstAid

/-- Schedule V. Approved manual and three supply categories. -/
def scheduleVKitRequirements
    (approvedFirstAidManual requiredInstruments requiredDressings requiredAntiseptics : Prop) : Prop :=
  approvedFirstAidManual ∧ requiredInstruments ∧ requiredDressings ∧ requiredAntiseptics

end QuebecLaw.InuitNaskapiHealthServices.SeniorsResidence

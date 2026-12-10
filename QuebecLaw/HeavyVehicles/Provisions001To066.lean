namespace QuebecLaw.HeavyVehicles.Provisions001To066


/-- Section 1. Deems listed publicly trafficked land covered in road-safety scope. -/
def coveredPublicTrafficLand
    (shoppingCentreLand otherLandOpenToPublicTraffic : Prop) : Prop :=
  shoppingCentreLand ∨ otherLandOpenToPublicTraffic

/-- Section 2. Owner identified by Québec registration certificate or incorporated legal right. -/
def heavyVehicleOwnerDefinition
    (quebecCertificateNamesPerson holdsHighwayCodeSection2Right : Prop) : Prop :=
  quebecCertificateNamesPerson ∨ holdsHighwayCodeSection2Right

/-- Section 3. Government may exempt covered drivers or vehicles in whole or part by regulation. -/
def regulatoryExemptionGate
    (governmentRegulation qualifyingDriverVehicleOrClass conditionsMet : Prop) : Prop :=
  governmentRegulation ∧ qualifyingDriverVehicleOrClass ∧ conditionsMet

/-- Section 4. Identifies statutory cross-references for register contents. -/
def registerRequiredInformation
    (sectionNumber : Nat) : Prop :=
  sectionNumber = 7 ∨ sectionNumber = 12 ∨ sectionNumber = 35

/-- Section 5. Québec vehicle’s owner and operator need registration for putting into operation and operation respectively. -/
def quebecRegisteredVehicleOperationGate
    (publicTrafficRoad quebecCertificate ownerRegistered operatorRegistered : Prop) : Prop :=
  publicTrafficRoad ∧ quebecCertificate ∧ ownerRegistered ∧ operatorRegistered

/-- Section 6. Names, addresses and prescribed payment to Commission. -/
def ownerOperatorRegistrationSubmission
    (nameProvided addressProvided feePaid : Prop) : Prop :=
  nameProvided ∧ addressProvided ∧ feePaid

/-- Section 7. Five ongoing conditions on registered-party operation and putting into operation. -/
def registeredVehicleOperationPrerequisites
    (registered requiredDetailsProvided renewalAndFees currentConvictionClearance otherLicencesAndRegistrations finesCurrent : Prop) : Prop :=
  registered ∧ requiredDetailsProvided ∧ renewalAndFees ∧ currentConvictionClearance ∧ otherLicencesAndRegistrations ∧ finesCurrent

/-- Section 11. Commission may enter into administrative agreement necessary for Act. -/
def administrativeAgreementGate
    (ministerOrBody counterpartyAgreementNecessaryForAct : Prop) : Prop :=
  ministerOrBody ∧ counterpartyAgreementNecessaryForAct

/-- Section 12. Commission must assign satisfactory, conditional or unsatisfactory rating. -/
def registeredPersonRatingDuty
    (personRegistered : Prop) : Prop :=
  personRegistered

/-- Section 14. Commission updates public register information. -/
def commissionPublicRegisterUpdateDuty
    (informationInMaintainedPublicRegister : Prop) : Prop :=
  informationInMaintainedPublicRegister

/-- Section 15. Only intermediaries on the list may provide covered services. -/
def intermediaryServiceListGate
    (eventDate : Nat) (transportServiceIntermediary enteredOnPublicList : Prop) : Prop :=
  19990701 ≤ eventDate ∧ transportServiceIntermediary ∧ enteredOnPublicList

/-- Section 16. Intermediary registers/renews by Commission filing and payment. -/
def intermediaryRegistrationSubmission
    (applicationFiled prescribedFormAndTenor feesPaid : Prop) : Prop :=
  applicationFiled ∧ prescribedFormAndTenor ∧ feesPaid

/-- Section 16.1. Three mandatory refusal or cancellation grounds. -/
def intermediaryMandatoryRefusalOrCancellation
    (coveredRecentConviction mandatoryRegistrationMissing coveredFineUnpaid : Prop) : Prop :=
  coveredRecentConviction ∨ mandatoryRegistrationMissing ∨ coveredFineUnpaid

/-- Section 16.2. Unsatisfactory heavy vehicle rating supports discretionary registration refusal/cancellation. -/
def intermediaryUnsatisfactoryRatingAction
    (intermediary assignedUnsatisfactoryAsOwnerOrOperator : Prop) : Prop :=
  intermediary ∧ assignedUnsatisfactoryAsOwnerOrOperator

/-- Section 16.3. Dangerous practices may trigger cancellation up to five years. -/
def intermediarySafetyCancellationGate
    (practicesEndangerUsersOrThreatenRoadIntegrity : Prop) (cancellationYears : Nat) : Prop :=
  practicesEndangerUsersOrThreatenRoadIntegrity ∧ cancellationYears ≤ 5

/-- Section 17. Failure to supply requested pertinent information entails removal from list. -/
def intermediaryMustSupplyRequiredInformation
    (informationRequiredAndPertinent failedToProvide : Prop) : Prop :=
  informationRequiredAndPertinent ∧ failedToProvide

/-- Section 18. Société transmits information and Commission files it. -/
def intermediaryFileTransmissionDuty
    (societeHoldsIntermediaryInformation transmittedToCommission enteredInIntermediaryFile : Prop) : Prop :=
  societeHoldsIntermediaryInformation → transmittedToCommission ∧ enteredInIntermediaryFile

/-- Section 18.1. Suretyship duty depends on regulatory designation and circumstances. -/
def intermediarySuretyRequirementGate
    (applicableRegulation intermediaryDesignated prescribedCircumstances : Prop) : Prop :=
  applicableRegulation ∧ intermediaryDesignated ∧ prescribedCircumstances

/-- Section 20. Separate owner must give operator copy of prohibiting or restrictive measure. -/
def ownerMustNotifyOperator
    (ownerNotOperator administrativeProhibitionOrUseRestriction : Prop) : Prop :=
  ownerNotOperator ∧ administrativeProhibitionOrUseRestriction

/-- Section 21. Entrustment prohibited for banned or non-exempt unregistered person. -/
def entrustingProhibition
    (operationProhibited unregistered exemptFromRegistration : Prop) : Prop :=
  operationProhibited ∨ (unregistered ∧ ¬ exemptFromRegistration)

/-- Section 22. Société maintains files on specified classes using supplied information. -/
def societeHeavyVehicleFileScope
    (ownerRequiredToRegister operatorRequiredToRegister driver : Prop) : Prop :=
  ownerRequiredToRegister ∨ operatorRequiredToRegister ∨ driver

/-- Section 23. Société counts designated provisions it administers under Highway Safety Code. -/
def additionalContraventionIncluded
    (societeEnforcesUnder519_65 governmentRegulationDesignatesSafetyOrIntegrityProvision : Prop) : Prop :=
  societeEnforcesUnder519_65 ∧ governmentRegulationDesignatesSafetyOrIntegrityProvision

/-- Section 24. Société consults relevant owner/operator representatives for policy creation or amendment. -/
def filePolicyConsultationRequired
    (establishesOrModifiesSection22Policy : Prop) : Prop :=
  establishesOrModifiesSection22Policy

/-- Section 25. Improvement may prompt proposal for better rating or condition removal. -/
def societeFavorableProposalGate
    (fileExamined conductImproved : Prop) : Prop :=
  fileExamined ∧ conductImproved

/-- Section 26. Commission may assess risk to users and integrity of roads. -/
def commissionSafetyAssessmentGate
    (usersEndangeredOrImperilled roadsThreatened : Prop) : Prop :=
  usersEndangeredOrImperilled ∨ roadsThreatened

/-- Section 27. Five statutory grounds, with correction defense for condition breach. -/
def unsatisfactoryRatingGround
    (imperilsOrSignificantThreat repeatedSafetyViolations failsConditionalRequirement deficiencyCorrectedByOtherMeans influentialPersonUnsatisfactory unableToOperateProperly : Prop) : Prop :=
  imperilsOrSignificantThreat ∨ repeatedSafetyViolations ∨ (failsConditionalRequirement ∧ ¬ deficiencyCorrectedByOtherMeans) ∨ influentialPersonUnsatisfactory ∨ unableToOperateProperly

/-- Section 28. Commission can impose a corrective condition on conditional rating. -/
def conditionalRatingConditionGate
    (assignsOrMaintainsConditional conditionLikelyToCorrectDeficiency : Prop) : Prop :=
  assignsOrMaintainsConditional ∧ conditionLikelyToCorrectDeficiency

/-- Section 29. May appoint temporary director at person's expense if activity in public interest and conditions insufficient. -/
def directorAppointmentInPublicInterest
    (activityConsideredPublicInterest conductCannotBeCorrectedByConditions : Prop) : Prop :=
  activityConsideredPublicInterest ∧ conductCannotBeCorrectedByConditions

/-- Section 30. Four discretionary grounds and entry in register if suspended. -/
def registeredRightSuspensionGate
    (registered falseOrInaccurateCommissionInformation recentPersonalConviction recentUnpardonedAssociatedConviction obstructsAuthorizedInspection : Prop) : Prop :=
  registered ∧ (falseOrInaccurateCommissionInformation ∨ recentPersonalConviction ∨ recentUnpardonedAssociatedConviction ∨ obstructsAuthorizedInspection)

/-- Section 31. Commission may order Société to prohibit unfit driver if conditions cannot correct conduct. -/
def driverProhibitionOrderGate
    (commissionFindsDriverUnfit deficientConductCannotBeCorrectedByConditions : Prop) : Prop :=
  commissionFindsDriverUnfit ∧ deficientConductCannotBeCorrectedByConditions

/-- Section 32. Commission may require information judged necessary from registered person. -/
def requiredRegisteredPersonInformation
    (registered informationCommissionJudgesNecessary : Prop) : Prop :=
  registered ∧ informationCommissionJudgesNecessary

/-- Section 32.1. Commission may exercise conferred power on initiative or after reviewing proposal/request. -/
def commissionExerciseOfConferredPower
    (powerConferredOnSocieteOrOtherPerson initiativeOrExaminedProposalOrRequest : Prop) : Prop :=
  powerConferredOnSocieteOrOtherPerson ∧ initiativeOrExaminedProposalOrRequest

/-- Section 33. Conditional or unsatisfactory rated person needs Commission consent to dispose of vehicle registered in own name. -/
def vehicleDisposalNeedsCommissionConsent
    (conditionalOrUnsatisfactoryRating registeredVehicleTransferOrDisposal : Prop) : Prop :=
  conditionalOrUnsatisfactoryRating ∧ registeredVehicleTransferOrDisposal

/-- Section 34. Commission may reassess rating where effective remedial action supports a reasonable belief that unsafe conduct was corrected and will not recur. -/
def safetyRatingReassessmentGate
    (efficientCorrectiveActionOrMeasures reasonablyBelievesRemediedAndWillNotRecur : Prop) : Prop :=
  efficientCorrectiveActionOrMeasures ∧ reasonablyBelievesRemediedAndWillNotRecur

/-- Section 35. Commission must make assigned ratings and decisions available publicly. -/
def ratingAndDecisionPublicDuty
    (commissionRatingOrDecision : Prop) : Prop :=
  commissionRatingOrDecision

/-- Section 36. Commission may consider favorable checks and remediation. -/
def favorableComplianceEvidence
    (noIrregularityInspectionOrRoadCheck correctiveMeasuresTaken : Prop) : Prop :=
  noIrregularityInspectionOrRoadCheck ∨ correctiveMeasuresTaken

/-- Section 37. Covered adverse decisions ordinarily need written notice and at least ten days for observations. -/
def ordinaryAdverseDecisionPriorNoticeGate
    (coveredDecision urgencyOrIrreparableHarm writtenNoticeUnderJ3 : Prop) (observationDays : Nat) : Prop :=
  (coveredDecision ∧ ¬ urgencyOrIrreparableHarm) → writtenNoticeUnderJ3 ∧ 10 ≤ observationDays

/-- Section 38. Identifies T-12 internal review and Administrative Tribunal routes. -/
def reviewOrContestationRoute
    (qualifiesForT12Review qualifiesForTaqContestation : Prop) : Prop :=
  qualifiesForT12Review ∨ qualifiesForTaqContestation

/-- Section 39. Covered operation can give rise to immediate police seizure and 30-day impoundment. -/
def seizureAndImpoundmentGate
    (operatedOnPublicTrafficRoad violatesProhibition peaceOfficer : Prop) (impoundDays : Nat) : Prop :=
  operatedOnPublicTrafficRoad ∧ violatesProhibition ∧ peaceOfficer ∧ impoundDays = 30

/-- Section 41. Inspector or police officer may require communication for examination. -/
def documentExaminationDemandGate
    (inspectorOrPeaceOfficer registrationNumberOrCoveredDocument : Prop) : Prop :=
  inspectorOrPeaceOfficer ∧ registrationNumberOrCoveredDocument

/-- Section 42. Commission may investigate statutory contravention or covered road safety/integrity risk. -/
def commissionInquiryScope
    (allegedContravention allegedRoadSafetyOrIntegrityRisk : Prop) : Prop :=
  allegedContravention ∨ allegedRoadSafetyOrIntegrityRisk

/-- Section 42.1. Division facilitates operator identification for three statutes. -/
def operatorIdentificationPurpose
    (forActOrHighwaySafetyCodeOrTransportAct : Prop) : Prop :=
  forActOrHighwaySafetyCodeOrTransportAct

/-- Section 42.2. Motorized vehicle operator deemed to operate every vehicle in combination. -/
def motorizedOperatorDeemedCombinationOperator
    (memberVehicleOfCombination operatorOfMotorizedVehicle : Prop) : Prop :=
  memberVehicleOfCombination ∧ operatorOfMotorizedVehicle

/-- Section 42.3. Qualified roadside document gives control presumption unless rebutted by writing plus actual control. -/
def quebecDocumentOperatorPresumption
    (coveredRoadcheck identifiedInQualifiedDocument writtenAcknowledgementByOther actualControlByOther : Prop) : Prop :=
  coveredRoadcheck ∧ identifiedInQualifiedDocument ∧ ¬ (writtenAcknowledgementByOther ∧ actualControlByOther)

/-- Section 42.4. Outside-Québec register identity supports control presumption when vehicle operated in Québec. -/
def outsideRegistrationControlPresumption
    (vehicleRegisteredElsewhere operatesInQuebec identityOnAuthorizedRegistrationOrRecord : Prop) : Prop :=
  vehicleRegisteredElsewhere ∧ operatesInQuebec ∧ identityOnAuthorizedRegistrationOrRecord

/-- Section 42.5. Operator/carrier and vehicle identifications in business documents give presumption. -/
def placeOfBusinessDocumentPresumption
    (identifiedAsOperatorOrCarrier businessRecordsIdentifyVehicle : Prop) : Prop :=
  identifiedAsOperatorOrCarrier ∧ businessRecordsIdentifyVehicle

/-- Section 42.6. Fallback presumption for owner or lessee, subject to actual control evidence. -/
def defaultOperatorControlPresumption
    (noOtherIdentification leased : Prop) (isOwner isLessee otherActuallyControls : Prop) : Prop :=
  noOtherIdentification ∧ ¬ otherActuallyControls ∧ ((leased ∧ isLessee) ∨ (¬ leased ∧ isOwner))

/-- Section 43. False information under section 7 is offence; common fine bounds modeled separately. -/
def falseSection7InformationOffence
    (falseInformation concernsSection7FirstParagraph : Prop) : Prop :=
  falseInformation ∧ concernsSection7FirstParagraph

/-- Section 44. Breach of listed duties is offence with common statutory fine range. -/
def specifiedDutyBreachOffence
    (breaches20 breaches21 breaches33 : Prop) : Prop :=
  breaches20 ∨ breaches21 ∨ breaches33

/-- Section 47. Original and subsequent fine ranges for intermediary offences. -/
def intermediaryFineWithinBounds
    (subsequent : Bool) (fine : Nat) : Prop :=
  if subsequent then 700 ≤ fine ∧ fine ≤ 2100 else 350 ≤ fine ∧ fine ≤ 1050

/-- Section 48. Three statutory offences with common fine ranges. -/
def heavyVehicleOperationalOffence
    (breachesSection5 actsInDefianceOfProhibition conditionalRatingBreach : Prop) : Prop :=
  breachesSection5 ∨ actsInDefianceOfProhibition ∨ conditionalRatingBreach

/-- Section 48.1. Authorized file printout can prove driver, owner or operator identity. -/
def vehicleIdentityPrintoutProofGate
    (societeVehicleOrLicenceFile commissionRegisterFile tendsToProveCoveredIdentity : Prop) : Prop :=
  (societeVehicleOrLicenceFile ∨ commissionRegisterFile) ∧ tendsToProveCoveredIdentity

/-- Section 48.2. Where compliance label unavailable, Société may determine gross weight rating using conversion software. -/
def societeMayDetermineWeightRating
    (labelMissing labelInaccessible labelIllegible : Prop) : Prop :=
  labelMissing ∨ labelInaccessible ∨ labelIllegible

/-- Section 48.4. Covered municipal venue for statutory penal proceedings. -/
def municipalCourtVenueGate
    (offenceInMunicipality competentMunicipalCourt : Prop) : Prop :=
  offenceInMunicipality ∧ competentMunicipalCourt

/-- Section 49. Société makes necessary decisional information available to Commission. -/
def societeInformationAccessCommission
    (requiredForCommissionDecision matterProperlyTakenUpOrReferred : Prop) : Prop :=
  requiredForCommissionDecision ∧ matterProperlyTakenUpOrReferred

/-- Section 50. Qualified registrant can access limited driver offence/conviction information. -/
def registeredPartyDriverRecordAccessGate
    (registered feePaid employeeOrCoveredContract driverActDuringWork : Prop) : Prop :=
  registered ∧ feePaid ∧ employeeOrCoveredContract ∧ driverActDuringWork

/-- Sections 43, 44 and 48 use the same first-offence and subsequent-offence bands. -/
def commonFineBounds (subsequent : Bool) (fine : Nat) : Prop :=
  if subsequent then 1500 ≤ fine ∧ fine ≤ 2500 else 500 ≤ fine ∧ fine ≤ 1500

/-- Section 48.3 is not in force in the archive. Do not infer municipal prosecutorial
    authority from the archived text without independently verified commencement. -/
def deferredMunicipalProsecutionGate (commencementVerified offenceOnMunicipalTerritory : Prop) :
    Prop :=
  commencementVerified ∧ offenceOnMunicipalTerritory

end QuebecLaw.HeavyVehicles.Provisions001To066

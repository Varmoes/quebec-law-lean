namespace QuebecLaw.RemuneratedPassengerTransport.Provisions001To054


/-- Section 1. Models passenger safety and transparent fares as statutory objectives. -/
def actControlPurpose
    (passengerSafety fareTransparency : Prop) : Prop :=
  passengerSafety ∧ fareTransparency

/-- Section 2. Identifies statutory classes of oversight actors. -/
def oversightActor
    (societe commission statutoryComplianceVerifier : Prop) : Prop :=
  societe ∨ commission ∨ statutoryComplianceVerifier

/-- Section 3. Passenger transported by another person in motor vehicle excluding bus or minibus. -/
def passengerTransportByAutomobile
    (personCarried motorVehicle busOrMinibus drivenByAnotherPerson : Prop) : Prop :=
  personCarried ∧ motorVehicle ∧ ¬ busOrMinibus ∧ drivenByAnotherPerson

/-- Section 4. Wheelchair capacity or regulatory exception, equipment and other applicable conditions. -/
def adaptedAutomobileGate
    (fitsWheelchairUser regulatoryException rampOrLift prescribedRestraints shoulderAndLapBelts otherPrescribedConditions : Prop) : Prop :=
  (fitsWheelchairUser ∨ regulatoryException) ∧ rampOrLift ∧ prescribedRestraints ∧ shoulderAndLapBelts ∧ otherPrescribedConditions

/-- Section 5. System combines multiple drivers and automobiles under legal person ensuring dispatcher/register functions. -/
def transportationSystemDefinition
    (multipleDrivers multipleAutomobiles legalPersonAgreesToOperate dispatcherAndRegisterFunctionsAssured : Prop) : Prop :=
  multipleDrivers ∧ multipleAutomobiles ∧ legalPersonAgreesToOperate ∧ dispatcherAndRegisterFunctionsAssured

/-- Section 6. Trip requests can be dispatched manually, electronically or both. -/
def dispatcherDefinition
    (distributesTripsManually distributesTripsByTechnologicalMeans : Prop) : Prop :=
  distributesTripsManually ∨ distributesTripsByTechnologicalMeans

/-- Section 7. Remunerated offering and provision requires qualified driver and vehicle unless exempt. -/
def remuneratedTransportQualificationGate
    (remunerated exemptUnderChapterXVI qualifiedAutomobile qualifiedDriver : Prop) : Prop :=
  (remunerated ∧ ¬ exemptUnderChapterXVI) → qualifiedAutomobile ∧ qualifiedDriver

/-- Section 8. Alternative authorization and registration routes for individual drivers. -/
def qualifiedDriverGate
    (naturalPerson authorizedBySociete registeredWithAuthorizedOperator : Prop) : Prop :=
  naturalPerson ∧ (authorizedBySociete ∨ registeredWithAuthorizedOperator)

/-- Section 9. Alternative authorization and registration routes for vehicles. -/
def qualifiedAutomobileGate
    (authorizedBySociete registeredWithAuthorizedOperator : Prop) : Prop :=
  authorizedBySociete ∨ registeredWithAuthorizedOperator

/-- Section 10. Seven driver conditions, including appropriate licence for at least twelve months, French and training/exam. -/
def driverAuthorizationPrerequisites
    (admissible appropriateLicence noListedRecentSanction trainingComplete understandsSpeaksReadsFrench passedExam noInterlockLicenceCondition otherAuthorizationClear qualifiesOnJudicialRecord : Prop) (licenceMonths : Nat) : Prop :=
  admissible ∧ appropriateLicence ∧ 12 ≤ licenceMonths ∧ noListedRecentSanction ∧ trainingComplete ∧ understandsSpeaksReadsFrench ∧ passedExam ∧ noInterlockLicenceCondition ∧ otherAuthorizationClear ∧ qualifiesOnJudicialRecord

/-- Section 11(1) and (2). A qualifying listed offence is relevant while proceedings
    are pending or when a recent finding of guilt has not been pardoned. -/
def listedDriverJudicialRecordGate
    (offenceQualifiesUnderParagraph1Or2 proceedingPending findingOfGuilt
      findingWithinFivePrecedingYears pardoned : Prop) : Prop :=
  offenceQualifiesUnderParagraph1Or2 ∧
    (proceedingPending ∨ (findingOfGuilt ∧ findingWithinFivePrecedingYears ∧ ¬ pardoned))

/-- Section 12. Driver application supplies identification, applicable grounds and prescribed information. -/
def driverApplicationInformationGate
    (identityAndContacts applicableExplanation otherPrescribedInformation : Prop) : Prop :=
  identityAndContacts ∧ applicableExplanation ∧ otherPrescribedInformation

/-- Section 13. Required driver application attachments and fees. -/
def driverApplicationFilingGate
    (trainingAndExamEvidence policeCertificateOrRecord allOtherRequiredDocuments paidPrescribedFees : Prop) : Prop :=
  trainingAndExamEvidence ∧ policeCertificateOrRecord ∧ allOtherRequiredDocuments ∧ paidPrescribedFees

/-- Section 14. Québec police issue record list or no-record certificate upon eligible request. -/
def policeRecordDocumentRoute
    (hasDatabaseRecordIncludingPending : Bool) (issuedRecordList issuedNoRecordCertificate : Prop) : Prop :=
  if hasDatabaseRecordIncludingPending then issuedRecordList else issuedNoRecordCertificate

/-- Section 15. Missing information/documents/fees or designated record entries render application inadmissible. -/
def driverApplicationInadmissibility
    (section12InformationMissing section13DocumentOrFeeMissing listed11_1Or11_2Entry : Prop) : Prop :=
  section12InformationMissing ∨ section13DocumentOrFeeMissing ∨ listed11_1Or11_2Entry

/-- Section 16. Société refuses for designated section 10 failures or evaluated section 11(3) record. -/
def driverApplicationRefusalGround
    (specifiedSection10ConditionUnmet societeDetermined11_3Record : Prop) : Prop :=
  specifiedSection10ConditionUnmet ∨ societeDetermined11_3Record

/-- Section 17. Core three institutional designations to Minister-established committee. -/
def judicialRecordCommitteeBaseComposition
    (societeDesignatesStaff commissionDesignatesStaff ministerDesignatesStaff : Prop) : Prop :=
  societeDesignatesStaff ∧ commissionDesignatesStaff ∧ ministerDesignatesStaff

/-- Section 18. Grant followed by numbered permit with photograph taken by Société. -/
def authorizedDriverPermitGate
    (applicationGranted permitIssued permitHasSocietePhoto permitNumber : Prop) : Prop :=
  applicationGranted ∧ permitIssued ∧ permitHasSocietePhoto ∧ permitNumber

/-- Section 19. Prior written notice and at least fifteen observation days before driver refusal. -/
def driverRefusalPriorNoticeGate
    (priorWrittenNoticeUnderJ3 : Prop) (daysAllowedForObservations : Nat) : Prop :=
  priorWrittenNoticeUnderJ3 ∧ 15 ≤ daysAllowedForObservations

/-- Section 20. Authorization conditions for vehicle and owner, including conditionally required mechanical certificate. -/
def automobileAuthorizationGate
    (admissible passengerVehicle noInterlock inspectionRequired conformingInspectionCertificate recognizedGeolocation otherVehicleConditions validOwnerRegistrationAndOperation ownerAuthorizationClear : Prop) : Prop :=
  admissible ∧ passengerVehicle ∧ noInterlock ∧ (inspectionRequired → conformingInspectionCertificate) ∧ recognizedGeolocation ∧ otherVehicleConditions ∧ validOwnerRegistrationAndOperation ∧ ownerAuthorizationClear

/-- Section 21. Ministerial device recognition requires prescribed data and conditions with transmission intervals up to five seconds. -/
def geolocationRecognitionInterval
    (requiredDataAndPrescribedConditions : Prop) (secondsBetweenTransmissions : Nat) : Prop :=
  requiredDataAndPrescribedConditions ∧ secondsBetweenTransmissions ≤ 5

/-- Section 22. Vehicle authorization application includes owner information, plate, odometer and prescribed information. -/
def automobileApplicationInformationGate
    (ownerNameAndContact licencePlate odometerKilometrage otherPrescribedInformation : Prop) : Prop :=
  ownerNameAndContact ∧ licencePlate ∧ odometerKilometrage ∧ otherPrescribedInformation

/-- Section 23. Owner files required regulatory documents and Société fees. -/
def automobileApplicationDocumentsAndFees
    (prescribedDocuments prescribedFees : Prop) : Prop :=
  prescribedDocuments ∧ prescribedFees

/-- Section 24. Missing information, insurance submission, documents or fees and interlock-equipped vehicle are inadmissibility grounds. -/
def automobileApplicationInadmissibility
    (missingSection22Information missingInsuranceContribution missingSection23DocumentsOrFees approvedInterlockFitted : Prop) : Prop :=
  missingSection22Information ∨ missingInsuranceContribution ∨ missingSection23DocumentsOrFees ∨ approvedInterlockFitted

/-- Section 25. Société refuses when specified section 20 vehicle or owner conditions unmet. -/
def automobileApplicationRefusalGround
    (specifiedAutomobileConditionUnmet specifiedOwnerConditionUnmet : Prop) : Prop :=
  specifiedAutomobileConditionUnmet ∨ specifiedOwnerConditionUnmet

/-- Section 26. Grant triggers issuance of authorization certificate and identification accessory. -/
def authorizedAutomobileEvidenceIssued
    (authorizationGranted certificateIssued regulatoryAccessoryIssued : Prop) : Prop :=
  authorizationGranted → certificateIssued ∧ regulatoryAccessoryIssued

/-- Section 27. Owner receives written pre-refusal notice and at least fifteen observation days. -/
def automobileRefusalPriorNoticeGate
    (ownerReceivesPriorWrittenNoticeUnderJ3 : Prop) (daysAllowed : Nat) : Prop :=
  ownerReceivesPriorWrittenNoticeUnderJ3 ∧ 15 ≤ daysAllowed

/-- Section 28. System operator eligibility and capability, staff and payment conditions. -/
def systemAuthorizationPrerequisites
    (legalPerson admissible capability demonstratedStaffExpertise staffJudicialRecordCleared applicantAuthorizationClear sumsDuePaid : Prop) : Prop :=
  legalPerson ∧ admissible ∧ capability ∧ demonstratedStaffExpertise ∧ staffJudicialRecordCleared ∧ applicantAuthorizationClear ∧ sumsDuePaid

/-- Section 29. Related criminal finding without pardon or pending proceeding qualifies. -/
def systemOperationRelatedJudicialRecord
    (commissionFindsOffenceRelated findingOfGuilt pardoned proceedingPending : Prop) : Prop :=
  commissionFindsOffenceRelated ∧ ((findingOfGuilt ∧ ¬ pardoned) ∨ proceedingPending)

/-- Section 30. Core identity, establishment, finance and system description fields. -/
def systemApplicantBasicInformation
    (namesAndSystemName headOfficeAndApplicableQuebecEstablishment financialStructure systemDescription : Prop) : Prop :=
  namesAndSystemName ∧ headOfficeAndApplicableQuebecEstablishment ∧ financialStructure ∧ systemDescription

/-- Section 31. Includes staff contact list, résumés and police reports. -/
def systemApplicationPersonnelAttachments
    (requiredPersonnelList allResumes requiredPoliceRecords : Prop) : Prop :=
  requiredPersonnelList ∧ allResumes ∧ requiredPoliceRecords

/-- Section 32. Incomplete system application inadmissible. -/
def systemApplicationInadmissibility
    (missingSection30Information missingSection31DocumentsFeesOrDuties : Prop) : Prop :=
  missingSection30Information ∨ missingSection31DocumentsFeesOrDuties

/-- Section 33. Commission may require additional information/documents it deems necessary. -/
def commissionSystemInformationDemandGate
    (examiningApplication considersAdditionalDocumentOrInformationNecessary : Prop) : Prop :=
  examiningApplication ∧ considersAdditionalDocumentOrInformationNecessary

/-- Section 34. Mandatory refusal grounds under system eligibility requirements. -/
def mandatorySystemAuthorizationRefusal
    (historyOrPaymentConditionUnmet operatorCapabilityNotDemonstrated coveredPersonFailsStatutoryCondition : Prop) : Prop :=
  historyOrPaymentConditionUnmet ∨ operatorCapabilityNotDemonstrated ∨ coveredPersonFailsStatutoryCondition

/-- Section 35. Commission issues dated and timed authorization on grant. -/
def systemAuthorizationDocumentIssued
    (commissionGrants certificateIssued includesDateAndTime : Prop) : Prop :=
  commissionGrants → certificateIssued ∧ includesDateAndTime

/-- Section 36. Written notice and fifteen-day observation period before Commission refusal. -/
def systemRefusalPriorNoticeGate
    (writtenPriorNoticeUnderJ3 : Prop) (daysAllowed : Nat) : Prop :=
  writtenPriorNoticeUnderJ3 ∧ 15 ≤ daysAllowed

/-- Section 37. Relevant electronic fare collection triggers Revenue Minister tax agreement duty. -/
def taxAgreementDutyTrigger
    (electronicTripFare collectedForRegisteredDrivers byOperatorOrRetainedSupplier : Prop) : Prop :=
  electronicTripFare ∧ collectedForRegisteredDrivers ∧ byOperatorOrRetainedSupplier

/-- Section 38. Applicable tax agreement and statutory liability insurance required to begin system operations. -/
def systemMayOperate
    (taxAgreementApplicable taxAgreementEntered validPropertyDamageLiabilityInsurance : Prop) : Prop :=
  (taxAgreementApplicable → taxAgreementEntered) ∧ validPropertyDamageLiabilityInsurance

/-- Section 40. Incompatible and prescribed changes require replacement authorization before change. -/
def systemChangeRequiresReplacementAuthorization
    (incompatibleWithCurrentAuthorization prescribedCase : Prop) : Prop :=
  incompatibleWithCurrentAuthorization ∨ prescribedCase

/-- Section 41. Commission must maintain registered operator particulars. -/
def operatorRegisterDuty
    (authorizedOperator : Prop) : Prop :=
  authorizedOperator

/-- Section 42. Driver registration requires either police document under section 14. -/
def driverRegistrationPoliceDocumentGate
    (obtainedSection14Certificate obtainedSection14List : Prop) : Prop :=
  obtainedSection14Certificate ∨ obtainedSection14List

/-- Section 43. Eligible holder may request Société's related-record clearance certificate in writing. -/
def relatedRecordCertificateApplicationGate
    (policeRecordListIssued containsListed11_1Or11_2Offence writtenApplicationToSociete : Prop) : Prop :=
  policeRecordListIssued ∧ ¬ containsListed11_1Or11_2Offence ∧ writtenApplicationToSociete

/-- Section 44. Application includes identification, reasons, prescribed information, list and fees. -/
def relatedRecordApplicationContents
    (nameAndContacts groundsForUnrelatedRecord otherPrescribedInformation recordListAndFees : Prop) : Prop :=
  nameAndContacts ∧ groundsForUnrelatedRecord ∧ otherPrescribedInformation ∧ recordListAndFees

/-- Section 45. Required section 44 information and attachments/fees are gate to admissibility. -/
def relatedRecordApplicationInadmissible
    (missingSection44Information missingRecordListOrFees : Prop) : Prop :=
  missingSection44Information ∨ missingRecordListOrFees

/-- Section 46. Société refuses if judicial record is related to driver’s aptitudes and conduct. -/
def relatedRecordCertificateRefusal
    (societeFindsRecordRelatedToDriverAptitudesOrConduct : Prop) : Prop :=
  societeFindsRecordRelatedToDriverAptitudesOrConduct

/-- Section 47. Operator checks section 10(1)–(5) and receives permit or qualifying recent certificate and other documents. -/
def systemDriverRegistrationGate
    (conditions1To5Checked permitCopy qualifyingRecentCertificateCopy otherDocumentsSupplied : Prop) : Prop :=
  conditions1To5Checked ∧ (permitCopy ∨ qualifyingRecentCertificateCopy) ∧ otherDocumentsSupplied

/-- Section 48. Driver ID document required unless all trips use qualifying continuous digital display. -/
def physicalDriverIdentificationDocumentRequired
    (allTripsOnlyByTechnology displaysPhotoAndReferenceThroughout : Prop) : Prop :=
  ¬ (allTripsOnlyByTechnology ∧ displaysPhotoAndReferenceThroughout)

/-- Section 49. Operator verifies section 20 vehicle and registration conditions and obtains required inspection certificate. -/
def systemAutomobileRegistrationGate
    (conditions20_1And2Checked inspectionRequired inspectionCertificateCopy : Prop) : Prop :=
  conditions20_1And2Checked ∧ (inspectionRequired → inspectionCertificateCopy)

/-- Section 50. System operator must pay statutory insurance contribution to Société. -/
def systemOperatorInsuranceContributionDuty
    (systemOperator : Prop) : Prop :=
  systemOperator

/-- Section 51. Operator provides both system identity and prescribed use accessories to registered owners. -/
def systemVehicleAccessoryDuty
    (registeredAutomobileOwner systemIdentityAccessory regulatedUseAccessory : Prop) : Prop :=
  registeredAutomobileOwner → systemIdentityAccessory ∧ regulatedUseAccessory

/-- Section 52. Operator ensures a prescribed-information register of drivers and automobiles. -/
def systemRegisterDuty
    (systemOperator registerOfDriversAndAutomobiles withPrescribedInformation : Prop) : Prop :=
  systemOperator → registerOfDriversAndAutomobiles ∧ withPrescribedInformation

/-- Section 52.1. Prohibits solicitation conduct that may harass or intimidate. -/
def solicitationMisconductProhibited
    (solicitsRemuneratedTransport conductMayImportuneOrIntimidate : Prop) : Prop :=
  solicitsRemuneratedTransport ∧ conductMayImportuneOrIntimidate

/-- Section 53. Nonowner qualified driver carries owner entrustment contract reproduction when offering service. -/
def nonownerDriverMustCarryContract
    (qualifiedDriver offersRemuneratedTransport notVehicleOwner : Prop) : Prop :=
  qualifiedDriver ∧ offersRemuneratedTransport ∧ notVehicleOwner


end QuebecLaw.RemuneratedPassengerTransport.Provisions001To054

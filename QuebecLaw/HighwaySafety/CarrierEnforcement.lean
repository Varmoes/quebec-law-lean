namespace QuebecLaw.HighwaySafety.CarrierEnforcement

/-- Section 519.69. Models the approval and statutory parties to the agreement. -/
def mayConcludeSpecialConstableAgreement
    (ministerOfTransportApproval agreementWithPublicSecurity : Prop) : Prop :=
  ministerOfTransportApproval ∧ agreementWithPublicSecurity

/-- Section 519.70. Models the statutory authority, safety finding and distance limit. -/
def mayDirectVehicleToInspectionLocation
    (distanceKm : Nat) (highwayControllerWithin519_67 considersLocationSafe : Prop) : Prop :=
  highwayControllerWithin519_67 ∧ considersLocationSafe ∧ distanceKm ≤ 15

/-- Section 519.71. Models lawful entry to an establishment or other specified place. -/
def mayEnterCoveredEstablishment
    (withinHighwayControllerDuties reasonableHour qualifyingEstablishmentOrPlace : Prop) : Prop
    :=
  withinHighwayControllerDuties ∧ reasonableHour ∧ qualifyingEstablishmentOrPlace

/-- Section 519.72. Models the addressee, purpose, delivery proof and reasonable response period. -/
def mayRequireHeavyVehicleInformation
    (withinControllerDuties ownerOrOperator enforcementRelated proofOfReceiptTime reasonableTime
    : Prop) : Prop :=
  withinControllerDuties ∧ ownerOrOperator ∧ enforcementRelated ∧ proofOfReceiptTime ∧
    reasonableTime

/-- Section 519.74. Identifies when the originating Act or regulation supplies the penalty. -/
def agreedLegislationPenaltyApplies
    (conviction coveredByAgreement : Prop) : Prop :=
  conviction ∧ coveredByAgreement

/-- Section 519.75. Models the permit-or-certificate condition for qualifying operations. -/
def outOfQuebecFuelOperationProhibited
    (drivesOrAllowsInQuebec nonPassengerMotorVehicle tankHasFuelAcquiredOutsideQuebec
    requiredPermitOrCertificateHeld : Prop) : Prop :=
  drivesOrAllowsInQuebec ∧ nonPassengerMotorVehicle ∧ tankHasFuelAcquiredOutsideQuebec ∧ ¬
    requiredPermitOrCertificateHeld

/-- Section 519.76. Models the reasonable-grounds trigger for the specific officer powers. -/
def mayDemandRegistrationAndRemovePlates
    (peaceOfficer reasonableGroundsOf519_75Offence : Prop) : Prop :=
  peaceOfficer ∧ reasonableGroundsOf519_75Offence

/-- Section 519.77. Models the statutory fine range. -/
def controllerNoncomplianceFine
    (qualifyingContraventionOrNoncompliance : Prop) (fine : Nat) : Prop :=
  qualifyingContraventionOrNoncompliance ∧ 700 ≤ fine ∧ fine ≤ 2100

/-- Section 519.78. Models the fine range for a section 519.75 offence. -/
def fuelPermitOffenceFine
    (contravenes519_75 : Prop) (fine : Nat) : Prop :=
  contravenes519_75 ∧ 500 ≤ fine ∧ fine ≤ 1500

/-- Section 519.79. Models the regulatory scope and joint ministerial approval. -/
def detectionSystemAuthority
    (provisionSelectedByRegulation jointApprovalByPublishedOrder : Prop) : Prop :=
  provisionSelectedByRegulation ∧ jointApprovalByPublishedOrder

/-- Section 519.80. Models the three classes of places. -/
def isAuthorizedDetectionLocation
    (schoolZone qualifyingWorkSpeedZone designatedHighway : Prop) : Prop :=
  schoolZone ∨ qualifyingWorkSpeedZone ∨ designatedHighway

/-- Section 519.82. Models the statutory authority for entries in the prescribed register. -/
def detectionRegisterEntryAuthorized
    (authorizedByRegulation : Prop) : Prop :=
  authorizedByRegulation

/-- Section 520. Models issuance under the Société's exclusive jurisdiction. -/
def mayIssueMechanicalInspectionCredential
    (societeOrAppointee authorizedForCoveredVehicle : Prop) : Prop :=
  societeOrAppointee ∧ authorizedForCoveredVehicle

/-- Section 520.1. Models the authority to conduct or order inspection under the on-road program. -/
def peaceOfficerMayInspectRoadVehicle
    (peaceOfficer withinSocieteOnRoadProgram : Prop) : Prop :=
  peaceOfficer ∧ withinSocieteOnRoadProgram

/-- Section 520.2. Models photometric certificate issuance through the Société or a qualifying person. -/
def mayIssuePhotometricCertificate
    (societeOrAppointee authorizedForCoveredVehicle : Prop) : Prop :=
  societeOrAppointee ∧ authorizedForCoveredVehicle

/-- Section 521. Models the statutory list and section 543.2 qualification at the classification level. -/
def mustSubmitCoveredVehicleForInspection
    (listedCategory section543_2Exempts : Prop) : Prop :=
  listedCategory ∧ ¬ section543_2Exempts

/-- Section 522. Models procedural compliance and a special inspection deadline. -/
def mechanicalInspectionProcedureComplies
    (regulatoryStandardsAndProcedure section521_10 appliesWithinOfficerDeadline : Prop) : Prop
    :=
  regulatoryStandardsAndProcedure ∧ (section521_10 → appliesWithinOfficerDeadline)

/-- Section 523. Models submission and production duties for the owner or driver. -/
def ownerOrDriverInspectionCompliance
    (vehicleSubmitted documentsRequested certificateAndLicenceRemitted : Prop) : Prop :=
  vehicleSubmitted ∧ (documentsRequested → certificateAndLicenceRemitted)

/-- Section 524. Models proof needed for continued operation after the inspection deadline. -/
def operationAfterInspectionDeadlineProhibited
    (deadlineExpired inspectionAndConformityProvedToAuthorizedPerson : Prop) : Prop :=
  deadlineExpired ∧ ¬ inspectionAndConformityProvedToAuthorizedPerson

/-- Section 525. Models the pre-inspection disclosure trigger. -/
def mustDescribeModificationsBeforeInspection
    (hasModificationsUnder214 : Prop) : Prop :=
  hasModificationsUnder214

/-- Section 526. Models legal authority for inspection-related impoundment. -/
def mayImpoundForInspection
    (societeOrPeaceOfficer purposeMechanicalInspection : Prop) : Prop :=
  societeOrPeaceOfficer ∧ purposeMechanicalInspection

/-- Section 527. Models issuance and notification after inspection. -/
def postInspectionDutiesMet
    (certificateIssued notifiedOwnerOrDriver : Prop) : Prop :=
  certificateIssued ∧ notifiedOwnerOrDriver

/-- Section 528. Models the authorized inspector's transmission duty. -/
def certificateTransmissionComplies
    (copySentToSociete withoutDelay : Prop) : Prop :=
  copySentToSociete ∧ withoutDelay

/-- Section 529. Models the sticker duty when the certificate indicates conformity. -/
def mustAffixInspectionSticker
    (certificateAttestsConformity : Prop) : Prop :=
  certificateAttestsConformity

/-- Section 530. Models the required content for a certificate attesting nonconformity. -/
def nonconformityCertificateComplies
    (listsAllMinorAndMajorDefectsFound : Prop) : Prop :=
  listsAllMinorAndMajorDefectsFound

end QuebecLaw.HighwaySafety.CarrierEnforcement

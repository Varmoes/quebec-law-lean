namespace QuebecLaw.HighwaySafety.HeavyVehicleCompliance

/-- Section 519.46. Owner notice offence and separate minor and major defect ranges. -/
def ownerDefectNoticeFine
    (fineDollars : Nat)
    (majorDefect : Bool)
    (ownerContravened519Point21 minorDefect : Prop) : Prop :=
  ownerContravened519Point21 ∧ (if majorDefect then 700 ≤ fineDollars ∧ fineDollars ≤ 2100 else minorDefect ∧ 350 ≤ fineDollars ∧ fineDollars ≤ 1050)

/-- Section 519.46.1. Operator fine for section 519.15.3 breach. -/
def operatorSection519Point15Point3Fine
    (fineDollars : Nat)
    (operatorContravened519Point15Point3 : Prop) : Prop :=
  operatorContravened519Point15Point3 ∧ 350 ≤ fineDollars ∧ fineDollars ≤ 1050

/-- Section 519.47. Owner or operator permits use with major defect or minor defect after 48 hours. -/
def operationWithDefectFine
    (fineDollars elapsedHours : Nat)
    (majorDefect : Bool)
    (ownerOrOperatorContravened519Point17 minorDefect : Prop) : Prop :=
  ownerOrOperatorContravened519Point17 ∧ (if majorDefect then 700 ≤ fineDollars ∧ fineDollars ≤ 2100 else minorDefect ∧ 48 < elapsedHours ∧ 350 ≤ fineDollars ∧ fineDollars ≤ 1050)

/-- Section 519.48. Fine range for use or attachment of another vehicle’s plate. -/
def wrongPlateFine
    (fineDollars : Nat)
    (ownerOrOperatorAffixesOrUsesOrAllowsOtherVehiclesPlate : Prop) : Prop :=
  ownerOrOperatorAffixesOrUsesOrAllowsOtherVehiclesPlate ∧ 500 ≤ fineDollars ∧ fineDollars ≤ 1500

/-- Section 519.49. Driver fine range for non-compliant school vehicle equipment. -/
def schoolVehicleEquipmentFine
    (fineDollars : Nat)
    (heavyVehicleDriverAndVehicleFailsSection229 : Prop) : Prop :=
  heavyVehicleDriverAndVehicleFailsSection229 ∧ 350 ≤ fineDollars ∧ fineDollars ≤ 1050

/-- Section 519.50. Driver fine range under referenced provisions. -/
def driverSection519Point6Or7Fine
    (fineDollars : Nat)
    (driverContravened519Point6Or7 : Prop) : Prop :=
  driverContravened519Point6Or7 ∧ 350 ≤ fineDollars ∧ fineDollars ≤ 1050

/-- Section 519.51. Role-specific compliance offences and fine range. -/
def ownerOrOperatorComplianceFine
    (fineDollars : Nat)
    (operatorContravened519Point27 ownerContravened519Point18Or534 : Prop) : Prop :=
  (operatorContravened519Point27 ∨ ownerContravened519Point18Or534) ∧ 700 ≤ fineDollars ∧ fineDollars ≤ 2100

/-- Section 519.52. Fine range for the section 471 paragraph 2 load offence. -/
def ownerOrOperatorVisibilityLoadFine
    (fineDollars : Nat)
    (ownerOrOperatorContravened471Paragraph2 : Prop) : Prop :=
  ownerOrOperatorContravened471Paragraph2 ∧ 350 ≤ fineDollars ∧ fineDollars ≤ 1050

/-- Section 519.54. Organizer liability and fine range for underlying regulatory offence. -/
def regulatedTransportOrganizerFine
    (fineDollars : Nat)
    (underlyingOffenceUnderDangerousSubstancesRegulation requestedOrHelpedArrangeTransport : Prop) : Prop :=
  underlyingOffenceUnderDangerousSubstancesRegulation ∧ requestedOrHelpedArrangeTransport ∧ 700 ≤ fineDollars ∧ fineDollars ≤ 2100

/-- Section 519.63. Société oversight jurisdiction. -/
def societeMonitoringJurisdiction
    (roadTransportOfPeopleOrGoods exercisedUnderCodeAndApplicableAgreement : Prop) : Prop :=
  roadTransportOfPeopleOrGoods ∧ exercisedUnderCodeAndApplicableAgreement

/-- Section 519.64. Enforcement under heavy vehicle Act or designated agreement. -/
def societeAdditionalEnforcement
    (withinP30Point3 designatedDepartmentOrBody withinAgreementScopeAndConditions : Prop) : Prop :=
  withinP30Point3 ∨ (designatedDepartmentOrBody ∧ withinAgreementScopeAndConditions)

/-- Section 519.65. Conditions for enforcement agreement. -/
def societeAgreementAuthority
    (transportMinisterApproved governmentDesignatedCounterparty actWithinOperativeList : Prop) : Prop :=
  transportMinisterApproved ∧ governmentDesignatedCounterparty ∧ actWithinOperativeList

/-- Section 519.66. Required enforcement agreement contents. -/
def enforcementAgreementContents
    (objectAndMandate listOfProvisionsAndStandards conditionsAndTerms : Prop)
    (delegationOfExistingPowers informationSharingRules : Prop) : Prop :=
  objectAndMandate ∧ listOfProvisionsAndStandards ∧ conditionsAndTerms ∧ delegationOfExistingPowers ∧ informationSharingRules

/-- Section 519.66.1. Société report duty on ministerial request. -/
def ministerReportDuty
    (requestedByTransportMinister reportsProvidedInApplicableFormAndTime : Prop) : Prop :=
  requestedByTransportMinister → reportsProvidedInApplicableFormAndTime

/-- Section 519.67. Controller status and identification duty. -/
def controllerCredentialDuty
    (societeDesignatedStaff identificationRequested identifiesAndShowsCredentials : Prop) : Prop :=
  societeDesignatedStaff ∧ identificationRequested → identifiesAndShowsCredentials

/-- Section 519.68. Identification duty of those supervising controllers. -/
def controllerSupervisorIdentification
    (hasAuthorityOverController interveningInEnforcement identificationRequested : Prop)
    (identifiesAndShowsCredentials : Prop) : Prop :=
  hasAuthorityOverController ∧ interveningInEnforcement ∧ identificationRequested → identifiesAndShowsCredentials

end QuebecLaw.HighwaySafety.HeavyVehicleCompliance

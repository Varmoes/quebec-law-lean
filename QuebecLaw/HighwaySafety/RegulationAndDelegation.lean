namespace QuebecLaw.HighwaySafety.RegulationAndDelegation

/-- Section 602.8. Models the usefulness gate for judicial summons in a detected offence. -/
def judgeMayAuthorizeDetectionWitnessSummons
    (coveredWitness detectedOffence usefulToProsecute usefulToFullDefence usefulToRuling : Prop)
    : Prop :=
  coveredWitness ∧ detectedOffence ∧ (usefulToProsecute ∨ usefulToFullDefence ∨ usefulToRuling)

/-- Section 603. Models reporting authority by threshold, professional field and assessment. -/
def healthProfessionalMayReport
    (ageYears : Nat) (withinField considersPersonUnfit : Prop) : Prop :=
  14 ≤ ageYears ∧ withinField ∧ considersPersonUnfit

/-- Section 604. Models notice of the decision to the reporting professional. -/
def mayDiscloseDecisionToReporter
    (madeSection603Report decisionAfterReceivingInformation : Prop) : Prop :=
  madeSection603Report ∧ decisionAfterReceivingInformation

/-- Section 605. Models immunity for use of the statutory reporting power. -/
def damagesActionBarApplies
    (healthProfessional actionBasedOnUseOf603 : Prop) : Prop :=
  healthProfessional ∧ actionBasedOnUseOf603

/-- Section 606. Models the evidence bar and section 560 exception. -/
def healthReportEvidenceExcluded
    (section603Report suitOrJudicialOrQuasiJudicialProceeding section560Proceeding : Prop) :
    Prop :=
  section603Report ∧ suitOrJudicialOrQuasiJudicialProceeding ∧ ¬ section560Proceeding

/-- Section 607. Models authorized senders and recipients of the section 173 report. -/
def mayTransmitAccidentReport
    (authorizedSender qualifyingParticipantOrRepresentativeOrInsurer namedInReport : Prop) :
    Prop :=
  authorizedSender ∧ (qualifyingParticipantOrRepresentativeOrInsurer ∨ namedInReport)

/-- Section 608. Models lawful purposes and recipient class for owner identification. -/
def mayShareRecalledOwnerIdentifiers
    (section521_9Purpose recallCampaignWithFederalNotice qualifyingRecipient : Prop) : Prop :=
  (section521_9Purpose ∨ recallCampaignWithFederalNotice) ∧ qualifyingRecipient

/-- Section 608.1. Models exchange with the issuing authority for verification. -/
def mayVerifyLicenceApplicantsOfficialDocument
    (officialDocumentForLicenceApplicant withIssuingAuthority
    informationNecessaryForVerification : Prop) : Prop :=
  officialDocumentForLicenceApplicant ∧ withIssuingAuthority ∧
    informationNecessaryForVerification

/-- Section 609. Models the initial cross-border authorization and exception. -/
def mayShareTrafficLicenceOrRegistrationData
    (recipientEnforcesNamedLegislation necessaryForApplicationOutsideQuebec section603Report :
    Prop) : Prop :=
  recipientEnforcesNamedLegislation ∧ necessaryForApplicationOutsideQuebec ∧ ¬ section603Report

/-- Section 610. Models the restricted insurance inquiry purpose for release of personal information. -/
def maySharePersonalInfoForInsuranceInquiry
    (qualifyingRecipient insurerClaimInquiry neededForVehicleTheftOrFraud : Prop) : Prop :=
  qualifyingRecipient ∧ insurerClaimInquiry ∧ neededForVehicleTheftOrFraud

/-- Section 610.1. Models the two routes for disclosure without consent by the Société. -/
def societeMayShareWithoutConsent
    (ministerForSection13_1 necessaryForPlan coveredPlanRecipient : Prop) : Prop :=
  ministerForSection13_1 ∨ (necessaryForPlan ∧ coveredPlanRecipient)

/-- Section 610.2. Models the Minister of Revenue's disclosure routes. -/
def ministerMayShareWithoutConsent
    (necessaryForPlanToSociete covered610_1RecipientAndPurpose : Prop) : Prop :=
  necessaryForPlanToSociete ∨ covered610_1RecipientAndPurpose

/-- Section 611. Models when the override of A-2.1 sections 53 and 59 is relevant. -/
def overridesSpecifiedAccessActSections
    (appliesSection607 appliesSection609 : Prop) : Prop :=
  appliesSection607 ∨ appliesSection609

/-- Section 611.1. Models payment, identifiers and restrictions on disclosure. -/
def mayProvideLimitedLicenceOrRegistrationStatus
    (feesPaid fileNumberProvided extraNumberRequired extraNumberProvided revealsProtectedDetails
    : Prop) : Prop :=
  feesPaid ∧ fileNumberProvided ∧ (extraNumberRequired → extraNumberProvided) ∧ ¬
    revealsProtectedDetails

/-- Section 611.2. Models disclosure for registration following an agreement. -/
def mayShareAgriculturalRegistrationInfo
    (authorizedAgriculturalSender qualifyingAgreement necessaryRegistrationVerification : Prop)
    : Prop :=
  authorizedAgriculturalSender ∧ qualifyingAgreement ∧ necessaryRegistrationVerification

/-- Section 611.3. Models the consumer protection president's duty to identify regulated persons. -/
def mustShareDealerAndRecyclerIdentifiers
    (enforcesCode roadVehicleDealerOrRecycler coveredPermitStatus : Prop) : Prop :=
  enforcesCode ∧ roadVehicleDealerOrRecycler ∧ coveredPermitStatus

/-- Section 611.4. Models the two statutory purpose classes for protected disclosures. -/
def interlockDataReleaseWithinAllowedPurpose
    (codePurpose criminalProsecutionPurpose : Prop) : Prop :=
  codePurpose ∨ criminalProsecutionPurpose

/-- Section 618. Models the regulation-making head for emergency-vehicle recognition. -/
def maySetEmergencyVehicleRecognitionCriteria
    (governmentRegulation emergencyRecognitionCriteria : Prop) : Prop :=
  governmentRegulation ∧ emergencyRecognitionCriteria

/-- Section 619. Models the regulation-making head for licence content and form. -/
def maySetLicenceFormAndContent
    (governmentRegulation licenceFormOrContent : Prop) : Prop :=
  governmentRegulation ∧ licenceFormOrContent

/-- Section 619.1. Models acceptable registration-duty factors. -/
def mayBaseRegistrationDutyOnFactor
    (vehicleClass netMass axleCount vehicleUse ownerCharacteristic territoryUsed : Prop) : Prop
    :=
  vehicleClass ∨ netMass ∨ axleCount ∨ vehicleUse ∨ ownerCharacteristic ∨ territoryUsed

/-- Section 619.2. Models the authorized licence-duty factors. -/
def mayBaseLicenceDutyOnFactor
    (licenceNature licenceClass licenceCategory : Prop) : Prop :=
  licenceNature ∨ licenceClass ∨ licenceCategory

/-- Section 619.3. Models the time-to-payment factor for calculating initial registration duty. -/
def mayUseRegistrationDutyProrationFactor
    (relevantAnnualDutyPaymentDate timeRemaining : Prop) : Prop :=
  relevantAnnualDutyPaymentDate ∧ timeRemaining

/-- Section 619.4. Models the classification and age and value thresholds. -/
def meetsAdditionalDutyVehicleThreshold
    (ageYears valueDollars : Nat) (prescribedVehicleClass : Prop) : Prop :=
  ageYears ≤ 7 ∧ 40000 < valueDollars ∧ prescribedVehicleClass

end QuebecLaw.HighwaySafety.RegulationAndDelegation

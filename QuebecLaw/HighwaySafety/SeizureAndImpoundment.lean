namespace QuebecLaw.HighwaySafety.SeizureAndImpoundment

/-- Section 195.2. Société power to suspend for three months or revoke. -/
def interlockNoncomplianceSanctionAvailable (interlockOnlyLicence violatesSocieteConditions medicalExemption violatesMedicalExemptionConditions : Prop) : Prop :=
  (interlockOnlyLicence ∧ violatesSocieteConditions) ∨ (medicalExemption ∧ violatesMedicalExemptionConditions)

/-- Section 196. Uninsured accident suspension and operation prohibition. -/
def uninsuredAccidentSanctionsRequired (societeInformed insuranceRequired ownerCoverageNotShown statutoryExceptionShown : Prop) (damageCents : Nat) : Prop :=
  societeInformed ∧ 50000 < damageCents ∧ insuranceRequired ∧ ownerCoverageNotShown ∧ ¬ statutoryExceptionShown

/-- Section 197. Mandatory lifting of suspension and operation prohibition. -/
def accidentSuspensionMustBeLifted (suspensionUnder196 proofOfExonerationAcquittalOrPaymentAgreement : Prop) : Prop :=
  suspensionUnder196 ∧ proofOfExonerationAcquittalOrPaymentAgreement

/-- Section 200. Unsatisfied judgment threshold by accident date. -/
def judgmentThresholdMet (qualifyingDateBand : Nat) (bodilyInjury thirdPartyPropertyDamage : Prop) (awardCents : Nat) : Prop :=
  (qualifyingDateBand = 1 ∧ ((bodilyInjury ∧ 10000 ≤ awardCents) ∨ (thirdPartyPropertyDamage ∧ 20000 < awardCents))) ∨ (qualifyingDateBand = 2 ∧ thirdPartyPropertyDamage ∧ 25000 < awardCents) ∨ (qualifyingDateBand = 3 ∧ thirdPartyPropertyDamage ∧ 50000 < awardCents)

/-- Section 201. Lifting measures after payment or agreement. -/
def judgmentSuspensionMustBeLifted (qualifyingEarlyAccidentPayment qualifyingLaterAccidentPayment validCreditorAgreement : Prop) : Prop :=
  qualifyingEarlyAccidentPayment ∨ qualifyingLaterAccidentPayment ∨ validCreditorAgreement

/-- Section 202. Lifting after Société pays judgment. -/
def societePaymentSuspensionMustBeLifted (societeSatisfiedJudgment reimbursedFullAmountWithInterest agreedRegularInstalments : Prop) : Prop :=
  societeSatisfiedJudgment ∧ (reimbursedFullAmountWithInterest ∨ agreedRegularInstalments)

/-- Section 202.0.1. Registration and operation measures after repeated qualifying convictions. -/
def registrationMeasuresApply (qualifyingConvictions clerkNoticeReceived unrestrictedLicenceLaterIssued vehicleBusinessThirdPartyException approvedInterlockAndRequiredLicence : Prop) : Prop :=
  qualifyingConvictions ∧ clerkNoticeReceived ∧ ¬ unrestrictedLicenceLaterIssued ∧ ¬ vehicleBusinessThirdPartyException ∧ ¬ approvedInterlockAndRequiredLicence

/-- Section 202.0.2. Acquisition and leasing prohibition. -/
def acquisitionOrLeaseProhibited (subjectToSection202point0point1Measures acquiringOrLeasingRoadVehicle : Prop) : Prop :=
  subjectToSection202point0point1Measures ∧ acquiringOrLeasingRoadVehicle

/-- Section 202.0.3. Section 76.1.7 definitions. -/
def definitionsApply (determiningScopeOfSection202point0point1 : Prop) : Prop :=
  determiningScopeOfSection202point0point1

/-- Section 202.1. Protective statutory purpose. -/
def suspensionSafeguardPurpose (suspensionUnderDivision : Prop) : Prop :=
  suspensionUnderDivision

/-- Section 202.1.1. Geographic and personal scope. -/
def divisionScopeApplies (listedRoadOrLand drivingOrCareOrControl roadOrOffHighwayVehicle : Prop) : Prop :=
  listedRoadOrLand ∧ drivingOrCareOrControl ∧ roadOrOffHighwayVehicle

/-- Section 202.1.2. Impaired operation prohibition. -/
def impairedCareOrControlProhibited (coveredLicence drivingOrCareOrControl drivingAbilityImpaired : Prop) : Prop :=
  coveredLicence ∧ drivingOrCareOrControl ∧ drivingAbilityImpaired

/-- Section 202.1.3. Legal grounds for coordination test order. -/
def coordinationTestOrderAvailable (peaceOfficer reasonableSuspicionOfImpairment drivingOrCareOrControl : Prop) : Prop :=
  peaceOfficer ∧ reasonableSuspicionOfImpairment ∧ drivingOrCareOrControl

/-- Section 202.1.4. Immediate 24-hour suspension and exceptions. -/
def twentyFourHourSuspensionRequired (peaceOfficer reasonableGroundsAfterTests drivingOrCareOrControl suspendedUnder202point4Or202point4point1 : Prop) : Prop :=
  peaceOfficer ∧ reasonableGroundsAfterTests ∧ drivingOrCareOrControl ∧ ¬ suspendedUnder202point4Or202point4point1

/-- Section 202.2. Zero-alcohol rule for specified licence and driver classes. -/
def zeroAlcoholProhibitionApplies (coveredPerson drivingOrCareOrControl roadVehicle alcoholPresent : Prop) : Prop :=
  coveredPerson ∧ drivingOrCareOrControl ∧ roadVehicle ∧ alcoholPresent

/-- Section 202.2.0.1. Zero-alcohol rule for learner already holding driver licence. -/
def additionalLearnerProhibitionApplies (learnerAndDriverLicenceHolder coveredClassVehicle drivingOrCareOrControl alreadySubjectToSection202point2 alcoholPresent : Prop) : Prop :=
  learnerAndDriverLicenceHolder ∧ coveredClassVehicle ∧ drivingOrCareOrControl ∧ ¬ alreadySubjectToSection202point2 ∧ alcoholPresent

/-- Section 202.2.0.2. New motorcycle class zero-alcohol period. -/
def newMotorcycleClassProhibitionApplies (newlyAddedQualifyingClassNot6E coveredMotorcycle drivingOrCareOrControl outsideSection202point2 alcoholPresent withinCredited24Months : Prop) : Prop :=
  newlyAddedQualifyingClassNot6E ∧ coveredMotorcycle ∧ drivingOrCareOrControl ∧ outsideSection202point2 ∧ alcoholPresent ∧ withinCredited24Months

/-- Section 202.2.1. Guarded prospective vehicle zero-alcohol rule. -/
def prospectiveVehicleZeroAlcoholProhibitionApplies (verifiedCommencement outsideSection202point2 coveredVehicle drivingOrCareOrControl alcoholPresent specifiedException : Prop) : Prop :=
  verifiedCommencement ∧ outsideSection202point2 ∧ coveredVehicle ∧ drivingOrCareOrControl ∧ alcoholPresent ∧ ¬ specifiedException

/-- Section 202.2.1.1. Zero-alcohol prohibition for listed vehicles. -/
def passengerServiceVehicleProhibitionApplies (outside202point2And202point2point0point1 coveredBusMinibusTaxiOrEquivalent drivingOrCareOrControl alcoholPresent : Prop) : Prop :=
  outside202point2And202point2point0point1 ∧ coveredBusMinibusTaxiOrEquivalent ∧ drivingOrCareOrControl ∧ alcoholPresent

/-- Section 202.2.1.2. Heavy vehicle 50 mg threshold. -/
def heavyVehicleThresholdProhibitionApplies (qualifyingHeavyVehicle drivingOrCareOrControl statutoryException : Prop) (mgPer100mL : Nat) : Prop :=
  qualifyingHeavyVehicle ∧ drivingOrCareOrControl ∧ ¬ statutoryException ∧ 50 ≤ mgPer100mL

/-- Section 202.3. Legal authority for approved screening demand. -/
def screeningDemandAvailable (peaceOfficer reasonableAlcoholSuspicion personSubjectToListedProhibition : Prop) : Prop :=
  peaceOfficer ∧ reasonableAlcoholSuspicion ∧ personSubjectToListedProhibition

/-- Section 202.3.1. Government regulation on devices and training. -/
def screeningRegulationDutyComplies (prescribesMaintenance useConditions officerTraining : Prop) : Prop :=
  prescribesMaintenance ∧ useConditions ∧ officerTraining

/-- Section 202.4. Legal suspension categories and duration. -/
def alcoholSuspensionCategoryApplies (peaceOfficer drivingOrCareOrControl statutoryCategoryEstablished : Prop) : Prop :=
  peaceOfficer ∧ drivingOrCareOrControl ∧ statutoryCategoryEstablished

/-- Section 202.4.1. Ninety-day drug impairment suspension and guarded screening route. -/
def drugSuspensionRequired (peaceOfficer drivingOrCareOrControl impairmentEstablishedByQualifiedEvaluation verifiedScreeningClauseCommencement drugPresenceEstablishedByQualifiedScreening : Prop) : Prop :=
  peaceOfficer ∧ drivingOrCareOrControl ∧ (impairmentEstablishedByQualifiedEvaluation ∨ (verifiedScreeningClauseCommencement ∧ drugPresenceEstablishedByQualifiedScreening))


/-- Section 202.4. Separate statutory pathways, with proof and status established by the caller. -/
inductive AlcoholSuspensionRoute where
  | concentrationAtLeast80
  | section202point2Alcohol
  | additionalLearnerOrMotorcycleAlcohol
  | busMinibusOrTaxiAlcohol
  | heavyVehicleAtLeast50
  deriving DecidableEq

/-- Section 202.4. The first three routes carry 90 days; the others carry 24 hours. -/
def alcoholSuspensionHours : AlcoholSuspensionRoute → Nat
  | .concentrationAtLeast80 | .section202point2Alcohol | .additionalLearnerOrMotorcycleAlcohol =>
      90 * 24
  | .busMinibusOrTaxiAlcohol | .heavyVehicleAtLeast50 => 24

/-- Section 202.4, third paragraph. Prospective vehicle-class limitation. -/
def prospectiveVehicleLimitationApplies
    (verifiedCommencement underSection202point2point1 contravenes80mgRoute : Prop) : Prop :=
  verifiedCommencement ∧ underSection202point2point1 ∧ ¬ contravenes80mgRoute

end QuebecLaw.HighwaySafety.SeizureAndImpoundment

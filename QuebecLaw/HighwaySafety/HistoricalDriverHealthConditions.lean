namespace QuebecLaw.HighwaySafety.HistoricalDriverHealthConditions

/-- Section 23. Class III and private vehicle exception. -/
def classThreeCardiacEssentiallyInconsistent (verifiedHistoricalVersion classThreeCardiacDisturbance privateVehicleWithinMassException : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (classThreeCardiacDisturbance ∧ ¬ privateVehicleWithinMassException)

/-- Section 24. Cardiopathy by vehicle category and ventricular class. -/
def cardiopathyEssentiallyInconsistent (verifiedHistoricalVersion coveredHeavyBusMinibusOrEmergencyVehicle classThreeOrFourCardiopathy leftVentricleClassThree : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (coveredHeavyBusMinibusOrEmergencyVehicle ∧ (classThreeOrFourCardiopathy ∨ leftVentricleClassThree))

/-- Section 26. Historical classification of pacemaker-treated cardiac disturbance. -/
def pacemakerCardiacConditionRelativelyInconsistent (verifiedHistoricalVersion pacemakerTreatedCardiacDisturbance : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (pacemakerTreatedCardiacDisturbance)

/-- Section 27. Historical classification of valve replacement. -/
def valveReplacementRelativelyInconsistent (verifiedHistoricalVersion valveReplacementTreatedCardiacDisturbance : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (valveReplacementTreatedCardiacDisturbance)

/-- Section 28. Historical diastolic threshold. -/
def severeHypertensionEssentiallyInconsistent (verifiedHistoricalVersion hypertension : Prop) (diastolicMmHg : Nat) : Prop :=
  verifiedHistoricalVersion ∧ (hypertension ∧ 130 < diastolicMmHg)

/-- Section 29. Hypertension and listed vehicles. -/
def hypertensionEssentiallyInconsistentForListedVehicles (verifiedHistoricalVersion listedHeavyBusEmergencyTaxiOrLargerPrivateVehicle qualifyingHypertension : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (listedHeavyBusEmergencyTaxiOrLargerPrivateVehicle ∧ qualifyingHypertension)

/-- Section 30. Hypertension and smaller private vehicles. -/
def hypertensionRelativelyInconsistentForSmallerPrivateVehicle (verifiedHistoricalVersion privateVehicleAtMost2500Kg qualifyingHypertension : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (privateVehicleAtMost2500Kg ∧ qualifyingHypertension)

/-- Section 31. Historical classification of aortic aneurysm with surgical indication. -/
def aneurysmEssentiallyInconsistent (verifiedHistoricalVersion aorticAneurysmForWhichSurgeryIndicated : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (aorticAneurysmForWhichSurgeryIndicated)

/-- Section 32. Specified cardiovascular effects. -/
def cardiovascularConditionRelativelyInconsistent (verifiedHistoricalVersion cardiacOrVascularCondition recognizedCauseOfListedEffects : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (cardiacOrVascularCondition ∧ recognizedCauseOfListedEffects)

/-- Section 33. Limb loss or immobilization with safe-driving proof exception. -/
def limbConditionEssentiallyInconsistent (verifiedHistoricalVersion listedLossOrImmobilization safeDrivingProvedForLicenceClassToSociete : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (listedLossOrImmobilization ∧ ¬ safeDrivingProvedForLicenceClassToSociete)

/-- Section 40. Other musculoskeletal conditions. -/
def otherMusculoskeletalConditionRelativelyInconsistent (verifiedHistoricalVersion musculoskeletalDiseaseOrDeficiency outsideSection33 : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (musculoskeletalDiseaseOrDeficiency ∧ outsideSection33)

/-- Section 41. Psychiatric disorders with listed serious effects. -/
def seriousPsychiatricEffectsEssentiallyInconsistent (verifiedHistoricalVersion psychiatricDisorder medicallyEstablishedListedSeriousEffects : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (psychiatricDisorder ∧ medicallyEstablishedListedSeriousEffects)

/-- Section 42. Slight or moderate psychiatric disorder. -/
def slightOrModeratePsychiatricDisorderRelativelyInconsistent (verifiedHistoricalVersion slightOrModeratePsychiatricDisorder : Prop) : Prop :=
  verifiedHistoricalVersion ∧ (slightOrModeratePsychiatricDisorder)

/-- Section 43. Recurrent psychiatric condition by vehicle class. -/
def recurrentPsychiatricConditionEssentiallyInconsistent (verifiedHistoricalVersion listedVehicle recurrentPsychosisOrMajorPsychiatricDisorder underMedicalSupervision : Prop) (asymptomaticMonths : Nat) : Prop :=
  verifiedHistoricalVersion ∧ (listedVehicle ∧ recurrentPsychosisOrMajorPsychiatricDisorder ∧ (asymptomaticMonths < 12 ∨ ¬ underMedicalSupervision))


/-- Section 24. Left ventricle categories from the text, using hundredths of a percent. -/
def ventricularClass (verifiedHistoricalVersion : Bool) (ejectionFraction : Nat) : Option Nat :=
  if !verifiedHistoricalVersion then none
  else if 5000 < ejectionFraction then some 1
  else if 3500 ≤ ejectionFraction ∧ ejectionFraction ≤ 4900 then some 2
  else if ejectionFraction < 3500 then some 3 else none

/-- Sections 29 and 30. Treated pressure criterion as written in the historical text. -/
def hypertensionCategoryApplies (verifiedHistoricalVersion hypertension notUnderControl : Prop)
    (diastolicMmHg treatedDiastolicMmHg : Nat) : Prop :=
  verifiedHistoricalVersion ∧ hypertension ∧
    (notUnderControl ∨ (diastolicMmHg ≤ 130 ∧ 110 ≤ treatedDiastolicMmHg))

/-- Section 43. Recurrence counts within the statutory windows. -/
def recurrenceThresholdMet (verifiedHistoricalVersion : Prop)
    (episodesInOneYear episodesInThreeYears : Nat) : Prop :=
  verifiedHistoricalVersion ∧ (2 ≤ episodesInOneYear ∨ 3 ≤ episodesInThreeYears)

end QuebecLaw.HighwaySafety.HistoricalDriverHealthConditions

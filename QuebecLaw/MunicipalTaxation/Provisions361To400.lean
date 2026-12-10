namespace QuebecLaw.MunicipalTaxation.Provisions361To400

/-- F-2.1, s. 231: Thirty-day permit charge cap and initial ninety-day distinction for trailers at most nine metres. -/
def TrailerPermitThirtyDayChargeGate (trailerInLocalTerritory : Prop) (lengthCentimetres priorConsecutiveDays chargeDollars : Nat) : Prop :=
  trailerInLocalTerritory ∧ chargeDollars ≤ 10 ∧ (lengthCentimetres ≤ 900 → 90 ≤ priorConsecutiveDays)

/-- F-2.1, s. 231.1: Exemption gate for a rectory outside assessment unit entered in church's name. -/
def RectoryTaxExemptionPositiveGate (rectoryOfQuebecIncorporatedChurch includedInUnitEnteredInChurchName : Prop) : Prop :=
  rectoryOfQuebecIncorporatedChurch ∧ ¬ includedInUnitEnteredInChurchName

/-- F-2.1, s. 231.2: Tax-exemption gate linked to regulated eligibility and recognized trapping activity. -/
def TrappingCampTaxExemptionPartialGate (campInUnitEnteredForCoveredIndigenousPerson coveredRecognizedTrappingActivity : Prop) : Prop :=
  campInUnitEnteredForCoveredIndigenousPerson ∧ coveredRecognizedTrappingActivity

/-- F-2.1, s. 231.3: School-tax valuation cap in dollars for otherwise eligible agricultural land, using whole hectares. -/
def agriculturalSchoolTaxValueCapForWholeHectares (hectares : Nat) : Nat :=
  375 * hectares

/-- F-2.1, s. 231.3.1: Government power to limit qualifying agricultural-land valuation after ministerial recommendation. -/
def GovernmentAgriculturalLandTaxValueLimitPowerAvailable (qualifyingMunicipalPropertyTax agriculturalMinisterRecommended : Prop) : Prop :=
  qualifyingMunicipalPropertyTax ∧ agriculturalMinisterRecommended

/-- F-2.1, s. 231.4: Subtracts half qualifying tank value, with result in half-dollar units. -/
def oilRefineryTaxValueInHalfDollarUnits (refineryValueDollars qualifyingTankValueDollars : Nat) : Nat :=
  2 * refineryValueDollars - qualifyingTankValueDollars

/-- F-2.1, s. 232: Ordinary business establishment based on covered activity and railway roadbed exclusion. -/
def CommercialDevelopmentOrdinaryBusinessEstablishmentGate (unitMustBeEnteredOnPropertyRoll coveredActivityOtherThanEmploymentOrOffice solelyRailwayRoadbedUnder47 : Prop) : Prop :=
  unitMustBeEnteredOnPropertyRoll ∧ coveredActivityOtherThanEmploymentOrOffice ∧ ¬ solelyRailwayRoadbedUnder47

/-- F-2.1, s. 236: Excluded covered government activities cannot ground association assessment. -/
def CommercialAssessmentCoveredGovernmentActivityBar (coveredGovernmentOrMandataryActivity : Prop) : Prop :=
  coveredGovernmentOrMandataryActivity

/-- F-2.1, s. 243.1: Commission may grant recognition under division for covered exemption. -/
def MunicipalTaxRecognitionCommissionAuthorityAvailable (recognitionSatisfiesDivision : Prop) : Prop :=
  recognitionSatisfiesDivision

/-- F-2.1, s. 243.2: Recognition identifies person, immovable and user. -/
def MunicipalTaxRecognitionRequiredIdentificationSatisfied (statesRecognizedPerson statesImmovable statesUser : Prop) : Prop :=
  statesRecognizedPerson ∧ statesImmovable ∧ statesUser

/-- F-2.1, s. 243.3: Roll-named person may qualify under listed basis. -/
def PropertyTaxRecognitionApplicantPositiveGate (unitEnteredInPersonsName coveredStatutoryBasis : Prop) : Prop :=
  unitEnteredInPersonsName ∧ coveredStatutoryBasis

/-- F-2.1, s. 243.4: Ordinary eligible person is one otherwise liable for association assessment. -/
def CommercialAssessmentRecognitionOrdinaryApplicantEligible (personWouldOtherwisePayAssociationAssessment : Prop) : Prop :=
  personWouldOtherwisePayAssociationAssessment

/-- F-2.1, s. 243.5: Reapplication bar within five years absent statutory sworn explanation. -/
def MunicipalTaxRecognitionReapplicationRestrictionApplies (priorRefusal withinFiveYears swornChangedCircumstancesExplanation : Prop) : Prop :=
  priorRefusal ∧ withinFiveYears ∧ ¬ swornChangedCircumstancesExplanation

/-- F-2.1, s. 243.6: Recognized person or named user must be a nonprofit legal person. -/
def MunicipalTaxRecognitionNonprofitConditionSatisfied (nonprofitLegalPerson : Prop) : Prop :=
  nonprofitLegalPerson

/-- F-2.1, s. 243.6.1: Specified legal persons ineligible. -/
def NamedMuseumMunicipalTaxRecognitionBar (legalPersonIsOneOfListedEntities : Prop) : Prop :=
  legalPersonIsOneOfListedEntities

/-- F-2.1, s. 243.7: Nonqualifying lodging excluded despite baseline use requirement. -/
def MunicipalTaxRecognitionLodgingUseGate (useMeets243Point8 lodgingUse temporaryOrEducationalLodging : Prop) : Prop :=
  useMeets243Point8 ∧ (lodgingUse → temporaryOrEducationalLodging)

/-- F-2.1, s. 243.8: Eligible nonprofit activities must be the main use. -/
def MunicipalTaxRecognitionMainUseRequirement (eligibleActivities mainUseOfImmovable withoutPecuniaryGain : Prop) : Prop :=
  eligibleActivities ∧ mainUseOfImmovable ∧ withoutPecuniaryGain

/-- F-2.1, s. 243.9: Income or performance through a mandatary alone does not remove eligibility. -/
def MunicipalRecognitionActivityIncomeOrMandateAloneDoesNotDisqualify (eligibleActivity soleGroundIncomeOrAgency : Prop) : Prop :=
  eligibleActivity ∧ soleGroundIncomeOrAgency

/-- F-2.1, s. 243.10: Listed artistic endeavours qualify under relevant subparagraphs. -/
def MunicipalRecognitionListedArtisticFieldGate (withinListedArtisticField : Prop) : Prop :=
  withinListedArtisticField

/-- F-2.1, s. 243.10.1: Conservation must be for a museum under referenced eligible-activity rule. -/
def MunicipalRecognitionConservationForMuseumRequired (conservationCarriedOnForMuseum : Prop) : Prop :=
  conservationCarriedOnForMuseum

/-- F-2.1, s. 243.10.2: Lessor must hold Civil Code recognition for immovable concerned. -/
def MunicipalRecognitionLessorCivilCodeRecognitionGate (lessorHoldsCivilCodeArticle1979RecognitionForImmovable : Prop) : Prop :=
  lessorHoldsCivilCodeArticle1979RecognitionForImmovable

end QuebecLaw.MunicipalTaxation.Provisions361To400

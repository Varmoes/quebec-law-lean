namespace QuebecLaw.HighwaySafety.RegulatoryPenaltiesAndTransition

/-- Section 619.5. Displacement-based acquisition and additional duties. -/
def engineClassDutyRegulationAuthorized (governmentRegulation definesVehicleClassByDisplacement fixesAmountsOrCalculationMethods : Prop) : Prop :=
  governmentRegulation ∧ definesVehicleClassByDisplacement ∧ fixesAmountsOrCalculationMethods

/-- Section 620. Recycler and report regulation powers. -/
def reportingRegulationAuthorized (governmentRegulation recyclerRegisterFormOrRetention majorComponentsForSection155 peaceOfficerReportFormContentOrTransmission limitedPropertyDamageAccidentReporting : Prop) : Prop :=
  governmentRegulation ∧ (recyclerRegisterFormOrRetention ∨ majorComponentsForSection155 ∨ peaceOfficerReportFormContentOrTransmission ∨ limitedPropertyDamageAccidentReporting)

/-- Section 620.1. Power to depart from listed rules for prescribed detection use. -/
def detectionSystemDepartureAuthorized (governmentRegulation specifiedDetectionUse provisionListed ministerRecommended governmentConsidersInconsistent : Prop) : Prop :=
  governmentRegulation ∧ specifiedDetectionUse ∧ provisionListed ∧ ministerRecommended ∧ governmentConsidersInconsistent

/-- Section 621. Regulatory authority for vehicle standards and related duties. -/
def vehicleRegulatoryTopicAuthorized (governmentRegulation topicWithinOperativeParagraph621 : Prop) : Prop :=
  governmentRegulation ∧ topicWithinOperativeParagraph621

/-- Section 622. Legal authority for dangerous-substances transportation regulation. -/
def dangerousGoodsRegulatoryAuthority (governmentRegulation coveredTransportationTopic coveredHighwayRoadOrLand : Prop) : Prop :=
  governmentRegulation ∧ coveredTransportationTopic ∧ coveredHighwayRoadOrLand

/-- Section 624. Société fee and other rulemaking authority. -/
def societeFeeRegulationAuthorized (societeRegulation scopeWithinSection624 : Prop) : Prop :=
  societeRegulation ∧ scopeWithinSection624

/-- Section 625. Government approval of specified Société regulations. -/
def governmentApprovalRequired (regulationUnderListed624Paragraph feeExemptionOrReductionUnder624point11ForListedFees : Prop) : Prop :=
  regulationUnderListed624Paragraph ∨ feeExemptionOrReductionUnder624point11ForListedFees

/-- Section 626. Municipal regulation and regional limitation. -/
def municipalRegulationAuthorized (bylawOrAuthorizedOrdinance topicWithinSection626 regionalCountyMunicipality regionalPark : Prop) : Prop :=
  bylawOrAuthorizedOrdinance ∧ topicWithinSection626 ∧ (regionalCountyMunicipality → regionalPark)

/-- Section 627. Ministerial approval before effect. -/
def municipalInstrumentApprovalRequired (municipalInstrument inEnumeratedTransportSubject remuneratedTransportationException : Prop) : Prop :=
  municipalInstrument ∧ inEnumeratedTransportSubject ∧ ¬ remuneratedTransportationException

/-- Section 628. Effect of approval withdrawal. -/
def withdrawalOfApprovalEndsEffect (approvalWithdrawn applicableWithdrawalNoticePublished specifiedDateReached : Prop) : Prop :=
  approvalWithdrawn ∧ applicableWithdrawalNoticePublished ∧ specifiedDateReached

/-- Section 629. Agreement and exemptions. -/
def interjurisdictionalAgreementAuthorized (ministerOrSociete lawfulAgreement otherGovernmentDepartmentOrBody matterUnderCode : Prop) : Prop :=
  ministerOrSociete ∧ lawfulAgreement ∧ otherGovernmentDepartmentOrBody ∧ matterUnderCode

/-- Section 630. Penalties for substantially equivalent offences. -/
def equivalentOffencePenaltyApplies (agreementProvidesPenalty substantiallyEquivalentOffence convictionInPartyJurisdiction coveredIndictableOrDemeritOrFineDefaultRoute : Prop) : Prop :=
  agreementProvidesPenalty ∧ substantiallyEquivalentOffence ∧ convictionInPartyJurisdiction ∧ coveredIndictableOrDemeritOrFineDefaultRoute

/-- Section 631. Implementing regulation and publication exception. -/
def implementationRegulationAuthorized (governmentRegulation necessaryToGiveEffectToSection629Agreement : Prop) : Prop :=
  governmentRegulation ∧ necessaryToGiveEffectToSection629Agreement

/-- Section 632. Court of Québec review. -/
def penaltyReviewAvailable (convictedInPartyJurisdiction applicationBeforeCourtOfQuebecJudge : Prop) : Prop :=
  convictedInPartyJurisdiction ∧ applicationBeforeCourtOfQuebecJudge

/-- Section 633. Special permits on enumerated grounds. -/
def specialPermitMayIssue (outsideRegulatoryRequirement consultedSociete exceptionalCircumstances safeTransportPromotion specifiedStatutoryPurpose : Prop) : Prop :=
  outsideRegulatoryRequirement ∧ consultedSociete ∧ (exceptionalCircumstances ∨ safeTransportPromotion ∨ specifiedStatutoryPurpose)

/-- Section 633.1. Vehicle restrictions and pilot-project powers. -/
def vehicleModelRestrictionAuthorized (consultedSociete modelOrClassEndangersPersonsAndProperty orderIncludesCommentOpportunity : Prop) (durationDays : Nat) : Prop :=
  consultedSociete ∧ modelOrClassEndangersPersonsAndProperty ∧ orderIncludesCommentOpportunity ∧ durationDays ≤ 180

/-- Section 633.2. Temporary suspension of statutory or regulatory rules. -/
def temporarySuspensionMayBeOrdered (order publicInterest noLikelyCompromiseToSafety societeConsulted periodSpecified : Prop) : Prop :=
  order ∧ publicInterest ∧ noLikelyCompromiseToSafety ∧ societeConsulted ∧ periodSpecified

/-- Section 634. Minister’s highway classification. -/
def highwayClassificationAuthorized (ministerClassifiesPublicHighway forCodePurposes : Prop) : Prop :=
  ministerClassifiesPublicHighway ∧ forCodePurposes

/-- Section 634.1. Autoroute jurisdiction and exceptions. -/
def autorouteEnforcementAuthorized (surete municipalForceAssigned municipalOfficerTravellingInDuties highwayControllerUnder519point67 : Prop) : Prop :=
  surete ∨ municipalForceAssigned ∨ municipalOfficerTravellingInDuties ∨ highwayControllerUnder519point67

/-- Section 634.2. Issuing autoroute statement of offence. -/
def autorouteStatementAuthorizationAvailable (peaceOfficerUnder634point1 prosecutorAuthorized : Prop) : Prop :=
  peaceOfficerUnder634point1 ∧ prosecutorAuthorized

/-- Section 636. Stop demand and driver compliance. -/
def stopRequirementComplies (readilyRecognizablePeaceOfficer actingWithinEnumeratedDuties requiredRoadVehicleStop driverCompliedWithoutDelay : Prop) : Prop :=
  readilyRecognizablePeaceOfficer ∧ actingWithinEnumeratedDuties ∧ requiredRoadVehicleStop → driverCompliedWithoutDelay

/-- Section 636.2. Officer possession and impoundment authority. -/
def vehicleImpoundmentPowerAvailable (peaceOfficer actingWithinEnumeratedDuties reasonableGroundsForListedOffence : Prop) : Prop :=
  peaceOfficer ∧ actingWithinEnumeratedDuties ∧ reasonableGroundsForListedOffence

/-- Section 636.3. Custodian duties and disposal of unclaimed vehicle. -/
def unclaimedVehicleDisposalRequired (impoundedByHighwayController remainedUnclaimed : Prop) (daysSinceImpoundment : Nat) : Prop :=
  impoundedByHighwayController ∧ remainedUnclaimed ∧ 40 ≤ daysSinceImpoundment

/-- Section 637. Confiscation and delivery to Société. -/
def unauthorizedItemConfiscationAuthorized (peaceOfficer coveredUnauthorizedPlateOrSticker : Prop) : Prop :=
  peaceOfficer ∧ coveredUnauthorizedPlateOrSticker


/-- Section 622(8). Permissible penalty brackets follow the regulated offence grade and actor. -/
inductive OffenceGrade where
  | lower
  | middle
  | higher
  deriving DecidableEq

def dangerousGoodsFineBounds (isDriver : Bool) (grade : OffenceGrade) : Nat × Nat :=
  match isDriver, grade with
  | true, .lower => (90, 270)
  | true, .middle | false, .lower => (175, 525)
  | true, .higher | false, .middle => (350, 1050)
  | false, .higher => (700, 2100)

/-- Section 633.1. Initial pilot duration and optional extension. -/
def pilotProjectDurationComplies
    (autonomousVehicle ministerConsidersExtensionNecessary : Prop)
    (durationYears extensionYears : Nat) : Prop :=
  (autonomousVehicle → durationYears ≤ 5) ∧
    (¬ autonomousVehicle → durationYears ≤ 3) ∧
    extensionYears ≤ 2 ∧ (extensionYears > 0 → ministerConsidersExtensionNecessary)

end QuebecLaw.HighwaySafety.RegulatoryPenaltiesAndTransition

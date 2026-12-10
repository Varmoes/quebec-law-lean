namespace QuebecLaw.RemuneratedPassengerTransport.Provisions109To162

/-- T-11.2 s. 107. Identity and evidence of capacity on request.. -/
def inspectorIdentificationComplies
    (requested identified credentialOrPeaceOfficerBadgeShown : Prop) : Prop :=
  requested → identified ∧ credentialOrPeaceOfficerBadgeShown

/-- T-11.2 s. 108. Investigator authorization and scope.. -/
def passengerTransportInvestigatorAuthorized
    (matterConcernsAct peaceOfficer authorizedByMinisterOrCommission : Prop) : Prop :=
  matterConcernsAct ∧ (peaceOfficer ∨ authorizedByMinisterOrCommission)

/-- T-11.2 s. 109. Threshold process and third-party scope. -/
def investigationProductionOrderApplicationCore
    (offenceInvestigation competentJudicialOfficer exParteApplication
      swornWrittenInformationByInvestigator targetNotPersonInvestigated : Prop) : Prop :=
  offenceInvestigation ∧ competentJudicialOfficer ∧ exParteApplication ∧
    swornWrittenInformationByInvestigator ∧ targetNotPersonInvestigated

/-- T-11.2 s. 110. Legal seizure gates. -/
def passengerTransportVehicleSeizureAuthorized
    (inspectorOrInvestigator reasonableGroundsVehicleUsedInOffence offenceUnder172Para1a
      userCouldAbscond : Prop) : Prop :=
  inspectorOrInvestigator ∧ reasonableGroundsVehicleUsedInOffence ∧ (offenceUnder172Para1a ∨
    userCouldAbscond)

/-- T-11.2 s. 111. Mandatory immediate suspension and distinct 7/30/90-day function for qualifying prior offences.. -/
def driverLicenceImmediateSuspensionRequired
    (inspectorReasonableGroundsOf172Para1bContravention : Prop) : Prop :=
  inspectorReasonableGroundsOf172Para1bContravention

/-- T-11.2 s. 112. Impoundment tied to suspension period. -/
def transportVehicleImpoundmentPeriodMatchesSuspension
    (suspensionDays impoundmentDays : Nat) (suspendedUnder111 : Prop) : Prop :=
  suspendedUnder111 ∧ impoundmentDays = suspensionDays

/-- T-11.2 s. 113. Judicial relief and merits. -/
def driverSuspensionMayBeLifted
    (suspensionUnder111 establishesNo172Para1bContravention competentCourtOfQuebecJudge : Prop) :
      Prop :=
  suspensionUnder111 ∧ establishesNo172Para1bContravention ∧ competentCourtOfQuebecJudge

/-- T-11.2 s. 114. Owner recovery route according to driver status. -/
def seizedAutomobileOwnerRecoveryAuthorized
    (courtAuthorized ownerWasDriver reasonableForeseeability noContraventionEstablished : Prop) :
      Prop :=
  courtAuthorized ∧ ((¬ ownerWasDriver ∧ ¬ reasonableForeseeability) ∨ (ownerWasDriver ∧
    noContraventionEstablished))

/-- T-11.2 s. 115. Penalty for Highway Safety Code sections 105–106.. -/
def section111SuspensionCountsAsPenalty (suspensionUnder111 : Prop) : Prop :=
  suspensionUnder111

/-- T-11.2 s. 116. Official good-faith acts.. -/
def inspectorOrInvestigatorProsecutionBarred
    (inspectorOrInvestigator goodFaith actedInFunctions : Prop) : Prop :=
  inspectorOrInvestigator ∧ goodFaith ∧ actedInFunctions

/-- T-11.2 s. 117. Automatic cancellation and separate same-duration suspension rule. -/
def qualifiedDriverAuthorizationCancelledWithoutFormality
    (qualifiedDriver licenceCancelledUnderCode restrictedLicenceIssuedUnder118 : Prop) : Prop :=
  qualifiedDriver ∧ licenceCancelledUnderCode ∧ ¬ restrictedLicenceIssuedUnder118

/-- T-11.2 s. 118. Safety-based power. -/
def automobileRightToMaintainInOperationMayBeWithdrawn
    (saaqInformed qualifyingPersonEndangersRoadUsersByContravention : Prop) : Prop :=
  saaqInformed ∧ qualifyingPersonEndangersRoadUsersByContravention

/-- T-11.2 s. 119. Written notice and minimum observations period.. -/
def priorNoticeForSection118Complies
    (observationDays : Nat) (writtenAdministrativeJusticeNoticeToDriver : Prop) : Prop :=
  writtenAdministrativeJusticeNoticeToDriver ∧ 15 ≤ observationDays

/-- T-11.2 s. 120. Investigation and safety prerequisite. -/
def commissionSafetySuspensionMayBeOrdered
    (commissionAwareOfQualifyingCharge qualifiedDriver investigatedAndFoundUserSafetyCompromised :
      Prop) : Prop :=
  commissionAwareOfQualifyingCharge ∧ qualifiedDriver ∧ investigatedAndFoundUserSafetyCompromised

/-- T-11.2 s. 121. Automatic cancellation. -/
def driverAuthorizationCancelledByOperationOfLaw
    (saaqAuthorization foundGuiltyOfSection11Para1Or2 : Prop) : Prop :=
  saaqAuthorization ∧ foundGuiltyOfSection11Para1Or2

/-- T-11.2 s. 122. Written request route. -/
def driverVoluntaryAuthorizationCancellationRequired
    (saaqGrantedAuthorization driverRequestedInWriting authorizationNotSuspended : Prop) : Prop :=
  saaqGrantedAuthorization ∧ driverRequestedInWriting ∧ authorizationNotSuspended

/-- T-11.2 s. 123. Discretionary suspension or cancellation.. -/
def driverAuthorizationDiscretionaryActionGround
    (falseOrMateriallyMisleadingAuthorizationSubmission breachNotCoveredBy121Or122 : Prop) : Prop :=
  falseOrMateriallyMisleadingAuthorizationSubmission ∨ breachNotCoveredBy121Or122

/-- T-11.2 s. 124. Prior notice and minimum time.. -/
def driverAuthorizationAdverseNoticeComplies
    (observationDays : Nat) (writtenAdministrativeJusticeNoticeToDriver : Prop) : Prop :=
  writtenAdministrativeJusticeNoticeToDriver ∧ 15 ≤ observationDays

/-- T-11.2 s. 125. Return obligation. -/
def driverMustReturnPermit
    (saaqAuthorizationCancelled suspensionLongerThanRegulatedPeriod : Prop) : Prop :=
  saaqAuthorizationCancelled ∨ suspensionLongerThanRegulatedPeriod

/-- T-11.2 s. 126. Notice to owner of other person's automobile. -/
def driverMustNotifyAutomobileOwner
    (usesAuthorizedAutomobileOwnedByOther authorizationSuspendedOrCancelledBySaaq : Prop) : Prop :=
  usesAuthorizedAutomobileOwnedByOther ∧ authorizationSuspendedOrCancelledBySaaq

/-- T-11.2 s. 127. Mandatory cancellation for enumerated cases. -/
def automobileAuthorizationMandatoryCancellationGround (ownerInListedMandatorySituation : Prop) : Prop :=
  ownerInListedMandatorySituation

/-- T-11.2 s. 128. Discretionary action grounds.. -/
def automobileAuthorizationDiscretionaryActionGround
    (falseOrMateriallyMisleadingAuthorizationSubmission ownerBreachNotCoveredBy127 : Prop) : Prop :=
  falseOrMateriallyMisleadingAuthorizationSubmission ∨ ownerBreachNotCoveredBy127

/-- T-11.2 s. 129. Owner's written notice and opportunity.. -/
def automobileAuthorizationAdverseNoticeComplies
    (observationDays : Nat) (writtenAdministrativeJusticeNoticeToOwner : Prop) : Prop :=
  writtenAdministrativeJusticeNoticeToOwner ∧ 15 ≤ observationDays

/-- T-11.2 s. 130. Return section 26 document.. -/
def automobileAuthorizationDocumentReturnRequired
    (saaqAutomobileAuthorizationSuspendedOrCancelled : Prop) : Prop :=
  saaqAutomobileAuthorizationSuspendedOrCancelled

/-- T-11.2 s. 131. Two-year recurring document obligation after registration.. -/
def registeredDriverDocumentRefreshIntervalYears : Nat := 2

/-- T-11.2 s. 132. Driver striking grounds. -/
def systemOperatorMustStrikeDriverRegistration
    (learnedQualifyingConviction driverDidNotProvideRequiredDocument learnedOtherStrikingGround :
      Prop) : Prop :=
  learnedQualifyingConviction ∨ driverDidNotProvideRequiredDocument ∨ learnedOtherStrikingGround

/-- T-11.2 s. 133. Prompt written disclosure duty.. -/
def registrantWrittenNoticeToOperatorRequired
    (driverAwareOfSuspensionOrStrikeGround ownerAwareOfAutomobileStrikeGround : Prop) : Prop :=
  driverAwareOfSuspensionOrStrikeGround ∨ ownerAwareOfAutomobileStrikeGround

/-- T-11.2 s. 134. Selected suspension or cancellation grounds.. -/
def systemAuthorizationDiscretionaryActionGround
    (lateInsuranceContributionOrAnnualDues coveredPersonConviction materialFalseSubmission
      operator172Para1cConviction otherListedGround : Prop) : Prop :=
  lateInsuranceContributionOrAnnualDues ∨ coveredPersonConviction ∨ materialFalseSubmission ∨
    operator172Para1cConviction ∨ otherListedGround

/-- T-11.2 s. 135. Operator notice, driver cessation and dispatch cessation triggered. -/
def systemAuthorizationCessationDutiesTriggered
    (commissionSuspendedOrCancelledAuthorization : Prop) : Prop :=
  commissionSuspendedOrCancelledAuthorization

/-- T-11.2 s. 136. Prior written notice and time before section 134 decision.. -/
def systemOperatorAdverseNoticeComplies
    (observationDays : Nat) (writtenAdministrativeJusticeNoticeToOperator : Prop) : Prop :=
  writtenAdministrativeJusticeNoticeToOperator ∧ 15 ≤ observationDays

/-- T-11.2 s. 137. Operator cancellation prerequisites. -/
def voluntarySystemCancellationRequired
    (writtenRequest authorizationNotSuspended registeredDriversNotifiedAndStoppedByRequestDate
      dutiesPaid otherPrescribedConditions : Prop) : Prop :=
  writtenRequest ∧ authorizationNotSuspended ∧ registeredDriversNotifiedAndStoppedByRequestDate ∧
    dutiesPaid ∧ otherPrescribedConditions

/-- T-11.2 s. 138. Selected temporary governance intervention. -/
def commissionPublicInterestDirectorAppointmentAllowed
    (commissionConsidersAppointmentNecessaryForPublicInterest : Prop) : Prop :=
  commissionConsidersAppointmentNecessaryForPublicInterest

/-- T-11.2 s. 139. Excludes T-12 review except section 95 decisions.. -/
def transportActReviewExcluded (commissionDecision decisionUnder95 : Prop) : Prop :=
  commissionDecision ∧ ¬ decisionUnder95

/-- T-11.2 s. 140. Reciprocal information duty. -/
def commissionSaaqDecisionInformationSharingRequired
    (requestedByOtherBody requiredForDecisionUnderAct : Prop) : Prop :=
  requestedByOtherBody ∧ requiredForDecisionUnderAct

/-- T-11.2 s. 141. Administrative agreements and necessity.. -/
def passengerTransportAdministrativeAgreementAuthorized
    (commissionOrSaaq eligibleMinisterOrBody necessaryForActPurposes : Prop) : Prop :=
  commissionOrSaaq ∧ eligibleMinisterOrBody ∧ necessaryForActPurposes

/-- T-11.2 s. 141.1. Information routing to Minister.. -/
def commissionMustTransmitReceivedOperatorInformation
    (ministerRequested receivedFromOperatorOrDispatcherUnderAct : Prop) : Prop :=
  ministerRequested ∧ receivedFromOperatorOrDispatcherUnderAct

/-- T-11.2 s. 142. Selected regulation power. -/
def governmentMayRegulatePassengerTransportCollection
    (concernsCollectingDutiesOrSumsUnderAct : Prop) : Prop :=
  concernsCollectingDutiesOrSumsUnderAct

/-- T-11.2 s. 143. Legal gate for pilot. -/
def ministerAutonomousPilotRegulationAuthorized
    (consultedSaaq regulationForQualifyingPilot : Prop) : Prop :=
  consultedSaaq ∧ regulationForQualifyingPilot

/-- T-11.2 s. 144. Taxi classification. -/
def statutoryTaxiDefinitionCore
    (qualifiedAutomobile usedForRemuneratedPassengerTransport qualifyingFareCalculation : Prop) :
      Prop :=
  qualifiedAutomobile ∧ usedForRemuneratedPassengerTransport ∧ qualifyingFareCalculation

/-- T-11.2 s. 145. Required on taxis and prohibited on others. -/
def taxiDomelightRuleComplies (taxi : Bool) (hasRegulatedDomelight : Prop) : Prop :=
  if taxi then hasRegulatedDomelight else ¬ hasRegulatedDomelight

/-- T-11.2 s. 146. No refusal solely due to request means. -/
def taxiTripRequestRefusalGroundProhibited (refusalBecauseOfTripDistributionMethod : Prop) : Prop :=
  refusalBecauseOfTripDistributionMethod

/-- T-11.2 s. 147. Qualified taxi exclusivity for hail, in-person or oral telephone requests.. -/
def hailPersonalOrTelephoneRequestAcceptanceAllowed
    (qualifyingDirectRequest qualifiedDriver usesTaxiToOfferTransport : Prop) : Prop :=
  qualifyingDirectRequest ∧ qualifiedDriver ∧ usesTaxiToOfferTransport

/-- T-11.2 s. 148. Covered institution contract vehicle rule and bus exception.. -/
def coveredInstitutionTransportContractComplies
    (coveredInstitutionBeneficiaryTransport usesOnlyTaxis providedByBusOrMinibus : Prop) : Prop :=
  coveredInstitutionBeneficiaryTransport → usesOnlyTaxis ∨ providedByBusOrMinibus

/-- T-11.2 s. 149. Eligible public body, agreement and automobile. -/
def sharedTransportAgreementConditionsMet
    (publicBodyHasSharedTransportJurisdiction qualifyingAgreement
      automobileAuthorizedForAgreementOrRegisteredWithOperator : Prop) : Prop :=
  publicBodyHasSharedTransportJurisdiction ∧ qualifyingAgreement ∧
    automobileAuthorizedForAgreementOrRegisteredWithOperator

/-- T-11.2 s. 150. Section 47 and 49 exception.. -/
def carpoolingRegistrationExceptionApplies
    (driverSolelyOffersCarpooling automobileUnusedForOtherSystemPurpose : Prop) : Prop :=
  driverSolelyOffersCarpooling ∧ automobileUnusedForOtherSystemPurpose

/-- T-11.2 s. 151. Alternative daily duration and distance rules. -/
def carpoolingDailyLimitComplies
    (sameMetropolitanCommunityForAllTripEndpoints : Bool) (trips totalMinutes totalKm : Nat) : Prop
      :=
  if sameMetropolitanCommunityForAllTripEndpoints then trips ≤ 4 ∧ totalKm ≤ 100 else trips ≤ 2 ∧
    totalMinutes ≤ 780

/-- T-11.2 s. 152. Reasonable measures for prompt adapted vehicle availability.. -/
def adaptedAutomobileResponseDuty
    (operatorOrRegisteredDispatcher tripRequestRequiresAdaptedAutomobile : Prop) : Prop :=
  operatorOrRegisteredDispatcher ∧ tripRequestRequiresAdaptedAutomobile

/-- T-11.2 s. 153. Driver, training and examination requirements.. -/
def adaptedPassengerTransportDriverQualified
    (qualifiedDriver completedAdvancedTraining passedExamination : Prop) : Prop :=
  qualifiedDriver ∧ completedAdvancedTraining ∧ passedExamination

/-- T-11.2 s. 154. Certificate possession or regulated availability.. -/
def adaptedDriverCertificateCompliance
    (certificateInPossession availableToInspectorsOrInvestigatorsUnderRegulation : Prop) : Prop :=
  certificateInPossession ∨ availableToInspectorsOrInvestigatorsUnderRegulation

/-- T-11.2 s. 155. Restrictions on entrustment, registration and dispatch services.. -/
def adaptedVehicleAccessProhibited
    (coveredOwnerOperatorOrDispatcher driverNotQualifiedUnder153 : Prop) : Prop :=
  coveredOwnerOperatorOrDispatcher ∧ driverNotQualifiedUnder153

/-- T-11.2 s. 156. Regulatory authority.. -/
def adaptedVehicleAvailabilityRegulationAuthorized
    (territoryDetermined facilitatesRolloutAndAvailability : Prop) : Prop :=
  territoryDetermined ∧ facilitatesRolloutAndAvailability

/-- T-11.2 s. 157. Date-indexed fleet targets. -/
def lowEmissionFleetMinimumPercent
    (year : Nat) : Nat := if year < 2030 then 0 else if year < 2035 then 30 else if year < 2050 then
      50 else 100

/-- T-11.2 s. 158. Sets targets for both regulated classes.. -/
def commissionLowEmissionTargetDuty (authorizedOperator registeredDispatcher : Prop) : Prop :=
  authorizedOperator ∨ registeredDispatcher

/-- T-11.2 s. 159. Mandatory factors. -/
def commissionLowEmissionTargetFactorsConsidered
    (regionalCharacteristics materialResourcesAvailability : Prop) : Prop :=
  regionalCharacteristics ∧ materialResourcesAvailability

/-- T-11.2 s. 111. Count qualifying findings of guilt in the prior ten years. -/
def licenceSuspensionDays (qualifyingPriorOffences : Nat) : Nat :=
  match qualifyingPriorOffences with
  | 0 => 7
  | 1 => 30
  | _ => 90

/-- T-11.2 s. 117. Suspension of authority follows the licence suspension without formality. -/
def qualifiedDriverAuthorizationSuspensionMatchesLicence
    (licenceDays authorizationDays : Nat) (qualifiedDriver suspendedUnderHighwaySafetyCode : Prop) :
    Prop :=
  qualifiedDriver ∧ suspendedUnderHighwaySafetyCode ∧ licenceDays = authorizationDays

/-- T-11.2 s. 151. Common conditions apply under either daily limit. -/
def carpoolingCoreConditionsComply
    (passengerVehicle driverDeterminesDestination passengerTravelIncidental
      usedForRemuneratedTransportOnlyForCoveredTrips : Prop) : Prop :=
  passengerVehicle ∧ driverDeterminesDestination ∧ passengerTravelIncidental ∧
    usedForRemuneratedTransportOnlyForCoveredTrips

end QuebecLaw.RemuneratedPassengerTransport.Provisions109To162

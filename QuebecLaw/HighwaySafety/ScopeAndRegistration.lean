namespace QuebecLaw.HighwaySafety.ScopeAndRegistration


/-- Section 1. Vehicle-use scope covers public highways and specified private roads or lands. -/
def vehicleUseWithinCode
    (publicHighway specifiedPrivateRoadOrLand : Prop) : Prop :=
  publicHighway ∨ specifiedPrivateRoadOrLand

/-- Section 1. Where both speed limits apply, the lower limit prevails. -/
def combinedOffHighwaySpeedLimit (codeLimit offHighwayActLimit : Nat) : Nat :=
  min codeLimit offHighwayActLimit

/-- Section 2. Owner rules extend to the two statutory title arrangements and lease of at least one year. -/
def ownerProvisionsExtend
    (conditionalTitleToBecomeOwner useAsOwnerWithDutyToDeliverOver : Prop) (leaseMonths : Nat) : Prop :=
  conditionalTitleToBecomeOwner ∨ useAsOwnerWithDutyToDeliverOver ∨ 12 ≤ leaseMonths

/-- Section 3. Registered person responsible for Code offence imputable to owner. -/
def registeredPersonResponsible
    (registeredInPersonsName offenceImputableToOwner : Prop) : Prop :=
  registeredInPersonsName ∧ offenceImputableToOwner

/-- Section 3.1. General public-highway care, driver’s extra care toward vulnerable users and vulnerable users’ safety duty. -/
def publicHighwayCareDutySatisfied
    (travelsOnPublicHighway carefulAndConsiderate driverTowardVulnerableUser showedExtraCare vulnerableUser enhancesOwnSafety : Prop) : Prop :=
  travelsOnPublicHighway → (carefulAndConsiderate ∧ (driverTowardVulnerableUser → showedExtraCare) ∧ (vulnerableUser → enhancesOwnSafety))

/-- Section 4. Public highway definition uses public maintenance, public vehicular traffic and statutory exclusions. -/
def publicHighwayDefinitionSatisfied
    (maintainedAtPublicResponsibility roadOpenToPublicVehicularTraffic excludedHighway : Prop) : Prop :=
  maintainedAtPublicResponsibility ∧ roadOpenToPublicVehicularTraffic ∧ ¬ excludedHighway

/-- Section 5. Code includes partnership in person. -/
def statutoryPersonIncludesPartnership
    (partnership : Prop) : Prop :=
  partnership

/-- Section 5. Farm tractors fall within the reference to farm machines. -/
def statutoryFarmMachineIncludesTractor (farmTractor : Prop) : Prop :=
  farmTractor

/-- Section 5.1. Deemed care or control from driver position plus apparent risk of setting vehicle in motion. -/
def careOrControlDeemed
    (occupiesOrdinaryDriverSeatOrPosition riskVehicleSetInMotion : Prop) : Prop :=
  occupiesOrdinaryDriverSeatOrPosition ∧ riskVehicleSetInMotion

/-- Section 5.2. Published order may exclude a covered highway from public highway definition or specified provisions. -/
def governmentHighwayExclusionAvailable
    (coveredHighway publishedOrder : Prop) : Prop :=
  coveredHighway ∧ publishedOrder

/-- Section 5.3. Identifies road-vehicle advertising subject to targeted guidelines. -/
def advertisingGuidelineTarget
    (depictsRoadVehicle conveysCarelessness encouragesRecklessDangerousOrProhibitedBehaviour : Prop) : Prop :=
  depictsRoadVehicle ∧ conveysCarelessness ∧ encouragesRecklessDangerousOrProhibitedBehaviour

/-- Section 6. General road vehicle registration duty subject to statutory exemptions. -/
def roadVehicleMustBeRegistered
    (roadVehicle statutoryExemption : Prop) : Prop :=
  roadVehicle ∧ ¬ statutoryExemption

/-- Section 7. Owner applies to Société upon taking possession. -/
def registrationApplicationDueOnPossession
    (owner tookPossession : Prop) : Prop :=
  owner ∧ tookPossession

/-- Section 8. Owner newly residing in Québec applies within 90 days. -/
def newResidentApplicationWithinDeadline
    (owner establishedQuebecResidence : Prop) (daysAfterResidence : Nat) : Prop :=
  owner ∧ establishedQuebecResidence ∧ daysAfterResidence ≤ 90

/-- Section 9. Appointed agent may collect designated sums or conduct specified transactions. -/
def appointedRegistrationAgentMayAct
    (appointedBySociete collectionUnder21Or31Point1 specifiedRegistrationTransaction : Prop) : Prop :=
  appointedBySociete ∧ (collectionUnder21Or31Point1 ∨ specifiedRegistrationTransaction)

/-- Section 10. Registration by required register entry subsists while vehicle and owner unchanged. -/
def registrationSubsists
    (requiredInformationEntered sameVehicle sameOwner : Prop) : Prop :=
  requiredInformationEntered ∧ sameVehicle ∧ sameOwner

/-- Section 10.1. Registered person must renew registration certificate, plate or sticker on expiry. -/
def registrationDocumentRenewalDue
    (registeredPerson documentExpired : Prop) : Prop :=
  registeredPerson ∧ documentExpired

/-- Section 10.2. Covered class deemed registered when removable registration plate affixed. -/
def vehicleDeemedRegisteredByRemovablePlate
    (regulatedClass removablePlateAffixed : Prop) : Prop :=
  regulatedClass ∧ removablePlateAffixed

/-- Section 10.3. Plate issued by Société remains its property. -/
def plateRemainsSocieteProperty
    (issuedBySociete : Prop) : Prop :=
  issuedBySociete

/-- Section 10.4. Personalized plate requires eligible file, ownership or undertaking, fee and regulatory compliance. -/
def personalizedPlateMayIssue
    (hasRegistrationOrLicenceFile ownsVehicle undertookToOwn regulatedConditionsMet prescribedFeePaid : Prop) : Prop :=
  hasRegistrationOrLicenceFile ∧ (ownsVehicle ∨ undertookToOwn) ∧ regulatedConditionsMet ∧ prescribedFeePaid

/-- Section 11. Authorization and identification for eligible person or organization, when prescribed fee paid. -/
def accessibleParkingIdentificationAvailable
    (personWithDisability santeQuebec qualifiedPublicInstitution : Prop) (prescribedFeesPaid : Prop) : Prop :=
  (personWithDisability ∨ santeQuebec ∨ qualifiedPublicInstitution) ∧ prescribedFeesPaid

/-- Section 11.1. Thirty-day notice of address change or loss, theft or destruction of identification sticker or certificate. -/
def accessibleParkingChangeNoticeTimely
    (coveredChangeOrIncident : Prop) (daysElapsed : Nat) : Prop :=
  coveredChangeOrIncident ∧ daysElapsed ≤ 30

/-- Section 12. Certificate contains prescribed information. -/
def registrationCertificateContentsSatisfied
    (containsRegulationDeterminedInformation : Prop) : Prop :=
  containsRegulationDeterminedInformation

/-- Section 13.1. Minister of Revenue may verify apportioned fleet operation records on Société request. -/
def apportionedFleetAuditAvailable
    (societeRequested apportionedRegistrationUnder631 : Prop) : Prop :=
  societeRequested ∧ apportionedRegistrationUnder631

/-- Section 14. Farmer-owned farm machine exempt except farm tractor used on public highway. -/
def farmVehicleRegistrationExempt
    (farmerOwnsFarmMachine isFarmTractor usedOnPublicHighway : Prop) : Prop :=
  farmerOwnsFarmMachine ∧ ¬ (isFarmTractor ∧ usedOnPublicHighway)

/-- Section 15. Covered category exempt only off public highway, with dealer permit gate for inventory and delivery except qualifying trailers. -/
def conditionalOffHighwayExemption
    (usedOnPublicHighway coveredInventoryOrDelivery otherListedCategory dealerPermitted qualifyingLightTrailer : Prop) : Prop :=
  ¬ usedOnPublicHighway ∧ ((coveredInventoryOrDelivery ∧ (dealerPermitted ∨ qualifyingLightTrailer)) ∨ otherListedCategory)

/-- Section 17. Post-death transfer exempt if vehicle transferred again within seven days after qualifying delivery or receipt. -/
def estateResaleRegistrationExempt
    (ownershipTransferredFollowingDeath resaleByHeirOrParticularLegatee : Prop) (daysSinceDelivery : Nat) : Prop :=
  ownershipTransferredFollowingDeath ∧ resaleByHeirOrParticularLegatee ∧ daysSinceDelivery ≤ 7

end QuebecLaw.HighwaySafety.ScopeAndRegistration

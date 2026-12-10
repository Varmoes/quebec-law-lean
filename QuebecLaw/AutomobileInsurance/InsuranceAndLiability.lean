namespace QuebecLaw.AutomobileInsurance.InsuranceAndLiability


/-- Section 83.68. Deducts qualifying equivalent foreign disability benefit from income replacement. -/
def foreignDisabilityOffset
    (dualEntitlementFromAccident equivalentIncomeSecurityProgram : Bool)
    (incomeReplacement disabilityBenefit : Nat) : Nat :=
  if dualEntitlementFromAccident && equivalentIncomeSecurityProgram then
    incomeReplacement - disabilityBenefit
  else incomeReplacement

/-- Section 84. Mandatory owner and regulated operator liability coverage; optional delivery enterprise route modeled separately. -/
def liabilityContractRequired
    (ownerOfAutomobileOperatingInQuebec regulatedOperatorForRegisteredDriverNonOwnedAuto section101Exemption : Prop) : Prop :=
  ¬ section101Exemption ∧ (ownerOfAutomobileOperatingInQuebec ∨ regulatedOperatorForRegisteredDriverNonOwnedAuto)

/-- Section 84.1. Deems a person sustaining accident damage to an automobile or other property a Title III victim. -/
def propertyDamageVictim
    (personSustainedAccidentDamageToAutoOrOtherProperty : Prop) : Prop :=
  personSustainedAccidentDamageToAutoOrOtherProperty

/-- Section 85. Property damage, third-party vehicle and qualifying extra-Québec bodily injury coverage routes. -/
def requiredContractProtection
    (ownerOrDriverNotObtainingByTheft propertyDamageCanadaOrUS insuredOwnerDrivingThirdPartyAuto bodilyInjuryOutsideQuebecInCanadaOrUS : Prop) : Prop :=
  (ownerOrDriverNotObtainingByTheft ∧ (propertyDamageCanadaOrUS ∨ bodilyInjuryOutsideQuebecInCanadaOrUS)) ∨ insuredOwnerDrivingThirdPartyAuto

/-- Section 86. Models monetary floor despite contrary contract terms. -/
def statutoryProtectionFloor
    (contractualProtection statutoryAndRegulatoryFloor : Nat) : Nat :=
  max contractualProtection statutoryAndRegulatoryFloor

/-- Section 87. General mandatory liability amount of $50,000. -/
def ordinaryMinimumDollars : Nat :=
  50000

/-- Section 87.1. Title VIII.1 owner/operator minimum and higher mandatory amount where incorporated dangerous-goods condition is met. -/
def heavyVehicleMinimumDollars
    (qualifyingDangerousSubstanceQuantity : Bool) : Nat :=
  if qualifyingDangerousSubstanceQuantity then 2000000 else 1000000

/-- Section 88. Higher Canadian or US place-of-accident minimum; locally barred defences separately modeled. -/
def placeOfAccidentEffectiveLimit
    (subscribedLimit applicableLocalMinimum : Nat) : Nat :=
  max subscribedLimit applicableLocalMinimum

/-- Section 88.1. Statutory minimum and §88 clauses attach to qualifying supplementary cover when first contract ceases. -/
def supplementaryContractDeemedMinimumAndStipulations
    (immediatelyAboveFirstContract firstContractCeased : Prop) : Prop :=
  immediatelyAboveFirstContract ∧ firstContractCeased

/-- Section 89. Insurer pays full indemnity and has subrogation for the insured's portion that it paid. -/
def deductibleSubrogationAvailable
    (insurerPaidVictim portionRemainsInsuredLiability : Prop) : Prop :=
  insurerPaidVictim ∧ portionRemainsInsuredLiability

/-- Section 90. Automatic same-term, same-premium renewal unless effective contrary notice; notice timing and broker route modeled separately. -/
def sameTermAndPremiumRenewal
    (atMaturity effectiveContraryNotice : Prop) : Prop :=
  atMaturity ∧ ¬ effectiveContraryNotice

/-- Section 91. Post-initial-60-day cancellation grounds and writing; effect delays modeled separately. -/
def lateCancellationEligible
    (materialRiskAggravation premiumUnpaid writtenNotice : Prop) : Prop :=
  (materialRiskAggravation ∨ premiumUnpaid) ∧ writtenNotice

/-- Section 92. Limits ab initio avoidance to knowing fact and material misrepresentation or deceitful concealment. -/
def mayDemandVoidFromInception
    (knownFact misrepresentedOrDeceitfullyConcealed materialToReasonableInsurer : Prop) : Prop :=
  knownFact ∧ misrepresentedOrDeceitfullyConcealed ∧ materialToReasonableInsurer

/-- Section 93. Models the future disclosure obligation behind a verified commencement gate. -/
def premiumDocumentDisclosureRequired
    (commencementVerified statesPremium coveredCommissionOrNoBrokerMarketingDisclosure : Prop) : Prop :=
  commencementVerified ∧ statesPremium ∧ coveredCommissionOrNoBrokerMarketingDisclosure

/-- Section 94. Other-person insurance discharges owner only when identity declared and recorded in contract. -/
def otherPersonsInsuranceDischargesOwner
    (otherPersonInsured identityDeclared contractMentionsOwner : Prop) : Prop :=
  otherPersonInsured ∧ identityDeclared ∧ contractMentionsOwner

/-- Section 95. Bars challenge, opposition or intervention to covered seizure without proof of liability insurance. -/
def seizureChallengeBar
    (automobileCausedIndemnifiableAccident ownerProvesInsurance : Prop) : Prop :=
  automobileCausedIndemnifiableAccident ∧ ¬ ownerProvesInsurance

/-- Section 96. Owner statement, certificate and name; policy number and expiry unless §98 temporary certificate. -/
def societeDemandSatisfied
    (complianceAttested certificateFurnished insurerNamed temporaryCertificate policyNumberAndExpiry : Prop) : Prop :=
  complianceAttested ∧ certificateFurnished ∧ insurerNamed ∧ (¬ temporaryCertificate → policyNumberAndExpiry)

/-- Section 97. Free per-vehicle certificate, informational contents and garagist distinction. -/
def permanentCertificateCompliant
    (freePerVehicle insurerAndRelevantNamesAddresses policyNumberAndExpiry garagist designatedGaragist vehicleSpecsAndSerial prescribedDetails : Prop) : Prop :=
  freePerVehicle ∧ insurerAndRelevantNamesAddresses ∧ policyNumberAndExpiry ∧ prescribedDetails ∧ (garagist → designatedGaragist) ∧ (¬ garagist → vehicleSpecsAndSerial)

/-- Section 97.1. Nonresident certificate routes and written undertaking; post-revocation effect modeled separately. -/
def nonresidentCertificateAvailable
    (nonresident writtenJudgmentUndertaking authorizedInsurer compliantExternalPolicy amfAuthorization consentToService : Prop) : Prop :=
  nonresident ∧ writtenJudgmentUndertaking ∧ ((authorizedInsurer ∧ compliantExternalPolicy) ∨ (¬ authorizedInsurer ∧ amfAuthorization ∧ consentToService))

/-- Section 98. Permanent certificate within 21 days of application; acceptance-time temporary certificate modeled separately. -/
def certificateDeadlineMet
    (daysAfterApplication : Nat) : Prop :=
  daysAfterApplication ≤ 21

/-- Section 100. Standing power to require necessary insurer information on §84 compliance. -/
def societeMayDemandInsurerInformation
    (fromInsurer necessaryForPowers concernsSection84Duty : Prop) : Prop :=
  fromInsurer ∧ necessaryForPowers ∧ concernsSection84Duty

/-- Section 101. State, agents and mandataries exempt from contracting §84 insurance. -/
def publicOwnerExempt
    (governmentAgentOrStateMandatary : Prop) : Prop :=
  governmentAgentOrStateMandatary

/-- Section 103. Public owners have insurer rights and duties; special stolen vehicle obligations separately modeled. -/
def publicOwnerActsAsInsurer
    (section101PublicOwner ownsVehicle : Prop) : Prop :=
  section101PublicOwner ∧ ownsVehicle

/-- Section 84. Optional non-owned vehicle cover for employee delivery work. -/
def deliveryEnterpriseMayInsure (deliveryActivity employeeUsesNonOwnedAuto : Prop) : Prop :=
  deliveryActivity ∧ employeeUsesNonOwnedAuto

/-- Section 88. Defence barred by law of the Canadian or US accident location. -/
def localDefenceUnavailable (accidentInCanadaOrUS locallyProhibitedDefence : Prop) : Prop :=
  accidentInCanadaOrUS ∧ locallyProhibitedDefence

/-- Section 90. Count toward maturity inclusively and use the broker when applicable. -/
def insurerRenewalNoticeCompliant (daysBeforeMaturityIncludingMaturity : Nat)
    (usesBroker sentToBrokerAndEntrusted sentToLastKnownAddress : Prop) : Prop :=
  30 ≤ daysBeforeMaturityIncludingMaturity ∧
    ((usesBroker ∧ sentToBrokerAndEntrusted) ∨ (¬ usesBroker ∧ sentToLastKnownAddress))

/-- Section 91. During the initial period, notice alone suffices. -/
def earlyCancellationEligible (daysFromComingIntoForce : Nat) (noticeGiven : Prop) : Prop :=
  daysFromComingIntoForce ≤ 60 ∧ noticeGiven

/-- Section 91. Receipt-based delay, with early notice and special automobile routes. -/
def cancellationDelayDays (withinInitialPeriod titleVIII1Automobile schoolBus : Bool) : Nat :=
  if withinInitialPeriod || (titleVIII1Automobile && !schoolBus) then 15 else 30

/-- Section 97.1. After revocation, certificates issued by the insurer are void. -/
def externalCertificateVoid (amfAuthorizationRevoked : Prop) : Prop := amfAuthorizationRevoked

/-- Section 98. If a permanent certificate is pending at acceptance, issue a free temporary one. -/
def temporaryCertificateCompliant (permanentPendingAtAcceptance
    issuedAtAcceptanceFree includesRequiredDetailsAndExpiry : Prop) (validityDays : Nat) : Prop :=
  permanentPendingAtAcceptance →
    issuedAtAcceptanceFree ∧ includesRequiredDetailsAndExpiry ∧ validityDays = 21

/-- Section 103. Public owner owes the victim the Société obligations after theft. -/
def publicOwnerOwesSocieteObligations (publicOwnerInsurer vehicleTakenByTheft : Prop) : Prop :=
  publicOwnerInsurer ∧ vehicleTakenByTheft

end QuebecLaw.AutomobileInsurance.InsuranceAndLiability

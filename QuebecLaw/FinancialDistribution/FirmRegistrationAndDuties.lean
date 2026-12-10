namespace QuebecLaw.FinancialDistribution.FirmRegistrationAndDuties

inductive FirmSectorScope where
  | single | multiple
  deriving DecidableEq

def sectorScope (numberOfSectors : Nat) : Option FirmSectorScope :=
  match numberOfSectors with
  | 0 => none
  | 1 => some .single
  | _ => some .multiple

def mortgageBrokerageSector (engagesInMortgageBrokerage hypothecaryCreditor : Prop) : Prop :=
  engagesInMortgageBrokerage ∧ ¬ hypothecaryCreditor

def registrationRequired (actsOrPurportsToActAsFirm
    compensatedLegalPersonNotActingAsFirm : Prop) : Prop :=
  actsOrPurportsToActAsFirm ∨ compensatedLegalPersonNotActingAsFirm

def financialInstitutionPublicInvitationAllowed (financialInstitution
    invitesPublicToPurchaseInsuranceByPublicity : Prop) : Prop :=
  financialInstitution ∧ invitesPublicToPurchaseInsuranceByPublicity

def deemedFirmAfterRegistration (compensatedLegalPersonRegistered relevantSector : Prop) :
    Prop := compensatedLegalPersonRegistered ∧ relevantSector

def damageBrokerageSpecificRegistrationRequired (actsOrPurportsAsDamageBrokerage : Prop) :
    Prop := actsOrPurportsAsDamageBrokerage

def nonIntermediatedOfferCompliant (clientsInformedOwnRepresentativesAvailable
    clientExpressesNeed representativeInteractsInSufficientTime : Prop) : Prop :=
  clientsInformedOwnRepresentativesAvailable ∧
    (clientExpressesNeed → representativeInteractsInSufficientTime)

def eligibleToApplyForFirmRegistration (legalPersonOrDeemedLloydsInsurer
    maintainsQuebecEstablishment : Prop) : Prop :=
  legalPersonOrDeemedLloydsInsurer ∧ maintainsQuebecEstablishment

def indirectInsurerRegistrationExempt (offeredByRepresentative
    onlyNonemployeeNonexclusiveRepresentativesDistribute : Prop) : Prop :=
  offeredByRepresentative ∧ onlyNonemployeeNonexclusiveRepresentativesDistribute

def registrationRequiredToBeGranted (statutoryAndRegulatoryConditionsMet
    prescribedRepresentativeInformationForEachSector otherRequiredMaterials : Prop) : Prop :=
  statutoryAndRegulatoryConditionsMet ∧ prescribedRepresentativeInformationForEachSector ∧
    otherRequiredMaterials

def damageBrokerageEligible (isInsurer capitalCompliesSection150 representativesForPrescribedProductsComply
    directOfferOfPrescribedProductsComplies : Prop) : Prop :=
  ¬ isInsurer ∧ capitalCompliesSection150 ∧ representativesForPrescribedProductsComply ∧
    directOfferOfPrescribedProductsComplies

def registrationInsuranceCompliant (firmHasCompliantInsurance
    eachNonemployeeRepresentativeHasCompliantInsurance : Prop) : Prop :=
  firmHasCompliantInsurance ∧ eachNonemployeeRepresentativeHasCompliantInsurance

def registrationFinancialRequirementsCompliant (registrationFeesPaid indemnityFundContributionPaid
    offersThroughSpecialBroker furnishedPrescribedPolicySecurity : Prop) : Prop :=
  registrationFeesPaid ∧ indemnityFundContributionPaid ∧
    (offersThroughSpecialBroker → furnishedPrescribedPolicySecurity)

def cancellationBasedRefusalOrRestrictionAvailable (applicantPreviouslyCancelled
    leaderPreviouslyCancelled leaderPreviouslyPartnerOrLeaderOfCancelledFirmOrPartnership :
    Prop) : Prop :=
  applicantPreviouslyCancelled ∨ leaderPreviouslyCancelled ∨
    leaderPreviouslyPartnerOrLeaderOfCancelledFirmOrPartnership

def fitnessRefusalAvailable (authorityFindsApplicantOrLeaderDeficientInHonestyCompetenceOrSolvency :
    Prop) : Prop := authorityFindsApplicantOrLeaderDeficientInHonestyCompetenceOrSolvency

def firmLiableForClientInjury (faultOfRepresentativeOrCoveredPerson withinPerformanceOfFunctions
    clientInjuryCaused : Prop) : Prop :=
  faultOfRepresentativeOrCoveredPerson ∧ withinPerformanceOfFunctions ∧ clientInjuryCaused

def annualFinancialRequirementsCompliant (annualFeesPaid indemnityFundContributionPaid : Prop) :
    Prop := annualFeesPaid ∧ indemnityFundContributionPaid

def remunerationBar (failsSection71_1_74_76Or77 soldOrRenderedDuringPeriod : Prop) :
    Prop := failsSection71_1_74_76Or77 ∧ soldOrRenderedDuringPeriod

def maintenanceInsuranceCompliant (maintainsCompliantInsurance
    ensuresCompliantInsuranceForEachNonemployeeRepresentative : Prop) : Prop :=
  maintainsCompliantInsurance ∧ ensuresCompliantInsuranceForEachNonemployeeRepresentative

inductive Edition where
  | french | english

inductive DamageFirmClass where
  | brokerage | agency | damageFirmGenerally

/-- Section 83.1 has different opening classifications in the two editions. -/
def directPublicDisclosureClass : Edition → DamageFirmClass
  | .french => .brokerage
  | .english => .agency

def exclusiveInsurerDisclosureClass : Edition → DamageFirmClass
  | .french => .agency
  | .english => .damageFirmGenerally

def insurerListDisclosureCompliant (websiteNamesAllRelevantInsurers
    writtenInvitationsTellHowToObtainCompleteList : Prop) (numberNamed : Nat) : Prop :=
  websiteNamesAllRelevantInsurers ∧ writtenInvitationsTellHowToObtainCompleteList ∧
    3 ≤ numberNamed

def ownershipThresholdExceeded (interest eligibleEquity : Nat) : Prop :=
  0 < eligibleEquity ∧ 100 * interest > 20 * eligibleEquity

def premiumThresholdExceeded (insurerPremiums allPrescribedClassPremiums : Nat) : Prop :=
  0 < allPrescribedClassPremiums ∧ 100 * insurerPremiums > 60 * allPrescribedClassPremiums

def equityShareIncluded (votingRight liquidationRemainderRight : Prop) : Prop :=
  votingRight ∨ liquidationRemainderRight

def clientConductCompliant (honesty loyalty care competence : Prop) : Prop :=
  honesty ∧ loyalty ∧ care ∧ competence

def representativeOversightCompliant (conductOverseen statutoryAndRegulatoryComplianceEnsured :
    Prop) : Prop := conductOverseen ∧ statutoryAndRegulatoryComplianceEnsured

def coveredEmployeeQualificationChecked (beforeFunctionsAndEveryThreeYears bankruptcyConditionMet
    noQualifyingDomesticConviction noTutorshipOrProtectionMandate certificateConditionMet :
    Prop) : Prop :=
  beforeFunctionsAndEveryThreeYears ∧ bankruptcyConditionMet ∧ noQualifyingDomesticConviction ∧
    noTutorshipOrProtectionMandate ∧ certificateConditionMet

def coveredEmploymentMustCease (awareRequiredConditionNoLongerMet
    awareForeignConvictionLinkedToRepresentativeActivity : Prop) : Prop :=
  awareRequiredConditionNoLongerMet ∨ awareForeignConvictionLinkedToRepresentativeActivity

def executiveAndEmployeeComplianceRequired (firmEnsuresStatutoryAndRegulatoryCompliance :
    Prop) : Prop := firmEnsuresStatutoryAndRegulatoryCompliance

def nonIntermediatedSupplementalDutiesApply (offersWithoutNaturalPerson
    listedProvisionWithNecessaryModifications : Prop) : Prop :=
  offersWithoutNaturalPerson ∧ listedProvisionWithNecessaryModifications

def nonIntermediatedDamageDutiesApply (registeredDamageBrokerage offersDamageInsuranceWithoutNaturalPerson :
    Prop) : Prop :=
  registeredDamageBrokerage ∧ offersDamageInsuranceWithoutNaturalPerson

def prohibitedParticipation (firmOrOfficer coveredOtherFirmRepresentativeOrPartnership
    helpsOrInducesInfringement : Prop) : Prop :=
  firmOrOfficer ∧ coveredOtherFirmRepresentativeOrPartnership ∧ helpsOrInducesInfringement

def recordsCompliant (clientRecordsKeptInQuebecPerRegulations
    representativeMaterialsKeptInQuebec authorityAccessByPrescribedMeans : Prop) : Prop :=
  clientRecordsKeptInQuebecPerRegulations ∧ representativeMaterialsKeptInQuebec ∧
    authorityAccessByPrescribedMeans

def insuranceRecordSeparationRequired (registeredInsuranceSector clientConsentedUnder92 :
    Prop) : Prop := registeredInsuranceSector ∧ ¬ clientConsentedUnder92

def separateComputerSystemsRequiredBySection89 : Bool := false

end QuebecLaw.FinancialDistribution.FirmRegistrationAndDuties

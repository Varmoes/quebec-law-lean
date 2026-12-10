namespace QuebecLaw.EeyouIstcheeJamesBay.Provisions027To052

def localCouncilComposition27 (sizeSetByRegionalGovernment : Prop) (members : Nat) : Prop :=
  sizeSetByRegionalGovernment ∧ members ≤ 5

def localElectionSchedule28 (everyFourYears firstSundayOfNovember compliesWithE22 : Prop) : Prop :=
  everyFourYears ∧ firstSundayOfNovember ∧ compliesWithE22

def localElectionQualification28 (naturalPerson referendumQualifiedOnPollingDate : Prop) : Prop :=
  naturalPerson ∧ referendumQualifiedOnPollingDate

def localCouncilPower29 (withinLocality delegatedByRegionalGovernment withinRegulatedScope
    conditionsMet : Prop) : Prop :=
  withinLocality ∧ delegatedByRegionalGovernment ∧ withinRegulatedScope ∧ conditionsMet

def emergencyAuthority30 (irresistibleForce threatensLifeOrHealth risksSeriousEquipmentDamage
    necessaryExpenseOrContract : Prop) : Prop :=
  irresistibleForce ∧ (threatensLifeOrHealth ∨ risksSeriousEquipmentDamage) ∧ necessaryExpenseOrContract

def emergencyReport30 (reasonsGiven toCouncilWithJurisdiction atItsNextMeeting : Prop) : Prop :=
  reasonsGiven ∧ toCouncilWithJurisdiction ∧ atItsNextMeeting

def agreementPowers31 (regionalGovernmentParty powerRequiredToFulfilObligations
    quebecPartyOrMandatary federalPartyOrMandatary excludedFromM30 priorAuthorizationUnderM30 :
    Prop) : Prop :=
  regionalGovernmentParty ∧ powerRequiredToFulfilObligations ∧
    (quebecPartyOrMandatary ∨
      (federalPartyOrMandatary ∧ (excludedFromM30 ∨ priorAuthorizationUnderM30)))

def regionalPolicyDirections32 (planningJurisdictionAffirmed ministerAndRegionalGovernmentCollaborate
    considersTerritory considersApplicableParticipation considersSustainableResourceDevelopment :
    Prop) : Prop :=
  planningJurisdictionAffirmed → ministerAndRegionalGovernmentCollaborate ∧ considersTerritory ∧
    considersApplicableParticipation ∧ considersSustainableResourceDevelopment

def fiscalFundBylaw33 (balanceFund setsFinancingMethod setsManagementMethod : Prop) : Prop :=
  balanceFund ∧ setsFinancingMethod ∧ setsManagementMethod

def balanceFundReturnsToGeneralFund33 (fundAbolished : Prop) : Prop := fundAbolished

def differingTerritorialTaxRates34 (generalPropertyTax territorialPartsDeterminedByRegionalGovernment :
    Prop) : Prop :=
  generalPropertyTax ∧ territorialPartsDeterminedByRegionalGovernment

inductive HistoricalServiceProvider35
  | chapais | lebelSurQuevillon | matagami | radisson
  deriving DecidableEq

def serviceArea35 (_ : HistoricalServiceProvider35) (inhabitedRegionalTerritory
    receivedMunicipalServicesUnderQualifyingAgreementOnJanuary12014 : Prop) : Prop :=
  inhabitedRegionalTerritory ∧ receivedMunicipalServicesUnderQualifyingAgreementOnJanuary12014

def fiscalEquityAgreement35 (enclosedMunicipalityOrLocalCouncil providesServicesToQualifyingArea :
    Prop) : Prop :=
  enclosedMunicipalityOrLocalCouncil ∧ providesServicesToQualifyingArea

def translationMeasures36 (intendedForCreePerson applicable
    necessaryMeasuresForCreeOrEnglishTranslation preservesFrenchWorkRights : Prop) : Prop :=
  (intendedForCreePerson ∧ applicable → necessaryMeasuresForCreeOrEnglishTranslation) ∧
    preservesFrenchWorkRights

def reassessmentSchedule37 (completedBeforeJanuary12023 everyTenYearsThereafter : Prop) : Prop :=
  completedBeforeJanuary12023 ∧ everyTenYearsThereafter

def reassessmentFormula37 (democratic reflectsDemographics considersQualifyingAbsentees : Prop) :
    Prop := democratic ∧ reflectsDemographics ∧ considersQualifyingAbsentees

def priorRepresentationRulesContinue37 (agreementSigned implementingAmendmentsInForce : Prop) :
    Prop :=
  ¬ (agreementSigned ∧ implementingAmendmentsInForce)

def agriculturalPower38 (activityUnderP411 sectionOfTerritoryChosen : Prop) : Prop :=
  activityUnderP411 ∧ sectionOfTerritoryChosen

def mayEstablishMixedEnterprise38 (partnerCooperativeUnderC672 agriculturalJurisdiction : Prop) :
    Prop :=
  partnerCooperativeUnderC672 ∧ agriculturalJurisdiction

def mixedEnterpriseException38 (sectionNumber : Nat) (paragraph : Option Nat) : Prop :=
  (sectionNumber = 14 ∧ paragraph = some 2) ∨ sectionNumber = 15 ∨
    (sectionNumber = 22 ∧ paragraph = some 2)

def electionActMunicipalBodyDeeming39 (sitsOnEnclosedMunicipalCouncil affectedProvision : Prop) :
    Prop := sitsOnEnclosedMunicipalCouncil ∧ affectedProvision

def forfeitureGround39 (otherCouncilMember conflictingDirectOrIndirectInterest writtenDisclosure
    abstainedFromAllInvolvement : Prop) : Prop :=
  otherCouncilMember ∧ conflictingDirectOrIndirectInterest ∧
    ¬ (writtenDisclosure ∧ abstainedFromAllInvolvement)

def pensionAndRemunerationDeeming40 (sitsOnEnclosedMunicipalCouncil applicableProvision : Prop) :
    Prop := sitsOnEnclosedMunicipalCouncil ∧ applicableProvision

def pensionPlanMayExtend40 (otherRegionalCouncilMember : Prop) : Prop := otherRegionalCouncilMember

def remunerationPower40 (regionalCouncilMember coveredPowerUnderSection3003 : Prop) : Prop :=
  regionalCouncilMember ∧ coveredPowerUnderSection3003

def employmentPolicy41 (policyAdopted coversHiringTrainingAndDevelopment
    measuresImproveCreeAccessToEmploymentAndTraining : Prop) : Prop :=
  policyAdopted ∧ coversHiringTrainingAndDevelopment ∧ measuresImproveCreeAccessToEmploymentAndTraining

end QuebecLaw.EeyouIstcheeJamesBay.Provisions027To052

namespace QuebecLaw.MunicipalAffairsMinistry.Provisions085To113

def surplusTransfer21_25 (fundHasAccumulatedSurplus onGovernmentSetDate
    toGovernmentDeterminedExtent : Prop) : Prop :=
  fundHasAccumulatedSurplus ∧ onGovernmentSetDate ∧ toGovernmentDeterminedExtent

/-- The result is in tenths of a cent. Revenue and credit inputs are in cents. -/
def unroundedTransferTenthsOfCent21_26 (coveredTaxRevenueCents solidarityCreditCents : Int) : Int :=
  coveredTaxRevenueCents - solidarityCreditCents - 1644500000000

/-- A nearest-million result. At exact half-million distances the archive does not specify
a tie direction, so either neighboring million satisfies this predicate. -/
def nearestMillion21_26 (unroundedTenthsOfCent roundedMillions : Int) : Prop :=
  (unroundedTenthsOfCent - roundedMillions * 1000000000).natAbs ≤ 500000000

def calculationTimingAndSource21_26 (noLaterThanSeptember30OfPriorFiscalYear
    usesRequiredTabledPublicAccounts : Prop) : Prop :=
  noLaterThanSeptember30OfPriorFiscalYear ∧ usesRequiredTabledPublicAccounts

def municipalApportionment21_27 (meetsMinisterialRegulation paidByMay31OfRelevantFiscalYear : Prop) :
    Prop :=
  meetsMinisterialRegulation ∧ paidByMay31OfRelevantFiscalYear

inductive AgreementParty21_30 where
  | localMunicipalityInRegionalCountyMunicipality
  | otherMunicipality
  | jamesBayRegionalAdministration
  | creeNationGovernment
  deriving DecidableEq

def mayMakeDevelopmentAgreement21_30 (party : AgreementParty21_30)
    (neededForGovernmentDevelopmentPolicyOrMeasureInTerritory governmentAuthorization : Prop) : Prop :=
  neededForGovernmentDevelopmentPolicyOrMeasureInTerritory ∧
    (party = .localMunicipalityInRegionalCountyMunicipality → governmentAuthorization)

def delegationTerms21_31 (statesDelegatedResponsibilities specifiesDelegationConditions : Prop) :
    Prop :=
  statesDelegatedResponsibilities ∧ specifiesDelegationConditions

def implementationPower21_32 (partyToSection2130Agreement necessaryForCommitmentResponsibilityOrDispute :
    Prop) : Prop :=
  partyToSection2130Agreement ∧ necessaryForCommitmentResponsibilityOrDispute

def municipalAidProhibitionExcluded21_33 (aidGrantedUnderSection2130Agreement : Prop) : Prop :=
  aidGrantedUnderSection2130Agreement

def planningActVotingException21_34 (rcmCouncilEntersSection2130Agreement : Prop) : Prop :=
  rcmCouncilEntersSection2130Agreement

def maySetAgreementCriteria21_35 (section2130Agreement rcmBylaw
    localTerritoryUncoveredOrPartiallyCovered : Prop) : Prop :=
  section2130Agreement ∧ rcmBylaw ∧ localTerritoryUncoveredOrPartiallyCovered

def burdenReductionPolicy21_36 (ministerDevelops submitsForGovernmentApproval
    includesRequirementsForMunicipalDraftLegislation : Prop) : Prop :=
  ministerDevelops ∧ submitsForGovernmentApproval ∧ includesRequirementsForMunicipalDraftLegislation

def formerRegulationOrOrderContinues32 (inForceDecember311984 madeUnderReplacedProvision consistentWithAct
    subsequentlyReplacedOrRepealed : Prop) : Prop :=
  inForceDecember311984 ∧ madeUnderReplacedProvision ∧ consistentWithAct ∧
    ¬ subsequentlyReplacedOrRepealed

def holderContinues33 (appointedUnderFormerM22Section7 heldPositionDecember311984
    continuedInAccordanceWithPublicServiceAct : Prop) : Prop :=
  appointedUnderFormerM22Section7 ∧ heldPositionDecember311984 ∧
    continuedInAccordanceWithPublicServiceAct

inductive ResponsibilityDivision38 where
  | IV2 | IV3 | IV4 | IV5
  deriving DecidableEq

def governmentAssignment38 (_ : ResponsibilityDivision38) (governmentDeterminedExtentAndTerritory :
    Prop) : Prop :=
  governmentDeterminedExtentAndTerritory

def capitaleNationaleArchivedAssignment38 (division : ResponsibilityDivision38) : Prop :=
  division = .IV4 ∨ division = .IV5

def montrealArchivedAssignment38 (division subdivision : Nat) : Prop :=
  division = 2 ∧ subdivision = 2

end QuebecLaw.MunicipalAffairsMinistry.Provisions085To113

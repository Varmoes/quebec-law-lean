namespace QuebecLaw.FinancialDistribution.InsuranceDistributionAccessAndDisclosure

/-- The first sentence carries this date in both XML editions. -/
def insurerDistributionCommencedOn (date : Nat) : Prop := 19991001 ≤ date

def insurerMayUseDistributor (date : Nat) (distributesInAccordanceWithTitle : Prop) : Prop :=
  insurerDistributionCommencedOn date ∧ distributesInAccordanceWithTitle

def distributorDefinitionMet (conductsNoninsuranceActivities offersForInsurerAsAccessory
    productRelatesSolelyToGoodsSold offersProductOrSecuresClientAdhesion : Prop) : Prop :=
  conductsNoninsuranceActivities ∧ offersForInsurerAsAccessory ∧
    productRelatesSolelyToGoodsSold ∧ offersProductOrSecuresClientAdhesion

def mayDistributeOnDistributorsBehalf (naturalPerson : Prop) : Prop := naturalPerson

def vehicleOrImmovableOfferPermitted (relatesToVehicleOrImmovableSold
    productListedUnder424 : Prop) : Prop :=
  relatesToVehicleOrImmovableSold → productListedUnder424

def includedVehicle (automobileUnderA25 offHighwayVehicleUnderV1_3 : Prop) : Prop :=
  automobileUnderA25 ∨ offHighwayVehicleUnderV1_3

def creditEmployeeMaySecureAdhesion (insurerEmployee principalDutiesOfferCredit
    debtorInsuranceUnder426Paragraph1 : Prop) : Prop :=
  insurerEmployee ∧ principalDutiesOfferCredit ∧ debtorInsuranceUnder426Paragraph1

def administrativePenaltyAvailable (authorityFindsNoncomplianceWithTitleOrSection226Regulation :
    Prop) (dollars : Nat) : Prop :=
  authorityFindsNoncomplianceWithTitleOrSection226Regulation ∧ dollars ≤ 100000

def authorityMayOrderDistributionStopped (orderDirectedToInsurerDistributionThroughDistributors :
    Prop) : Prop := orderDirectedToInsurerDistributionThroughDistributors

inductive GoodsInsuranceProduct where
  | travel | vehicleRental | creditOrDebitCard | funeral | replacement

def goodsInsuranceDeemed (product : GoodsInsuranceProduct) (rentalShorterThanFourMonths
    guaranteesVehicleOrPartsReplacement formAndConditionsApprovedUnderInsurersAct : Prop) :
    Prop :=
  match product with
  | .vehicleRental => rentalShorterThanFourMonths
  | .replacement => guaranteesVehicleOrPartsReplacement ∧
      formAndConditionsApprovedUnderInsurersAct
  | _ => True

inductive TravelDistributionActor where
  | authorizedDepositInstitution | bank | authorizedForeignBank | authorizedTrustCompany
  | insurerEmployee

def travelDistributionDeemed (_ : TravelDistributionActor) (distributesTravelInsurance : Prop) :
    Prop := distributesTravelInsurance

inductive GroupAdhesionProduct where
  | debtorLifeHealthAndEmployment | investorLifeHealthAndEmployment

def goodsAndAdhesionDeemed (_ : GroupAdhesionProduct) : Prop := True

def governmentMayProhibitDistributorOffer (specifiedProduct listedIn424Or426 : Prop) : Prop :=
  specifiedProduct ∧ ¬ listedIn424Or426

def governmentMayOpenDistribution (presentlyCannotBeOfferedThroughDistributor
    authorityConsulted specifiesOfferer underChaptersOneAndTwo : Prop) : Prop :=
  presentlyCannotBeOfferedThroughDistributor ∧ authorityConsulted ∧ specifiesOfferer ∧
    underChaptersOneAndTwo

def specifiedOffererDeemedDistributorForProduct (coveredGovernmentOrder : Prop) : Prop :=
  coveredGovernmentOrder

def remunerationDisclosureThresholdExceeded (distributorRemuneration salePrice : Nat) :
    Prop := 100 * distributorRemuneration > 30 * salePrice

def clientDisclosureCompliant (productDescribed guaranteeExplained exclusionsClearlyExplainedForClientSituation
    thresholdExceeded remunerationDisclosed : Prop) : Prop :=
  productDescribed ∧ guaranteeExplained ∧ exclusionsClearlyExplainedForClientSituation ∧
    (thresholdExceeded → remunerationDisclosed)

def insurerRemunerationDisclosureRequired (authorityRequests : Prop) : Prop :=
  authorityRequests

def multipleProductRemunerationDisclosureRequired (moreThanOneProductForSameGoods : Prop) :
    Prop := moreThanOneProductForSameGoods

def claimsInformationCompliant (procedureAndClaimDeadline insurerPaymentPeriod
    rejectionStepsAndDeadline : Prop) : Prop :=
  procedureAndClaimDeadline ∧ insurerPaymentPeriod ∧ rejectionStepsAndDeadline

def distributorLiable (specifiedInformationMissing resultingClientInjury : Prop) : Prop :=
  specifiedInformationMissing ∧ resultingClientInjury

def insurerAlsoLiable (specifiedInformationMissing resultingClientInjury
    distributorFailureCausedByInsurerStatutoryOrRegulatoryNoncompliance : Prop) : Prop :=
  distributorLiable specifiedInformationMissing resultingClientInjury ∧
    distributorFailureCausedByInsurerStatutoryOrRegulatoryNoncompliance

def adaptedMedicalInformationRulesApply (distributorCollectsMedicalOrLifestyleInformation :
    Prop) : Prop := distributorCollectsMedicalOrLifestyleInformation

def generalAdaptedDistributorSection (sectionNumber : Nat) : Bool :=
  [92, 93, 94, 102].contains sectionNumber

end QuebecLaw.FinancialDistribution.InsuranceDistributionAccessAndDisclosure

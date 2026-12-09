namespace QuebecLaw.Family

def article443SpousalMandatePermitted (grantorAndMandataryAreSpouses
    concernsRightsOrPowersUnderMatrimonialRegime : Bool) : Bool :=
  grantorAndMandataryAreSpouses && concernsRightsOrPowersUnderMatrimonialRegime

def article444JudicialMandateAvailable (otherSpouseCannotExpressWillInTime
    concernsPropertyOwnedOrAdministeredUnderRegimeByThatSpouse : Bool) : Bool :=
  otherSpouseCannotExpressWillInTime && concernsPropertyOwnedOrAdministeredUnderRegimeByThatSpouse

def article444CourtTermsFixed (modalitiesAndConditionsFixed : Bool) : Bool :=
  modalitiesAndConditionsFixed

def article445CourtMayWithdraw (establishedNoLongerNecessary : Bool) : Bool :=
  establishedNoLongerNecessary

def article445MandateCeasesByLaw (tutorshipInstituted protectionMandateHomologated : Bool) : Bool :=
  tutorshipInstituted || protectionMandateHomologated

def article446ConsumedIncomeIncludedInAccount (administeredOtherSpousesProperty : Bool) : Bool :=
  administeredOtherSpousesProperty

def article447MaySeekNullity (regimePowersExceeded otherSpouseRatified : Bool) : Bool :=
  regimePowersExceeded && !otherSpouseRatified

def article447DeemedPowerAsToThirdPerson (movable actForValue thirdPersonInGoodFaith
    consentOtherwiseRequired : Bool) : Bool :=
  movable && actForValue && thirdPersonInGoodFaith && consentOtherwiseRequired

inductive AcquestPropertyClass where
  | privateProperty
  | acquest
  deriving Repr, DecidableEq

def article448AppliesToHolding (possessedAtRegimeStart acquiredDuringRegime : Bool) : Bool :=
  possessedAtRegimeStart || acquiredDuringRegime

inductive Article449AcquestBasis where
  | notDeclaredPrivateByLaw
  | spousesWorkProceeds (duringRegime : Bool)
  | fruitsOrIncomeOfSpousesProperty (dueOrCollectedDuringRegime : Bool)
  deriving Repr, DecidableEq

def article449AcquestBasisApplies : Article449AcquestBasis → Bool
  | .notDeclaredPrivateByLaw => true
  | .spousesWorkProceeds during | .fruitsOrIncomeOfSpousesProperty during => during

inductive AcquestCompensation where
  | due
  | whereApplicable
  | none
  deriving Repr, DecidableEq

structure AcquestClassification where
  propertyClass : AcquestPropertyClass
  compensation : AcquestCompensation
  deriving Repr, DecidableEq

inductive Article450PrivateBasis where
  | ownedOrPossessedAtRegimeStart
  | devolvedBySuccessionOrGiftDuringRegime
  | fruitsOrIncomeOfSuccessionOrGift (testatorOrDonorProvided : Bool)
  | replacementOfPrivateProperty
  | relatedInsuranceIndemnity
  | qualifyingSubrogatedHolderOrSpecifiedBeneficiaryRightOrBenefit
  | clothingPersonalPapersWeddingRingDecorationsOrDiplomas
  | necessaryOccupationalInstruments
  deriving Repr, DecidableEq

def article450PrivatePropertyBasis : Article450PrivateBasis → Bool
  | .fruitsOrIncomeOfSuccessionOrGift stipulated => stipulated
  | _ => true

def article450CompensationReservation (basis : Article450PrivateBasis) :
    Option AcquestCompensation :=
  match basis with
  | .necessaryOccupationalInstruments => some .whereApplicable
  | _ => none

def article451MixedFunding (valueOfPrivatePropertyUsed totalAcquisitionCost : Nat) :
    AcquestClassification :=
  if 2 * valueOfPrivatePropertyUsed > totalAcquisitionCost then ⟨.privateProperty, .due⟩
  else ⟨.acquest, .due⟩

def article451InsuranceOrAnnuityCost (totalOfPremiumsOrAmountsPaid : Nat)
    (latestPremiumIfTermInsurance : Option Nat) : Nat :=
  latestPremiumIfTermInsurance.getD totalOfPremiumsOrAmountsPaid

inductive Article452AcquiredShareResult where
  | acquiredSharePrivate (compensation : AcquestCompensation)
  | resultingHoldingAcquest (compensation : AcquestCompensation)
  deriving Repr, DecidableEq

def article452AcquiredUndividedShare (acquestsUsed totalValueOfResultingHolding : Nat) :
    Article452AcquiredShareResult :=
  if 2 * acquestsUsed ≥ totalValueOfResultingHolding then .resultingHoldingAcquest .due
  else .acquiredSharePrivate .whereApplicable

inductive Article453BenefitComponent where
  | underlyingRight
  | pecuniaryBenefit (dueOrCollectedDuringRegime payableToHeirsOrSuccessorsAtDeath : Bool)
  deriving Repr, DecidableEq

def article453BenefitClassification : Article453BenefitComponent → Option AcquestPropertyClass
  | .underlyingRight => some .privateProperty
  | .pecuniaryBenefit during payable =>
      if during || payable then some .acquest else none

def article453CompensationForPaymentsOrPremiums : AcquestCompensation :=
  .none

inductive Article454InjuryClaimOrCompensationSource where
  | moralOrBodilyInjury
  | insuranceOrOtherIndemnificationScheme
  deriving Repr, DecidableEq

def article454ClaimAndCompensation (_source : Article454InjuryClaimOrCompensationSource) :
    AcquestPropertyClass :=
  .privateProperty

def article454CompensationForAmountsPaidFromAcquests
    (source : Article454InjuryClaimOrCompensationSource) : Option AcquestCompensation :=
  match source with
  | .moralOrBodilyInjury => none
  | .insuranceOrOtherIndemnificationScheme => some .none

def article455AccessoryOrImprovement (fundedFromAcquests : Bool)
    (additionValue underlyingPrivatePropertyValue : Nat) : AcquestClassification :=
  if fundedFromAcquests && decide (additionValue ≥ underlyingPrivatePropertyValue) then
    ⟨.acquest, .due⟩
  else ⟨.privateProperty, .whereApplicable⟩

inductive Article456OriginFromPrivateSecurities where
  | dividendDeclaration
  | subscriptionPreemptionOrSimilarRight
  | redemptionOrEarlyRepaymentPremium
  deriving Repr, DecidableEq

def article456SecuritiesAndPremiums : Article456OriginFromPrivateSecurities → AcquestClassification
  | .dividendDeclaration => ⟨.privateProperty, .due⟩
  | .subscriptionPreemptionOrSimilarRight => ⟨.privateProperty, .whereApplicable⟩
  | .redemptionOrEarlyRepaymentPremium => ⟨.privateProperty, .none⟩

def article457ReinvestedIncome (reinvestedInPrivateEnterprise
    investmentNecessaryToMaintainIncome : Bool) : Option AcquestClassification :=
  if reinvestedInPrivateEnterprise then
    some ⟨.privateProperty, if investmentNecessaryToMaintainIncome then .none else .due⟩
  else none

inductive Article458PropertyComponent where
  | intellectualOrIndustrialRight
  | fruitsOrIncome (dueOrCollectedDuringRegime : Bool)
  deriving Repr, DecidableEq

def article458PropertyClassification : Article458PropertyComponent → Option AcquestPropertyClass
  | .intellectualOrIndustrialRight => some .privateProperty
  | .fruitsOrIncome true => some .acquest
  | .fruitsOrIncome false => none

def article459PresumesAcquest (privatePropertyEstablished : Bool) : Bool :=
  !privatePropertyEstablished

def article460PresumesHalfShareEach (exclusivePrivatePropertyOrAcquestProved : Bool) : Bool :=
  !exclusivePrivatePropertyOrAcquestProved

end QuebecLaw.Family

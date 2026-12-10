import Std.Internal.Rat

namespace QuebecLaw.FinancialDistribution.DistributionOffencesAndFines

open Std.Internal (Rat)

private def greater (a b : Rat) : Rat :=
  if a ≤ b then b else a

private def FineWithinBounds (baseMinimum baseMaximum : Rat)
    (enhancedMinimum enhancedMaximum repeatConviction : Bool)
    (profit sums fine : Rat) : Prop :=
  let minimum := greater (greater baseMinimum (2 * profit)) (sums / 5)
  let maximum := greater (greater baseMaximum (4 * profit)) (sums / 2)
  let adjustedMinimum := if enhancedMinimum then greater minimum 5000 else minimum
  let adjustedMaximum := if enhancedMaximum then greater maximum 2000000 else maximum
  let factor : Rat := if repeatConviction then 2 else 1
  factor * adjustedMinimum ≤ fine ∧ fine ≤ factor * adjustedMaximum

/-- Section 469. False or misleading information to Authority in governed activities. -/
def AuthorityMisstatementOffence
    (falseOrMisleadingInfoProvidedToAuthority inGovernedActivities : Prop) : Prop :=
  falseOrMisleadingInfoProvidedToAuthority ∧ inGovernedActivities

/-- Section 469.1. Either clientele document or delivery to a client triggers offence elements. -/
def ClientMisstatementOffence
    (falseOrMisleadingInfoInClienteleDocument suchInformationProvidedToClient : Prop) : Prop :=
  falseOrMisleadingInfoInClienteleDocument ∨ suchInformationProvidedToClient

/-- Section 469.2. Representative disobeys instructions or fails to execute requested transaction. -/
def TradingInstructionOffence
    (representative contravenedClientTradingInstructions failedToExecuteClientTransaction : Prop) : Prop :=
  representative ∧ (contravenedClientTradingInstructions ∨ failedToExecuteClientTransaction)

/-- Section 469.3. Covered actor grants a rebate absent from insurance contract. -/
def ContractOmittedPremiumRebateOffence
    (coveredProfessionalOrEntity premiumRebateGranted absentFromInsurerContract : Prop) : Prop :=
  coveredProfessionalOrEntity ∧ premiumRebateGranted ∧ absentFromInsurerContract

/-- Section 470. Unauthorized offer or proposal reserved to representatives. -/
def UnauthorizedReservedOfferOffence
    (offerContravenesAct reservedInsuranceOffer reservedImmovableHypothecLoanProposal : Prop) : Prop :=
  offerContravenesAct ∧ (reservedInsuranceOffer ∨ reservedImmovableHypothecLoanProposal)

/-- Section 470.1. Covered employer uses uncertified person as representative. -/
def UncertifiedRepresentativeEmploymentOffence
    (coveredEmployer employedAsRepresentative employeeHoldsAuthorityCertificate : Prop) : Prop :=
  coveredEmployer ∧ employedAsRepresentative ∧ ¬ employeeHoldsAuthorityCertificate

/-- Section 470.2. Failure to give applicable notice under the referenced provisions. -/
def RequiredNoticeOmissionOffence
    (noticeRequiredUnder19Or22Or93 noticeGiven : Prop) : Prop :=
  noticeRequiredUnder19Or22Or93 ∧ ¬ noticeGiven

/-- Section 471. Unreported insurance remuneration above thirty percent of sale price. -/
def ExcessRemunerationNondisclosureOffence
    (distributor disclosedToClient : Prop) (remuneration salePrice : Nat) : Prop :=
  distributor ∧ ¬ disclosedToClient ∧ 10 * remuneration > 3 * salePrice

/-- Section 472. Disclose remuneration for each same-goods product when offering one. -/
def MultipleProductRemunerationNondisclosureOffence
    (offersMultipleInsuranceProductsForSameGoods oneOfferedToClient disclosedEachProductRemuneration : Prop) : Prop :=
  offersMultipleInsuranceProductsForSameGoods ∧ oneOfferedToClient ∧ ¬ disclosedEachProductRemuneration

/-- Section 477. Cross-referenced distributor offence gate. -/
def DistributorSpecifiedNoncomplianceOffence
    (distributor breachesSection35Or36Or92Through94 : Prop) : Prop :=
  distributor ∧ breachesSection35Or36Or92Through94

/-- Section 478. Failure to give applicable notice for linked insurance contract. -/
def ConnectedInsuranceNoticeOffence
    (distributor causesInsuranceContractWhenMakingAnotherContract applicable440Or443NoticeGiven : Prop) : Prop :=
  distributor ∧ causesInsuranceContractWhenMakingAnotherContract ∧ ¬ applicable440Or443NoticeGiven

/-- Section 479. Distributor attribution of an enumerated offence by a natural person entrusted with distribution. -/
def DistributorDeemedToCommitOffence
    (naturalPersonEntrustedWithProductDistribution listedOffenceCommitted : Prop) : Prop :=
  naturalPersonEntrustedWithProductDistribution ∧ listedOffenceCommitted

/-- Section 480. Insurer offence for linked privacy rule breach. -/
def InsurerSensitiveInformationOffence
    (insurer breached33Or34Or37 : Prop) : Prop :=
  insurer ∧ breached33Or34Or37

/-- Section 482. Liability as principal for help or inducement under insurer-specific rule. -/
def InsurerParticipationOffence
    (insurerOrCoveredInsurerActor helpedOrInducedCoveredDistributionActor offenceCommitted : Prop) : Prop :=
  insurerOrCoveredInsurerActor ∧ helpedOrInducedCoveredDistributionActor ∧ offenceCommitted

/-- Section 485. Fine bounds with natural-person distinction, special minima and maxima, and repetition multiplier. -/
def GeneralFineWithinBounds
    (naturalPerson enhancedMinimum enhancedMaximum repeatConviction : Bool) (profit sums fine : Rat) : Prop :=
  FineWithinBounds (if naturalPerson then 2000 else 3000) (if naturalPerson then 150000 else 200000) enhancedMinimum enhancedMaximum repeatConviction profit sums fine

/-- Section 486. Legal person’s specified-offence fine with statutory bases and repeat doubling. -/
def SpecifiedLegalPersonFineWithinBounds
    (repeatConviction : Bool) (profit sums fine : Rat) : Prop :=
  FineWithinBounds 4000 200000 false false repeatConviction profit sums fine

/-- Section 487. Insurer’s fine for conviction under section 480 or 482 with repeat doubling. -/
def SpecifiedInsurerFineWithinBounds
    (repeatConviction : Bool) (profit sums fine : Rat) : Prop :=
  FineWithinBounds 10000 200000 false false repeatConviction profit sums fine

/-- Section 488. Same penalties for covered principal-offender personnel authorizing or permitting offence. -/
def PrincipalOffenderPenaltiesApplyToParticipant
    (coveredRole authorizedOrPermittedOffence : Prop) : Prop :=
  coveredRole ∧ authorizedOrPermittedOffence

/-- Section 489. Regulatory breach subject to the same offence provisions. -/
def RegulationBreachTreatedAsOffence
    (contravenedRegulationMadeUnderAct : Prop) : Prop :=
  contravenedRegulationMadeUnderAct

/-- Section 491. Two modes of secondary liability as principal. -/
def PartyDeemedToCommitOffence
    (helpedOrInducedByActOrOmission inducedByEncouragementAdviceOrOrder : Prop) : Prop :=
  helpedOrInducedByActOrOmission ∨ inducedByEncouragementAdviceOrOrder

/-- Section 491.1. Extra offence count for each continuing day after first. -/
def AdditionalContinuingOffenceDays
    (daysOffenceContinuedIncludingFirst : Nat) : Nat :=
  daysOffenceContinuedIncludingFirst - 1

/-- Section 492. Fine belongs to Authority when it has taken charge of prosecution. -/
def FineBelongsToAuthority
    (offenceUnderTitle authorityTookChargeOfProsecution fineImposed : Prop) : Prop :=
  offenceUnderTitle ∧ authorityTookChargeOfProsecution ∧ fineImposed

end QuebecLaw.FinancialDistribution.DistributionOffencesAndFines

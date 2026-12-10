import Std.Internal.Rat

namespace QuebecLaw.GeneralAndVocationalColleges.Regulations

open Std.Internal (Rat)

/-- The factual alternatives in C-29, r. 1, s. 1. References to residence and sponsor
    use the meaning applicable under that provision. -/
structure ResidenceFacts where
  bornInQuebec : Prop
  adoptedByQuebecResident : Prop
  residentParentOrSponsor : Prop
  deceasedParentOrSponsorResidedAtDeath : Prop
  retainsQuebecResidenceDespiteDepartureOfParentsOrSponsor : Prop
  lastResidenceTwelveMonthsWithoutFullTimeStudies : Prop
  holdsQualifyingSelectionCertificate : Prop
  residesAtLeastThreeMonthsAndNoOtherProvinceOverThreeMonths : Prop
  qualifyingResidenceThreeConsecutiveYearsInLastFive : Prop
  spouseMeetsOneOfThePreviousRoutes : Prop

/-- C-29, r. 1, s. 1. Both immigration status and a residence route are required. -/
def isQuebecResident (applies canadianCitizen permanentResident : Prop) (facts : ResidenceFacts) :
    Prop :=
  applies ∧ (canadianCitizen ∨ permanentResident) ∧
    (facts.bornInQuebec ∨ facts.adoptedByQuebecResident ∨ facts.residentParentOrSponsor ∨
      facts.deceasedParentOrSponsorResidedAtDeath ∨
      facts.retainsQuebecResidenceDespiteDepartureOfParentsOrSponsor ∨
      facts.lastResidenceTwelveMonthsWithoutFullTimeStudies ∨
      facts.holdsQualifyingSelectionCertificate ∨
      facts.residesAtLeastThreeMonthsAndNoOtherProvinceOverThreeMonths ∨
      facts.qualifyingResidenceThreeConsecutiveYearsInLastFive ∨
      facts.spouseMeetsOneOfThePreviousRoutes)

/-- C-29, r. 3, s. 1. Use the assessed value and statutory factor when the entry is
    eligible. Otherwise use the chartered appraisal. Money and factor are exact rationals. -/
def immovableValue (eligibleAssessmentEntry : Bool) (rollValue factor charteredAppraisal : Rat) :
    Rat :=
  if eligibleAssessmentEntry then rollValue * factor else charteredAppraisal

/-- C-29, r. 3, s. 2. Values are in dollars. -/
def ministerialAuthorizationRequired (applies : Prop) (value : Rat) : Prop :=
  applies ∧ 500000 < value

/-- C-29, r. 3, s. 3. Sections 6 and 7 supply separate authorized routes. -/
def ordinaryTenderProcedureRequired (applies : Prop) (value : Rat) : Prop :=
  applies ∧ 100000 < value

/-- C-29, r. 3, s. 3. An enclosed property has two alternate routes. -/
def enclosedImmovableAlternative (applies enclosed writtenInvitationToAdjacentOwners
    agreementWithSoleAdjacentOwner : Prop) : Prop :=
  applies ∧ enclosed ∧ (writtenInvitationToAdjacentOwners ∨ agreementWithSoleAdjacentOwner)

/-- C-29, r. 3, s. 4. The newspaper route requires both publications. -/
def publicTenderRequirements (applies publishedInFrench dailyInQuebecOrMontreal
    regionalWeekly electronicSystem submissionAndOpeningDetails publicOpening
    reservesRightToRejectAll : Prop) (weeksForTenders : Nat) : Prop :=
  applies ∧ publishedInFrench ∧ ((dailyInQuebecOrMontreal ∧ regionalWeekly) ∨ electronicSystem) ∧
    4 ≤ weeksForTenders ∧ submissionAndOpeningDetails ∧ publicOpening ∧ reservesRightToRejectAll

/-- C-29, r. 3, s. 5. Ordinary minimum price. -/
def ordinaryMinimumPriceMet (applies : Prop) (value salePrice : Rat) : Prop :=
  applies ∧ value ≤ salePrice

/-- C-29, r. 3, s. 5. Below-value routes distinguish the college's bids from broker bids. -/
def mayAcceptBelowValue (applies allInitialBidsBelowValue selectedHighestBidder
    directMinisterialAuthorization noDirectAuthorizationRequested brokerEntrusted
    allBrokerBidsBelowValue ministerAuthorizedAfterBroker : Prop) : Prop :=
  applies ∧ allInitialBidsBelowValue ∧ selectedHighestBidder ∧
    (directMinisterialAuthorization ∨ (noDirectAuthorizationRequested ∧ brokerEntrusted ∧
      allBrokerBidsBelowValue ∧ ministerAuthorizedAfterBroker))

/-- C-29, r. 3, s. 6. Qualifying purchaser includes the class-specific findings. -/
def nominalPriceSalePermitted (applies qualifyingPurchaser mutualAgreement ministerAuthorized
    priceFixedByMinister rightOfFirstRefusalAtInitialPrice : Prop) : Prop :=
  applies ∧ qualifyingPurchaser ∧ mutualAgreement ∧ ministerAuthorized ∧
    priceFixedByMinister ∧ rightOfFirstRefusalAtInitialPrice

/-- C-29, r. 3, s. 7. -/
def nonmonetarySalePermitted (applies mutualAgreement ministerAuthorized nonmonetary : Prop)
    (value consideration : Rat) : Prop :=
  applies ∧ mutualAgreement ∧ ministerAuthorized ∧ nonmonetary ∧ value ≤ consideration

/-- C-29, r. 3, s. 8. -/
def servitudeExcluded (applies collegeGrantedServitude : Prop) (consideration : Rat) : Prop :=
  applies ∧ collegeGrantedServitude ∧ consideration ≤ 20000

end QuebecLaw.GeneralAndVocationalColleges.Regulations

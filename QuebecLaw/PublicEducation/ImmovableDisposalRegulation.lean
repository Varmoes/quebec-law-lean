import Std.Internal.Rat

namespace QuebecLaw.PublicEducation.ImmovableDisposalRegulation

open Std.Internal (Rat)

/-- I-13.3, r. 7, s. 1. The comparative factor is supplied under F-2.1, s. 264. -/
def standardizedAssessment (assessmentRollValue comparativeFactor : Rat) : Rat :=
  assessmentRollValue * comparativeFactor

/-- Section 1 includes the Montréal school tax management committee. -/
def isCoveredSchoolBody (schoolServiceCentre montrealSchoolTaxCommittee : Prop) : Prop :=
  schoolServiceCentre ∨ montrealSchoolTaxCommittee

/-- Section 2. All monetary inputs are in exact dollars. -/
def servitudeExcluded (verifiedApplicableEdition bodyGrantedServitude : Prop)
    (consideration : Rat) : Prop :=
  verifiedApplicableEdition ∧ bodyGrantedServitude ∧ consideration ≤ 20000

/-- Sections 3 and 4 use the same strict dollar threshold. Section 4 separately
    permits alternative processes for enclosed property and under sections 7–8. -/
def exceedsDisposalThreshold (verifiedApplicableEdition : Prop) (value : Rat) : Prop :=
  verifiedApplicableEdition ∧ 100000 < value

/-- Section 4. The adjacent owners must receive the written invitation, or
    the body must reach an agreement with the sole adjacent owner. -/
def enclosedPropertyAlternative (verifiedApplicableEdition enclosed
    adjacentOwnersInvitedInWriting agreementWithSoleAdjacentOwner : Prop) : Prop :=
  verifiedApplicableEdition ∧ enclosed ∧
    (adjacentOwnersInvitedInWriting ∨ agreementWithSoleAdjacentOwner)

/-- Section 5. The newspaper route requires both publications. -/
def callForTendersComplies (verifiedApplicableEdition publishedInFrench dailyInQuebecOrMontreal
    regionalWeekly electronicSystem submissionAndOpeningDetails publicOpening
    noObligationToAcceptTender : Prop) (weeksForTenders : Nat) : Prop :=
  verifiedApplicableEdition ∧ publishedInFrench ∧
    ((dailyInQuebecOrMontreal ∧ regionalWeekly) ∨ electronicSystem) ∧
    4 ≤ weeksForTenders ∧ submissionAndOpeningDetails ∧ publicOpening ∧
    noObligationToAcceptTender

/-- Section 5. If the disposal proceeds after a public call, the selected
    tender must be the highest conforming one. -/
def awardFollowingPublicCallComplies (verifiedApplicableEdition highestConformingTender : Prop) :
    Prop :=
  verifiedApplicableEdition ∧ highestConformingTender

/-- Section 6. Ordinary minimum disposal price. -/
def minimumDisposalPriceMet (verifiedApplicableEdition : Prop) (value price : Rat) : Prop :=
  verifiedApplicableEdition ∧ value ≤ price

/-- Section 6. The broker route remains subject to ministerial authorization
    if all broker bids are below value. -/
def mayAcceptBelowValue (verifiedApplicableEdition allInitialBidsBelowValue highestBidder
    directMinisterialAuthorization noDirectAuthorizationRequested brokerEntrusted
    allBrokerBidsBelowValue ministerAuthorizedAfterBroker : Prop) : Prop :=
  verifiedApplicableEdition ∧ allInitialBidsBelowValue ∧ highestBidder ∧
    (directMinisterialAuthorization ∨ (noDirectAuthorizationRequested ∧ brokerEntrusted ∧
      allBrokerBidsBelowValue ∧ ministerAuthorizedAfterBroker))

/-- Section 7. Verify the statutory recipient class, including its place and
    use requirements, where applicable. -/
def nominalPriceDisposalAllowed (verifiedApplicableEdition qualifyingRecipient byAgreement
    ministerAuthorized nominalPriceFixedByMinister firstRefusalAtOriginalPrice : Prop) : Prop :=
  verifiedApplicableEdition ∧ qualifyingRecipient ∧ byAgreement ∧ ministerAuthorized ∧
    nominalPriceFixedByMinister ∧ firstRefusalAtOriginalPrice

/-- Section 8. -/
def nonmonetaryDisposalAllowed (verifiedApplicableEdition byAgreement ministerAuthorized
    nonmonetary : Prop) (value consideration : Rat) : Prop :=
  verifiedApplicableEdition ∧ byAgreement ∧ ministerAuthorized ∧ nonmonetary ∧
    value ≤ consideration

/-- Section 9. The earlier school-board regulation is replaced when the
    replacement provision is verified to apply. -/
def predecessorRegulationReplaced (verifiedReplacementInEffect : Prop) : Prop :=
  verifiedReplacementInEffect

end QuebecLaw.PublicEducation.ImmovableDisposalRegulation

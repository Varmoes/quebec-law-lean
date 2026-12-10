import Std.Internal.Rat

namespace QuebecLaw.Cooperatives.AgriculturalConsumerAndHousing

open Std.Internal (Rat mkRat)

def boardMaySetMemberContractTerms (requiredUnderSections53And200 : Prop) : Prop :=
  requiredUnderSections53And200

def boardMayExpelAfterContractExpiry (contractUnder53And200Expired
    neglectsOrRefusesNewContractOrCompliance : Prop) : Prop :=
  contractUnder53And200Expired ∧ neglectsOrRefusesNewContractOrCompliance

def goodsDeemedAcquiredFromMember (boughtFromBodyMemberMustSellTo similarMemberProducedGoods :
    Prop) : Prop :=
  boughtFromBodyMemberMustSellTo ∧ similarMemberProducedGoods

def agriculturalAssociateClassAvailable (agriculturalCooperative adoptsClassBylaw : Prop) :
    Prop := agriculturalCooperative ∧ adoptsClassBylaw

def agriculturalAssociateAdmissionCompliant (personOrPartnership canUseServices applied
    subscribedAndPaidQualifyingShares undertookBylawCompliance boardAdmitted : Prop) : Prop :=
  personOrPartnership ∧ canUseServices ∧ applied ∧ subscribedAndPaidQualifyingShares ∧
    undertookBylawCompliance ∧ boardAdmitted

def associateDirectorEligibilityAndRebates (agriculturalAssociateMember : Prop) : Prop :=
  agriculturalAssociateMember

/-- Section 211.3 rounds upward only when the remainder is strictly greater than one-half.
The integer cap is the greatest number of seats that does not exceed 25 percent. -/
def associateDirectorSeats (associates totalMembersAndAssociates boardSeats : Nat) : Option Nat :=
  if totalMembersAndAssociates = 0 then none else
    let numerator := associates * boardSeats
    let floorSeats := numerator / totalMembersAndAssociates
    let rounding := if totalMembersAndAssociates < 2 * (numerator % totalMembersAndAssociates)
      then 1 else 0
    some (min (boardSeats / 4) (floorSeats + rounding))

def associateVotingShare (associates totalMembersAndAssociates : Nat) : Option Rat :=
  if totalMembersAndAssociates = 0 then none else
    let fraction := mkRat (Int.ofNat associates) totalMembersAndAssociates
    some (if fraction ≤ (1 / 4 : Rat) then fraction else 1 / 4)

def belowMemberBusinessThreshold (memberBusiness totalBusiness : Nat) : Prop :=
  0 < totalBusiness ∧ 5 * memberBusiness < totalBusiness

def ministerMayAmendOnOwnInitiative (ministerialOrderNotCompliedWith sixtyDayPeriodExpired :
    Prop) : Prop := ministerialOrderNotCompliedWith ∧ sixtyDayPeriodExpired

def ministerialAmendmentCertificateCompliant (certificateInTriplicate oneRegistered
    secondSentToCooperative thirdSentAndDepositedByRegistrar : Prop) : Prop :=
  certificateInTriplicate ∧ oneRegistered ∧ secondSentToCooperative ∧ thirdSentAndDepositedByRegistrar

def ministerialAmendmentEffective (certificateDate evaluatedDate : Nat) : Prop :=
  certificateDate ≤ evaluatedDate

def associateBecomesMember (associateMember articlesAmendmentEffective : Prop) : Prop :=
  associateMember ∧ articlesAmendmentEffective

inductive MembershipPurpose where
  | wholeSection (number : Nat) | section186FirstParagraphFirstSubparagraph
  | section211_5 | other

def memberIncludesAssociate : MembershipPurpose → Bool
  | .wholeSection n => !([61, 62, 73, 77, 139].contains n)
  | .section186FirstParagraphFirstSubparagraph | .section211_5 => false
  | .other => true

def consumerCooperative (principalObjectSuppliesMembersWithPersonalUseGoodsAndServices :
    Prop) : Prop := principalObjectSuppliesMembersWithPersonalUseGoodsAndServices

def familyClassMayBeEstablished (consumerCooperativeAdoptsBylaw : Prop) : Prop :=
  consumerCooperativeAdoptsBylaw

def naturalPersonConsumerMembershipCompliant (numberOfClasses : Nat) : Prop :=
  numberOfClasses ≤ 1

def consumerBoardMayDelegateAdmissions (consumerCooperative housingCooperative : Prop) :
    Prop := consumerCooperative ∧ ¬ housingCooperative

def housingCooperative (principalObjectAssistsMembersInOwnershipOrUseOfDwelling : Prop) :
    Prop := principalObjectAssistsMembersInOwnershipOrUseOfDwelling

def twoMembersPerDwellingAllowed (cooperativeRentsToMembers authorizedByBylaws : Prop) :
    Prop := cooperativeRentsToMembers ∧ authorizedByBylaws

def directorsFromTwoMemberDwellingCompliant (elected : Nat) : Prop := elected ≤ 1

def tenantAdmissionRequirementMet (partyToLeaseOfCooperativeOwnedUnit : Prop) : Prop :=
  partyToLeaseOfCooperativeOwnedUnit

def deemedResignationOnLeaseEnd (resiliated cancelled expiredWithoutRenewal : Prop) : Prop :=
  resiliated ∨ cancelled ∨ expiredWithoutRenewal

/-- The caller determines whether six calendar months or more remain before lease expiry. -/
def resignationBarsOccupancyAtExpiry (qualifyingMemberResigned atLeastSixMonthsBeforeExpiry :
    Prop) : Prop :=
  qualifyingMemberResigned ∧ atLeastSixMonthsBeforeExpiry

def shortNoticeDepartureCompliant (lessThanSixMonthsBeforeExpiry
    vacatesBySixMonthsAfterResignation : Prop) : Prop :=
  lessThanSixMonthsBeforeExpiry → vacatesBySixMonthsAfterResignation

def previouslyRenewedLeaseTerminationDate (vacatesDate sixMonthDeadline : Nat) : Nat :=
  min vacatesDate sixMonthDeadline

def housingTrialPeriodAllowed (rentsToMembers bylawProvides : Prop) (months : Nat) :
    Prop := rentsToMembers ∧ bylawProvides ∧ months ≤ 6

def trialParticipantIsAuxiliary (withinStatutoryTrialPeriod : Prop) : Prop :=
  withinStatutoryTrialPeriod

def section54_1BylawAdoptionCompliant (constitutedBeforeNovember17_2005 : Bool)
    (adoptedWithinTwelveMonthsFromThatDate adoptedAtOrganizationMeeting : Prop) : Prop :=
  if constitutedBeforeNovember17_2005 then adoptedWithinTwelveMonthsFromThatDate
  else adoptedAtOrganizationMeeting

def cohabitantVotingAuthorizationPermitted (bylawsProvideOtherwise writtenAuthorization
    adultCohabitantNotMember authorizingMemberAbsent : Prop) : Prop :=
  ¬ bylawsProvideOtherwise ∧ writtenAuthorization ∧ adultCohabitantNotMember ∧
    authorizingMemberAbsent

end QuebecLaw.Cooperatives.AgriculturalConsumerAndHousing

import QuebecLaw.CitiesAndTowns.Provisions666To700

namespace QuebecLaw.MunicipalCode.Provisions811To855

/-- C-27.1, art. 634. Parallel predicate for the shared rule. -/
abbrev commercialDistrictFormationThreshold := QuebecLaw.CitiesAndTowns.Provisions666To700.commercialDistrictFormationThreshold

/-- C-27.1, art. 635. Parallel predicate for the shared rule. -/
abbrev commercialAssociationSelectedPowers := QuebecLaw.CitiesAndTowns.Provisions666To700.commercialAssociationSelectedPowers

/-- C-27.1, art. 636. Parallel predicate for the shared rule. -/
abbrev minimumAssociationApplicationSignatures := QuebecLaw.CitiesAndTowns.Provisions666To700.minimumAssociationApplicationSignatures

/-- C-27.1, art. 637. Parallel predicate for the shared rule. -/
abbrev associationRegistrationNoticeOrderTimely := QuebecLaw.CitiesAndTowns.Provisions666To700.associationRegistrationNoticeOrderTimely

/-- C-27.1, art. 638. Parallel predicate for the shared rule. -/
abbrev associationRegistrationNoticeSelectedContents := QuebecLaw.CitiesAndTowns.Provisions666To700.associationRegistrationNoticeSelectedContents

/-- C-27.1, art. 639. Parallel predicate for the shared rule. -/
abbrev associationRegistrationNoticeAttachmentsComply := QuebecLaw.CitiesAndTowns.Provisions666To700.associationRegistrationNoticeAttachmentsComply

/-- C-27.1, art. 640. Parallel predicate for the shared rule. -/
abbrev adaptedElectionChaptersForAssociation := QuebecLaw.CitiesAndTowns.Provisions666To700.adaptedElectionChaptersForAssociation

/-- C-27.1, art. 641. Parallel predicate for the shared rule. -/
abbrev associationRegisterLocationEligible := QuebecLaw.CitiesAndTowns.Provisions666To700.associationRegisterLocationEligible

/-- C-27.1, art. 642. Parallel predicate for the shared rule. -/
abbrev associationRegisterOpeningTimely := QuebecLaw.CitiesAndTowns.Provisions666To700.associationRegisterOpeningTimely

/-- C-27.1, art. 643. Parallel predicate for the shared rule. -/
abbrev ratepayerWithoutNoticeMaySign := QuebecLaw.CitiesAndTowns.Provisions666To700.ratepayerWithoutNoticeMaySign

/-- C-27.1, art. 644. Parallel predicate for the shared rule. -/
abbrev maxRegisterSignaturesPerPlaceOfBusiness := QuebecLaw.CitiesAndTowns.Provisions666To700.maxRegisterSignaturesPerPlaceOfBusiness

/-- C-27.1, art. 645. Parallel predicate for the shared rule. -/
abbrev associationPollNoticeTimely := QuebecLaw.CitiesAndTowns.Provisions666To700.associationPollNoticeTimely

/-- C-27.1, art. 646. Parallel predicate for the shared rule. -/
abbrev associationPollThresholdMet := QuebecLaw.CitiesAndTowns.Provisions666To700.associationPollThresholdMet

/-- C-27.1, art. 647. Parallel predicate for the shared rule. -/
abbrev associationEstablishmentResolutionContentsComply := QuebecLaw.CitiesAndTowns.Provisions666To700.associationEstablishmentResolutionContentsComply

/-- C-27.1, art. 648. Parallel predicate for the shared rule. -/
abbrev associationHeadOfficeLocationComplies := QuebecLaw.CitiesAndTowns.Provisions666To700.associationHeadOfficeLocationComplies

/-- C-27.1, art. 649. Parallel predicate for the shared rule. -/
abbrev associationResolutionFilingGate := QuebecLaw.CitiesAndTowns.Provisions666To700.associationResolutionFilingGate

/-- C-27.1, art. 650. Parallel predicate for the shared rule. -/
abbrev associationLegalPersonalityBegins := QuebecLaw.CitiesAndTowns.Provisions666To700.associationLegalPersonalityBegins

/-- C-27.1, art. 650.1. Parallel predicate for the shared rule. -/
abbrev associationDissolutionPetitionDeemedDisapproved := QuebecLaw.CitiesAndTowns.Provisions666To700.associationDissolutionPetitionDeemedDisapproved

/-- C-27.1, art. 650.2. Parallel predicate for the shared rule. -/
abbrev approvedDissolutionPetitionFilingComplies := QuebecLaw.CitiesAndTowns.Provisions666To700.approvedDissolutionPetitionFilingComplies

/-- C-27.1, art. 651. Parallel predicate for the shared rule. -/
abbrev associationCompaniesActSelectedPartOneSections := QuebecLaw.CitiesAndTowns.Provisions666To700.associationCompaniesActSelectedPartOneSections

/-- C-27.1, art. 652. Parallel predicate for the shared rule. -/
abbrev associationOrganizationBylawSubmissionRequired := QuebecLaw.CitiesAndTowns.Provisions666To700.associationOrganizationBylawSubmissionRequired

/-- C-27.1, art. 653. Council regulates remaining association matters by bylaw and approves internal rules. -/
def associationSupplementalBylawDutyComplies (otherMattersRegulatedByBylaw internalBylawsApproved : Prop) : Prop :=
  otherMattersRegulatedByBylaw ∧ internalBylawsApproved

/-- C-27.1, art. 654. Head-office notice and directors list within 15 days. -/
def associationOrganizationFilingTimely (addressAndDirectorListSent : Prop) (daysAfterMeeting : Nat) : Prop :=
  addressAndDirectorListSent ∧ daysAfterMeeting ≤ 15

/-- C-27.1, art. 655. One vote per place of business. -/
def associationRatepayerVotes (eligibleBusinessPremises : Nat) : Nat :=
  eligibleBusinessPremises

/-- C-27.1, art. 656. Payment condition where assessment exigible. -/
def associationMemberMayVoteOrBeElected (assessmentExigible memberPaidAssessment : Prop) : Prop :=
  assessmentExigible → memberPaidAssessment

/-- C-27.1, art. 657. Six elected by general meeting, one council designee, two chosen by elected directors. -/
def associationBoardCompositionCounts : Nat × Nat × Nat :=
  (6, 1, 2)

/-- C-27.1, art. 658. Budget meeting selected by board. -/
def associationBudgetMeetingComplies (speciallyConvenedForBudget annualGeneralMeeting boardSelectedMeeting : Prop) : Prop :=
  (speciallyConvenedForBudget ∨ annualGeneralMeeting) ∧ boardSelectedMeeting

/-- C-27.1, art. 658.1. Council authorization for capital project borrowing. -/
def associationCapitalLoanCouncilApprovalRequired (loanFinancesCapitalProject : Prop) : Prop :=
  loanFinancesCapitalProject

/-- C-27.1, art. 659. Municipality may stand surety on association borrowing. -/
def municipalAssociationLoanSuretyAvailable (loanOfAssociation : Prop) : Prop :=
  loanOfAssociation

/-- C-27.1, art. 660. Council may approve after verification. -/
def associationBudgetApprovalGate (budgetReceived adoptionFormalitiesVerified : Prop) : Prop :=
  budgetReceived ∧ adoptionFormalitiesVerified

/-- C-27.1, art. 661. Mandatory bylaw provisions for assessment calculation, payment and due dates. -/
def associationAssessmentBylawContentsComply (computationRules payments dueDates : Prop) : Prop :=
  computationRules ∧ payments ∧ dueDates

/-- C-27.1, art. 662. Assessment class determined on first day. -/
def associationAssessmentChargedToFirstDayRatepayer (ratepayerHadBusinessOnFiscalPeriodFirstDay : Prop) : Prop :=
  ratepayerHadBusinessOnFiscalPeriodFirstDay

/-- C-27.1, art. 663. Succession to rights and duties of prior occupant at existing business. -/
def newDistrictOccupantSucceedsExistingBusiness (ratepayerBeginsOccupationDuringPeriod existingBusinessPremises : Prop) : Prop :=
  ratepayerBeginsOccupationDuringPeriod ∧ existingBusinessPremises

/-- C-27.1, art. 665. Special tax treatment for collection. -/
def associationAssessmentDeemedSpecialTaxForCollection (assessmentOrderedUnderThisSection : Prop) : Prop :=
  assessmentOrderedUnderThisSection

/-- C-27.1, art. 666. Council’s resolution power on board application. -/
def associationDistrictChangeResolutionAvailable (associationBoardApplied : Prop) : Prop :=
  associationBoardApplied

/-- C-27.1, art. 667. Member approval at special meeting before filing. -/
def associationDistrictChangeApplicationApprovalComplies (membersApproved atSpecialGeneralMeeting beforeFiling : Prop) : Prop :=
  membersApproved ∧ atSpecialGeneralMeeting ∧ beforeFiling

/-- C-27.1, art. 668. Consultation of affected business ratepayers after filing. -/
def associationEnlargementConsultationRequired (validEnlargementApplicationReceived : Prop) : Prop :=
  validEnlargementApplicationReceived

/-- C-27.1, art. 670. Application inadmissible below 50 remaining members. -/
def associationDistrictChangeSizeGate (remainingMembers : Nat) : Prop :=
  50 ≤ remainingMembers

/-- C-27.1, art. 671. Jurisdiction extends or contracts to revised district. -/
def associationJurisdictionChangesWithResolution (authorizedDistrictChangeResolution effectiveResolution : Prop) : Prop :=
  authorizedDistrictChangeResolution ∧ effectiveResolution

/-- C-27.1, art. 672. Voluntary membership for specified occupants or business holders. -/
def associationVoluntaryMembershipAvailable (qualifyingOutsideBusinessOrOtherImmovableOccupant bylawConditionsMet : Prop) : Prop :=
  qualifyingOutsideBusinessOrOtherImmovableOccupant ∧ bylawConditionsMet

/-- C-27.1, art. 673. Three certified copies to registrar. -/
def associationDistrictChangeResolutionFilingComplies (certifiedCopiesSent : Nat) : Prop :=
  certifiedCopiesSent = 3

/-- C-27.1, art. 674. Boundary change effective upon deposit. -/
def associationDistrictChangeEffective (resolutionDeposited : Prop) : Prop :=
  resolutionDeposited

/-- C-27.1, art. 675. Alternative amount caps under grant bylaw. -/
def associationGrantAmountAuthorized (matchesAssessmentRevenueEstimate doesNotExceedBylawMaximum : Prop) : Prop :=
  matchesAssessmentRevenueEstimate ∨ doesNotExceedBylawMaximum

end QuebecLaw.MunicipalCode.Provisions811To855

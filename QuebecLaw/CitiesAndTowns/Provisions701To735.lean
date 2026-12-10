namespace QuebecLaw.CitiesAndTowns.Provisions701To735

/-- C-19, s. 458.20: Council approval of association internal management by-laws. -/
def CityAssociationInternalBylawApprovalRequired (internalManagementBylawOfAssociation : Prop) : Prop :=
  internalManagementBylawOfAssociation

/-- C-19, s. 458.21: Transmission of head-office address and directors within 15 days of organization meeting. -/
def CityAssociationOrganizationFilingTimely (officeAddressAndDirectorListSentToRegistrar : Prop) (elapsedDays : Nat) : Prop :=
  officeAddressAndDirectorListSentToRegistrar ∧ elapsedDays ≤ 15

/-- C-19, s. 458.22: Vote count based on places of business for qualifying members. -/
def CityAssociationOrdinaryMemberVotes (placesOfBusinessInDistrict : Nat) : Nat :=
  placesOfBusinessInDistrict

/-- C-19, s. 458.23: Payment condition for voting and eligibility to be elected once assessment is exigible wholly or partly. -/
def CityAssociationAssessmentPaymentVotingGateSatisfied (member assessmentInWholeOrPartExigible assessmentPaid : Prop) : Prop :=
  member ∧ (assessmentInWholeOrPartExigible → assessmentPaid)

/-- C-19, s. 458.24: Nine seats allocated among the three statutory routes. -/
def CityAssociationBoardSeatAllocation (elected designatedByMunicipalCouncil designatedByElectedDirectors : Nat) : Prop :=
  elected = 6 ∧ designatedByMunicipalCouncil = 1 ∧ designatedByElectedDirectors = 2

/-- C-19, s. 458.25: Budget adoption at annual or purpose-convened general meeting as board decides. -/
def CityAssociationBudgetVenueAllowed (annualGeneralMeeting speciallyConvenedGeneralMeeting boardChoseVenue : Prop) : Prop :=
  boardChoseVenue ∧ (annualGeneralMeeting ∨ speciallyConvenedGeneralMeeting)

/-- C-19, s. 458.25.1: Council authorization for loans to finance a capital project. -/
def CityAssociationCapitalLoanNeedsCouncilAuthorization (associationLoan financesCapitalExpenditureProject : Prop) : Prop :=
  associationLoan ∧ financesCapitalExpenditureProject

/-- C-19, s. 458.26: Municipal surety available for repayment of association loan. -/
def CityMayStandSuretyForAssociationLoan (associationLoan suretyForRepayment : Prop) : Prop :=
  associationLoan ∧ suretyForRepayment

/-- C-19, s. 458.27: Council budget approval after receipt and verification. -/
def CityCouncilMayApproveAssociationBudget (budgetReceived adoptionFormalitiesVerified : Prop) : Prop :=
  budgetReceived ∧ adoptionFormalitiesVerified

/-- C-19, s. 458.28: Assessment computation and payment rules must be established in a by-law. -/
def CityAssociationAssessmentRulesInBylaw (calculationPaymentAndDueDateRulesSetByBylaw : Prop) : Prop :=
  calculationPaymentAndDueDateRulesSetByBylaw

/-- C-19, s. 458.29: Assessment population determined at first day of relevant fiscal period. -/
def CityAssociationAssessmentChargedToRatepayer (ratepayer hadPlaceOfBusinessOnFiscalPeriodFirstDay : Prop) : Prop :=
  ratepayer ∧ hadPlaceOfBusinessOnFiscalPeriodFirstDay

/-- C-19, s. 458.30: Succession to prior member rights and obligations at existing place of business. -/
def CityAssociationNewMemberSucceedsPriorRatepayer (ratepayerBeganOccupationDuringFiscalPeriod inDistrict existingPlaceOfBusiness : Prop) : Prop :=
  ratepayerBeganOccupationDuringFiscalPeriod ∧ inDistrict ∧ existingPlaceOfBusiness

/-- C-19, s. 458.32: Assessment deemed a special tax for collection. -/
def CityAssociationAssessmentDeemedSpecialTaxForCollection (assessmentOrderedUnderSubdivision : Prop) : Prop :=
  assessmentOrderedUnderSubdivision

/-- C-19, s. 458.33: Board application and council resolution for district boundary change. -/
def CityAssociationDistrictChangeByCouncilAvailable (boardApplies councilActsByResolution : Prop) : Prop :=
  boardApplies ∧ councilActsByResolution

/-- C-19, s. 458.34: Purpose-convened general meeting approval before filing. -/
def CityAssociationDistrictApplicationApprovalSatisfied (membersApproved speciallyConvenedGeneralMeeting beforeFilingWithCouncil : Prop) : Prop :=
  membersApproved ∧ speciallyConvenedGeneralMeeting ∧ beforeFilingWithCouncil

/-- C-19, s. 458.35: Consultation after receipt of qualifying district enlargement application. -/
def CityAssociationDistrictExpansionConsultationRequired (applicationUnder458Point33 seeksEnlargement received : Prop) : Prop :=
  applicationUnder458Point33 ∧ seeksEnlargement ∧ received

/-- C-19, s. 458.37: Application cannot reduce membership below 50. -/
def CityAssociationDistrictApplicationPassesMemberFloor (applicationWouldReduceMembership : Prop) (resultingMembers : Nat) : Prop :=
  applicationWouldReduceMembership → 50 ≤ resultingMembers

/-- C-19, s. 458.38: Granting resolution extends or limits jurisdiction to the changed district. -/
def CityAssociationJurisdictionChangesWithGrantedApplication (councilResolutionGrantsBoundaryApplication : Prop) : Prop :=
  councilResolutionGrantsBoundaryApplication

/-- C-19, s. 458.39: Voluntary membership categories and association by-law conditions. -/
def CityAssociationVoluntaryMembershipAvailable (bylawConditionsMet placeOfBusinessOutsideDistrict occupiesNonBusinessImmovable : Prop) : Prop :=
  bylawConditionsMet ∧ (placeOfBusinessOutsideDistrict ∨ occupiesNonBusinessImmovable)

/-- C-19, s. 458.40: Three certified true copies of boundary-change resolution for enterprise registrar. -/
def CityAssociationBoundaryResolutionCopyRequirementSatisfied (sentToEnterpriseRegistrar certifiedTrueCopies : Prop) (numberOfCopies : Nat) : Prop :=
  sentToEnterpriseRegistrar ∧ certifiedTrueCopies ∧ numberOfCopies = 3

/-- C-19, s. 458.41: District change effective from deposit date. -/
def CityAssociationBoundaryChangeInEffect (resolutionDeposited : Prop) (depositDate evaluationDate : Nat) : Prop :=
  resolutionDeposited ∧ depositDate ≤ evaluationDate

/-- C-19, s. 458.42: Two statutory routes to grant amount under by-law. -/
def CityAssociationGrantAmountAuthorized (bylawConditionsMet : Prop) (grant estimatedAssessmentRevenue bylawMaximum : Nat) : Prop :=
  bylawConditionsMet ∧ (grant = estimatedAssessmentRevenue ∨ grant ≤ bylawMaximum)

/-- C-19, s. 458.43: Bars repeat special meeting on same subject during same fiscal period without board consent. -/
def CityAssociationRepeatSpecialMeetingBarApplies (initialMeetingCalledAtMembersRequest sameTopic sameFiscalPeriod directorsConsent : Prop) : Prop :=
  initialMeetingCalledAtMembersRequest ∧ sameTopic ∧ sameFiscalPeriod ∧ ¬ directorsConsent

/-- C-19, s. 458.44: Place-of-business ratepayer rules extend to State mandatary meeting the same status. -/
def CityAssociationRatepayerRulesExtendToStateMandatary (stateMandatary ratepayerOperatingOrOccupyingPlaceOfBusiness : Prop) : Prop :=
  stateMandatary ∧ ratepayerOperatingOrOccupyingPlaceOfBusiness

/-- C-19, s. 461: Auction conditions for lost or forgotten property left unclaimed for 60 days. -/
def CityAuctionOfUnclaimedMovableAvailable (heldLostOrForgottenMovable notClaimedWithinSixtyDays civilCodeNoticeGiven bailiffAuction : Prop) : Prop :=
  heldLostOrForgottenMovable ∧ notClaimedWithinSixtyDays ∧ civilCodeNoticeGiven ∧ bailiffAuction

/-- C-19, s. 464: Alternative resolution form for retained employee-benefit powers. -/
def CityEmployeeBenefitPowerMayBeExercisedByResolution (powerWithinSubparagraph8Or10Or10Point1Or11 : Prop) : Prop :=
  powerWithinSubparagraph8Or10Or10Point1Or11

end QuebecLaw.CitiesAndTowns.Provisions701To735

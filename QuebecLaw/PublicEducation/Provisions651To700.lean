/-! Partial models for I-13.3 archive positions 651–700. -/

namespace QuebecLaw.PublicEducation.Provisions651To700

/-- Section 401. Territorial head office and notification, publication and transmission requirements, including relocation. -/
def headOfficeRequirementsMet (applies : Prop) (locatedInVilleDeMontreal ministerNotified publicNoticeGiven copySentToEachIslandCentre : Prop) : Prop :=
  applies ∧ (locatedInVilleDeMontreal ∧ ministerNotified ∧ publicNoticeGiven ∧ copySentToEachIslandCentre)

/-- Section 402. Centre representation and four ministerial designees, including two ministry executives. -/
def committeeMembershipSelectedRequirements (applies : Prop) (eachIslandDirectorOrAssistantReplacement parentOnIslandConsulted parentOffIslandConsulted expertiseRequirementsMet : Prop) (ministerialDesignees ministryExecutives : Nat) : Prop :=
  applies ∧ (eachIslandDirectorOrAssistantReplacement ∧ parentOnIslandConsulted ∧ parentOffIslandConsulted ∧ expertiseRequirementsMet ∧ ministerialDesignees = 4 ∧ ministryExecutives = 2)

/-- Section 403. Qualifying member may designate same-centre assistant director as substitute who can vote. -/
def substituteMaySitAndVote (applies : Prop) (memberUnder402FirstParagraphSubparagraph1 unableToAttend designatedAssistantDirectorOfSameCentre : Prop) : Prop :=
  applies ∧ (memberUnder402FirstParagraphSubparagraph1 ∧ unableToAttend ∧ designatedAssistantDirectorOfSameCentre)

/-- Section 404. Committee director general attends without voting. -/
def committeeDirectorAttendsWithoutVoting (applies : Prop) (directorGeneral takingPartInSitting : Prop) : Prop :=
  applies ∧ (directorGeneral ∧ takingPartInSitting)

/-- Section 407. Officer and employee disqualification for designation or appointment. -/
def committeeDesignationDisqualified (applies : Prop) (officerOrEmployeeOfCommittee orOfficerOrEmployeeOfIslandCentre : Prop) : Prop :=
  applies ∧ (officerOrEmployeeOfCommittee ∨ orOfficerOrEmployeeOfIslandCentre)

/-- Section 409. Committee president selected from section 402(1) members. -/
def committeePresidentDesignationCompliant (applies : Prop) (designatedByMembers chosenFromCommittee qualifyingSection402Member : Prop) : Prop :=
  applies ∧ (designatedByMembers ∧ chosenFromCommittee ∧ qualifyingSection402Member)

/-- Section 411. Extraordinary sitting send notice and agenda to both groups. -/
def extraordinarySittingNoticeCompliant (applies : Prop) (noticeAndAgenda sentToEveryIslandCentre sentToCommitteeMembers : Prop) : Prop :=
  applies ∧ (noticeAndAgenda ∧ sentToEveryIslandCentre ∧ sentToCommitteeMembers)

/-- Section 412. Delegation of covered functions to director general or personnel. -/
def committeeDelegationAuthorized (applies : Prop) (committeeDelegates coveredPower directorGeneralOrStaff : Prop) : Prop :=
  applies ∧ (committeeDelegates ∧ coveredPower ∧ directorGeneralOrStaff)

/-- Section 415. Adapted incorporation of listed provisions and meaning of member. -/
def adaptedCentreRulesApply (applies : Prop) (provisionListedIn415 committeeOrMember : Prop) : Prop :=
  applies ∧ (provisionListedIn415 ∧ committeeOrMember)

/-- Section 415.1. Fixed regular sitting particulars and at least one each school year. -/
def regularSittingsCompliant (applies : Prop) (datetimeAndPlaceFixed : Prop) (sittingsPerSchoolYear : Nat) : Prop :=
  applies ∧ (datetimeAndPlaceFixed ∧ 1 ≤ sittingsPerSchoolYear)

/-- Section 420. Outside role consent if compensated or other benefit, and two-thirds membership vote for specified actions. -/
def directorOutsideRolePermitted (applies : Prop) (outsideRole compensatedOrBenefit committeeConsented : Prop) : Prop :=
  applies ∧ (outsideRole ∧ (compensatedOrBenefit → committeeConsented))

/-- Section 420. Outside role consent if compensated or other benefit, and two-thirds membership vote for specified actions. -/
def directorTerminationVoteMet (applies : Prop) (coveredSuspensionDismissalOrTermination : Prop) (favour members : Nat) : Prop :=
  applies ∧ (coveredSuspensionDismissalOrTermination ∧ 0 < members ∧ favour ≤ members ∧ 2 * members ≤ 3 * favour)

/-- Section 422. Committee must designate executive staff member when director is unavailable. -/
def actingCommitteeDirectorDesignationRequired (applies : Prop) (directorAbsentOrUnable : Prop) : Prop :=
  applies ∧ (directorAbsentOrUnable)

/-- Section 423. Exclusive borrowing under ministerial authorization and conditions. -/
def committeeBorrowingPermitted (applies : Prop) (byCommittee ministerAuthorized conditionsMet legalMeans qualifyingPurpose : Prop) : Prop :=
  applies ∧ (byCommittee ∧ ministerAuthorized ∧ conditionsMet ∧ legalMeans ∧ qualifyingPurpose)

/-- Section 428. Government subsidies for qualifying Committee loan repayments. -/
def loanRepaymentSubsidyDue (applies : Prop) (committeeLoan qualifyingPurpose subsidyRequiredToRepay : Prop) : Prop :=
  applies ∧ (committeeLoan ∧ qualifyingPurpose ∧ subsidyRequiredToRepay)

/-- Section 429. Deeming limited to presumed sound investments. -/
def committeeDeemedSchoolServiceCentre (applies : Prop) (civilCodePresumedSoundInvestmentRules : Prop) : Prop :=
  applies ∧ (civilCodePresumedSoundInvestmentRules)

/-- Section 430. Island centres adopt upgrading measures by by-law. -/
def educationUpgradingMeasuresRequired (applies : Prop) (islandCentre economicallyDisadvantagedAreas : Prop) : Prop :=
  applies ∧ (islandCentre ∧ economicallyDisadvantagedAreas)

/-- Section 431. Support under agreement specifying costs. -/
def supportServicesMayBeProvided (applies : Prop) (agreementWithSchoolServiceCentre technicalAdministrativeOrFinancialSupport costsProvidedInAgreement : Prop) : Prop :=
  applies ∧ (agreementWithSchoolServiceCentre ∧ technicalAdministrativeOrFinancialSupport ∧ costsProvidedInAgreement)

/-- Section 434.1. Committee collects covered school tax. -/
def committeeCollectsSchoolTax (applies : Prop) (intendedUnder304To307 centrePartlyOrEntirelyOnIsland : Prop) : Prop :=
  applies ∧ (intendedUnder304To307 ∧ centrePartlyOrEntirelyOnIsland)

/-- Section 434.5. Annual resolution for computed amount. -/
def localFinancingDemandCompliant (applies : Prop) (islandCentre annualBoardResolution basedOn4551Regulation : Prop) : Prop :=
  applies ∧ (islandCentre ∧ annualBoardResolution ∧ basedOn4551Regulation)

/-- Section 438. Remit investment and service revenue net of Committee deduction. -/
def agreementRevenuesRemitted (applies : Prop) (agreementUnder319Or399 : Prop) (investmentIncome serviceRevenue committeeDeduction netRemittance : Nat) : Prop :=
  applies ∧ (agreementUnder319Or399 ∧ committeeDeduction ≤ investmentIncome + serviceRevenue ∧ netRemittance = investmentIncome + serviceRevenue - committeeDeduction)

/-- Section 439. Local needs deadline and fair remaining allocation on two-thirds resolution. -/
def localFinancingPaidTimely (applies : Prop) (islandCentre amountComputedSoPrescribed byJanuary3 : Prop) : Prop :=
  applies ∧ (islandCentre ∧ amountComputedSoPrescribed ∧ byJanuary3)

/-- Section 439. Local needs deadline and fair remaining allocation on two-thirds resolution. -/
def remainderAllocationCompliant (applies : Prop) (upgradesEducationInEconomicallyDisadvantagedAreas fairAndNonDiscriminatory resolution : Prop) (votesInFavour members : Nat) : Prop :=
  applies ∧ (upgradesEducationInEconomicallyDisadvantagedAreas ∧ fairAndNonDiscriminatory ∧ resolution ∧ 0 < members ∧ votesInFavour ≤ members ∧ 2 * members ≤ 3 * votesInFavour)

end QuebecLaw.PublicEducation.Provisions651To700

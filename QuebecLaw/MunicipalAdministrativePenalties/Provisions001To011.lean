namespace QuebecLaw.MunicipalAdministrativePenalties.Provisions001To011

/-- S-2.01 s. 1. Authorization by regulation and statutory objectives. -/
def governmentMayAuthorizePenaltySystem
    (authorizesMunicipalBodyByRegulation addressesStatutoryOrRegulatoryFailure
      promotesPromptRemedyOrPreventsRecurrence : Prop) : Prop :=
  authorizesMunicipalBodyByRegulation ∧ addressesStatutoryOrRegulatoryFailure ∧
    promotesPromptRemedyOrPreventsRecurrence

/-- S-2.01 s. 2. Seven mandatory subjects. -/
def requiredPenaltyRegulationClauses
    (identifiesAuthorizedMunicipalBody identifiesApplicableFailures setsPenaltyAmounts
      setsPrescriptionAndInterruption prohibitsSameFailureAccumulation
      fairReviewAndApplicableContestation setsConfirmationCosts : Prop) : Prop :=
  identifiesAuthorizedMunicipalBody ∧ identifiesApplicableFailures ∧ setsPenaltyAmounts ∧
    setsPrescriptionAndInterruption ∧ prohibitsSameFailureAccumulation ∧
    fairReviewAndApplicableContestation ∧ setsConfirmationCosts

/-- S-2.01 s. 2.1. Prior Société consultation for regulatory recovery measures and conditions. -/
def highwaySafetyRecoveryRegulationPrerequisites
    (saaqConsulted determinesCasesAndConditions consequencesAndApplicableRules : Prop) : Prop :=
  saaqConsulted ∧ determinesCasesAndConditions ∧ consequencesAndApplicableRules

/-- S-2.01 s. 3. Own or shared contestation body for each authorized municipality.. -/
def municipalContestationBodyDutyMet
    (authorizedMunicipalBody : Prop) (establishedOwnBody agreementGivesAccessToExistingMunicipalBody
      : Prop) : Prop :=
  authorizedMunicipalBody → establishedOwnBody ∨ agreementGivesAccessToExistingMunicipalBody

/-- S-2.01 s. 4. Conforming by-law and transmission to both ministers.. -/
def municipalPenaltySystemBylawComplies
    (authorizedBody enactedBylaw conformsToSection2Regulation sentToMunicipalAffairsMinister
      sentToJusticeMinister : Prop) : Prop :=
  authorizedBody ∧ enactedBylaw ∧ conformsToSection2Regulation ∧ sentToMunicipalAffairsMinister ∧
    sentToJusticeMinister

/-- S-2.01 s. 5. Government appointment on recommendation under prescribed recruitment. -/
def contestationHearingOfficerAppointmentComplies
    (governmentAppointed justiceMinisterRecommended followedRegulatoryRecruitmentAndSelection :
      Prop) : Prop :=
  governmentAppointed ∧ justiceMinisterRecommended ∧ followedRegulatoryRecruitmentAndSelection

/-- S-2.01 s. 6. Any person may complain in writing with reasons. -/
def hearingOfficerComplaintFormComplies
    (concernsConductDutyConflictOrIncompatibility written brieflyStatesReasons
      transmittedToCouncilSeat : Prop) : Prop :=
  concernsConductDutyConflictOrIncompatibility ∧ written ∧ brieflyStatesReasons ∧ transmittedToCouncilSeat

/-- S-2.01 s. 7. Applies J-3 sections 184–192 with modifications. -/
def adaptedAdministrativeJusticeComplaintProcedureApplies
    (councilExaminesHearingOfficerComplaint : Prop) : Prop :=
  councilExaminesHearingOfficerComplaint

/-- S-2.01 s. 8. Dismissal after inquiry and recommendation. -/
def hearingOfficerComplaintDismissalAuthorized
    (inquiryFollowingSection6Complaint councilRecommendedDismissal : Prop) : Prop :=
  inquiryFollowingSection6Complaint ∧ councilRecommendedDismissal

/-- S-2.01 s. 9. Discretion to remove after council inquiry. -/
def hearingOfficerDisabilityRemovalAuthorized
    (councilAscertainedPermanentDisability inquiryRequestedByMinister
      governmentFindsCannotSatisfactorilyPerformDuties : Prop) : Prop :=
  councilAscertainedPermanentDisability ∧ inquiryRequestedByMinister ∧
    governmentFindsCannotSatisfactorilyPerformDuties

/-- S-2.01 s. 10. Minister responsible for administration.. -/
def penaltyActAdministrationAssigned (ministerOfJustice : Prop) : Prop :=
  ministerOfJustice

/-- S-2.01 s. 2(5). The accumulation rule is specific to the same failure. -/
def sameFailurePenaltyAccumulationProhibited
    (sameFailure : Prop) (monetaryAdministrativePenaltyCount : Nat)
    (penalProceeding : Prop) : Prop :=
  sameFailure ∧
    (2 ≤ monetaryAdministrativePenaltyCount ∨
      (0 < monetaryAdministrativePenaltyCount ∧ penalProceeding))

/-- S-2.01 s. 2(6). Minimum features of the regulatory review framework. -/
def penaltyReviewFrameworkComplies
    (reviewAvailable contestationAvailableWhenApplicable fundamentalJustice fairDebate
      impartiality rightToBeHeard : Prop) : Prop :=
  reviewAvailable ∧ contestationAvailableWhenApplicable ∧ fundamentalJustice ∧ fairDebate ∧
    impartiality ∧ rightToBeHeard

/-- S-2.01 s. 2.1. The regulation may make violation of selected regulatory provisions an offence. -/
def recoveryRegulationOffenceClauseAllowed
    (selectsProvisionDeterminingHighwaySafetyPenalty setsFineAmountByRegulation : Prop) : Prop :=
  selectsProvisionDeterminingHighwaySafetyPenalty ∧ setsFineAmountByRegulation

/-- S-2.01 s. 5. Mandatory regulatory terms for contestation officers. -/
def contestationOfficerRegulationTermsComply
    (termDuration remunerationAndConditions incompatibleFunctions conductRules : Prop) : Prop :=
  termDuration ∧ remunerationAndConditions ∧ incompatibleFunctions ∧ conductRules

/-- S-2.01 s. 5. A designated decision maker must be a contestation hearing officer. -/
def contestationDecisionMakerDesignationAllowed
    (designatedByMinister drawnFromContestationHearingOfficers : Prop) : Prop :=
  designatedByMinister ∧ drawnFromContestationHearingOfficers

/-- S-2.01 s. 8. The Government may suspend with or without remuneration for the recommended term. -/
def hearingOfficerComplaintSuspensionAuthorized
    (inquiryFollowingSection6Complaint councilRecommendedSuspension
      periodMatchesRecommendation : Prop) : Prop :=
  inquiryFollowingSection6Complaint ∧ councilRecommendedSuspension ∧ periodMatchesRecommendation

end QuebecLaw.MunicipalAdministrativePenalties.Provisions001To011

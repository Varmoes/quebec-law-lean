namespace QuebecLaw.HistoricalPublicBargaining.Provisions052To102

/-- Verify the specific historical text and case, including any successor-act continuance. -/
structure HistoricalApplicability where
  verified : Prop

/-- R-8.2, s. 52. -/
def nationalSalaryPeriod (scope : HistoricalApplicability)
    (salaryClausesNegotiatedAndAgreedNationally endsNoLaterThanLastDayOfAgreementYear : Prop) : Prop :=
  scope.verified ∧ (salaryClausesNegotiatedAndAgreedNationally ∧ endsNoLaterThanLastDayOfAgreementYear)

/-- R-8.2, s. 53. -/
def postReportSalaryNegotiations (scope : HistoricalApplicability)
    (statisticsReportPublished treasuryNegotiatedWithEligibleEmployeeSide managementCommitteesCollaborated : Prop) : Prop :=
  scope.verified ∧ (statisticsReportPublished → treasuryNegotiatedWithEligibleEmployeeSide ∧ managementCommitteesCollaborated)

/-- R-8.2, s. 54. -/
def salaryRegulationDraftProcedure (scope : HistoricalApplicability)
    (assemblySittingWithinMarchWindow draftTabledWithinMarchWindow draftGazettedWithinMarchWindow accompaniedByAprilSubmissionNotice submittedForAdoption partiesInvitedToCommitteeHearing : Prop) : Prop :=
  scope.verified ∧ (((assemblySittingWithinMarchWindow → draftTabledWithinMarchWindow) ∧ (¬ assemblySittingWithinMarchWindow → draftGazettedWithinMarchWindow)) ∧ accompaniedByAprilSubmissionNotice ∧ (submittedForAdoption → partiesInvitedToCommitteeHearing))

/-- R-8.2, s. 55. -/
def annualSalaryScaleRegulation (scope : HistoricalApplicability)
    (adoptedByGovernmentDuringAprilWindow effectiveOnAdoption appliesThroughoutCurrentYear gazettePublished : Prop) (priorRate currentRate : Nat) : Prop :=
  scope.verified ∧ (adoptedByGovernmentDuringAprilWindow ∧ effectiveOnAdoption ∧ appliesThroughoutCurrentYear ∧ gazettePublished ∧ priorRate ≤ currentRate)

/-- R-8.2, s. 56. -/
def regulatedRatesBecomeAgreementClauses (scope : HistoricalApplicability)
    (salaryOrScaleFixedByRegulation : Prop) : Prop :=
  scope.verified ∧ (salaryOrScaleFixedByRegulation)

/-- R-8.2, s. 57. -/
def educationLocalClauseMatter (scope : HistoricalApplicability)
    (coveredSupportOrNonTeachingStaffAtServiceCentreOrBoard definedAtNationalNegotiation : Prop) : Prop :=
  scope.verified ∧ (coveredSupportOrNonTeachingStaffAtServiceCentreOrBoard ∧ definedAtNationalNegotiation)

/-- R-8.2, s. 58. -/
def scheduleLocalClauseMatter (scope : HistoricalApplicability)
    (coveredTeachingCollegeProfessionalOrSocialAffairsStaff matterInApplicableScheduleAOrA1 designatedAtNationalNegotiation : Prop) : Prop :=
  scope.verified ∧ (coveredTeachingCollegeProfessionalOrSocialAffairsStaff ∧ (matterInApplicableScheduleAOrA1 ∨ designatedAtNationalNegotiation))

/-- R-8.2, s. 59. -/
def localClauseContinues (scope : HistoricalApplicability)
    (qualifyingLocalOrRegionalClause amendedRepealedOrReplacedByParties : Prop) : Prop :=
  scope.verified ∧ (qualifyingLocalOrRegionalClause ∧ ¬ amendedRepealedOrReplacedByParties)

/-- R-8.2, s. 60. -/
def localClauseChangeAllowed (scope : HistoricalApplicability)
    (qualifyingLocalOrRegionalMatter employeeAssociationAndEmployerAgree createsStatutoryDispute : Prop) : Prop :=
  scope.verified ∧ (qualifyingLocalOrRegionalMatter ∧ employeeAssociationAndEmployerAgree ∧ ¬ createsStatutoryDispute)

/-- R-8.2, s. 61. -/
def localAgreementFilingAndRenegotiation (scope : HistoricalApplicability)
    (section60Agreement filedWithMinisterUnderC27Section72 firstTwoYears negotiationsProposed partiesAgreeToAmendEarly : Prop) : Prop :=
  scope.verified ∧ (section60Agreement ∧ filedWithMinisterUnderC27Section72 ∧ (firstTwoYears ∧ negotiationsProposed → partiesAgreeToAmendEarly))

/-- R-8.2, s. 62. -/
def mediationAppointmentRequest (scope : HistoricalApplicability)
    (localOrRegionalMatter noAgreement onePartyRequestsMinister : Prop) : Prop :=
  scope.verified ∧ (localOrRegionalMatter ∧ noAgreement ∧ onePartyRequestsMinister)

/-- R-8.2, s. 63. -/
def mediatorSettlementProcess (scope : HistoricalApplicability)
    (endeavouredToSettle convenedMeeting refusalToAttend opportunityToPresentViews : Prop) : Prop :=
  scope.verified ∧ (endeavouredToSettle ∧ convenedMeeting ∧ (refusalToAttend → opportunityToPresentViews))

/-- R-8.2, s. 64. -/
def jointMediatorRulingRequest (scope : HistoricalApplicability)
    (disagreementContinues bothPartiesRequest : Prop) (daysAfterAppointment : Nat) : Prop :=
  scope.verified ∧ (disagreementContinues ∧ bothPartiesRequest ∧ 60 ≤ daysAfterAppointment)

/-- R-8.2, s. 65. -/
def mediatorRecommendationsPublication (scope : HistoricalApplicability)
    (noRulingUnder64 transmittedRecommendationsToParties recommendationsMadePublic : Prop) (publicationDaysAfterTransmission : Nat) : Prop :=
  scope.verified ∧ (noRulingUnder64 → transmittedRecommendationsToParties ∧ recommendationsMadePublic ∧ publicationDaysAfterTransmission = 10)

/-- R-8.2, s. 66. -/
def alternativeSettlementAllowed (scope : HistoricalApplicability)
    (partiesAgreeOnDifferentSettlementMode : Prop) : Prop :=
  scope.verified ∧ (partiesAgreeOnDifferentSettlementMode)

/-- R-8.2, s. 67. -/
def nationalClauseConflictHasNoEffect (scope : HistoricalApplicability)
    (assessedPartOfLocalClauseOrCoveredRuling modifiesNationalOrSection56ClauseScope : Prop) : Prop :=
  scope.verified ∧ (assessedPartOfLocalClauseOrCoveredRuling ∧ modifiesNationalOrSection56ClauseScope)

/-- R-8.2, s. 68. -/
def replacementClauseNegotiation (scope : HistoricalApplicability)
    (clauseIneffectiveUnder67 partiesNegotiateReplacement : Prop) : Prop :=
  scope.verified ∧ (clauseIneffectiveUnder67 → partiesNegotiateReplacement)

/-- R-8.2, s. 69. -/
def mediatorRemedyBar (scope : HistoricalApplicability)
    (ministerAppointedMediatorUnder62Or68 judicialReviewOrProvisionalRemedy jurisdictionIssue : Prop) : Prop :=
  scope.verified ∧ (ministerAppointedMediatorUnder62Or68 ∧ judicialReviewOrProvisionalRemedy ∧ ¬ jurisdictionIssue)

/-- R-8.2, s. 70. -/
def educationArrangementAllowed (scope : HistoricalApplicability)
    (partiesToCollectiveAgreement coveredEducationStaff agreementInForce scheduleBMatterApplicableToInstitution implementsOrReplacesNationalClause nationalClauseProvidesArrangement : Prop) : Prop :=
  scope.verified ∧ (partiesToCollectiveAgreement ∧ ((coveredEducationStaff ∧ agreementInForce ∧ scheduleBMatterApplicableToInstitution ∧ implementsOrReplacesNationalClause) ∨ nationalClauseProvidesArrangement))

/-- R-8.2, s. 70.1. -/
def socialAffairsArrangementAllowed (scope : HistoricalApplicability)
    (socialAffairsPartiesToAgreement nationalClauseProvidesArrangement : Prop) : Prop :=
  scope.verified ∧ (socialAffairsPartiesToAgreement ∧ nationalClauseProvidesArrangement)

/-- R-8.2, s. 71. -/
def arrangementDisputeBar (scope : HistoricalApplicability)
    (negotiationOfLocalArrangement : Prop) : Prop :=
  scope.verified ∧ (negotiationOfLocalArrangement)

/-- R-8.2, s. 72. -/
def conflictingArrangementHasNoEffect (scope : HistoricalApplicability)
    (arrangementUnder70Or701 affectsNationalClauseScope nationalClauseNotSubjectToLocalArrangement : Prop) : Prop :=
  scope.verified ∧ (arrangementUnder70Or701 ∧ affectsNationalClauseScope ∧ nationalClauseNotSubjectToLocalArrangement)

/-- R-8.2, s. 73. -/
def arrangementContinues (scope : HistoricalApplicability)
    (agreedLocallyOrRegionally beforeReplacement newNationalClausesNotInForce : Prop) : Prop :=
  scope.verified ∧ (agreedLocallyOrRegionally ∧ beforeReplacement ∧ newNationalClausesNotInForce)

/-- R-8.2, s. 74. -/
def arrangementFiling (scope : HistoricalApplicability)
    (agreedLocallyOrRegionally filedWithMinisterUnderC27Section72FirstParagraph : Prop) : Prop :=
  scope.verified ∧ (agreedLocallyOrRegionally → filedWithMinisterUnderC27Section72FirstParagraph)

/-- R-8.2, s. 75. -/
def governmentAgencyChapterApplies (scope : HistoricalApplicability)
    (agreementBindsEmployeeAssociationAndGovernmentAgency : Prop) : Prop :=
  scope.verified ∧ (agreementBindsEmployeeAssociationAndGovernmentAgency)

/-- R-8.2, s. 76. -/
def governmentCanModifyAgencySchedule (scope : HistoricalApplicability)
    (agencyAdditionOrRemoval subsidiaryOfDesignatedAgencyAdditionOrRemoval : Prop) : Prop :=
  scope.verified ∧ (agencyAdditionOrRemoval ∨ subsidiaryOfDesignatedAgencyAdditionOrRemoval)

/-- R-8.2, s. 77. -/
def agencyAgreementBargainingAgent (scope : HistoricalApplicability)
    (agencyAndEmployeeAssociationAgreement allClausesNegotiatedAndAgreedThroughAssociationAppointee : Prop) : Prop :=
  scope.verified ∧ (agencyAndEmployeeAssociationAgreement → allClausesNegotiatedAndAgreedThroughAssociationAppointee)

/-- R-8.2, s. 78. -/
def agencyNegotiationPolicyProcess (scope : HistoricalApplicability)
    (draftPolicySubmittedToResponsibleMinisterBeforeBargaining ministerSentDraftForTreasuryApproval orderlyTermsSetInCollaboration : Prop) : Prop :=
  scope.verified ∧ (draftPolicySubmittedToResponsibleMinisterBeforeBargaining ∧ ministerSentDraftForTreasuryApproval ∧ orderlyTermsSetInCollaboration)

/-- R-8.2, s. 79. -/
def agencyPolicyAndTermsBinding (scope : HistoricalApplicability)
    (policyApprovedByTreasury compliesWithPolicy compliesWithNegotiationTerms : Prop) : Prop :=
  scope.verified ∧ (policyApprovedByTreasury ∧ compliesWithPolicy ∧ compliesWithNegotiationTerms)

/-- R-8.2, s. 80. -/
def agencyAgreementWithinFramework (scope : HistoricalApplicability)
    (negotiationWithin78And79 agreementWithin78And79 signatureWithin78And79 : Prop) : Prop :=
  scope.verified ∧ (negotiationWithin78And79 ∧ agreementWithin78And79 ∧ signatureWithin78And79)

/-- R-8.2, s. 81. -/
def civilServiceNationalRulesApply (scope : HistoricalApplicability)
    (agreementBindsGovernmentAndRecognizedOrCertifiedAssociation : Prop) : Prop :=
  scope.verified ∧ (agreementBindsGovernmentAndRecognizedOrCertifiedAssociation)

/-- R-8.2, s. 96. -/
def labourMinisterResponsible (scope : HistoricalApplicability)
    (actorIsMinisterOfLabour : Prop) : Prop :=
  scope.verified ∧ (actorIsMinisterOfLabour)

/-- R-8.2, s. 97. -/
def legacyCollectiveAgreementContinuance (scope : HistoricalApplicability)
    (agreementInForceJune191985 agreementFiledUnder1982Chapter45Section8 applicableSection51Or59Satisfied : Prop) : Prop :=
  scope.verified ∧ ((agreementInForceJune191985 ∨ agreementFiledUnder1982Chapter45Section8) ∧ applicableSection51Or59Satisfied)

/-- R-8.2, s. 98. -/
def statisticsInstitute1985Alternative (scope : HistoricalApplicability)
    (isYear1985 instituteConsidersAppropriate accountOfAvailableRelevantSurveysAnalysesOrStudies : Prop) : Prop :=
  scope.verified ∧ (isYear1985 ∧ instituteConsidersAppropriate ∧ accountOfAvailableRelevantSurveysAnalysesOrStudies)

/-- R-8.2, s. 99. -/
def formerBargainingActReferenceRedirects (scope : HistoricalApplicability)
    (referenceToO71 contextIndicatesOtherwise : Prop) : Prop :=
  scope.verified ∧ (referenceToO71 ∧ ¬ contextIndicatesOtherwise)

/-- R-8.2, s. 52. The regulation route covers only the two years following
    the year for which the national salary clauses apply. -/
def statutorySalaryScaleYear (scope : HistoricalApplicability) (applicableYear queriedYear : Nat) :
    Prop :=
  scope.verified ∧ (queriedYear = applicableYear + 1 ∨ queriedYear = applicableYear + 2)

/-- R-8.2, s. 64. Duty follows a qualifying request and finding; the ruling
    has the effect of an agreement under s. 60. -/
def mediatorRulingDuty (scope : HistoricalApplicability)
    (qualifyingJointRequest mediatorThinksSettlementUnlikely ruledAndInformedParties : Prop) :
    Prop :=
  scope.verified ∧ (qualifyingJointRequest ∧ mediatorThinksSettlementUnlikely →
    ruledAndInformedParties)

/-- R-8.2, s. 68. One party may request a ruling on the replacement dispute. -/
def replacementMediatorRulingRequest (scope : HistoricalApplicability)
    (replacementDisagreementContinues onePartyRequests : Prop) (daysAfterAppointment : Nat) :
    Prop :=
  scope.verified ∧ replacementDisagreementContinues ∧ onePartyRequests ∧
    60 ≤ daysAfterAppointment

end QuebecLaw.HistoricalPublicBargaining.Provisions052To102

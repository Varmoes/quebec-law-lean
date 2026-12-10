namespace QuebecLaw.MunicipalAffairsMinistry.Provisions057To084

/-- M-22.1, s. 21.6. Mandatory agreement with conditions and duties. -/
def responsibleBodyAgreementComplies (executedWithMinister conditionsSpecified rolesAndResponsibilitiesSetOut : Prop) : Prop :=
  executedWithMinister ∧ conditionsSpecified ∧ rolesAndResponsibilitiesSetOut

/-- M-22.1, s. 21.7. Five-year plan, development objectives and participation criteria. -/
def regionalDevelopmentPlanComplies (fiveYearPlan objectivesIdentified sustainableDevelopment youthAndWomenParticipationConsidered : Prop) : Prop :=
  fiveYearPlan ∧ objectivesIdentified ∧ sustainableDevelopment ∧ youthAndWomenParticipationConsidered

/-- M-22.1, s. 21.7.1. Approved directions, principles and objectives following applicable consultations. -/
def approvedDirectionsConsideredInRegionalPlanning (consultedRequiredCommunities municipalitiesConsultedAsApplicable directionsApprovedByQuebec directionsConsidered : Prop) : Prop :=
  consultedRequiredCommunities ∧ municipalitiesConsultedAsApplicable ∧ directionsApprovedByQuebec ∧ directionsConsidered

/-- M-22.1, s. 21.8. Three local council chairs included. -/
def regionalAdministrationBoardLocalCouncilChairs : List String :=
  ["Radisson", "Valcanton", "Villebois"]

/-- M-22.1, s. 21.8.1. Affirmative vote from at least one §21.8(1)(2) member. -/
def regionalDevelopmentFundAffirmativeVoteGate (coveredFundDecision : Prop) (affirmativeLocalChairVotes : Nat) : Prop :=
  coveredFundDecision → 1 ≤ affirmativeLocalChairVotes

/-- M-22.1, s. 21.9. One-third ceiling against membership count after statutory exclusions. -/
def regionalAdditionalBoardMemberCapComplies (additionalMembers eligibleDenominator : Nat) : Prop :=
  3 * additionalMembers ≤ eligibleDenominator

/-- M-22.1, s. 21.10. Selection by and from board and one-third ceiling. -/
def regionalExecutiveMembershipComplies (allChosenByAndFromBoard : Prop) (section219Members totalMembers : Nat) : Prop :=
  allChosenByAndFromBoard ∧ 3 * section219Members ≤ totalMembers

/-- M-22.1, s. 21.11. Public meeting duty. -/
def regionalBoardPublicMeetingDutyComplies (boardMeeting publicAccess : Prop) : Prop :=
  boardMeeting → publicAccess

/-- M-22.1, s. 21.12. Administration under the signing Minister’s authority. -/
def responsibleBodyAdministersAgreementFunds (governmentEntrustedFunds regionalDevelopmentAgreement : Prop) : Prop :=
  governmentEntrustedFunds ∧ regionalDevelopmentAgreement

/-- M-22.1, s. 21.13. Selected filing package. -/
def regionalAnnualReportFilingComplies (activityReportFiled priorYearStatementsFiled auditorReportFiled : Prop) : Prop :=
  activityReportFiled ∧ priorYearStatementsFiled ∧ auditorReportFiled

/-- M-22.1, s. 21.14. 30-day tabling deadline. -/
def regionalActivityReportTablingTimely (daysAfterReceiptOrResumption : Nat) : Prop :=
  daysAfterReceiptOrResumption ≤ 30

/-- M-22.1, s. 21.17. Four participants in required harmonization mechanism. -/
def northernAuthoritiesHarmonizationParticipants : List String :=
  ["Kativik Regional Government", "Cree Nation Government", "Eeyou Istchee James Bay Regional Government", "James Bay Regional Administration"]

/-- M-22.1, s. 21.17.1. Establishment, participation and financing gates for covered commission. -/
def regionalNaturalResourceCommissionDutiesComply (commissionEstablished indigenousCommunityParticipation ministerRepresentativeParticipates financedByResponsibleBody : Prop) : Prop :=
  commissionEstablished ∧ indigenousCommunityParticipation ∧ ministerRepresentativeParticipates ∧ financedByResponsibleBody

/-- M-22.1, s. 21.17.2. Approval and public disclosure duties. -/
def integratedDevelopmentPlanApprovalAndDisclosureComply (responsibleBodyApproved planPublic implementationAgreementPublic : Prop) : Prop :=
  responsibleBodyApproved ∧ planPublic ∧ implementationAgreementPublic

/-- M-22.1, s. 21.17.3. Integrated panel, public consultation and conflict resolution duties. -/
def regionalConsultationMechanismComplies (panelEstablishedAndOperated publicConsultationProcess conflictResolutionMechanism : Prop) : Prop :=
  panelEstablishedAndOperated ∧ publicConsultationProcess ∧ conflictResolutionMechanism

/-- M-22.1, s. 21.18. Core Fund dedication and alternative eligible measure classes. -/
def regionsAndRuralityFinancingAvailable (coveredAgreementMeasure regionalDevelopmentOrInfluence intermunicipalCooperation municipalRegionalVitalityMeasure : Prop) : Prop :=
  coveredAgreementMeasure ∨ regionalDevelopmentOrInfluence ∨ intermunicipalCooperation ∨ municipalRegionalVitalityMeasure

/-- M-22.1, s. 21.18.1. Grant and Fund debit conditions. -/
def ministerialFundAssistanceGate (ministerGrantedAssistance fundsDebited : Prop) : Prop :=
  ministerGrantedAssistance ∧ fundsDebited

/-- M-22.1, s. 21.20. Four surviving Fund credit categories. -/
def regionsFundCreditableSource (ministerialAppropriation financeActTransfer planNordAgreementTransfer giftLegacyOrContribution : Prop) : Prop :=
  ministerialAppropriation ∨ financeActTransfer ∨ planNordAgreementTransfer ∨ giftLegacyOrContribution

/-- M-22.1, s. 21.23.1. Ministerial delegation to eligible body or municipality. -/
def regionsFundDelegationAvailable (agreementSetsEachPartyRole eligibleBodyOrMunicipality : Prop) : Prop :=
  agreementSetsEachPartyRole ∧ eligibleBodyOrMunicipality

/-- M-22.1, s. 21.23.2. Concurrent majority of members present and of populations of votes cast. -/
def regionsFundRegionalCouncilVoteCarries (affirmativeMembers presentMembers affirmativePopulation votingPopulation : Nat) : Prop :=
  presentMembers < 2 * affirmativeMembers ∧ votingPopulation < 2 * affirmativePopulation

end QuebecLaw.MunicipalAffairsMinistry.Provisions057To084

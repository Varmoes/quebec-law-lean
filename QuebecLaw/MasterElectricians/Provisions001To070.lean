namespace QuebecLaw.MasterElectricians.Provisions001To070

/-- Verify the applicable statutory edition, provision and case-specific scope. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Member definition subject to contextual compatibility. -/
def statutoryCorporationMember (c : Context) (masterElectricianOrElectricalContractor
    admittedUnderActAndRegulations contextCompatible : Prop) : Prop :=
  c.sectionApplies "1" ∧ masterElectricianOrElectricalContractor ∧ admittedUnderActAndRegulations
    ∧ contextCompatible

/-- Section 1.1. Seven categories deemed construction work. -/
def classifiedAsConstructionWork (c : Context)
    (foundationErectionRenovationRepairMaintenanceAlterationOrDemolition : Prop) : Prop :=
  c.sectionApplies "1.1" ∧ foundationErectionRenovationRepairMaintenanceAlterationOrDemolition

/-- Section 2. No statutory authority to regulate electrical merchandise or contract prices. -/
def corporationHasNoPriceRegulationAuthorityUnderAct (c : Context)
    (electricalInstallationMerchandiseOrElectricalContractPrice : Prop) : Prop :=
  c.sectionApplies "2" ∧ electricalInstallationMerchandiseOrElectricalContractPrice

/-- Section 3. Constitution and legal personality of the Corporation. -/
def corporationHasLegalPersonality (c : Context) : Prop :=
  c.sectionApplies "3"

/-- Section 4. Montréal head office or properly designated and published Québec location. -/
def headOfficeLocationComplies (c : Context) (montreal otherQuebecLocation regulationFixesLocation
    noticePublishedInGazette : Prop) : Prop :=
  c.sectionApplies "4" ∧ (montreal ∨ (otherQuebecLocation ∧ regulationFixesLocation ∧
    noticePublishedInGazette))

/-- Section 5. Entitlement to membership on statutory compliance. -/
def corporationMembershipEntitlement (c : Context) (applicableBuildingActChapterIVComplied
    actComplied : Prop) : Prop :=
  c.sectionApplies "5" ∧ applicableBuildingActChapterIVComplied ∧ actComplied

/-- Section 6. Membership continues while compliant. -/
def membershipContinues (c : Context) (member compliesWithAct compliesWithCorporationRegulations :
    Prop) : Prop :=
  c.sectionApplies "6" ∧ member ∧ compliesWithAct ∧ compliesWithCorporationRegulations

/-- Section 7. Exposure for corporate debts cannot exceed unpaid contribution or assessment. -/
def memberLiabilityCapped (c : Context) (member corporateDebtOrClaim : Prop) (amountClaimed
    unpaidContribution : Nat) : Prop :=
  c.sectionApplies "7" ∧ member ∧ corporateDebtOrClaim ∧ amountClaimed ≤ unpaidContribution

/-- Section 8. Protected bilingual titles and initials reserved to members. -/
def protectedTitleUsePermitted (c : Context) (member protectedTitleOrInitialsUsed : Prop) : Prop
    :=
  c.sectionApplies "8" ∧ member ∧ protectedTitleOrInitialsUsed

/-- Section 9. Actions advancing the purposes of public safety, proficiency, discipline, study, discussion or member service. -/
def corporationActionWithinObjects (c : Context) (statutoryObjectOfCorporation : Prop) : Prop :=
  c.sectionApplies "9" ∧ statutoryObjectOfCorporation

/-- Section 9.1. Supervision of qualifications and guarantees in delegated scope. -/
def buildingActFunctionsWithinAgreement (c : Context) (coveredSection1293Agreement
    withinDelegatedQualificationOrGuaranteeScope : Prop) : Prop :=
  c.sectionApplies "9.1" ∧ coveredSection1293Agreement ∧
    withinDelegatedQualificationOrGuaranteeScope

/-- Section 10. General corporate powers necessary for objects or available to legal persons. -/
def corporatePowerAvailable (c : Context) (powerNecessaryToObjectsOrAvailableToLegalPerson : Prop)
    : Prop :=
  c.sectionApplies "10" ∧ powerNecessaryToObjectsOrAvailableToLegalPerson

/-- Section 11. Inquiry powers and incorporated authority excluding imprisonment. -/
def corporationInquiryPowerAvailable (c : Context) (corporationOrDesignatedPerson inquiryWithinAct
    inquiryCommissionPower ordersImprisonment : Prop) : Prop :=
  c.sectionApplies "11" ∧ corporationOrDesignatedPerson ∧ inquiryWithinAct ∧
    inquiryCommissionPower ∧ ¬ ordersImprisonment

/-- Section 11.1. Powers and duties supplied under section 129.3 agreement. -/
def buildingActDelegationApplies (c : Context) (section1293Agreement
    governmentEntrustedPowerOrFunction withinAgreement : Prop) : Prop :=
  c.sectionApplies "11.1" ∧ section1293Agreement ∧ governmentEntrustedPowerOrFunction ∧
    withinAgreement

/-- Section 11.2. Unpaid disciplinary fine homologation in proper court. -/
def disciplinaryFineMayBeHomologated (c : Context) (fineImposedUnderSection12Regulation unpaid
    competentCourtByAmount : Prop) : Prop :=
  c.sectionApplies "11.2" ∧ fineImposedUnderSection12Regulation ∧ unpaid ∧ competentCourtByAmount

/-- Section 12. Selected council regulation authority and discipline exclusion. -/
def councilRegulationAuthorityAvailable (c : Context) (authorizedRegulatorySubject
    disciplineSuspensionOrExpulsion : Prop) : Prop :=
  c.sectionApplies "12" ∧ authorizedRegulatorySubject ∧ ¬ disciplineSuspensionOrExpulsion

/-- Section 12.0.1. Regulatory authority under Building Act delegation. -/
def delegatedCouncilRegulationAuthorityAvailable (c : Context) (matterWithinSection1293Power :
    Prop) : Prop :=
  c.sectionApplies "12.0.1" ∧ matterWithinSection1293Power

/-- Section 12.0.2. Training program and ministerial approval gate. -/
def trainingProgramAuthorityAvailable (c : Context) (section1293Agreement
    programSubmittedForMinisterialApproval : Prop) : Prop :=
  c.sectionApplies "12.0.2" ∧ section1293Agreement ∧ programSubmittedForMinisterialApproval

/-- Section 12.0.3. Government approval of delegated training and qualification regulations. -/
def delegatedRegulationSubmittedForApproval (c : Context) (regulationUnder1201Or1202
    submittedToGovernment : Prop) : Prop :=
  c.sectionApplies "12.0.3" ∧ regulationUnder1201Or1202 ∧ submittedToGovernment

/-- Section 12.1. Statutory licence-examination admission conditions. -/
def examinationAdmissionConditionsApply (c : Context)
    (coveredBuildingActLicenceApplicantOrSection581Person statutoryAdmissionConditionsMet : Prop)
    : Prop :=
  c.sectionApplies "12.1" ∧ coveredBuildingActLicenceApplicantOrSection581Person ∧
    statutoryAdmissionConditionsMet

/-- Section 12.2. Duty to administer covered exams absent delegation and exemption. -/
def corporationExaminationDutyApplies (c : Context) (section1293AgreementAbsent exempted
    qualifyingNonConstructionCodeExamination : Prop) : Prop :=
  c.sectionApplies "12.2" ∧ section1293AgreementAbsent ∧ ¬ exempted ∧
    qualifyingNonConstructionCodeExamination

/-- Section 13. Gazette publication, waiting period for approval submission and notice of approval. -/
def councilRegulationPublicationFormalitiesMet (c : Context) (initialGazetteNotice
    governmentApprovalNoticePublished : Prop) (daysFromInitialPublicationToSubmission : Nat) :
    Prop :=
  c.sectionApplies "13" ∧ initialGazetteNotice ∧ governmentApprovalNoticePublished ∧ 30 ≤
    daysFromInitialPublicationToSubmission

/-- Section 14. Provincial Council composition and regulation. -/
def provincialCouncilGovernanceMet (c : Context) (administrationByProvincialCouncil
    officersAndMembersUnderCouncilRegulation : Prop) : Prop :=
  c.sectionApplies "14" ∧ administrationByProvincialCouncil ∧
    officersAndMembersUnderCouncilRegulation

/-- Section 15. Majority of votes cast and chair casting vote on ties. -/
def meetingMotionAdopted (c : Context) (ordinaryVotingRuleApplies chairCastsTieBreakingVoteFor :
    Prop) (votesFor votesAgainst : Nat) : Prop :=
  c.sectionApplies "15" ∧ ordinaryVotingRuleApplies ∧ (votesAgainst < votesFor ∨ (votesFor =
    votesAgainst ∧ chairCastsTieBreakingVoteFor))

/-- Section 17.1. Executive committee management and delegable powers. -/
def executiveCommitteeMayExercisePower (c : Context) (dayToDayManagementOrDelegatedPower
    requiredToBeExercisedByRegulation : Prop) : Prop :=
  c.sectionApplies "17.1" ∧ dayToDayManagementOrDelegatedPower ∧ ¬
    requiredToBeExercisedByRegulation

/-- Section 17.2. Committee members elected by the general meeting. -/
def executiveCommitteeElectionMet (c : Context) (membersElectedByGeneralMeeting : Prop) : Prop :=
  c.sectionApplies "17.2" ∧ membersElectedByGeneralMeeting

/-- Section 17.3. Vacancy procedure governed by by-law. -/
def executiveVacancyFilledLawfully (c : Context) (vacancy bylawProcedureFollowed : Prop) : Prop :=
  c.sectionApplies "17.3" ∧ vacancy ∧ bylawProcedureFollowed

/-- Section 17.4. Deemed resignation after three consecutive unexcused absences. -/
def executiveMemberDeemedResigned (c : Context) (validExcuse : Prop) (consecutiveMeetingsMissed :
    Nat) : Prop :=
  c.sectionApplies "17.4" ∧ 3 ≤ consecutiveMeetingsMissed ∧ ¬ validExcuse

/-- Section 18. Preserves Engineers Act rights and privileges. -/
def engineeringRightsPreserved (c : Context) (rightOrPrivilegeUnderEngineersAct : Prop) : Prop :=
  c.sectionApplies "18" ∧ rightOrPrivilegeUnderEngineersAct

/-- Section 19. Preserves professional technologist rights and prerogatives. -/
def technologistRightsPreserved (c : Context) (orderMemberRightOrPrerogative : Prop) : Prop :=
  c.sectionApplies "19" ∧ orderMemberRightOrPrerogative

/-- Section 19.1. Demolition of electrical installation does not itself contravene Act. -/
def demolitionAloneDoesNotContravene (c : Context)
    (demolitionOfElectricalInstallationPerformedOrCaused : Prop) : Prop :=
  c.sectionApplies "19.1" ∧ demolitionOfElectricalInstallationPerformedOrCaused

/-- Section 20. Building Act conviction and wilful customer fraud are non-exhaustive disciplinary grounds. -/
def derogatoryActEstablished (c : Context) (buildingActConviction wilfulFraudOnCustomer : Prop) :
    Prop :=
  c.sectionApplies "20" ∧ (buildingActConviction ∨ wilfulFraudOnCustomer)

/-- Section 20.8. Ministerial inquiry, powers and imprisonment exclusion. -/
def ministerialInquiryPowerAvailable (c : Context) (ministerDesignated inquiryWithinStatutoryScope
    inquiryCommissionPower ordersImprisonment : Prop) : Prop :=
  c.sectionApplies "20.8" ∧ ministerDesignated ∧ inquiryWithinStatutoryScope ∧
    inquiryCommissionPower ∧ ¬ ordersImprisonment

/-- Section 20.9. Suspension of council and committee powers and appointment of administrator. -/
def ministerMayAppointAdministrator (c : Context) (inquiryReportWarrants : Prop) : Prop :=
  c.sectionApplies "20.9" ∧ inquiryReportWarrants

/-- Section 21. Fine ranges for individuals or corporations upon proved nonmember offence. -/
def nonmemberOffenceFineWithinBounds (c : Context) (memberInGoodStanding
    prohibitedBusinessRepresentationOrTitle : Prop) (individual : Bool) (fineDollars : Nat) : Prop
    :=
  c.sectionApplies "21" ∧ ¬ memberInGoodStanding ∧ prohibitedBusinessRepresentationOrTitle ∧ (if
    individual then 5000 ≤ fineDollars ∧ fineDollars ≤ 25000 else 15000 ≤ fineDollars ∧
    fineDollars ≤ 75000)

/-- Section 21.1. Attribution of offence with due-diligence and precaution defence. -/
def agentOffenceAttributedToDefendant (c : Context) (offenceByAgentMandataryOrEmployee
    dueDiligence allNecessaryPrecautions : Prop) : Prop :=
  c.sectionApplies "21.1" ∧ offenceByAgentMandataryOrEmployee ∧ ¬ (dueDiligence ∧
    allNecessaryPrecautions)

/-- Section 21.2. Officer presumption and defence, with special-partner status assessed separately. -/
def entityOffencePresumedAgainstOfficer (c : Context) (coveredEntityOrRepresentativeOffence
    officerStatusEstablished dueDiligence allNecessaryPrecautions : Prop) : Prop :=
  c.sectionApplies "21.2" ∧ coveredEntityOrRepresentativeOffence ∧ officerStatusEstablished ∧ ¬
    (dueDiligence ∧ allNecessaryPrecautions)

/-- Section 22. Corporate prosecution by resolution and Code compliance. -/
def corporationMayInstitutePenalProceeding (c : Context) (councilResolution codeArticle10Complied
    offenceUnderAct : Prop) : Prop :=
  c.sectionApplies "22" ∧ councilResolution ∧ codeArticle10Complied ∧ offenceUnderAct

/-- Section 22.1. Fine allocation and annual reporting for Corporation-led proceedings. -/
def fineBelongsToCorporation (c : Context) (corporationTookChargeOfProceeding : Prop) : Prop :=
  c.sectionApplies "22.1" ∧ corporationTookChargeOfProceeding

/-- Section 23. Three-year knowledge clock and seven-year outer limit. -/
def penalProceedingWithinTime (c : Context) (withinThreeYearsOfProsecutorKnowledge
    atMostSevenYearsFromOffence : Prop) : Prop :=
  c.sectionApplies "23" ∧ withinThreeYearsOfProsecutorKnowledge ∧ atMostSevenYearsFromOffence

/-- Section 24. Bid depository agreement and disciplinary trigger. -/
def bidDepositoryDisciplineGroundApplies (c : Context) (member agreementInForce coveredWork
    contravenedCoveredTenderRule : Prop) : Prop :=
  c.sectionApplies "24" ∧ member ∧ agreementInForce ∧ coveredWork ∧ contravenedCoveredTenderRule

/-- Section 25. Agreement powers over scope, management, finances, tenders and depositaries. -/
def bidDepositoryAgreementClausePermitted (c : Context) (withinEnumeratedAgreementSubject : Prop)
    : Prop :=
  c.sectionApplies "25" ∧ withinEnumeratedAgreementSubject

/-- Section 26. Parties may authorize services across trades. -/
def bidServicesMayExtendToAnotherTrade (c : Context) (agreementPartiesAuthorized
    applicableConditionsMet : Prop) : Prop :=
  c.sectionApplies "26" ∧ agreementPartiesAuthorized ∧ applicableConditionsMet

/-- Section 27. Corporation may contract with groups, associations or companies for section 26. -/
def corporationMayContractForOtherTradeServices (c : Context) (section26Purpose
    coveredGroupAssociationOrCompany : Prop) : Prop :=
  c.sectionApplies "27" ∧ section26Purpose ∧ coveredGroupAssociationOrCompany

/-- Section 28. Five-percent contract-price recovery subject to no other sanction or proceeding. -/
def bidContractPenaltyRecoverable (c : Context) (contractObtainedContraryToAgreement
    noOtherSanctionOrProceeding properSection29Proceeding : Prop) (price penalty : Nat) : Prop :=
  c.sectionApplies "28" ∧ contractObtainedContraryToAgreement ∧ noOtherSanctionOrProceeding ∧
    properSection29Proceeding ∧ 20 * penalty = price

/-- Section 29. Competent court, venue and two-year filing term. -/
def bidPenaltyProceedingProceduralGate (c : Context) (courtCompetentByAmount
    qualifyingJudicialDistrict withinTwoYearsOfCause : Prop) : Prop :=
  c.sectionApplies "29" ∧ courtCompetentByAmount ∧ qualifyingJudicialDistrict ∧
    withinTwoYearsOfCause

/-- Section 30. Agreement copied promptly through Minister to Government. -/
def bidAgreementCopyForwarded (c : Context) (copySentForthwithToGovernmentThroughMinister : Prop)
    : Prop :=
  c.sectionApplies "30" ∧ copySentForthwithToGovernmentThroughMinister

/-- Section 31. Enables verified section 31 exclusions. -/
def statutoryExclusionApplies (c : Context) (verifiedEnumeratedCategory : Prop) : Prop :=
  c.sectionApplies "31" ∧ verifiedEnumeratedCategory

/-- Section 12.2. The file and results go to the Régie du bâtiment du Québec. -/
def examinationRecordTransmittedOnTime (c : Context)
    (fileAndResultsSentToBoard : Prop) (daysBeforeSection65Expiry : Nat) : Prop :=
  c.sectionApplies "12.2" ∧ fileAndResultsSentToBoard ∧ 7 ≤ daysBeforeSection65Expiry

/-- Section 21.2. Special-partner status alone does not establish officer status. -/
def specialPartnerOfficerPresumptionExcluded (c : Context) (specialPartner : Prop) : Prop :=
  c.sectionApplies "21.2" ∧ specialPartner

end QuebecLaw.MasterElectricians.Provisions001To070

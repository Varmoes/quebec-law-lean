namespace QuebecLaw.HistoricalSharedServices.Provisions001To037

/-- Independently verify which former provision governs the case and any saving. -/
structure HistoricalContext where
  sectionApplies : String → Prop

/-- Section 1. Establishes the Centre de services partagés du Québec as a legal person. -/
def centreHasLegalPersonality (c : HistoricalContext) : Prop :=
  c.sectionApplies "1"

/-- Section 2. State mandate, State-domain assets, enforcement against the Centre’s property and separate liability where it acts in its own name. -/
def centreActsAsStateMandatary (c : HistoricalContext) : Prop :=
  c.sectionApplies "2"

/-- Section 3. Head office location and Gazette notice. -/
def centreHeadOfficeRequirementsMet (c : HistoricalContext) (locationInQuebecMetropolitanCommunity
    chosenByCentre noticeOfLocationOrRelocationPublished : Prop) : Prop :=
  c.sectionApplies "3" ∧ locationInQuebecMetropolitanCommunity ∧ chosenByCentre ∧
    noticeOfLocationOrRelocationPublished

/-- Section 4. Mission of providing administrative services and property to public bodies. -/
def centreMissionWithinStatutoryScope (c : HistoricalContext)
    (providesPropertyOrAdministrativeServicesNeededByPublicBodies : Prop) : Prop :=
  c.sectionApplies "4" ∧ providesPropertyOrAdministrativeServicesNeededByPublicBodies

/-- Section 5. Service powers and related Government assignments. -/
def centreMayProvideListedService (c : HistoricalContext) (withinMission
    enumeratedServiceOrRelatedFunctionAssignedByGovernment : Prop) : Prop :=
  c.sectionApplies "5" ∧ withinMission ∧ enumeratedServiceOrRelatedFunctionAssignedByGovernment

/-- Section 6. Management or disposal of identified property on Attorney General mandate. -/
def centreMayManageOrDisposeOfProperty (c : HistoricalContext) (attorneyGeneralMandated
    coveredSection17Property : Prop) : Prop :=
  c.sectionApplies "6" ∧ attorneyGeneralMandated ∧ coveredSection17Property

/-- Section 7. Includes listed bodies and Public Service Act staffing category, excludes Assembly and designated officers. -/
def publicBodyUnderAct (c : HistoricalContext) (inFinancialAdministrationActSchedule1
    staffAppointedUnderPublicServiceAct nationalAssemblyOrAssemblyAppointee : Prop) : Prop :=
  c.sectionApplies "7" ∧ (inFinancialAdministrationActSchedule1 ∨
    staffAppointedUnderPublicServiceAct) ∧ ¬ nationalAssemblyOrAssemblyAppointee

/-- Section 8. Four classes can obtain services on Centre-set conditions. -/
def mayObtainCentreService (c : HistoricalContext)
    (publicBodyAssemblyAssemblyOfficerOrLegalPersonEstablishedInPublicInterest centreConditionsMet
    : Prop) : Prop :=
  c.sectionApplies "8" ∧ publicBodyAssemblyAssemblyOfficerOrLegalPersonEstablishedInPublicInterest
    ∧ centreConditionsMet

/-- Section 9. Gratuitous or onerous service agreements with listed bodies and persons. -/
def centreServiceAgreementAuthorized (c : HistoricalContext) (qualifyingCounterparty
    serviceWithinMission : Prop) : Prop :=
  c.sectionApplies "9" ∧ qualifyingCounterparty ∧ serviceWithinMission

/-- Section 9.1. Inter-body agreements and mandatory Centre-party exception. -/
def interBodyServiceAgreementAuthorized (c : HistoricalContext) (bothPublicBodies
    recipientRequiredToCallOnCentre centreIsParty : Prop) : Prop :=
  c.sectionApplies "9.1" ∧ bothPublicBodies ∧ (recipientRequiredToCallOnCentre → centreIsParty)

/-- Section 10. Mandatory service orders, restricted subjects and institutional exemptions. -/
def governmentMayRequireCentreUse (c : HistoricalContext) (publicBody missionService
    excludedInformationResourceService excludedInstitutionalBody governmentConditionsMet : Prop) :
    Prop :=
  c.sectionApplies "10" ∧ publicBody ∧ missionService ∧ ¬ excludedInformationResourceService ∧ ¬
    excludedInstitutionalBody ∧ governmentConditionsMet

/-- Section 11. Engagement to carry out agreement or order under Centre responsibility. -/
def centreMayEngagePersonForPerformance (c : HistoricalContext) (agreementOrOrder
    supervisionAndResponsibilityRemainWithCentre : Prop) : Prop :=
  c.sectionApplies "11" ∧ agreementOrOrder ∧ supervisionAndResponsibilityRemainWithCentre

/-- Section 12. Advice to Treasury Board Chair on request and within jurisdiction. -/
def treasuryBoardChairAdviceRequired (c : HistoricalContext) (requestedByChair withinJurisdiction
    : Prop) : Prop :=
  c.sectionApplies "12" ∧ requestedByChair ∧ withinJurisdiction

/-- Section 13. Disposition of developed expertise and related intellectual property or consulting services. -/
def expertiseTransactionAvailable (c : HistoricalContext)
    (dispositionOfCentresExpertiseAndRelatedIP consultingRelatedToItsExpertise : Prop) : Prop :=
  c.sectionApplies "13" ∧ (dispositionOfCentresExpertiseAndRelatedIP ∨
    consultingRelatedToItsExpertise)

/-- Section 14. Agreements with Canadian or foreign governmental or international bodies within statutory scope. -/
def externalAgreementAuthorized (c : HistoricalContext)
    (coveredOtherGovernmentDepartmentOrganizationOrBody legislativeRequirementsMet : Prop) : Prop
    :=
  c.sectionApplies "14" ∧ coveredOtherGovernmentDepartmentOrganizationOrBody ∧
    legislativeRequirementsMet

/-- Section 15. Government authorization required for six listed transaction categories. -/
def transactionRequiresGovernmentAuthorization (c : HistoricalContext) (overLimitLoan
    financialCommitmentBeyondLimitsOrTerms
    sharesOrPartnershipAcquisitionOrHoldingBeyondLimitsOrTerms
    sharesOrPartnershipDisposalBeyondLimitsOrTerms
    otherAssetAcquisitionOrDisposalBeyondLimitsOrTerms conditionalGiftOrLegacy : Prop) : Prop :=
  c.sectionApplies "15" ∧ (overLimitLoan ∨ financialCommitmentBeyondLimitsOrTerms ∨
    sharesOrPartnershipAcquisitionOrHoldingBeyondLimitsOrTerms ∨
    sharesOrPartnershipDisposalBeyondLimitsOrTerms ∨
    otherAssetAcquisitionOrDisposalBeyondLimitsOrTerms ∨ conditionalGiftOrLegacy)

/-- Section 16. Treat Centre as designated body for application of A-6.01 Chapter II. -/
def publicAdministrationChapterIIApplies (c : HistoricalContext) : Prop :=
  c.sectionApplies "16"

/-- Section 17. Must establish a policy to review and process service-operation complaints. -/
def serviceComplaintPolicyRequired (c : HistoricalContext) : Prop :=
  c.sectionApplies "17"

/-- Section 18. 11 members, at least six non-president Administration members and regional representation. -/
def boardCompositionComplies (c : HistoricalContext) (allMembersGovernmentAppointed
    presidentAndDirectorGeneralIncluded : Prop) (members administrationMembersOtherThanPresident
    outsideMontrealOrQuebecRegionFromAdministration : Nat) : Prop :=
  c.sectionApplies "18" ∧ allMembersGovernmentAppointed ∧ presidentAndDirectorGeneralIncluded ∧
    members = 11 ∧ 6 ≤ administrationMembersOtherThanPresident ∧
    administrationMembersOtherThanPresident < members ∧ 1 ≤
    outsideMontrealOrQuebecRegionFromAdministration ∧
    outsideMontrealOrQuebecRegionFromAdministration ≤ administrationMembersOtherThanPresident

/-- Section 19. Government appoints chair and vice-chair from board members. -/
def chairAndViceChairAppointmentComplies (c : HistoricalContext) (bothSelectedFromBoard
    governmentAppointedBoth : Prop) : Prop :=
  c.sectionApplies "19" ∧ bothSelectedFromBoard ∧ governmentAppointedBoth

/-- Section 20. Chair functions and vice-chair substitution. -/
def boardChairFunctionsMet (c : HistoricalContext) (chairAbsentOrUnable
    chairDutiesDischargedByViceChair chairFunctionsDischarged : Prop) : Prop :=
  c.sectionApplies "20" ∧ (chairAbsentOrUnable → chairDutiesDischargedByViceChair) ∧ (¬
    chairAbsentOrUnable → chairFunctionsDischarged)

/-- Section 21. Maximum five years for president and director general and three for other members, with holdover. -/
def boardAppointmentTermComplies (c : HistoricalContext) (presidentAndDirectorGeneral : Bool)
    (termYears : Nat) : Prop :=
  c.sectionApplies "21" ∧ termYears ≤ (if presidentAndDirectorGeneral then 5 else 3)

/-- Section 22. Government fills covered board vacancy for unexpired term. -/
def nonPresidentVacancyAppointmentComplies (c : HistoricalContext) (nonPresidentBoardVacancy
    governmentAppoints replacementForUnexpiredTerm : Prop) : Prop :=
  c.sectionApplies "22" ∧ nonPresidentBoardVacancy ∧ governmentAppoints ∧
    replacementForUnexpiredTerm

/-- Section 23. Non-president pay exception and reimbursement under Government conditions. -/
def nonPresidentBoardMemberPaymentComplies (c : HistoricalContext) (coveredMember remunerationPaid
    authorizedByGovernmentConditions dutyExpensesIncurred reimbursedUnderGovernmentRequirements :
    Prop) : Prop :=
  c.sectionApplies "23" ∧ coveredMember ∧ (remunerationPaid → authorizedByGovernmentConditions) ∧
    (dutyExpensesIncurred → reimbursedUnderGovernmentRequirements)

/-- Section 24. Majority quorum with chair or president and director general, majority vote and casting vote. -/
def boardMeetingQuorumMet (c : HistoricalContext) (presidentAndDirectorGeneralOrChairPresent :
    Prop) (totalMembers present : Nat) : Prop :=
  c.sectionApplies "24" ∧ presidentAndDirectorGeneralOrChairPresent ∧ present ≤ totalMembers ∧
    totalMembers < 2 * present

/-- Section 25. Express waiver or waiver by attendance, with exception when present to contest legality. -/
def boardMeetingNoticeWaived (c : HistoricalContext) (expressWaiver attended
    toContestMeetingLegality : Prop) : Prop :=
  c.sectionApplies "25" ∧ (expressWaiver ∨ (attended ∧ ¬ toContestMeetingLegality))

/-- Section 26. Remote participation by agreement and direct communication of all participants. -/
def remoteBoardParticipationAllowed (c : HistoricalContext) (allAgree
    participantsCanCommunicateDirectlyWithEachOther : Prop) : Prop :=
  c.sectionApplies "26" ∧ allAgree ∧ participantsCanCommunicateDirectlyWithEachOther

/-- Section 27. Written unanimous-signature resolution equivalent to meeting resolution. -/
def writtenBoardResolutionEquivalentToMeetingResolution (c : HistoricalContext) (resolutionWritten
    allEligibleMembersSigned : Prop) : Prop :=
  c.sectionApplies "27" ∧ resolutionWritten ∧ allEligibleMembersSigned

/-- Section 28. President and director general duties and government-appointed vice-presidents for up to five years. -/
def vicePresidentAppointmentComplies (c : HistoricalContext) (governmentAppointed
    withinGovernmentDeterminedNumber : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies "28" ∧ governmentAppointed ∧ withinGovernmentDeterminedNumber ∧ termYears ≤ 5

/-- Section 29. Full-time requirement for senior leadership. -/
def leadershipFullTimeRequirementMet (c : HistoricalContext)
    (presidentAndDirectorGeneralOrVicePresident fullTime : Prop) : Prop :=
  c.sectionApplies "29" ∧ presidentAndDirectorGeneralOrVicePresident ∧ fullTime

/-- Section 30. Government determination of remuneration and conditions. -/
def governmentDeterminesLeadershipEmploymentTerms (c : HistoricalContext)
    (presidentAndDirectorGeneralOrVicePresident
    governmentDeterminesRemunerationBenefitsAndOtherTerms : Prop) : Prop :=
  c.sectionApplies "30" ∧ presidentAndDirectorGeneralOrVicePresident ∧
    governmentDeterminesRemunerationBenefitsAndOtherTerms

/-- Section 31. Board minutes authentic upon approval and certification, other Centre records on certification. -/
def boardMinutesAuthentic (c : HistoricalContext) (approvedByBoard certifiedByAuthorizedPerson :
    Prop) : Prop :=
  c.sectionApplies "31" ∧ approvedByBoard ∧ certifiedByAuthorizedPerson

/-- Section 32. Certified intelligible transcription is evidence of contents. -/
def computerTranscriptionIsEvidence (c : HistoricalContext) (intelligibleCentreTranscription
    certifiedBySection31Person : Prop) : Prop :=
  c.sectionApplies "32" ∧ intelligibleCentreTranscription ∧ certifiedBySection31Person

/-- Section 33. Listed signatures or other authorized personnel within regulatory extent. -/
def signedDocumentBindsCentre (c : HistoricalContext) (coveredDocument listedOfficerSigned
    otherAuthorizedPersonnelSigned withinRegulatoryExtent : Prop) : Prop :=
  c.sectionApplies "33" ∧ coveredDocument ∧ (listedOfficerSigned ∨ (otherAuthorizedPersonnelSigned
    ∧ withinRegulatoryExtent))

/-- Section 34. Facsimile equivalents require regulation and authorized countersignature. -/
def signatureFacsimileHasForce (c : HistoricalContext) (regulationAllowsFacsimile conditionsMet
    countersignedBySection31Person : Prop) : Prop :=
  c.sectionApplies "34" ∧ regulationAllowsFacsimile ∧ conditionsMet ∧
    countersignedBySection31Person

/-- Section 35. Mandatory audit committee, examination and board reporting. -/
def auditCommitteeRequirementsMet (c : HistoricalContext) (auditCommitteeEstablishedUnderBoard
    reviewsComplianceAndEfficiency reportsToBoard : Prop) : Prop :=
  c.sectionApplies "35" ∧ auditCommitteeEstablishedUnderBoard ∧ reviewsComplianceAndEfficiency ∧
    reportsToBoard

/-- Section 36. Internal bylaws, committee formation and Board power delegation. -/
def centreMayDelegateBoardPowerToCommittee (c : HistoricalContext) (lawfulInternalBylaw
    coveredCommittee validBoardPowerDelegation : Prop) : Prop :=
  c.sectionApplies "36" ∧ lawfulInternalBylaw ∧ coveredCommittee ∧ validBoardPowerDelegation

/-- Section 2. When the Centre acts in its own name, it binds only itself. -/
def centreAloneBoundByOwnNameAct (c : HistoricalContext) (actedInOwnName : Prop) : Prop :=
  c.sectionApplies "2" ∧ actedInOwnName

def centrePropertySubjectToExecution (c : HistoricalContext)
    (propertyOfCentre executionOfCentresObligation : Prop) : Prop :=
  c.sectionApplies "2" ∧ propertyOfCentre ∧ executionOfCentresObligation

/-- Section 9.1. Verify that the recipient designated the individual under its constituting Act. -/
def serviceProviderSignatureMayBindRecipient (c : HistoricalContext)
    (publicBodyRecipient designatedCoveredPersonUnderConstitutingAct : Prop) : Prop :=
  c.sectionApplies "9.1" ∧ publicBodyRecipient ∧ designatedCoveredPersonUnderConstitutingAct

def boardMemberRemainsAfterTerm (c : HistoricalContext)
    (termExpired memberReplacedOrReappointed : Prop) : Prop :=
  c.sectionApplies "21" ∧ termExpired ∧ ¬ memberReplacedOrReappointed

/-- Section 24. Use the members present as the majority denominator. -/
def boardDecisionMade (c : HistoricalContext)
    (quorumMet tieWithPresidingPersonsCastingVoteInFavour : Prop) (present votesInFavour : Nat) :
    Prop :=
  c.sectionApplies "24" ∧ quorumMet ∧ 0 < present ∧ votesInFavour ≤ present ∧
    (present < 2 * votesInFavour ∨ tieWithPresidingPersonsCastingVoteInFavour)

def centreRecordAuthentic (c : HistoricalContext)
    (documentFromCentreOrCopyOrRecord certifiedByAuthorizedPerson : Prop) : Prop :=
  c.sectionApplies "31" ∧ documentFromCentreOrCopyOrRecord ∧ certifiedByAuthorizedPerson

end QuebecLaw.HistoricalSharedServices.Provisions001To037

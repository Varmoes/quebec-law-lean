namespace QuebecLaw.MunicipalCommission.Provisions001To050


/-- Section 1. Models the Commission name defined by the Act. Paragraph 3 is repealed. -/
def commissionStatutoryName
    (name : String) : Prop :=
  name = "Commission municipale du Québec"

/-- Section 2. Reads full or qualifying short documentary reference as the Commission. -/
def commissionReferenceInterpreted
    (textNamesCommission qualifyingShortReference : Prop) : Prop :=
  textNamesCommission ∨ qualifyingShortReference

/-- Section 3. Ordinary membership ceiling and appointment, including president and up to three vice-presidents. -/
def basicCommissionComposition
    (totalMembers vicePresidents : Nat) (presidentIncluded appointedByGovernment : Prop) : Prop :=
  totalMembers ≤ 16 ∧ vicePresidents ≤ 3 ∧ vicePresidents + 1 ≤ totalMembers ∧ presidentIncluded ∧ appointedByGovernment

/-- Section 4. Member remuneration is fixed by Government. -/
def governmentFixesMemberRemuneration
    (member governmentDetermines : Prop) : Prop :=
  member ∧ governmentDetermines

/-- Section 5. Ordinary term cap and special single seven-year audit appointment. -/
def memberAppointmentTermGate
    (years : Nat) (auditVicePresident appointedToAuditRolePreviously : Prop) : Prop :=
  (auditVicePresident ∧ years = 7 ∧ ¬ appointedToAuditRolePreviously) ∨ (¬ auditVicePresident ∧ years ≤ 5)

/-- Section 5.1. Government may appoint additional member following consultation when needed to dispatch business. -/
def additionalMemberAppointmentGate
    (governmentConsultsCommission governmentDeemsBusinessRequires : Prop) : Prop :=
  governmentConsultsCommission ∧ governmentDeemsBusinessRequires

/-- Section 6. Remaining members settle matter after inability, recusal or cessation. -/
def remainingPanelMustSettle
    (memberUnableRecusedOrCeased atLeastOneMemberRemains : Prop) : Prop :=
  memberUnableRecusedOrCeased ∧ atLeastOneMemberRemains

/-- Section 7. For multi-member referral, two members constitute quorum. -/
def referredPanelQuorum
    (referredMembers presentMembers : Nat) : Prop :=
  2 ≤ referredMembers ∧ 2 ≤ presentMembers ∧ presentMembers ≤ referredMembers

/-- Section 8. Ordinary investigation within jurisdiction by Commission or appointee, excluding Division X audits. -/
def ordinaryInvestigationGate
    (competentMatter commissionOrPresidentialAppointee divisionXAudit : Prop) : Prop :=
  competentMatter ∧ commissionOrPresidentialAppointee ∧ ¬ divisionXAudit

/-- Section 8.1. Minister may request follow-up to qualifying investigation recommendations. -/
def ministerialFollowupGate
    (investigationRequestedUnder8 recommendationsMade : Prop) : Prop :=
  investigationRequestedUnder8 ∧ recommendationsMade

/-- Section 9. Death or resignation of member does not dissolve Commission. -/
def membershipEventDoesNotDissolve
    (deathOfMember resignationOfMember : Prop) : Prop :=
  deathOfMember ∨ resignationOfMember

/-- Section 10. Bars covered outside offices and activities during term. -/
def municipalConflictProhibition
    (memberOrSecretary duringTerm officeOrActionForCoveredMunicipalityOrFabrique : Prop) : Prop :=
  memberOrSecretary ∧ duringTerm ∧ officeOrActionForCoveredMunicipalityOrFabrique

/-- Section 12. Government sets location and provides suitable quarters. -/
def governmentSittingOfficeDuty
    (fixesSittingAndOfficePlace providesSuitableQuarters : Prop) : Prop :=
  fixesSittingAndOfficePlace ∧ providesSuitableQuarters

/-- Section 13. Commission may sit elsewhere in Québec when necessary. -/
def otherQuebecSittingGate
    (necessary withinQuebec : Prop) : Prop :=
  necessary ∧ withinQuebec

/-- Section 14. May retain expert/technician advisers regardless of Public Service Act coverage. -/
def advisoryExpertEngagementGate
    (commissionDeemsNecessary expertOrTechnician advisoryAssistance : Prop) : Prop :=
  commissionDeemsNecessary ∧ expertOrTechnician ∧ advisoryAssistance

/-- Section 15. Secretary appointment must comply with Public Service Act. -/
def secretaryAppointmentGate
    (inAccordanceWithPublicServiceAct : Prop) : Prop :=
  inAccordanceWithPublicServiceAct

/-- Section 16. Order or rule entry constitutes original after both signatures. Subsection 4 repealed. -/
def commissionOrderRecordIsOriginal
    (trueCopyEntered signedByPresident signedBySecretary : Prop) : Prop :=
  trueCopyEntered ∧ signedByPresident ∧ signedBySecretary

/-- Section 16.1. Access officer must furnish certified copy of covered record on request. -/
def certifiedCopyMustBeFurnished
    (requested itemWithinSection16Subsection3 : Prop) : Prop :=
  requested ∧ itemWithinSection16Subsection3

/-- Section 17. Protection from personal liability for covered acts or omissions in exercise of functions. -/
def personalLiabilityProtection
    (coveredActor doneOrOmittedInFunctions : Prop) : Prop :=
  coveredActor ∧ doneOrOmittedInFunctions

/-- Section 18. Necessary employees appointed under Public Service Act. -/
def necessaryEmployeeAppointment
    (employeeNecessary properlyAppointedUnderPublicServiceAct : Prop) : Prop :=
  employeeNecessary ∧ properlyAppointedUnderPublicServiceAct

/-- Section 19. President may generally or specifically designate Commission personnel for listed functions. -/
def presidentialStaffDesignationGate
    (worksWithinCommission legalFunctionListed : Prop) : Prop :=
  worksWithinCommission ∧ legalFunctionListed

/-- Section 20. Two routes to municipal payment of Commission expenses. -/
def municipalExpenseOrderGate
    (otherThanAudit nonSalaryExpense municipalityDesignated chiefAuditorAudit : Prop) (population : Nat) : Prop :=
  (otherThanAudit ∧ nonSalaryExpense ∧ municipalityDesignated) ∨ (chiefAuditorAudit ∧ 100000 ≤ population)

/-- Section 21. State-body recourse procedure modified by service at office and naming Commission. -/
def recourseAgainstCommissionGate
    (compliesWithCCP76AndFollowing servedAtCommissionOffice namesCommission : Prop) : Prop :=
  compliesWithCCP76AndFollowing ∧ servedAtCommissionOffice ∧ namesCommission

/-- Section 21.1. Minister-requested assistance under framework agreement for operational difficulty. -/
def municipalAssistanceInterventionGate
    (ministerRequests difficultiesHinderOperation termsOfFrameworkAgreementMet : Prop) : Prop :=
  ministerRequests ∧ difficultiesHinderOperation ∧ termsOfFrameworkAgreementMet

/-- Section 22. Procedural fairness gate for adverse conduct or disciplinary recommendations. -/
def adverseReportFairnessGate
    (factsDisclosed opportunityToBeHeard writtenInvitationReasonableTime refusedOrNeglected : Prop) : Prop :=
  (factsDisclosed ∧ opportunityToBeHeard) ∨ (writtenInvitationReasonableTime ∧ refusedOrNeglected)

/-- Section 23. Extends C-37 inquiry powers except imprisonment. -/
def publicInquiryPowersGate
    (authorizedInvestigation memberOrDesignatedInvestigator powerUnderC37 powerToOrderImprisonment : Prop) : Prop :=
  authorizedInvestigation ∧ memberOrDesignatedInvestigator ∧ powerUnderC37 ∧ ¬ powerToOrderImprisonment

/-- Section 23.1. Voluntary referral to designated member of Commission after suitability checks. -/
def mediationReferralGate
    (presidentConsidersExpedient suitableSubjectAndCircumstances allPartiesConsent withinCommissionMandate mediatorIsDesignatedMember : Prop) : Prop :=
  presidentConsidersExpedient ∧ suitableSubjectAndCircumstances ∧ allPartiesConsent ∧ withinCommissionMandate ∧ mediatorIsDesignatedMember

/-- Section 23.2. Mediator may opine on continuing dispute and make recommendations. -/
def mediatorMayOpine
    (disputeSubsists : Prop) : Prop :=
  disputeSubsists

/-- Section 23.3. Mediator defines procedure and meeting schedule after consultation. -/
def mediationProcessEstablished
    (partiesConsulted rulesAndMeasuresDefined meetingsScheduled : Prop) : Prop :=
  partiesConsulted ∧ rulesAndMeasuresDefined ∧ meetingsScheduled

/-- Section 23.4. Ordinary 30-day limit unless parties agree otherwise. -/
def mediationTimeGate
    (daysSinceAppointment : Nat) (partiesAgreeOtherwise : Prop) : Prop :=
  daysSinceAppointment ≤ 30 ∨ partiesAgreeOtherwise

/-- Section 23.5. Report and copy of signed agreement if any to president. -/
def mediatorTransmissionGate
    (reportSentToPresident agreementExists agreementCopySent : Prop) : Prop :=
  reportSentToPresident ∧ (agreementExists → agreementCopySent)

/-- Section 23.6. Covered application clock suspended during mediation. -/
def applicationClockSuspended
    (prescribedApplicationPeriodApplies mediationOngoing : Prop) : Prop :=
  prescribedApplicationPeriodApplies ∧ mediationOngoing

/-- Section 23.7. Mediation-session material excluded in listed adjudicative forums absent party consent. -/
def mediationMaterialExcludedFromEvidence
    (saidOrWrittenInMediation adjudicativeForum partiesConsent : Prop) : Prop :=
  saidOrWrittenInMediation ∧ adjudicativeForum ∧ ¬ partiesConsent

/-- Section 23.8. Prohibits compelling mediator to disclose or produce covered material before court or adjudicative administrative forum. -/
def mediatorDisclosureCompulsionBarred
    (learnedOrPreparedInMediatorFunctions adjudicativeForum : Prop) : Prop :=
  learnedOrPreparedInMediatorFunctions ∧ adjudicativeForum

/-- Section 23.9. Proceedings barred for acts or omissions in mediator functions done in good faith. -/
def mediatorGoodFaithProceedingBar
    (withinMediatorFunctions inGoodFaith : Prop) : Prop :=
  withinMediatorFunctions ∧ inGoodFaith

/-- Section 23.10. Mediator cannot hear later dispute application after failure to settle unless parties consent. -/
def sameMemberHearingBar
    (noSettlement heardAsMediator subsequentApplicationOnDispute partiesConsent : Prop) : Prop :=
  noSettlement ∧ heardAsMediator ∧ subsequentApplicationOnDispute ∧ ¬ partiesConsent

/-- Section 24. At least two municipal bodies may agree to refer existing/prospective dispute. -/
def municipalArbitrationAgreementGate
    (municipalBodies : Nat) (agree existingOrProspectiveDispute : Prop) : Prop :=
  2 ≤ municipalBodies ∧ agree ∧ existingOrProspectiveDispute

/-- Section 24.1. Dispute statutorily assigned to non-court authority is excluded. -/
def municipalArbitrationExcluded
    (actRequiresNonCourtAuthorityToDecide : Prop) : Prop :=
  actRequiresNonCourtAuthorityToDecide

/-- Section 24.2. President designates member within 30 days after parties' written application. -/
def arbitratorDesignationGate
    (writtenApplication byParties commissionMember designatedByPresident : Prop) (daysElapsed : Nat) : Prop :=
  writtenApplication ∧ byParties ∧ commissionMember ∧ designatedByPresident ∧ daysElapsed ≤ 30

/-- Section 24.3. Directly incorporated CCP article ranges. -/
def arbitrationCCPDirectRange
    (article : Nat) : Prop :=
  (620 ≤ article ∧ article ≤ 623) ∨ (632 ≤ article ∧ article ≤ 648)

/-- Section 24.4. Three categories of municipal body for arbitration. -/
def municipalBodyForArbitration
    (localMunicipality municipalMandataryUnderR9_3 supramunicipalBodyUnderR9_3 : Prop) : Prop :=
  localMunicipality ∨ municipalMandataryUnderR9_3 ∨ supramunicipalBodyUnderR9_3

/-- Section 24.5. Qualifying ownership, service to multiple municipalities and reason for shared arrangement. -/
def supralocalEquipmentGate
    (municipalOrMandataryOwned : Prop) (servedMunicipalities : Nat) (otherBodyManagement jointFunding jointRevenue : Prop) : Prop :=
  municipalOrMandataryOwned ∧ 2 ≤ servedMunicipalities ∧ (otherBodyManagement ∨ jointFunding ∨ jointRevenue)

/-- Section 24.6. Municipal application or own-motion Minister usefulness pathway. -/
def ministerMayRequestEquipmentStudy
    (qualifyingMunicipalApplication ministerInitiative usefulForCoveredDispute : Prop) : Prop :=
  qualifyingMunicipalApplication ∨ (ministerInitiative ∧ usefulForCoveredDispute)

/-- Section 24.7. Pre-study notice timing, circulation and required content. -/
def equipmentStudyNoticeContents
    (publishedBeforeStudy localNewspaper identifiesRequestAndEquipment statesOpinionRight statesWhereToSend : Prop) : Prop :=
  publishedBeforeStudy ∧ localNewspaper ∧ identifiesRequestAndEquipment ∧ statesOpinionRight ∧ statesWhereToSend

/-- Section 24.8. Interested written submission on covered subject within thirty days. -/
def equipmentOpinionTimely
    (interestedPerson submittedInWriting coveredSubject : Prop) (daysSincePublication : Nat) : Prop :=
  interestedPerson ∧ submittedInWriting ∧ coveredSubject ∧ daysSincePublication ≤ 30

/-- Section 24.9. Commission may hold public hearing on equipment under request. -/
def equipmentPublicHearingGate
    (equipmentSubjectOfRequest : Prop) : Prop :=
  equipmentSubjectOfRequest

/-- Section 24.10. Required content when Commission finds equipment supralocal. -/
def supralocalReportContents
    (managerRecommendation designatesParticipants rulesToCalculateShares : Prop) : Prop :=
  managerRecommendation ∧ designatesParticipants ∧ rulesToCalculateShares

/-- Section 24.11. Minister may request agreement by concerned bodies after supralocal finding. -/
def ministerMayRequestEquipmentAgreement
    (reportFindsSupralocal requestsBodiesConcerned : Prop) : Prop :=
  reportFindsSupralocal ∧ requestsBodiesConcerned

/-- Section 24.12. Minister may request report from existing or newly appointed conciliator if agreement copy is late. -/
def ministerMayRequestConciliatorReport
    (agreementCopyNotReceivedByDeadline conciliatorAppointed : Prop) : Prop :=
  agreementCopyNotReceivedByDeadline ∧ conciliatorAppointed


end QuebecLaw.MunicipalCommission.Provisions001To050

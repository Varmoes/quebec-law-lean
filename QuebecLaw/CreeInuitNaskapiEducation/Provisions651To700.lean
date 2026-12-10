/-! Partial models for I-14 archive positions 651–700. -/

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions651To700

/-- Section 566. Standard taxes replace former assessments, while the section 45 special tax is additive and belongs to the board. -/
def schoolTaxReplacement (applies : Prop) (taxUnder557AndFollowing additionalSpecialTaxUnder45 : Prop) : Prop :=
  applies ∧ (taxUnder557AndFollowing ∧ ¬ additionalSpecialTaxUnder45)

/-- Section 566. Standard taxes replace former assessments, while the section 45 special tax is additive and belongs to the board. -/
def additionalTaxProceedsBelongToBoard (applies : Prop) (qualifyingAdditionalSpecialTax : Prop) : Prop :=
  applies ∧ (qualifyingAdditionalSpecialTax)

/-- Section 567. Vote under §§567.1–567.4 and adapted E-2.3 provisions. -/
def assessmentReferendumProcedure (applies : Prop) (assessmentSubmittedToElectors : Prop) : Prop :=
  applies ∧ (assessmentSubmittedToElectors)

/-- Section 567.1. Revised last-election list deposited at least 45 days beforehand. -/
def referendumElectorListTimely (applies : Prop) (lastElectionListSubjectToRevisions listDeposited : Prop) (daysBeforeReferendum : Nat) : Prop :=
  applies ∧ (lastElectionListSubjectToRevisions ∧ listDeposited ∧ 45 ≤ daysBeforeReferendum)

/-- Section 567.2. Referendum within 90 days of rate resolution and notice at least 15 days in advance. -/
def referendumDateAndNoticeTimely (applies : Prop) (councilResolution publicNoticeIncludesPlaceDateTime : Prop) (daysAfterRateResolution daysBeforeReferendum : Nat) : Prop :=
  applies ∧ (councilResolution ∧ publicNoticeIncludesPlaceDateTime ∧ daysAfterRateResolution ≤ 90 ∧ 15 ≤ daysBeforeReferendum)

/-- Section 567.3. Required ballot content. -/
def taxReferendumBallotRequirements (applies : Prop) (ratePerHundredStandardizedAssessment yesNoOptions netExpensesPercentageNote schoolYearIdentified : Prop) : Prop :=
  applies ∧ (ratePerHundredStandardizedAssessment ∧ yesNoOptions ∧ netExpensesPercentageNote ∧ schoolYearIdentified)

/-- Section 567.4. Sections 399.1–399.5 govern council referendum. -/
def referendumCrossReferenceApplies (applies : Prop) (councilReferendum : Prop) : Prop :=
  applies ∧ (councilReferendum)

/-- Section 567.5. Membership for both named Montréal boards. -/
def confessionalBoardCouncilComposition (applies : Prop) (specifiedMontrealBoard allCommissioners elementaryParentCommissioner secondaryParentCommissioner : Prop) : Prop :=
  applies ∧ (specifiedMontrealBoard ∧ allCommissioners ∧ elementaryParentCommissioner ∧ secondaryParentCommissioner)

/-- Section 567.6. E-2.3 governs electoral division and elections. -/
def confessionalElectionRulesApply (applies : Prop) (territorialDivisionOrCommissionerElection : Prop) : Prop :=
  applies ∧ (territorialDivisionOrCommissionerElection)

/-- Section 567.7. School-purpose agreement authority. -/
def boardCouncilAgreementPermitted (applies : Prop) (confessionalBoard council schoolPurpose : Prop) : Prop :=
  applies ∧ (confessionalBoard ∧ council ∧ schoolPurpose)

/-- Section 567.8. Adapted application and exceptions. -/
def adaptedGeneralActRuleApplies (applies : Prop) (confessionalBoard sectionNotExcluded consistentWithThisPart : Prop) : Prop :=
  applies ∧ (confessionalBoard ∧ sectionNotExcluded ∧ consistentWithThisPart)

/-- Section 567.9. Direct, general and unconditional undertaking of council, school boards and confessional boards. -/
def legacyCouncilDebtIsJointUndertaking (applies : Prop) (coveredCouncilDebtOn19850604 : Prop) : Prop :=
  applies ∧ (coveredCouncilDebtOn19850604)

/-- Section 567.10. Budget adoption and transmission before council deadline. -/
def confessionalBudgetSubmittedTimely (applies : Prop) (confessionalBoard ensuingSchoolYear adoptedAndTransmittedBeforeFixedDate : Prop) : Prop :=
  applies ∧ (confessionalBoard ∧ ensuingSchoolYear ∧ adoptedAndTransmittedBeforeFixedDate)

/-- Section 567.11. Council collects and remits taxes up to statutory 6% expense or $0.25 per $100 assessment ceiling. -/
def councilRemittanceWithinStatutoryAmount (applies : Prop) (confessionalBoard section504TaxProceeds authorizedCeilingMet : Prop) : Prop :=
  applies ∧ (confessionalBoard ∧ section504TaxProceeds ∧ authorizedCeilingMet)

/-- Section 567.12. Surtax threshold and pre-collection elector approval. -/
def confessionalSurtaxCollectionAllowed (applies : Prop) (exceedsExpenseOrRateThreshold electorApproval : Prop) : Prop :=
  applies ∧ (exceedsExpenseOrRateThreshold ∧ electorApproval)

/-- Section 567.13. Taxable property inclusion with competing-board election exception. -/
def immovableWithinSurtaxBase (applies : Prop) (taxable inTerritory ownerElectedOtherBoard : Prop) : Prop :=
  applies ∧ (taxable ∧ inTerritory ∧ ¬ ownerElectedOtherBoard)

/-- Section 567.14. Municipal collection under agreement within municipal jurisdiction. -/
def municipalSurtaxCollectionAllowed (applies : Prop) (boardMunicipalityAgreement municipalJurisdiction overRelevantAccounts : Prop) : Prop :=
  applies ∧ (boardMunicipalityAgreement ∧ municipalJurisdiction ∧ overRelevantAccounts)

/-- Section 567.15. School year scope. -/
def confessionalSurtaxAppliesToYear (applies : Prop) (taxUnder56713 currentYearIsLevySchoolYear : Prop) : Prop :=
  applies ∧ (taxUnder56713 ∧ currentYearIsLevySchoolYear)

/-- Section 568. Part X beneficiary reference. -/
def creeBeneficiaryDefinition (applies : Prop) (beneficiaryUnderA331 : Prop) : Prop :=
  applies ∧ (beneficiaryUnderA331)

/-- Section 569. Government may constitute the Cree school municipality. -/
def creeSchoolMunicipalityMayBeConstituted (applies : Prop) (governmentOrder coversListedOrQualifyingCategoryILands : Prop) : Prop :=
  applies ∧ (governmentOrder ∧ coversListedOrQualifyingCategoryILands)

/-- Section 570. Board established on erection. -/
def creeSchoolBoardEstablished (applies : Prop) (schoolMunicipalityErectedUnder569 : Prop) : Prop :=
  applies ∧ (schoolMunicipalityErectedUnder569)

/-- Section 571. Part X prevails over inconsistent generally applicable laws. -/
def creeEducationPartPrevails (applies : Prop) (conflictingQuebecGeneralLaw : Prop) : Prop :=
  applies ∧ (conflictingQuebecGeneralLaw)

/-- Section 572. Exclusive jurisdiction branches by territory, statutory beneficiary or residency. -/
def creeSchoolBoardJurisdiction (applies : Prop) (coveredEducationLevel withinSchoolMunicipality enclosedCategoryIIILand categoryIILand creeBeneficiary ordinaryResident excludedGreatWhaleRiverInuit : Prop) : Prop :=
  applies ∧ (coveredEducationLevel ∧ ((withinSchoolMunicipality ∧ creeBeneficiary) ∨ ((withinSchoolMunicipality ∨ enclosedCategoryIIILand) ∧ ordinaryResident ∧ ¬ excludedGreatWhaleRiverInuit) ∨ (categoryIILand ∧ creeBeneficiary)))

/-- Section 573. Category II exclusion for non-beneficiary settlements. -/
def categoryIISettlementOutsideCreeJurisdiction (applies : Prop) (categoryII settlementDoesNotBelongToCreeBeneficiaries : Prop) : Prop :=
  applies ∧ (categoryII ∧ settlementDoesNotBelongToCreeBeneficiaries)

/-- Section 574. School-purpose agreement authority. -/
def creeSchoolPurposeAgreementPermitted (applies : Prop) (schoolPurpose groupOrCommunity lawsGoverningPowersMet : Prop) : Prop :=
  applies ∧ (schoolPurpose ∧ groupOrCommunity ∧ lawsGoverningPowersMet)

/-- Section 575. Special powers conditioned on annual budget approval and specific listed conditions. -/
def creeSpecialEducationPowerAvailable (applies : Prop) (annualBudgetApproved powerListedIn575 applicableExternalConditionsMet : Prop) : Prop :=
  applies ∧ (annualBudgetApproved ∧ powerListedIn575 ∧ applicableExternalConditionsMet)

/-- Section 576. Parental conscience exemption from specified instruction. -/
def conscienceExemptionRequired (applies : Prop) (parentRequested forConscience : Prop) : Prop :=
  applies ∧ (parentRequested ∧ forConscience)

/-- Section 577. Charter of the French language s. -/
def creeInstructionLanguageReference (applies : Prop) (languageOfInstruction : Prop) : Prop :=
  applies ∧ (languageOfInstruction)

/-- Section 578. Forty-day commencement unless written refusal within window. -/
def creeSchoolBylawInForce (applies : Prop) (requiresMinisterApproval transmitted ministerRefusedInWritingWithinPeriod : Prop) (daysAfterTransmission : Nat) : Prop :=
  applies ∧ (requiresMinisterApproval ∧ transmitted ∧ ¬ ministerRefusedInWritingWithinPeriod ∧ 40 ≤ daysAfterTransmission)

/-- Section 579. Community members and one member elected by Cree Nation Government, supplied as verified appointments. -/
def commissionerRepresentationCompliant (applies : Prop) (eachListedCommunityHasOneChosenRepresentative creeNationGovernmentElectedOneFromOwnMembers : Prop) : Prop :=
  applies ∧ (eachListedCommunityHasOneChosenRepresentative ∧ creeNationGovernmentElectedOneFromOwnMembers)

/-- Section 580. Ordinary vote or candidacy qualification and separate non-Cree voting route. -/
def ordinaryCreeCommissionerEligibility (applies : Prop) (communityMember adult noLegalIncapacity : Prop) : Prop :=
  applies ∧ (communityMember ∧ adult ∧ noLegalIncapacity)

/-- Section 580. Ordinary vote or candidacy qualification and separate non-Cree voting route. -/
def nonCreePersonMayVoteForCommunitySeat (applies : Prop) (nonCree entitledToServices satisfiesElectorQualifications : Prop) : Prop :=
  applies ∧ (nonCree ∧ entitledToServices ∧ satisfiesElectorQualifications)

/-- Section 581. Ordinary three-year term. -/
def ordinaryCreeCommissionerTermYears : Nat :=
  3

/-- Section 582. Election regulation consultation and customs. -/
def communityCommissionerElectionRegulationCompliant (applies : Prop) (governmentRegulation creeNativePartyConsulted customsAndProceduresConsidered : Prop) : Prop :=
  applies ∧ (governmentRegulation ∧ creeNativePartyConsulted ∧ customsAndProceduresConsidered)

/-- Section 582.1. Cree Nation Government commissioner chairs ex officio and vice-chair term is renewable one year. -/
def chairIsExOfficio (applies : Prop) (creeNationGovernmentCommissioner : Prop) : Prop :=
  applies ∧ (creeNationGovernmentCommissioner)

/-- Section 582.1. Cree Nation Government commissioner chairs ex officio and vice-chair term is renewable one year. -/
def viceChairTermYears : Nat :=
  1

/-- Section 582.2. Voting executive composition and nonvoting director general. -/
def executiveVotingComposition (applies : Prop) (chair viceChair annuallyAppointedOtherCommissioner directorGeneralNonVoting : Prop) : Prop :=
  applies ∧ (chair ∧ viceChair ∧ annuallyAppointedOtherCommissioner ∧ directorGeneralNonVoting)

/-- Section 582.3. Internal governance resolution on council authorization. -/
def executiveInternalResolutionPermitted (applies : Prop) (councilAuthorizes administrationOrInternalProcedure : Prop) : Prop :=
  applies ∧ (councilAuthorizes ∧ administrationOrInternalProcedure)

/-- Section 582.4. Two-member executive quorum. -/
def executiveQuorumMet (applies : Prop) (membersPresent : Nat) : Prop :=
  applies ∧ (2 ≤ membersPresent)

/-- Section 582.5. Majority decision and casting vote on tie. -/
def executiveOrdinaryDecisionCarries (applies : Prop) (votesInFavour votesOfMembersPresent : Nat) : Prop :=
  applies ∧ (votesOfMembersPresent < 2 * votesInFavour)

/-- Section 582.5. Majority decision and casting vote on tie. -/
def executiveChairCastingVoteAvailable (applies : Prop) (tie : Prop) : Prop :=
  applies ∧ (tie)

/-- Section 582.6. Executive performs written delegations. -/
def executiveDelegatedFunctionApplies (applies : Prop) (councilDelegatedInWriting : Prop) : Prop :=
  applies ∧ (councilDelegatedInWriting)

/-- Section 582.7. Chair entitled to government-determined remuneration. -/
def chairCompensationEntitlement (applies : Prop) (governmentDeterminedRemuneration : Prop) : Prop :=
  applies ∧ (governmentDeterminedRemuneration)

/-- Section 582.8. Council fixes venues for its and executive sittings by resolution. -/
def sittingPlaceFixed (applies : Prop) (fixedByCouncilResolution : Prop) : Prop :=
  applies ∧ (fixedByCouncilResolution)

/-- Section 582.9. Physical quorum and chair, onsite majority consent and oral communication. -/
def ordinaryRemoteParticipationAllowed (applies : Prop) (onsiteQuorum chairOnsite oralCommunicationAmongAll : Prop) (onsiteMembers consentingOnsiteMembers : Nat) : Prop :=
  applies ∧ (onsiteQuorum ∧ chairOnsite ∧ oralCommunicationAmongAll ∧ consentingOnsiteMembers ≤ onsiteMembers ∧ onsiteMembers < 2 * consentingOnsiteMembers)

/-- Section 582.10. Section 582.9 applies with necessary adaptations. -/
def executiveRemoteCrossReferenceApplies (applies : Prop) (executiveMeeting : Prop) : Prop :=
  applies ∧ (executiveMeeting)

/-- Section 582.11. Emergency special meeting route. -/
def emergencyRemoteMeetingAllowed (applies : Prop) (emergency unanimousConsent everyoneCanCommunicateOrally directorGeneralConvened : Prop) : Prop :=
  applies ∧ (emergency ∧ unanimousConsent ∧ everyoneCanCommunicateOrally ∧ directorGeneralConvened)

/-- Section 583. Actual expenses for official meetings. -/
def commissionerExpenseReimbursement (applies : Prop) (actualTravelLodgingOrMeal attendedOfficialMeeting meetsBoardBylaws : Prop) : Prop :=
  applies ∧ (actualTravelLodgingOrMeal ∧ attendedOfficialMeeting ∧ meetsBoardBylaws)

/-- Section 584. Nominal-cost transfer or lease. -/
def educationAssetTransferOrLeaseRequired (applies : Prop) (coveredStateOrNewQuebecSchoolBoardAsset forCreeSchoolBoardUse : Prop) : Prop :=
  applies ∧ (coveredStateOrNewQuebecSchoolBoardAsset ∧ forCreeSchoolBoardUse)

/-- Section 585. Use by agreement without Cree School Board ownership or loss of Category I. -/
def categoryILandUseAgreement (applies : Prop) (categoryI educationalBuildingSite qualifyingLocalGovernment nominalLongTermLeaseOrSimilar : Prop) : Prop :=
  applies ∧ (categoryI ∧ educationalBuildingSite ∧ qualifyingLocalGovernment ∧ nominalLongTermLeaseOrSimilar)

/-- Section 586. One elementary or high school committee per qualifying community and level. -/
def requiredLevelCommitteeCount (applies : Prop) (schoolAtRelevantLevelPresent : Prop) (committeesForLevel : Nat) : Prop :=
  applies ∧ (schoolAtRelevantLevelPresent → committeesForLevel = 1)

/-- Section 587. Three mandatory consultations. -/
def schoolCommitteeConsultationRequired (applies : Prop) (selectionOfTeachersOrPrincipals schoolCalendarOrYear curriculumChange : Prop) : Prop :=
  applies ∧ (selectionOfTeachersOrPrincipals ∨ schoolCalendarOrYear ∨ curriculumChange)

/-- Section 588. Five to eleven members plus specified representation and six-student outside-community trigger. -/
def schoolCommitteeCompositionConditions (applies : Prop) (councilMemberOrDelegate parentCountFixedAnnually oneElectedParentPerSchool outsideCommunityParentRepresentative : Prop) (members outsideCommunityStudents : Nat) : Prop :=
  applies ∧ (councilMemberOrDelegate ∧ parentCountFixedAnnually ∧ oneElectedParentPerSchool ∧ 5 ≤ members ∧ members ≤ 11 ∧ (6 ≤ outsideCommunityStudents → outsideCommunityParentRepresentative))

/-- Section 589. Board determines establishment, operation and financing conditions. -/
def schoolBoardDeterminesCommitteeTerms (applies : Prop) (establishmentOperationOrFinancing : Prop) : Prop :=
  applies ∧ (establishmentOperationOrFinancing)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions651To700

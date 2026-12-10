namespace QuebecLaw.InternationalRelations.Provisions087To128

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 87. Schedule I replaces covered International Relations terms with their International Affairs counterparts. -/
def internationalAffairsTerminologyReplacementApplies (c : Context) (provisionListedInScheduleI coveredFormerMinisterDepartmentOrActTerm : Prop) : Prop :=
  c.applicableEditionVerified ∧ (provisionListedInScheduleI ∧ coveredFormerMinisterDepartmentOrActTerm)

/-- Section 88. Schedule II replaces covered Higher Education, Science and Technology titles with Higher Education and Science titles. -/
def higherEducationTerminologyReplacementApplies (c : Context) (provisionListedInScheduleII coveredFormerMinisterDepartmentOrDeputyTerm : Prop) : Prop :=
  c.applicableEditionVerified ∧ (provisionListedInScheduleII ∧ coveredFormerMinisterDepartmentOrDeputyTerm)

/-- Section 89. Schedule III replaces covered Industry and Commerce terms with Industry, Trade and Technology terms. -/
def industryTerminologyReplacementApplies (c : Context) (provisionListedInScheduleIII coveredFormerMinisterDepartmentDeputyOrActTerm : Prop) : Prop :=
  c.applicableEditionVerified ∧ (provisionListedInScheduleIII ∧ coveredFormerMinisterDepartmentDeputyOrActTerm)

/-- Section 90. Deletes specified opening authorization or approval phrases in Schedule IV provisions. -/
def governmentPhraseDeletionApplies (c : Context) (provisionListedInScheduleIV prescribedOpeningLines authorizationOrApprovalPhraseWithAnd : Prop) : Prop :=
  c.applicableEditionVerified ∧ (provisionListedInScheduleIV ∧ prescribedOpeningLines ∧ authorizationOrApprovalPhraseWithAnd)

/-- Section 91. Replaces government authorization phrase with according to law in Schedule V provisions. -/
def governmentAuthorizationPhraseReplaced (c : Context) (provisionListedInScheduleV useOfGovernmentAuthorizationPhrase : Prop) : Prop :=
  c.applicableEditionVerified ∧ (provisionListedInScheduleV ∧ useOfGovernmentAuthorizationPhrase)

/-- Section 93. Three staff transfer routes with government allocation or conditions where required. -/
def legacyStaffTransferApplies (c : Context) (formerInternationalRelationsStaff formerExternalTradeStaff allocatedByGovernment staffFromOtherDepartment foreignPosting governmentTermsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (formerInternationalRelationsStaff ∨ (formerExternalTradeStaff ∧ allocatedByGovernment) ∨ (staffFromOtherDepartment ∧ foreignPosting ∧ governmentTermsMet))

/-- Section 94. Deemed continuation of foreign-posting contracts with Minister of International Affairs. -/
def foreignPostingContractDeemedTransferred (c : Context) (contractInGovernmentsName assignedToForeignPosting listedPredecessorMinister otherMinister governmentTermsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (contractInGovernmentsName ∧ assignedToForeignPosting ∧ (listedPredecessorMinister ∨ (otherMinister ∧ governmentTermsMet)))

/-- Section 95. Deemed recruitment by Minister of International Affairs for qualifying persons recruited abroad. -/
def foreignRecruitmentDeemedContinued (c : Context) (recruitedAbroad listedPredecessorMinister otherMinister governmentTermsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (recruitedAbroad ∧ (listedPredecessorMinister ∨ (otherMinister ∧ governmentTermsMet)))

/-- Section 96. Former ministry records transfer automatically or according to government allocation. -/
def legacyRecordsTransferApplies (c : Context) (internationalRelationsRecords externalTradeRecords governmentAllocationCoversRecords : Prop) : Prop :=
  c.applicableEditionVerified ∧ (internationalRelationsRecords ∨ (externalTradeRecords ∧ governmentAllocationCoversRecords))

/-- Section 97. Two routes for continuation and determination of pending matters. -/
def pendingLegacyMatterContinues (c : Context) (pendingAtInternationalRelations pendingAtExternalTrade governmentAllocationCoversMatter : Prop) : Prop :=
  c.applicableEditionVerified ∧ (pendingAtInternationalRelations ∨ (pendingAtExternalTrade ∧ governmentAllocationCoversMatter))

/-- Section 98. Successor minister assumption of obligations, subject to allocation for external trade. -/
def legacyObligationAssumed (c : Context) (internationalRelationsMinisterObligation externalTradeMinisterObligation governmentAllocationCoversObligation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (internationalRelationsMinisterObligation ∨ (externalTradeMinisterObligation ∧ governmentAllocationCoversObligation))

/-- Section 99. Valid earlier agreements deemed made under Act. -/
def priorAgreementDeemedUnderAct (c : Context) (validlyConcluded enteredBefore21December1988 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (validlyConcluded ∧ enteredBefore21December1988)

/-- Section 100. Foreign representations and delegates deemed established or appointed under section 28. -/
def foreignRepresentationDeemedUnderSection28 (c : Context) (legacyForeignRepresentation legacyDelegateGeneralOrDelegate : Prop) : Prop :=
  c.applicableEditionVerified ∧ (legacyForeignRepresentation ∨ legacyDelegateGeneralOrDelegate)

/-- Section 101. Covered predecessor orders carried forward for section 26 and amended Executive Council section 3.13 purposes. -/
def predecessorOrdersDeemedUnderSuccessorProvisions (c : Context) (madeForFormerM25_1Section22 madeForM30Section3_13 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (madeForFormerM25_1Section22 ∨ madeForM30Section3_13)

/-- Section 102. Appropriation transfer according to government allocation and extent. -/
def legacyAppropriationTransferApplies (c : Context) (fromListedPredecessorMinistry toListedSuccessorMinistry withinGovernmentAllocationAndExtent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (fromListedPredecessorMinistry ∧ toListedSuccessorMinistry ∧ withinGovernmentAllocationAndExtent)

end QuebecLaw.InternationalRelations.Provisions087To128

namespace QuebecLaw.HistoricalTruckTransport.Provisions089To131

/-- Historical application of the repealed Act requires verification of the applicable version. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

/-- Section 89. Government designation for a 72-hour remedy notice. -/
def shortRemedyNoticeAvailable (context : ArchivedContext)
    (offenceDesignatedByGovernment : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (offenceDesignatedByGovernment)

/-- Section 90. Timely remedy and proof void a statement with the notice. -/
def statementVoidedByTimelyProof (context : ArchivedContext)
    (noticeServed remediedInTime proofFurnishedToPeaceOfficer : Prop) (elapsedHours : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (noticeServed ∧ remediedInTime ∧ proofFurnishedToPeaceOfficer ∧ elapsedHours ≤ 72)

/-- Section 93. Minister of Transport administers the Act. -/
def ministerResponsibleForAdministration (context : ArchivedContext)
    (actorIsMinisterOfTransport : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (actorIsMinisterOfTransport)

/-- Section 94. Agreement power concerning administration of the Act. -/
def administrationAgreementAllowed (context : ArchivedContext)
    (madeByMinisterOfTransport lawfullyWithGovernmentDepartmentOrAgency relatesToAdministration : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (madeByMinisterOfTransport ∧ lawfullyWithGovernmentDepartmentOrAgency ∧ relatesToAdministration)

/-- Section 95. Post-January 13, 1988 regulatory exclusion triggers coverage from the exclusion date. -/
def carriageBecomesSubjectOnExclusion (context : ArchivedContext)
    (bulkMaterialExcludedByRegulationUnderTransportAct : Prop) (exclusionDate carriageDate : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (bulkMaterialExcludedByRegulationUnderTransportAct ∧ 19880113 < exclusionDate ∧ exclusionDate ≤ carriageDate)

/-- Section 96. Selected T-12 rules apply to truck transportation with adaptations. -/
def adaptedTransportProvisionApplies (context : ArchivedContext)
    (provisionInStatutoryList concernsTruckTransportation : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (provisionInStatutoryList ∧ concernsTruckTransportation)

/-- Section 121. Continues eligible permits until June 30, 1989 or later ordered date, subject to replacement and exclusions. -/
def legacyPermitContinues (context : ArchivedContext)
    (issuedUnderGeneralOrderBeforeJan13_1988 excludedUnderSection1 replacementLicenceAlreadyIssued : Prop) (date governmentExtendedEnd : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (issuedUnderGeneralOrderBeforeJan13_1988 ∧ ¬ excludedUnderSection1 ∧ ¬ replacementLicenceAlreadyIssued ∧ date ≤ max 19890630 governmentExtendedEnd)

/-- Section 122. Commission cancellation takes effect at replacement licence issuance. -/
def legacyCancellationEffectiveAtNewLicenceIssuance (context : ArchivedContext)
    (replacementAuthorizedBeforeLegacyExpiry newLicenceIssued : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (replacementAuthorizedBeforeLegacyExpiry ∧ newLicenceIssued)

/-- Section 123. Legacy permit deemed a licence while preserved by s. 121. -/
def legacyPermitDeemedLicence (context : ArchivedContext)
    (legacyPermitInForceUnderSection121 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (legacyPermitInForceUnderSection121)

/-- Section 124. Bulk service may continue while the carrier holds the replacement licence. -/
def bulkServiceMayContinue (context : ArchivedContext)
    (legacyPermitAllowedBulkMaterialService stillHoldsLicenceUnderAct : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (legacyPermitAllowedBulkMaterialService ∧ stillHoldsLicenceUnderAct)

/-- Section 125. Deeming of pending permit applications on January 13, 1988. -/
def pendingPermitApplicationDeemedLicenceApplication (context : ArchivedContext)
    (filedUnderGeneralOrder pendingOnJan13_1988 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (filedUnderGeneralOrder ∧ pendingOnJan13_1988)

/-- Section 126. Third-to-fourth-year assessment window and report within six months. -/
def ministerAssessmentAndReportTimely (context : ArchivedContext)
    (assessmentInStatutoryWindow reportedWithinSixMonths : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (assessmentInStatutoryWindow ∧ reportedWithinSixMonths)

/-- Section 127. Commission’s annual compliance reviews for three specified years. -/
def commissionMustReviewCompliance (context : ArchivedContext)
    (year : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (year = 1988 ∨ year = 1989 ∨ year = 1990)

/-- Section 128. Cessation on expiry date for qualifying Commission members. -/
def memberCeasesAtFeb1_1989 (context : ArchivedContext)
    (termExpiresOnFeb1_1989 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (termExpiresOnFeb1_1989)

/-- Section 129. Draft publication exemption for specified first regulations. -/
def initialDraftPublicationMayBeOmitted (context : ArchivedContext)
    (firstRegulationUnderSection80 firstConsistencyAmendmentOrRevocation : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (firstRegulationUnderSection80 ∨ firstConsistencyAmendmentOrRevocation)

/-- Section 130. Initial qualifications and deadline for issuance. -/
def licenceMayIssueInInitialPeriod (context : ArchivedContext)
    (requirementsMet requiredQualifications : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (requirementsMet ∧ requiredQualifications ∧ date ≤ 19880630)

end QuebecLaw.HistoricalTruckTransport.Provisions089To131

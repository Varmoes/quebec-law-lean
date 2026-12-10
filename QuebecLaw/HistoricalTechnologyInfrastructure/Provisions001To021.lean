namespace QuebecLaw.HistoricalTechnologyInfrastructure.Provisions001To021

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableHistoricalEditionVerified : Prop

/-- Section 1. Approval, registrar transmission and concurrent posting for use of an alternative name or acronym. -/
def alternativeNameProcessComplies (c : Context) (chairApproved decisionSentToRegistrar concurrentlyPublishedOnWebsite : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (chairApproved ∧ decisionSentToRegistrar ∧ concurrentlyPublishedOnWebsite)

/-- Section 2. Head office in the national capital with Gazette and website notices. -/
def headOfficeLocationNoticeComplies (c : Context) (locationWithinNationalCapital locationChosenByOrganization officialGazetteNotice concurrentWebsiteNotice : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (locationWithinNationalCapital ∧ locationChosenByOrganization ∧ officialGazetteNotice ∧ concurrentWebsiteNotice)

/-- Section 3. Initial list of permitted common infrastructure and support services published within six months. -/
def initialServicesListPublicationComplies (c : Context) (servicesDeterminedInWriting qualifyingServicesPublishedOnTreasuryBoardWebsite withinSixMonthsOfCommencement : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (servicesDeterminedInWriting ∧ qualifyingServicesPublishedOnTreasuryBoardWebsite ∧ withinSixMonthsOfCommencement)

/-- Section 4. Accessibility, public-body needs and information protection duties. -/
def serviceAccessibilityAndGovernanceDutiesMet (c : Context) (servicesAccessible alignedWithPublicBodyNeeds maintainsApplicableInformationProtectionStandards : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (servicesAccessible ∧ alignedWithPublicBodyNeeds ∧ maintainsApplicableInformationProtectionStandards)

/-- Section 5. Cloud brokerage catalogue and assistance for public bodies. -/
def brokerageCatalogueDutyMet (c : Context) (cataloguePrepared catalogueAddressesPublicBodyNeeds assistanceAvailable : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (cataloguePrepared ∧ catalogueAddressesPublicBodyNeeds ∧ assistanceAvailable)

/-- Section 6. Authority to serve other persons or entities designated by the chair. -/
def serviceToOtherEntityAllowed (c : Context) (otherPersonOrEntity designatedByTreasuryBoardChair : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (otherPersonOrEntity ∧ designatedByTreasuryBoardChair)

/-- Section 7. Notify chair when public body refuses or fails to use service mandated by government order. -/
def requiredServiceNonuseReported (c : Context) (publicBody subjectToQualifyingUseOrder refusesOrFailsToUseService chairInformed : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (publicBody ∧ subjectToQualifyingUseOrder ∧ refusesOrFailsToUseService ∧ chairInformed)

/-- Section 8. Government appointment of chief executive for up to five years. -/
def chiefExecutiveAppointmentComplies (c : Context) (appointedByGovernment : Prop) (years : Nat) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (appointedByGovernment ∧ years ≤ 5)

/-- Section 9. Full-time president and chief executive responsible for administration and direction. -/
def chiefExecutiveOfficeComplies (c : Context) (administersAndDirectsOrganization fullTimePosition : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (administersAndDirectsOrganization ∧ fullTimePosition)

/-- Section 10. Government appointment on chair recommendation, full-time and up to four years. -/
def vicePresidentAppointmentComplies (c : Context) (appointedByGovernment recommendedByTreasuryBoardChair fullTimePosition : Prop) (years : Nat) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (appointedByGovernment ∧ recommendedByTreasuryBoardChair ∧ fullTimePosition ∧ years ≤ 4)

/-- Section 11. Designated vice-president substitutes for unavailable chief executive. -/
def vicePresidentReplacementApplies (c : Context) (designatedByChiefExecutive vicePresident chiefExecutiveAbsentOrUnableToAct : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (designatedByChiefExecutive ∧ vicePresident ∧ chiefExecutiveAbsentOrUnableToAct)

/-- Section 12. Internal management by-law authority. -/
def internalBylawAuthorized (c : Context) (concernsInternalManagement : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (concernsInternalManagement)

/-- Section 13. Documents and qualified copies authenticated by authorized certification. -/
def documentAuthenticByCertification (c : Context) (documentOrCopyWithinStatutoryScope certifiedTrueByEligiblePerson : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (documentOrCopyWithinStatutoryScope ∧ certifiedTrueByEligiblePerson)

/-- Section 14. Authorized signature prerequisite for binding or attributable documents. -/
def bindingDocumentSignaturePrerequisiteMet (c : Context) (signedByChiefExecutiveVicePresidentOrSecretary signedByPersonnelWithinBylawAuthority : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (signedByChiefExecutiveVicePresidentOrSecretary ∨ signedByPersonnelWithinBylawAuthority)

/-- Section 15. Electronic signature process allowed under applicable by-law conditions. -/
def electronicSignatureProcessPermitted (c : Context) (requiredSignature authorizedDocumentUnderBylaw satisfiesBylawConditions : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (requiredSignature ∧ authorizedDocumentUnderBylaw ∧ satisfiesBylawConditions)

/-- Section 16. Strategic plan and amendments sent to chair for consistency review. -/
def strategicPlanSubmissionComplies (c : Context) (planOrAmendment sentToTreasuryBoardChair forConsistencyExamination : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (planOrAmendment ∧ sentToTreasuryBoardChair ∧ forConsistencyExamination)

/-- Section 17. Three independent appointees, collective expertise and nonvoting permanent secretary. -/
def auditCommitteeCompositionComplies (c : Context) (independentMembersAppointedByChair collectiveExpertise secretaryPermanentAndNonvoting : Prop) (independentMemberCount : Nat) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (independentMembersAppointedByChair ∧ collectiveExpertise ∧ secretaryPermanentAndNonvoting ∧ independentMemberCount = 3)

/-- Section 18. Seven audit committee oversight functions. -/
def auditCommitteeOversightComplies (c : Context) (overseesResourcesPlan verifiesInternalControls riskManagementProcessInPlace reviewsThreatsToFinancialHealth overseesEthics overseesLegalCompliance checksManagementReport : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (overseesResourcesPlan ∧ verifiesInternalControls ∧ riskManagementProcessInPlace ∧ reviewsThreatsToFinancialHealth ∧ overseesEthics ∧ overseesLegalCompliance ∧ checksManagementReport)

/-- Section 19. At least two meetings per year. -/
def auditCommitteeMeetingMinimumMet (c : Context) (meetingsPerYear : Nat) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (2 ≤ meetingsPerYear)

/-- Section 20. Demand for records or information within committee functions. -/
def auditCommitteeMayRequireRecords (c : Context) (withinCommitteeFunctions documentsOrInformationUsedByOrganization : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (withinCommitteeFunctions ∧ documentsOrInformationUsedByOrganization)

/-- Section 21. Committee informs both officials when it discovers non-compliant operations or practices. -/
def noncomplianceReportedAsRequired (c : Context) (committeeDiscoveredNoncompliance informedChiefExecutive informedTreasuryBoardChair : Prop) : Prop :=
  c.applicableHistoricalEditionVerified ∧ (committeeDiscoveredNoncompliance ∧ informedChiefExecutive ∧ informedTreasuryBoardChair)

end QuebecLaw.HistoricalTechnologyInfrastructure.Provisions001To021

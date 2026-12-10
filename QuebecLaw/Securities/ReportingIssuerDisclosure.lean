namespace QuebecLaw.Securities.ReportingIssuerDisclosure

/-- Section 64. Models the special disclosure gate for a distribution using a document in lieu of a prospectus. -/
def specialDisclosureDistributionPermitted
    (regulatedSchemeApplies requiredInformationIncluded substituteProspectusConditionsMet :
    Prop) : Prop :=
  regulatedSchemeApplies ∧ requiredInformationIncluded ∧ substituteProspectusConditionsMet

/-- Section 66. Models the trigger for designating a person liable for issuer obligations. -/
def authorityMayDesignateIssuerObligor
    (investmentContract : Prop) : Prop :=
  investmentContract

/-- Section 68. Models actual and all eight deemed routes to public distribution. -/
def reportingIssuerDistributionEstablished
    (actualPublicDistribution prospectusFiledAndReceipted
    filedTakeoverCircularDescribesConsideration listedInQuebecFrom19830406
    issuerDistributionInQualifyingReorganization qualifyingContinuance contemplatedBy68_1Or338
    determinedByRegulation designatedByAuthority : Prop) : Prop :=
  actualPublicDistribution ∨ prospectusFiledAndReceipted ∨
    filedTakeoverCircularDescribesConsideration ∨ listedInQuebecFrom19830406 ∨
    issuerDistributionInQualifyingReorganization ∨ qualifyingContinuance ∨
    contemplatedBy68_1Or338 ∨ determinedByRegulation ∨ designatedByAuthority

/-- Section 68.1. Models application prerequisites and supporting documents for foreign or other Canadian reporting history. -/
def equivalentIssuerStatusApplicationComplies
    (equivalentDisclosureRequirements otherJurisdiction sinceStartOfLastFinancialYear
    filingsAttached certificateOfCoverageAndYears : Prop) : Prop :=
  equivalentDisclosureRequirements ∧ otherJurisdiction ∧ sinceStartOfLastFinancialYear ∧
    filingsAttached ∧ certificateOfCoverageAndYears

/-- Section 69. Models the application gate for discretionary revocation or relief. -/
def mayRevokeStatusOrGrantDisclosureRelief
    (reportingIssuer issuerApplies : Prop) : Prop :=
  reportingIssuer ∧ issuerApplies

/-- Section 69.1. Models two routes to apply for revocation following an unrealized transaction. -/
def mayApplyToRevokeFollowingUnrealizedDistribution
    (becameReportingByReceiptedProspectus anticipatedIssueDidNotOccur
    becameReportingByFiledTakeoverCircular anticipatedTakeoverDidNotOccur : Prop) : Prop :=
  (becameReportingByReceiptedProspectus ∧ anticipatedIssueDidNotOccur) ∨
    (becameReportingByFiledTakeoverCircular ∧ anticipatedTakeoverDidNotOccur)

/-- Section 70. Models the Authority's public register duty. -/
def issuerRegisterDutyComplies
    (keepsRegister registerCoversReportingIssuers registerPublic : Prop) : Prop :=
  keepsRegister ∧ registerCoversReportingIssuers ∧ registerPublic

/-- Section 71. Models discretionary publication of defaulting reporting issuers. -/
def mayPublishIssuerAsInDefault
    (reportingIssuer defaultDeterminedUnderActOrRegulation : Prop) : Prop :=
  reportingIssuer ∧ defaultDeterminedUnderActOrRegulation

/-- Section 71.1. Models the participation duty in the qualifying body's inspection program. -/
def auditFirmInspectionParticipationRequired
    (accountingFirmAuditsReportingIssuerStatements bodyAgreedWithAuthority : Prop) : Prop :=
  accountingFirmAuditsReportingIssuerStatements ∧ bodyAgreedWithAuthority

/-- Section 71.2. Models the application gate for E-6.1 sections 74–84 and 86–91. -/
def inspectionBodyFrameworkApplies
    (bodyUnder71_1 pursuantToAgreement necessaryAdaptations : Prop) : Prop :=
  bodyUnder71_1 ∧ pursuantToAgreement ∧ necessaryAdaptations

/-- Section 71.3. Models standing, forum and deadline. -/
def auditFirmReviewApplicationAvailable
    (firmDirectlyAffected qualifyingBodyDecision applicationToTribunal : Prop) (daysElapsed :
    Nat) : Prop :=
  firmDirectlyAffected ∧ qualifyingBodyDecision ∧ applicationToTribunal ∧ daysElapsed ≤ 30

/-- Section 73. Models the reporting issuer's continuous disclosure requirements. -/
def reportingIssuerDisclosureComplies
    (periodicBusinessAndGovernanceDisclosure timelyMaterialChangeDisclosure
    otherPrescribedDisclosure satisfiesRegulatoryConditions : Prop) : Prop :=
  periodicBusinessAndGovernanceDisclosure ∧ timelyMaterialChangeDisclosure ∧
    otherPrescribedDisclosure ∧ satisfiesRegulatoryConditions

/-- Section 73.1. Models the regulated governance duty. -/
def reportingIssuerGovernanceComplies
    (reportingIssuer organizedAsPrescribed : Prop) : Prop :=
  reportingIssuer → organizedAsPrescribed

/-- Section 74. Models contingent disclosure duties for other issuers. -/
def otherIssuerDisclosureComplies
    (nonReportingIssuer prescribedDisclosureProvided regulatoryConditionsMet : Prop) : Prop :=
  nonReportingIssuer → prescribedDisclosureProvided ∧ regulatoryConditionsMet

end QuebecLaw.Securities.ReportingIssuerDisclosure

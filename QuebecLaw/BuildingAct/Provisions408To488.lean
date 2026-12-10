namespace QuebecLaw.BuildingAct.Provisions408To488

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 282. Replacement of Public Buildings Safety Act. -/
def publicBuildingsSafetyActReplaced (c : Context) (instrument : String) : Prop :=
  c.applicableEditionVerified ∧ (instrument = "S-3")

/-- Section 285. Transfer of specified Labour Ministry personnel to the historical manpower and income security department. -/
def qualificationStaffTransferApplies (c : Context) (coveredPressureVesselOrStationaryEngineerAdministrativeStaff governmentDecidesTransfer : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredPressureVesselOrStationaryEngineerAdministrativeStaff ∧ governmentDecidesTransfer)

/-- Section 286. Transfer of qualifying Labour Ministry personnel to building board. -/
def transferredDutiesStaffMoveToBoard (c : Context) (labourMinistryStaff inTransferredAreas inOfficeOn1February1992 governmentDecidesTransfer : Prop) : Prop :=
  c.applicableEditionVerified ∧ (labourMinistryStaff ∧ inTransferredAreas ∧ inOfficeOn1February1992 ∧ governmentDecidesTransfer)

/-- Section 287. Transfer of former construction board staff in office on qualifying date. -/
def formerConstructionBoardStaffTransferred (c : Context) (formerConstructionBoardStaff inOfficeOn1February1992 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (formerConstructionBoardStaff ∧ inOfficeOn1February1992)

/-- Section 288. Transfer of covered records to building board absent contrary decision. -/
def recordsBecomeBuildingBoardRecords (c : Context) (recordsWithinStatutoryCategories contraryGovernmentDecision : Prop) : Prop :=
  c.applicableEditionVerified ∧ (recordsWithinStatutoryCategories ∧ ¬ contraryGovernmentDecision)

/-- Section 289. Pending legacy board proceedings continue before building board. -/
def pendingMatterContinuesBeforeBuildingBoard (c : Context) (pendingAtFormerConstructionOrGasBoard contraryGovernmentDecision : Prop) : Prop :=
  c.applicableEditionVerified ∧ (pendingAtFormerConstructionOrGasBoard ∧ ¬ contraryGovernmentDecision)

/-- Section 290. Pending Q-1 matters continue at Labour Court under former Act. -/
def pendingLabourCourtMatterContinues (c : Context) (pendingAtLabourCourt underChapterQ1 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (pendingAtLabourCourt ∧ underChapterQ1)

/-- Section 291. Third-paragraph electrical licence work limitation in the clause marked October 1, 2002. -/
def thirdParagraphLicenceFallsWithinWorkLimitation (c : Context) (issuedUnderElectricalInstallations20Paragraph3 classifiedCoveredElectricalInstallationWork manufacturerOwnsInstallation fixedPrefabricatedConstructionManufacturer clauseInForce : Prop) : Prop :=
  c.applicableEditionVerified ∧ (issuedUnderElectricalInstallations20Paragraph3 ∧ classifiedCoveredElectricalInstallationWork ∧ manufacturerOwnsInstallation ∧ fixedPrefabricatedConstructionManufacturer ∧ clauseInForce)

/-- Section 292. Qualifying licence continues through original term despite authorizer lacking officer status. -/
def entityLicenceContinuesUntilExpiry (c : Context) (qualifyingLicence withinOriginalTerm : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingLicence ∧ withinOriginalTerm)

/-- Section 293. Building board succeeds to rights and duties of four listed predecessor bodies. -/
def buildingBoardSucceedsToLegacyBodies (c : Context) (listedBody : Prop) : Prop :=
  c.applicableEditionVerified ∧ (listedBody)

/-- Section 294. Building commission succeeds to specified legacy gas board powers and duties. -/
def commissionSucceedsToSpecifiedGasBoardPowers (c : Context) (rightsOrDutiesUnderD10OrSpecifiedR6 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (rightsOrDutiesUnderD10OrSpecifiedR6)

/-- Section 295. Continued use of qualifying predecessor identification until replaced. -/
def boardMayUseFormerIdentification (c : Context) (qualifyingExistingDocumentOrIdentification replacedInBuildingBoardName : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingExistingDocumentOrIdentification ∧ ¬ replacedInBuildingBoardName)

/-- Section 296. Appropriation transfer to the historical manpower and income security department. -/
def appropriationMovesToManpowerDepartment (c : Context) (labourMinistryAppropriation forTransferredMinisterialMatter transferDecidedByGovernment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (labourMinistryAppropriation ∧ forTransferredMinisterialMatter ∧ transferDecidedByGovernment)

/-- Section 297. Appropriation transfer to the building board. -/
def appropriationMovesToBuildingBoard (c : Context) (labourMinistryAppropriation forMatterTransferredToBoard transferDecidedByGovernment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (labourMinistryAppropriation ∧ forMatterTransferredToBoard ∧ transferDecidedByGovernment)

/-- Section 297.1. Interim one-year term until adoption of section 185(16) regulation. -/
def interimLicenceTermIsOneYear (c : Context) (section57FirstParagraph licenceRegulationAdopted : Prop) (years : Nat) : Prop :=
  c.applicableEditionVerified ∧ (section57FirstParagraph ∧ ¬ licenceRegulationAdopted ∧ years = 1)

/-- Section 297.2. Legacy security remains a licence condition until replacement guarantee or security trigger. -/
def legacySecurityRemainsRequired (c : Context) (contractor legacySecurityPayable joinedSection80Guarantee securityPayableUnder84Or85 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (contractor ∧ legacySecurityPayable ∧ ¬ (joinedSection80Guarantee ∨ securityPayableUnder84Or85))

/-- Section 297.4. Section 48 exception for covered electrical work until replacement of I-13.01. -/
def section48ElectricalExceptionApplies (c : Context) (legacyElectricalActReplaced protectedWorkClassUnderSection20 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (¬ legacyElectricalActReplaced ∧ protectedWorkClassUnderSection20)

/-- Section 297.5. Section 193 exception and continuing exemption conditions until section 132 agreement. -/
def municipalPipingExemptionContinues (c : Context) (qualifyingMunicipalPipingBylaw municipalityExemptUnderI12_1 section132AgreementEntered : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingMunicipalPipingBylaw ∧ municipalityExemptUnderI12_1 ∧ ¬ section132AgreementEntered)

/-- Section 298. Minister of Labour is responsible for administration. -/
def ministerResponsibleForAdministration (c : Context) (portfolio : String) : Prop :=
  c.applicableEditionVerified ∧ (portfolio = "Labour")

/-- Section 299.1. Board administers specified predecessor Acts pending replacement or section 282 commencement. -/
def boardAdministersPreReplacementActs (c : Context) (section214Act notYetReplaced safetyAct section282Commenced : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((section214Act ∧ notYetReplaced) ∨ (safetyAct ∧ ¬ section282Commenced))

end QuebecLaw.BuildingAct.Provisions408To488

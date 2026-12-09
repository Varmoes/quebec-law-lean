namespace QuebecLaw.OccupationalHealthAndSafety

structure RegulationParagraph where
  number : Nat
  suffix : List Nat := []
  deriving DecidableEq, Repr

/-- The operative subjects delegated to the Commission by section 223. -/
inductive CommissionRegulationSubject where
  | establishmentCategories
  | constructionSiteDefinition
  | contaminantClassificationAndExposureRules
  | dangerousSubstanceProperties
  | protectiveReassignmentCriteria
  | workEnvironmentAndEmployerFacilities
  | fireSafety
  | freeProtectiveEquipment
  | sexualViolencePreventionAndCessation
  | contaminantRegister
  | minimumAge
  | maximumHoursAndRest
  | healthExaminationsAndCertification
  | constructionPlansAndStandards
  | openingOrClosingNotice
  | remoteSitesAndLivingConditions
  | smallEstablishmentPreventionAndRepresentation
  | preventionProgramAndActionPlanProcedure
  | employerIncidentReport
  | productProcessAndEquipmentSafety
  | supplierNotice
  | dangerAndPrecautionNotice
  | hazardousProductClassification
  | hazardousProductExclusions
  | hazardousProductLabelsAndSigns
  | safetyDataSheets
  | hazardousProductTrainingAndInformation
  | disclosureExemptionInformation
  | labelAndDataSheetContentsOnExemption
  | committeeMembershipAndOperation
  | committeeMeetingFrequency
  | representativeTime
  | establishmentCommitteeAndRepresentativeTraining
  | commissionBorneExpenses
  | activitySectors
  | sectorAgreementMinimumContent
  | sectorAssociationSubsidiesAndReporting
  | exemptBuildingStandards
  | workerHealthServices
  | constructionSiteCategories
  | highRiskConstructionSites
  | jobSiteCommittees
  | constructionSiteRepresentatives
  | constructionSiteCoordinators
  | constructionSiteInspectors
  | majorConstructionSites
  | measuringDevices
  | commissionInternalManagement
  | examinationAndDecisionProcedure
  | certificationAndFinancialIncentives
  | implementationOfSection170Agreements
  | section172CostReimbursement
  | documentMediaAndTransmission
  | classExemptions
  | otherMeasuresFacilitatingApplication
  deriving DecidableEq

def section223AuthorityParagraph : CommissionRegulationSubject → RegulationParagraph
  | .establishmentCategories => { number := 1, suffix := [] }
  | .constructionSiteDefinition => { number := 2, suffix := [] }
  | .contaminantClassificationAndExposureRules => { number := 3, suffix := [] }
  | .dangerousSubstanceProperties => { number := 4, suffix := [] }
  | .protectiveReassignmentCriteria => { number := 6, suffix := [] }
  | .workEnvironmentAndEmployerFacilities => { number := 7, suffix := [] }
  | .fireSafety => { number := 8, suffix := [] }
  | .freeProtectiveEquipment => { number := 9, suffix := [] }
  | .sexualViolencePreventionAndCessation => { number := 9, suffix := [1] }
  | .contaminantRegister => { number := 10, suffix := [] }
  | .minimumAge => { number := 11, suffix := [] }
  | .maximumHoursAndRest => { number := 12, suffix := [] }
  | .healthExaminationsAndCertification => { number := 13, suffix := [] }
  | .constructionPlansAndStandards => { number := 14, suffix := [] }
  | .openingOrClosingNotice => { number := 15, suffix := [] }
  | .remoteSitesAndLivingConditions => { number := 16, suffix := [] }
  | .smallEstablishmentPreventionAndRepresentation => { number := 17, suffix := [] }
  | .preventionProgramAndActionPlanProcedure => { number := 17, suffix := [1] }
  | .employerIncidentReport => { number := 18, suffix := [] }
  | .productProcessAndEquipmentSafety => { number := 19, suffix := [] }
  | .supplierNotice => { number := 20, suffix := [] }
  | .dangerAndPrecautionNotice => { number := 21, suffix := [] }
  | .hazardousProductClassification => { number := 21, suffix := [1] }
  | .hazardousProductExclusions => { number := 21, suffix := [2] }
  | .hazardousProductLabelsAndSigns => { number := 21, suffix := [4] }
  | .safetyDataSheets => { number := 21, suffix := [5] }
  | .hazardousProductTrainingAndInformation => { number := 21, suffix := [6] }
  | .disclosureExemptionInformation => { number := 21, suffix := [6, 1] }
  | .labelAndDataSheetContentsOnExemption => { number := 21, suffix := [6, 2] }
  | .committeeMembershipAndOperation => { number := 22, suffix := [] }
  | .committeeMeetingFrequency => { number := 23, suffix := [] }
  | .representativeTime => { number := 24, suffix := [] }
  | .establishmentCommitteeAndRepresentativeTraining => { number := 24, suffix := [1] }
  | .commissionBorneExpenses => { number := 24, suffix := [2] }
  | .activitySectors => { number := 25, suffix := [] }
  | .sectorAgreementMinimumContent => { number := 26, suffix := [] }
  | .sectorAssociationSubsidiesAndReporting => { number := 27, suffix := [] }
  | .exemptBuildingStandards => { number := 27, suffix := [1] }
  | .workerHealthServices => { number := 28, suffix := [] }
  | .constructionSiteCategories => { number := 29, suffix := [] }
  | .highRiskConstructionSites => { number := 30, suffix := [] }
  | .jobSiteCommittees => { number := 31, suffix := [] }
  | .constructionSiteRepresentatives => { number := 32, suffix := [] }
  | .constructionSiteCoordinators => { number := 32, suffix := [1] }
  | .constructionSiteInspectors => { number := 33, suffix := [] }
  | .majorConstructionSites => { number := 34, suffix := [] }
  | .measuringDevices => { number := 35, suffix := [] }
  | .commissionInternalManagement => { number := 36, suffix := [] }
  | .examinationAndDecisionProcedure => { number := 37, suffix := [] }
  | .certificationAndFinancialIncentives => { number := 38, suffix := [] }
  | .implementationOfSection170Agreements => { number := 39, suffix := [] }
  | .section172CostReimbursement => { number := 40, suffix := [] }
  | .documentMediaAndTransmission => { number := 40, suffix := [1] }
  | .classExemptions => { number := 41, suffix := [] }
  | .otherMeasuresFacilitatingApplication => { number := 42, suffix := [] }

def section223RepealedParagraphs : List RegulationParagraph :=
  [⟨5, []⟩, ⟨21, [3]⟩, ⟨21, [7]⟩]

inductive HazardousProductLabelStandard where
  | information
  | form
  | updateRenewalOrReplacement
  | labelSubstitution

def section223LabelStandardSubparagraph : HazardousProductLabelStandard → Char
  | .information => 'a'
  | .form => 'b'
  | .updateRenewalOrReplacement => 'c'
  | .labelSubstitution => 'd'

inductive SafetyDataSheetStandard where
  | information
  | formOrAccessibleReproduction
  | updatingDistributionConservationOrReplacement

def section223DataSheetStandardSubparagraph : SafetyDataSheetStandard → Char
  | .information => 'a'
  | .formOrAccessibleReproduction => 'b'
  | .updatingDistributionConservationOrReplacement => 'c'

def section223GeneralBuildingStandardsScope (buildingStandardForChapterIXDivisionII_1 : Bool) :
    Bool :=
  !buildingStandardForChapterIXDivisionII_1

def section223ExemptBuildingStandardsScope
    (forChapterIXDivisionII_1 commissionIdentifiedBuilding
      exemptFromConstructionCodeChapterIOrSafetyCodeChapterVIII : Bool) : Bool :=
  forChapterIXDivisionII_1 && commissionIdentifiedBuilding &&
    exemptFromConstructionCodeChapterIOrSafetyCodeChapterVIII

def section223SmallEstablishmentPowerApplies (workers : Nat) : Bool :=
  decide (workers < 20)

def section223MeasuringDevicePowerApplies
    (installedAtWorkplace installedOnWorker workerConsentedInWriting : Bool) : Bool :=
  installedAtWorkplace || (installedOnWorker && workerConsentedInWriting)

inductive RegulationApplicationClass where
  | persons
  | workers
  | employers
  | workplaces
  | establishments
  | constructionSites
  deriving DecidableEq

def section223MayVaryByClass (_class : RegulationApplicationClass) : Bool := true

def section223MaySpecifyVariableApplicationPeriods (accordingToRegulationObjectAndScope : Bool) :
    Bool :=
  accordingToRegulationObjectAndScope

inductive RegulationConformityReference where
  | approval
  | certification
  | homologation

def section223ConformityReferencePermitted (_reference : RegulationConformityReference)
    (bureauDeNormalisationDuQuebecOrOtherStandardizingBody : Bool) : Bool :=
  bureauDeNormalisationDuQuebecOrOtherStandardizingBody

inductive DisclosureExemptionRegulationSubject where
  | filingFormMannerAndSupportingMaterialsOrFees
  | examinationCriteria
  | exemptionExaminationProcedure
  | designatedBodyProceduralRulesAndContestationPeriod

def section223_1AuthorityParagraph : DisclosureExemptionRegulationSubject → Nat
  | .filingFormMannerAndSupportingMaterialsOrFees => 1
  | .examinationCriteria => 2
  | .exemptionExaminationProcedure => 3
  | .designatedBodyProceduralRulesAndContestationPeriod => 4

def section224GovernmentSubmissionRequired (commissionAdoptedDraftUnderSection223 : Bool) : Bool :=
  commissionAdoptedDraftUnderSection223

def section224GovernmentApprovalPermitted (section223DraftSubmitted : Bool) (_amended : Bool) :
    Bool :=
  section223DraftSubmitted

def section225GovernmentMaySubstitute (commissionFailedToAdoptWithinReasonableTime : Bool) : Bool :=
  commissionFailedToAdoptWithinReasonableTime

def section225GovernmentDraftRepublishingRequired
    (commissionAlreadyPublishedDraftInGazette governmentAmendedDraft : Bool) : Bool :=
  !commissionAlreadyPublishedDraftInGazette || governmentAmendedDraft

def section225DraftNoticeTimingComplies (daysFollowingNotice : Nat) : Bool :=
  decide (60 ≤ daysFollowingNotice)

def section225EffectiveDate (finalTextAndOrderGazettePublicationDate : Nat)
    (laterDateFixedByOrder : Option Nat) : Nat :=
  let ordinaryDate := finalTextAndOrderGazettePublicationDate + 10
  max ordinaryDate (laterDateFixedByOrder.getD ordinaryDate)

end QuebecLaw.OccupationalHealthAndSafety

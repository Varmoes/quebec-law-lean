namespace QuebecLaw.LabourCode

def section111_23DeemedEmployerRuleApplies
    (thirdPartyHarvestUnderSpecifiedForestryProvisions workerIsLoggingCooperativeMember : Bool) :
    Bool :=
  !thirdPartyHarvestUnderSpecifiedForestryProvisions && !workerIsLoggingCooperativeMember

def section111_23LoggingOperatorDeemedEmployer
    (ruleApplies integrationAccordRouteApplies assignedToGuaranteedTimberOperations
      assignedToPrivateWoodlotSupplyingProcessingPlant : Bool) : Bool :=
  ruleApplies && !integrationAccordRouteApplies &&
    (assignedToGuaranteedTimberOperations || assignedToPrivateWoodlotSupplyingProcessingPlant)

inductive IntegrationAccordDeemedEmployer where
  | guaranteeHolderDesignatedToHarvest
  | groupOfSomeOrAllGuaranteeHolders
  | employersAssociation

inductive IntegrationAccordAllocation where
  | byForestOperationsZone
  | byLoggingOperation

def section111_23IntegrationAccordAllocationPermitted
    (_employer : IntegrationAccordDeemedEmployer) (_method : IntegrationAccordAllocation)
    (ruleApplies integrationAgreementRequired everyEmployeeCanIdentifyEmployer : Bool) : Bool :=
  ruleApplies && integrationAgreementRequired && everyEmployeeCanIdentifyEmployer

def section111_23IntegrationAccordCompliance
    (accordReachedWithinMinisterialPeriod sentToNaturalResourcesMinisterWithinPeriod
      sentToLabourMinisterWithinPeriod sentToTribunalWithinPeriod : Bool) : Bool :=
  accordReachedWithinMinisterialPeriod && sentToNaturalResourcesMinisterWithinPeriod &&
    sentToLabourMinisterWithinPeriod && sentToTribunalWithinPeriod

def section111_23TribunalDesignationRoute
    (integrationAccordObligationApplies accordRequirementsMet
      naturalResourcesMinisterInformedLabourMinister labourMinisterReferred
      guaranteeHoldersAllowedObservations : Bool) : Bool :=
  integrationAccordObligationApplies && !accordRequirementsMet &&
    naturalResourcesMinisterInformedLabourMinister && labourMinisterReferred &&
    guaranteeHoldersAllowedObservations

def section111_24PartialTransferOccurs (deemedEmployerChangedByAccordOrTribunalDecision : Bool) :
    Bool :=
  deemedEmployerChangedByAccordOrTribunalDecision

def section111_24TransferRuleApplies (qualifyingDeemedEmployerTransfer : Bool)
    (sectionNumber : Nat) (paragraph : Option Nat) : Bool :=
  qualifyingDeemedEmployerTransfer && sectionNumber == 45 &&
    (paragraph == some 1 || paragraph == some 2)

def section111_24Section45_2Excluded (qualifyingDeemedEmployerTransfer : Bool) : Bool :=
  qualifyingDeemedEmployerTransfer

def section111_24AgreementExpiry (agreementUnexpiredAtTransfer : Bool)
    (prescribedExpiryDay dayTwentyFourMonthsAfterTransfer : Nat) : Option Nat :=
  if agreementUnexpiredAtTransfer then some (min prescribedExpiryDay dayTwentyFourMonthsAfterTransfer)
  else none

def section111_24Section46AppliesWithAdaptations (difficultyApplyingDeemedEmployerTransfer : Bool) :
    Bool :=
  difficultyApplyingDeemedEmployerTransfer

def section111_25MealPremisesConsideredWorkplace : Bool := false

def section111_25MeetingBarred (premisesForLoggingEmployeesLivingQuarters : Bool) : Bool :=
  premisesForLoggingEmployeesLivingQuarters

def section111_26LoggingAccessRequired
    (coveredOperatorOrLandowner forestryActAllows compliantTribunalPermit
      farmProducerLogsOwnProperty : Bool) : Bool :=
  coveredOperatorOrLandowner && forestryActAllows && compliantTribunalPermit &&
    !farmProducerLogsOwnProperty

def section111_26OperatorMustProvideBoardAndLodgingAtRegulatedPrice
    (qualifyingRepresentative : Bool) : Bool :=
  qualifyingRepresentative

def section111_26AdvanceRequired
    (sectionApplies employeeAppliedInWriting sufficientCreditForFirstDues : Bool) : Bool :=
  sectionApplies && employeeAppliedInWriting && sufficientCreditForFirstDues

def section111_26WrittenWithholdingCountsAsPayment
    (sectionApplies employeeAuthorizedFirstDuesWithholdingInWriting : Bool) : Bool :=
  sectionApplies && employeeAuthorizedFirstDuesWithholdingInWriting

def section111_26RemittanceComplies
    (sentToSpecifiedAssociation withinFollowingMonth nominativeListIncluded : Bool) : Bool :=
  sentToSpecifiedAssociation && withinFollowingMonth && nominativeListIncluded

def section111_27FarmingChapterApplies (assignedToFarmingBusiness : Bool)
    (employeesOrdinarilyAndContinuouslyEmployed : Nat) : Bool :=
  assignedToFarmingBusiness && decide (employeesOrdinarilyAndContinuouslyEmployed < 3)

inductive ExcludedFarmingLabourCodePart where
  | chapterTwoDivisionTwo
  | chapterTwoDivisionThree
  | chapterThree
  | chapterFour
  | chapterFive

def section111_27PartExcluded (_part : ExcludedFarmingLabourCodePart)
    (farmingChapterApplies : Bool) : Bool :=
  farmingChapterApplies

def section111_28ReasonableOpportunityRequired
    (farmingChapterApplies associationRepresentsEmployeesOfFarmingBusiness : Bool) : Bool :=
  farmingChapterApplies && associationRepresentsEmployeesOfFarmingBusiness

inductive FarmingOpportunityConsideration where
  | timingRelativeToOperationalConcerns
  | frequencyAndRepetitiveness

def section111_29ConsiderationRelevant (_consideration : FarmingOpportunityConsideration) : Bool :=
  true

inductive FarmingRepresentationForm where
  | verbal
  | written
  deriving DecidableEq

def section111_30RepresentationHandlingComplies (form : FarmingRepresentationForm)
    (employerExaminedAndDiscussed writtenAcknowledgmentOfReading
      partiesActedDiligentlyAndInGoodFaith : Bool) : Bool :=
  employerExaminedAndDiscussed && partiesActedDiligentlyAndInGoodFaith &&
    (form != .written || writtenAcknowledgmentOfReading)

def section111_31FarmingHousingAccessRequired
    (employerOrOwnerControlsAccess placeHousesEmployees validTribunalPermit : Bool) : Bool :=
  employerOrOwnerControlsAccess && placeHousesEmployees && validTribunalPermit

inductive FarmingRightsComplaintApplicant where
  | employeeAssociation
  | employer
  | employersAssociation

def section111_32MayFileWithTribunal (_applicant : FarmingRightsComplaintApplicant)
    (believesChapterRightWasNotRespected : Bool) : Bool :=
  believesChapterRightWasNotRespected

inductive PopulationInjuryReferralSector where
  | publicOrParapublicUnderSection111_2ParagraphOne
  | listedGovernmentAgencyUnderNationalCoordinationAct
  | ambulanceOrHealthCommunicationCentre
  | childcareCentreOrHomeChildcareCoordinatingOffice
  | other
  deriving DecidableEq

def section111_32_1ChapterApplies (sector : PopulationInjuryReferralSector) : Bool :=
  decide (sector = .other)

def section111_32_2MinisterMayRefer
    (chapterApplies strikeOrLockoutCausesOrThreatensSeriousOrIrreparableInjuryAsFoundByMinister
      conciliatorOrMediatorInterventionUnsuccessful : Bool) : Bool :=
  chapterApplies && strikeOrLockoutCausesOrThreatensSeriousOrIrreparableInjuryAsFoundByMinister &&
    conciliatorOrMediatorInterventionUnsuccessful

def section111_32_2CessationAndSection59Start
    (partiesNotifiedOfReferral : Bool) (specifiedDateTime : Nat) : Option Nat :=
  if partiesNotifiedOfReferral then some specifiedDateTime else none

def section111_32_3ConsultationTimely (daysSinceReceivingNotice : Nat) : Bool :=
  decide (daysSinceReceivingNotice ≤ 10)

inductive PopulationInjuryArbitratorAppointment where
  | personPartiesChose
  | exOfficioUnderSection77SecondParagraph
  deriving DecidableEq

def section111_32_3AppointmentRoute (partiesAgree : Bool) : PopulationInjuryArbitratorAppointment :=
  if partiesAgree then .personPartiesChose else .exOfficioUnderSection77SecondParagraph

def section111_32_4MayAgreeOnMatter (matterInDispute : Bool) : Bool :=
  matterInDispute

def section111_32_4AwardRespectsPartiesAgreement (recordedInAward awardAmendsAgreement : Bool) :
    Bool :=
  recordedInAward && !awardAmendsAgreement

def section111_32_5LabourCodeSectionApplies (sectionNumber : Nat) (decimalComponent : Option Nat) :
    Bool :=
  match sectionNumber, decimalComponent with
  | 91, some 1 => true
  | number, none =>
    decide (number = 76 ∨ (78 ≤ number ∧ number ≤ 93) ∨ number = 139 ∨ number = 140)
  | _, some _ => false

def section111_32_5MunicipalActSectionApplies (partiesSubjectToMunicipalNegotiationAct : Bool)
    (sectionNumber : Nat) : Bool :=
  partiesSubjectToMunicipalNegotiationAct && decide (sectionNumber = 16 ∨ sectionNumber = 17 ∨
    sectionNumber = 30)

inductive LabourTribunalSupplementalPower where
  | orderActsOrRestraintToComply
  | remedyContraryActOrOmission
  | selectRedressConsideringConduct
  | preventContraryStrikeSlowdownOrLockout
  | accelerateOrModifyGrievanceAndArbitration

def section111_33SupplementalPowerAvailable (_power : LabourTribunalSupplementalPower)
    (actualOrApprehendedSpecifiedCollectiveAction inPublicServiceOrPublicParapublicSector : Bool) :
    Bool :=
  !(actualOrApprehendedSpecifiedCollectiveAction && inPublicServiceOrPublicParapublicSector)

end QuebecLaw.LabourCode

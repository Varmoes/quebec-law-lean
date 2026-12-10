namespace QuebecLaw.JamesBayLandRegime.Provisions181To225

-- Sections 175–178
def categoryIIAccessGate (beneficiaryRightsRespected compatibleRight statutoryDuty : Prop) : Prop :=
  beneficiaryRightsRespected ∧ (compatibleRight ∨ statutoryDuty)

def categoryIIActivityAuthorizationRequired (listedActivity substantialFieldOperations : Prop) :
    Prop :=
  listedActivity ∧ substantialFieldOperations

def categoryIIAuthorizedActivityNoticeComplies (authorizationGranted
    interestedInuitCorporationAndMakivikPromptlyInformed : Prop) : Prop :=
  authorizationGranted → interestedInuitCorporationAndMakivikPromptlyInformed

def categoryIIIResidualClassification (northOf55th outsideCategoriesI_IBN_II_IIN : Prop) : Prop :=
  northOf55th ∧ outsideCategoriesI_IBN_II_IIN

def categoryIIIStateDomain (categoryIII grantedFullOwnership : Prop) : Prop :=
  categoryIII ∧ ¬ grantedFullOwnership

inductive Section178ListedCategory
  | a | b | c | d | e | f | g | h | i | j | k | l | m
  deriving DecidableEq

inductive CountedArea
  | categoryI | categoryII | categoryIN | categoryIIN
  deriving DecidableEq

def section178IncludedInOtherArea : Section178ListedCategory → Option CountedArea
  | .b | .d => some .categoryI
  | .f | .g => some .categoryII
  | .i | .j => some .categoryIN
  | .l | .m => some .categoryIIN
  | _ => none

-- Sections 179–183.2
def section179TransferRequired (paragraphB expiredIncludingRenewal : Prop) : Prop :=
  paragraphB ∧ expiredIncludingRenewal

def section1791TransferRequired (paragraphI expiredIncludingRenewal : Prop) : Prop :=
  paragraphI ∧ expiredIncludingRenewal

def section180ReplacementRequired (paragraphB takenForMiningActDevelopment : Prop) : Prop :=
  paragraphB ∧ takenForMiningActDevelopment

def section1801ReplacementRequired (paragraphI takenForMiningActDevelopment : Prop) : Prop :=
  paragraphI ∧ takenForMiningActDevelopment

def section181TransferRequired (paragraphD governmentDeterminesUseNoLongerRequired : Prop) : Prop :=
  paragraphD ∧ governmentDeterminesUseNoLongerRequired

def section1811TransferRequired (paragraphJ governmentDeterminesUseNoLongerRequired : Prop) :
    Prop :=
  paragraphJ ∧ governmentDeterminesUseNoLongerRequired

def section182ReclassifiedCategoryII (paragraphF rightsReverted : Prop) : Prop :=
  paragraphF ∧ rightsReverted

def section1821ReclassifiedCategoryIIN (paragraphL rightsReverted : Prop) : Prop :=
  paragraphL ∧ rightsReverted

def section183ReclassifiedCategoryII (paragraphG governmentDeterminesUseNoLongerRequired : Prop) :
    Prop :=
  paragraphG ∧ governmentDeterminesUseNoLongerRequired

def section1831ReclassifiedCategoryIIN (paragraphM governmentDeterminesUseNoLongerRequired : Prop) :
    Prop :=
  paragraphM ∧ governmentDeterminesUseNoLongerRequired

def protectedTitleHolderHasEqualMunicipalService (paragraphHTitleHolder
    offeredToAdjacentOrSurroundingResidents applicableConditionsMet : Prop) : Prop :=
  paragraphHTitleHolder ∧ offeredToAdjacentOrSurroundingResidents ∧ applicableConditionsMet

-- Sections 184–191
def categoryIIIDevelopmentGate (categoryIII authorizedActor applicableLawComplied : Prop) : Prop :=
  categoryIII ∧ authorizedActor ∧ applicableLawComplied

def categoryIIIRiverAuthorityGate (inCategoryIIIRiver qualifiedPublicActor generalLawComplied :
    Prop) : Prop :=
  inCategoryIIIRiver ∧ qualifiedPublicActor ∧ generalLawComplied

def section186WaterLevelCondition (protectedLands increasesPastRecord
    listedDirectBenefitService : Prop) : Prop :=
  protectedLands → increasesPastRecord → listedDirectBenefitService

def section186DamageLiabilityGate (coveredWaterLevelChange damagesProtectedInstallationOrRight :
    Prop) : Prop :=
  coveredWaterLevelChange ∧ damagesProtectedInstallationOrRight

def agreementOverridesRiverProvisions (listedAgreementProvisionsApply laGrandeProject
    greatWhaleProjectMaterializes : Prop) : Prop :=
  listedAgreementProvisionsApply ∧ (laGrandeProject ∨ greatWhaleProjectMaterializes)

def noExpropriationOrConsentRequiredUnderThisAct (riverActionUnderSection185 : Prop) : Prop :=
  riverActionUnderSection185

def categoryIIIBeneficiaryRightsSubjectToDevelopment (beneficiaryRightsInQuestion
    lawfulCategoryIIIDevelopment : Prop) : Prop :=
  beneficiaryRightsInQuestion ∧ lawfulCategoryIIIDevelopment

inductive BeneficiaryGroup
  | inuit | naskapi
  deriving DecidableEq

def categoryIIISoapstoneCrossReference : BeneficiaryGroup → String × String
  | .inuit => ("167", "173")
  | .naskapi => ("191.62", "191.68")

def categoryIIIPublicAccessGate (categoryIII applicableStateLandLawComplied : Prop) : Prop :=
  categoryIII ∧ applicableStateLandLawComplied

-- Sections 191.1–191.15
def naskapiTitleScope (categoryIN categoryIIN : Prop) : Prop := categoryIN ∨ categoryIIN

/-- Area expressed in tenths of one square kilometre. -/
def categoryINAreaTenthsKm2 : Nat := 3263

def categoryIANTransferComplies (orderInCouncil withinAgreementTimeLimits canadaAdministers
    exclusiveNaskapiLocalGovernmentBenefit statutoryConditionsMet : Prop) : Prop :=
  orderInCouncil ∧ withinAgreementTimeLimits ∧ canadaAdministers ∧
    exclusiveNaskapiLocalGovernmentBenefit ∧ statutoryConditionsMet

def categoryIBNTransferComplies (lettersPatent corporationReceivesOwnership promptAfterDeadline
    statutoryConditionsMet : Prop) : Prop :=
  lettersPatent ∧ corporationReceivesOwnership ∧ promptAfterDeadline ∧ statutoryConditionsMet

def categoryIBNAreaTenthsKm2 (categoryIANArea : Nat) : Nat :=
  categoryINAreaTenthsKm2 - categoryIANArea

def preliminaryDeedRemainsEffective (preliminaryDeedIssued finalDeedIssued : Prop) : Prop :=
  preliminaryDeedIssued ∧ ¬ finalDeedIssued

def finalTransferDeedDue (delimitationAndDocumentsCompleted : Prop) : Prop :=
  delimitationAndDocumentsCompleted

def territorialDescriptionsMustBeAmended (landRegimeApplied : Prop) : Prop := landRegimeApplied

def categoryINIllustratedInclusion (withinCategoryINPerimeter preCutoffGovernmentGrant
    qualifyingRoadPresentAtCutoff : Prop) : Prop :=
  withinCategoryINPerimeter ∧ (preCutoffGovernmentGrant ∨ qualifyingRoadPresentAtCutoff)

def categoryIBNSaleOrCessionBarred (categoryIBN granteeIsState : Prop) : Prop :=
  categoryIBN ∧ ¬ granteeIsState

def categoryIANNonbeneficiaryRightsSubjectToProvincialLaws (yearsIncludingRenewal : Nat)
    (categoryIAN nonbeneficiary : Prop) : Prop :=
  categoryIAN ∧ nonbeneficiary ∧ 5 < yearsIncludingRenewal

def categoryIBNUnseizable (categoryIBN : Prop) : Prop := categoryIBN

def categoryINCommunityPurpose (categoryIN naskapiCommunityPurpose : Prop) : Prop :=
  categoryIN ∧ naskapiCommunityPurpose

def categoryIBNWaterGrantProhibited (corporationGrant coveredWaterOrRight nonmember
    governmentConsent : Prop) : Prop :=
  corporationGrant ∧ coveredWaterOrRight ∧ nonmember ∧ ¬ governmentConsent

def categoryINAreaChangePermitted (tenthsKm2 : Nat)
    (localGovernmentConsent canadianExpropriation unreplacedSection19117Taking
      quebecGovernmentConsent : Prop) : Prop :=
  (tenthsKm2 < categoryINAreaTenthsKm2 →
    localGovernmentConsent ∨ canadianExpropriation ∨ unreplacedSection19117Taking) ∧
  (categoryINAreaTenthsKm2 < tenthsKm2 → quebecGovernmentConsent)

def categoryINOccupationPriorConsultationRequired (regionalOrProvincialProject agreementSignatory
    beneficiary majorityBeneficiaryBody : Prop) : Prop :=
  regionalOrProvincialProject ∧ ¬ (agreementSignatory ∨ beneficiary ∨ majorityBeneficiaryBody)

def communityServicesAllocationRequired (coveredProvider qualifyingCommunityService requiresLot :
    Prop) : Prop :=
  coveredProvider ∧ qualifyingCommunityService ∧ requiresLot

def communityServicesAllocationPriceDollars : Nat := 1

-- Sections 191.16–191.22
def categoryINServitudeExpropriationGate (qualifiedActorWithNecessaryApproval
    necessaryForListedService : Prop) : Prop :=
  qualifiedActorWithNecessaryApproval ∧ necessaryForListedService

def categoryINFullTakingGate (qualifiedActorWithNecessaryApproval listedService
    cannotProvideWithoutFullTaking : Prop) : Prop :=
  qualifiedActorWithNecessaryApproval ∧ listedService ∧ cannotProvideWithoutFullTaking

def categoryINFullTakingRequired (listedService effectivelyWithdrawsBeneficiaryUseAndEnjoyment :
    Prop) : Prop :=
  listedService ∧ effectivelyWithdrawsBeneficiaryUseAndEnjoyment

def expropriationActApplies (takingUnder19116Or19117 incompatibleWithLandRegimeChapter : Prop) :
    Prop :=
  takingUnder19116Or19117 ∧ ¬ incompatibleWithLandRegimeChapter

inductive NaskapiServiceClass
  | infrastructure | localServices | publicUtilities | pipelinesAndEnergyTransmission
  | similarServicesEstablishedByLaw
  deriving DecidableEq

def serviceCompensationGeneralRoute : NaskapiServiceClass → Bool
  | .pipelinesAndEnergyTransmission => false
  | _ => true

def lineOrPipelineReplacementCondition (coveredService landReplaced statutoryBlockException : Prop) :
    Prop :=
  coveredService → landReplaced ∨ statutoryBlockException

def servitudeMoneyCompensationDue (service : NaskapiServiceClass)
    (servitudeUnder19116 : Prop) : Prop :=
  servitudeUnder19116 ∧ serviceCompensationGeneralRoute service = true

def fullTakingOrdinaryCompensationAvailable (service : NaskapiServiceClass)
    (takingUnder19117 moneyOnlyException : Prop) : Prop :=
  takingUnder19117 ∧ serviceCompensationGeneralRoute service = true ∧ ¬ moneyOnlyException

def fullTakingMoneyOnly (takingUnder19117 cartierOrPearceBecomesIAN
    matemaceRelocation quebecSeriousGroundsAgainstReplacement : Prop) : Prop :=
  takingUnder19117 ∧ (cartierOrPearceBecomesIAN ∨
    (matemaceRelocation ∧ quebecSeriousGroundsAgainstReplacement))

end QuebecLaw.JamesBayLandRegime.Provisions181To225

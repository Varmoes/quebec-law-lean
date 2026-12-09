namespace QuebecLaw.PublicationOfRights

section Descriptions

structure MetesAndBoundsDescription where
  boundsGiven : Prop
  measurementsGiven : Prop

inductive AlternativeSurveyReference where
  | originalSurvey | geographicCoordinates | planeRectangularCoordinates

/-- The permitted metes-and-bounds and uncadastral alternative routes. -/
def article3036_descriptionRequirements
    (surveyed permittedInSurveyedTerritory locatesRelativePosition
      statesNoFile identifiesImmovable describesLotParts individuallyDescribesParts : Prop)
    (bounds : MetesAndBoundsDescription) (alternative : Option AlternativeSurveyReference) : Prop :=
  ((¬ surveyed ∨ permittedInSurveyedTerritory) ∧ bounds.boundsGiven ∧ bounds.measurementsGiven ∧
    locatesRelativePosition ∧ statesNoFile) ∨
  (¬ surveyed ∧ locatesRelativePosition ∧ statesNoFile ∧ identifiesImmovable ∧
    match alternative with
    | none => False
    | some .originalSurvey => describesLotParts → individuallyDescribesParts
    | some .geographicCoordinates | some .planeRectangularCoordinates => True)

def article3037_eachPartDescription
    (consistsOfPartsOfSeveralLots : Prop) (Part : Type) (description : Part → MetesAndBoundsDescription) :
    Prop :=
  consistsOfPartsOfSeveralLots →
    ∀ part, (description part).boundsGiven ∧ (description part).measurementsGiven

def article3037_descriptionMethodBarred (byRemainder orOnlyAdjoiningOwnerNames : Prop) : Prop :=
  byRemainder ∨ orOnlyAdjoiningOwnerNames

inductive StatutoryNetworkKind where
  | railway | cableCommunications | waterDistribution | gasDistribution
  | powerLines | petroleumPipelines | sewageConduits

structure NetworkDescription where
  kind : StatutoryNetworkKind
  natureIndicated : Prop
  immatriculated : Prop
  cadastralNumberGiven : Prop
  landFileOpened : Prop
  traversedCadastresDescribed : Prop
  unsurveyedTerritory : Prop
  descriptionIdentifiesNetwork : Prop

def article3038_networkDescriptionRequirements (network : NetworkDescription) : Prop :=
  network.natureIndicated ∧
  (network.immatriculated → network.cadastralNumberGiven) ∧
  (¬ network.immatriculated → ¬ network.landFileOpened →
    network.traversedCadastresDescribed ∨
      (network.unsurveyedTerritory ∧ network.descriptionIdentifiesNetwork))

def article3038_fileOpeningDescriptionRequired (network : NetworkDescription)
    (servedCadastresOrTerritoryDescribed : Prop) : Prop :=
  ¬ network.immatriculated → servedCadastresOrTerritoryDescribed

def article3039_documentDescriptionSufficient (numberGiven natureGiven : Prop) : Prop :=
  numberGiven ∧ natureGiven

def article3039_numberAssignmentRequirements (underlyingImmovablesDescribed : Prop) : Prop :=
  underlyingImmovablesDescribed

def article3040_unimmatriculatedDescriptionRequired
    (siteFileOpened natureMentioned placeDescribed : Prop) : Prop :=
  ¬ siteFileOpened → natureMentioned ∧ placeDescribed

def article3040_fileOpeningDescriptionRequired (allUnderlyingFileNumbersIncluded : Prop) : Prop :=
  allUnderlyingFileNumbersIncluded

inductive CorrespondenceRegister where
  | indexOfImmovables | networkAndUnsurveyedImmovablesRegister

def article3040_thirdPartyOpposabilityTimingSatisfied
    (entered : CorrespondenceRegister → Option Nat) (time : Nat) : Prop :=
  ∃ register entryTime, entered register = some entryTime ∧ entryTime ≤ time

def article3041_verticalCoOwnershipImmatriculationTimingSatisfied
    (constructionAllowsMeasurementAndDeterminationOfLimits : Prop) : Prop :=
  constructionAllowsMeasurementAndDeterminationOfLimits

end Descriptions

section Amendments

structure CadastralPlanApproval where
  signedByRequiredApprover : Prop
  receivedEnMinuteBySurveyor : Prop
  refersToPlanMinute : Prop

def CadastralPlanApproval.hasRequiredForm (approval : CadastralPlanApproval) : Prop :=
  approval.signedByRequiredApprover ∧ approval.receivedEnMinuteBySurveyor ∧ approval.refersToPlanMinute

def article3042_planSubmissionRequired
    (surveyed authorizedExpropriator authorizedMunicipalPublicUtilityAppropriation
      submittedToMinister coversRequiredPartAndRemainder : Prop) (approval : CadastralPlanApproval) :
    Prop :=
  surveyed → authorizedExpropriator ∨ authorizedMunicipalPublicUtilityAppropriation →
    submittedToMinister ∧ coversRequiredPartAndRemainder ∧ approval.hasRequiredForm

def article3042_renumberingNoticeRequired (expropriationPlanRenumbers : Prop)
    (Person : Type) (addressRegistered notifiedOfDeposit : Person → Prop) : Prop :=
  expropriationPlanRenumbers → ∀ person, addressRegistered person → notifiedOfDeposit person

/-- Renumbering under the expropriation route does not require these consents. -/
def article3042_expropriationRenumberingConsentRequired : Prop := False

def article3042_transferOrCessionRegistrationBarred
    (coveredTransferOrCession planInForce : Prop) : Prop :=
  coveredTransferOrCession ∧ ¬ planInForce

def article3043_ownerMaySubmitAmendment (ownsLot acquiredOwnershipWithoutAgreement : Prop)
    (approval : CadastralPlanApproval) : Prop :=
  (ownsLot ∨ acquiredOwnershipWithoutAgreement) ∧ approval.hasRequiredForm

inductive OwnerLotNumberingRequest where
  | assign | strike | replace | newNumber

def article3043_ownerMayRequestNumbering (ownsLot : Prop) (_request : OwnerLotNumberingRequest) :
    Prop :=
  ownsLot

def article3043_acceptanceSubstitutesForOtherApprovals
    (ministerAcceptsAmendmentPlan acquiredOwnershipWithoutAgreement : Prop) : Prop :=
  ministerAcceptsAmendmentPlan ∧ acquiredOwnershipWithoutAgreement

inductive MinisterialCadastreCorrection where
  | correctPlan | changeNumber | supplyOmittedNumber | strikeNumber | replaceNumber

def article3043_ministerMayCorrect (errorExists : Prop) (_correction : MinisterialCadastreCorrection) :
    Prop :=
  errorExists

def article3043_correctionNoticeRequired (ministerCorrects : Prop) (Person : Type)
    (registeredOwner addressRegistered notified : Person → Prop)
    (includesReasons oldExtractAttached newExtractAttached : Prop) : Prop :=
  ministerCorrects →
    (∀ person, registeredOwner person ∨ addressRegistered person → notified person) ∧
    includesReasons ∧ oldExtractAttached ∧ newExtractAttached

def article3043_parcellingRequiresSimultaneousImmatriculation
    (parcelsLot resultingPartsImmatriculatedSimultaneously : Prop) : Prop :=
  parcelsLot → resultingPartsImmatriculatedSimultaneously

def article3044_ownerRenumberingConsentsRequired (ownerAmendmentRenumbers : Prop)
    (Person : Type) (hypothecaryCreditor familyResidenceBeneficiary consentWithNotarialMinute
      consentPublished : Person → Prop) : Prop :=
  ownerAmendmentRenumbers → ∀ person, hypothecaryCreditor person ∨ familyResidenceBeneficiary person →
    consentWithNotarialMinute person ∧ consentPublished person

def article3045_registrarRecordsUnchangedNumberAmendment
    (amendmentLeavesNumberUnchanged natureRecordedUnderLotNumber : Prop) : Prop :=
  amendmentLeavesNumberUnchanged → natureRecordedUnderLotNumber

def article3045_registrarEstablishesRenumberingCorrespondence
    (opensRenumberedFile correspondenceApplicable correspondsAccordingToPlan : Prop) : Prop :=
  opensRenumberedFile → correspondenceApplicable → correspondsAccordingToPlan

def article3054_partLotRegistrationBarred
    (acquisitionOfPartEvidenced cadastralAmendmentAssignsSeparatePartAndRemainderNumbers
      amalgamatedWithContiguousLot cadastralAmendmentAssignsSeparateAmalgamationAndParcellingNumbers :
      Prop) : Prop :=
  acquisitionOfPartEvidenced ∧ ¬ (cadastralAmendmentAssignsSeparatePartAndRemainderNumbers ∨
    (amalgamatedWithContiguousLot ∧ cadastralAmendmentAssignsSeparateAmalgamationAndParcellingNumbers))

end Amendments

end QuebecLaw.PublicationOfRights

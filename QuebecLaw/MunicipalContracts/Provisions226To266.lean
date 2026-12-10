namespace QuebecLaw.MunicipalContracts.Provisions226To266

/-- The two editions express the threshold comparison in opposite grammatical polarities.
This predicate uses the French edition's positive comparison direction. -/
def AtOrAboveReplacementThreshold256 (listedDestination : Prop)
    (expenditureCents section29ThresholdCents : Nat) : Prop :=
  listedDestination ∧ section29ThresholdCents ≤ expenditureCents

def PriorLegislationContinues257 (coveredPriorAct
    mandatoryPublicCallAdvertisedInNewspaperBeforeCutoff
    mandatoryWrittenInvitationsSentBeforeCutoff
    contractConcludedUnderCoveredActBeforeCutoff : Prop) : Prop :=
  coveredPriorAct ∧
    (mandatoryPublicCallAdvertisedInNewspaperBeforeCutoff ∨
      mandatoryWrittenInvitationsSentBeforeCutoff ∨ contractConcludedUnderCoveredActBeforeCutoff)

def March24VersionApplies258 (listedProvision mandatoryPublicCallAdvertisedInNewspaper
    mandatoryWrittenInvitationsSent : Prop) (eventDateYYYYMMDD : Nat) : Prop :=
  listedProvision ∧ (mandatoryPublicCallAdvertisedInNewspaper ∨ mandatoryWrittenInvitationsSent) ∧
    eventDateYYYYMMDD < 20250325

def PriorDesignationDeemed259 (designatedByMinisterUnderFormer573_3_5_1_5
    beforeSection259Commencement : Prop) : Prop :=
  designatedByMinisterUnderFormer573_3_5_1_5 ∧ beforeSection259Commencement

inductive InterimThresholdDestination260 where
  | listedCharterOrOrder
  | municipalCode124Paragraph2

def InterimThreshold260 (destination : InterimThresholdDestination260)
    (beforeSection29Commencement : Bool) (section573Threshold article935Threshold : Nat) :
    Option Nat :=
  if beforeSection29Commencement then
    match destination with
    | .listedCharterOrOrder => some section573Threshold
    | .municipalCode124Paragraph2 => some article935Threshold
  else none

def EarlierMinisterialOrderContinues261 (namedMinisterialOrder
    supersededByRegulationUnderSection33_1_5 : Prop) : Prop :=
  namedMinisterialOrder ∧ ¬ supersededByRegulationUnderSection33_1_5

def CompetitionAwardAuthorization262 (firstSection79RegulationInForce
    awardToWinnerOfCoveredCompetitionHeldByMunicipalBody
    ministerAuthorizesAndConditionsSatisfied : Prop) : Prop :=
  ¬ firstSection79RegulationInForce ∧ awardToWinnerOfCoveredCompetitionHeldByMunicipalBody ∧
    ministerAuthorizesAndConditionsSatisfied

def ExistingRegulationContinues263 (chapterC19Regulation3Or5 compatibleWithAct
    repealedOrReplacedByRegulationUnderAct : Prop) : Prop :=
  chapterC19Regulation3Or5 ∧ compatibleWithAct ∧ ¬ repealedOrReplacedByRegulationUnderAct

def ReferenceRedirected264 (referenceInOtherInstrument provisionRepealedByAct
    correspondingProvisionIdentified contextIndicatesDifferentMeaning : Prop) : Prop :=
  referenceInOtherInstrument ∧ provisionRepealedByAct ∧ correspondingProvisionIdentified ∧
    ¬ contextIndicatesDifferentMeaning

def ActTakesPrecedence265 (incompatibleGeneralOrSpecialActProvision
    inForceAtSection11Commencement : Prop) : Prop :=
  incompatibleGeneralOrSpecialActProvision ∧ inForceAtSection11Commencement

inductive ResponsibleMinister266 where
  | municipalAffairs
  | justice
  deriving DecidableEq

def Administration266 (sectionNumber : Nat) (isFirstParagraph : Bool) : ResponsibleMinister266 :=
  if sectionNumber == 137 || (sectionNumber == 112 && isFirstParagraph) then .justice
  else .municipalAffairs

end QuebecLaw.MunicipalContracts.Provisions226To266

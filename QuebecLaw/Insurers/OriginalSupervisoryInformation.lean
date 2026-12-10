namespace QuebecLaw.Insurers.OriginalSupervisoryInformation

def commencementDate : Nat := 20200611

def originalVersionApplies (date : Nat) (verifiedVersionGoverns : Prop) : Prop :=
  commencementDate ≤ date ∧ verifiedVersionGoverns

inductive SupervisoryInformation where
  | riskProfileRating | interventionStageRating | authorityInstrumentOrReport
  | federationReportUnder442 | requestedReportOrSelfAssessment | relatedCorrespondence
  deriving DecidableEq

structure ClassificationFacts where
  heldByAuthorizedInsurerInRelationToAuthoritySupervision : Prop
  category : SupervisoryInformation
  ratingAssignedAndEstablishedByQualifyingSource : Prop
  interventionRatingAssignedUnderAuthorityFramework : Prop
  authorityInstrumentRelatesToInsurerOrFederation : Prop
  federationProducedReportUnder442 : Prop
  reportProducedInRequiredSupervisoryContext : Prop
  correspondenceHasRequiredPartiesAndSubject : Prop

def listedInformationConfidential (facts : ClassificationFacts) : Prop :=
  facts.heldByAuthorizedInsurerInRelationToAuthoritySupervision ∧
    match facts.category with
    | .riskProfileRating => facts.ratingAssignedAndEstablishedByQualifyingSource
    | .interventionStageRating => facts.interventionRatingAssignedUnderAuthorityFramework
    | .authorityInstrumentOrReport => facts.authorityInstrumentRelatesToInsurerOrFederation
    | .federationReportUnder442 => facts.federationProducedReportUnder442
    | .requestedReportOrSelfAssessment => facts.reportProducedInRequiredSupervisoryContext
    | .relatedCorrespondence => facts.correspondenceHasRequiredPartiesAndSubject

def privilegedInformationConfidential (coveredSecrecyPrivilegeOrRestriction
    protectedInFavourOfInsurerOrFederation communicatedToListedRecipient : Prop) : Prop :=
  coveredSecrecyPrivilegeOrRestriction ∧ protectedInFavourOfInsurerOrFederation ∧
    communicatedToListedRecipient

def supervisoryInformationMayBeUsedAsEvidence (concernedAuthorizedInsurer informationUnderSectionOne
    proceedingsUnder179ParagraphTwo disclosureRestrictionOrder inCameraOrder : Prop) : Prop :=
  concernedAuthorizedInsurer ∧ informationUnderSectionOne ∧ proceedingsUnder179ParagraphTwo ∧
    (disclosureRestrictionOrder ∨ inCameraOrder)

end QuebecLaw.Insurers.OriginalSupervisoryInformation

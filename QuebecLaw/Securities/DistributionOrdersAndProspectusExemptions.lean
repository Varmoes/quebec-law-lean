namespace QuebecLaw.Securities.DistributionOrdersAndProspectusExemptions

def authorityDeterminationRequired37 (distributionStatusDoubtful : Bool) : Bool :=
  distributionStatusDoubtful

def statutoryAppealAvailable37 : Bool := false

def ceaseDistributionOrderAvailable38 (caseUnderSection15 publicInterestJustifies : Bool) : Bool :=
  caseUnderSection15 || publicInterestJustifies

def orderCommunicationRequirementAvailable39 (orderMadeUnderSection38 : Bool) : Bool :=
  orderMadeUnderSection38

def orderCommunicationSufficient39 (contentCommunicatedToAllProspectusRecipients
    authorityConditionsMet : Bool) : Bool :=
  contentCommunicatedToAllProspectusRecipients && authorityConditionsMet

def issuerInformationOrderAvailable40 (thirdPartyProposesDistributionOfIssuerSecurities
    documentsAndInformationNecessaryForProspectusOrSubstitute : Bool) : Bool :=
  thirdPartyProposesDistributionOfIssuerSecurities &&
    documentsAndInformationNecessaryForProspectusOrSubstitute

inductive CoveredDocument40_1 where
  | prospectus
  | authorizedProspectusSubstitute
  | prescribedOfferingMemorandum
  | prescribedRiskAcknowledgment
  | coveredBidOrBidCircular
  | requiredIncorporatedDocument
  | other
  deriving DecidableEq

inductive DocumentLanguage where
  | frenchOnly
  | frenchAndEnglish
  | other

def languageRequirementSatisfied40_1 (document : CoveredDocument40_1)
    (language : DocumentLanguage) : Bool :=
  document == .other || match language with
  | .frenchOnly | .frenchAndEnglish => true
  | .other => false

inductive PublicDebtIssuerOrGuarantor where
  | municipalMetropolitanOrListedSchoolBody
  | transitAuthorityEstablishedUnderQuebecAct
  | listedHealthInstitutionOrBoard
  | quebecUniversity
  | generalAndVocationalCollege
  | fabriqueUnderFabriquesAct
  | intermunicipalManagementBoard
  | other
  deriving DecidableEq

structure PublicDebtConditions42 where
  mayLevyTaxOnCanadianLandedProperty : Bool
  debtMayBeIssuedOnlyUnderCanadianPublicSupervision : Bool
  nationalAssemblyAppropriatesRepaymentAndInterestAnnually : Bool

def supplementalConditionMet42 (f : PublicDebtConditions42) : Bool :=
  f.mayLevyTaxOnCanadianLandedProperty || f.debtMayBeIssuedOnlyUnderCanadianPublicSupervision ||
    f.nationalAssemblyAppropriatesRepaymentAndInterestAnnually

def publicDebtExempt41 (debtSecurity guaranteedByListedGovernment : Bool)
    (issuerOrGuarantor : PublicDebtIssuerOrGuarantor) (conditions : PublicDebtConditions42) : Bool :=
  debtSecurity &&
    (guaranteedByListedGovernment || (issuerOrGuarantor != .other && supplementalConditionMet42 conditions))

def accreditedInvestorExempt43 (distributionToInvestorAccreditedByRegulation
    regulatoryDistributionConditionsMet : Bool) : Bool :=
  distributionToInvestorAccreditedByRegulation && regulatoryDistributionConditionsMet

end QuebecLaw.Securities.DistributionOrdersAndProspectusExemptions

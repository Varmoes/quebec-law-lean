namespace QuebecLaw.AccessAndPrivacy.IntergovernmentalAndEconomicRecords

inductive GovernmentHolder where
  | government
  | department
  | lieutenantGovernor
  | executiveCouncil
  | treasuryBoard
  | other
  deriving DecidableEq

inductive InformationOrigin where
  | nonQuebecGovernment
  | agencyOfNonQuebecGovernment
  | internationalOrganization
  | other
  deriving DecidableEq

/-- Section 18 adds a discretionary ground tied to the holder and source. -/
def mayRefuseRelease18 (holder : GovernmentHolder) (origin : InformationOrigin) : Bool :=
  holder != .other && origin != .other

def mayRefuseRelease19 (publicBody likelyHarmToQuebecRelationsWithAnotherGovernmentOrInternationalOrg :
    Bool) : Bool :=
  publicBody && likelyHarmToQuebecRelationsWithAnotherGovernmentOrInternationalOrg

def mayRefuseRelease20 (publicBody negotiationsOngoing otherPartyPublicBody
    subjectWithinBothBodiesCompetence likelyToHamperNegotiations : Bool) : Bool :=
  publicBody && negotiationsOngoing && otherPartyPublicBody &&
    subjectWithinBothBodiesCompetence && likelyToHamperNegotiations

inductive EconomicMatter where
  | borrowing
  | proposedBorrowing
  | transactionConcerningPropertyServicesOrWorks
  | proposedTransactionConcerningPropertyServicesOrWorks
  | proposedTariff
  | proposedTaxOrDue
  | proposedAmendmentToTaxOrDue
  | other
  deriving DecidableEq

structure DisclosureHarm21 where
  likelyUndueBenefitToPerson : Bool
  likelySeriousHarmToPerson : Bool
  likelySeriousHarmToPublicBodyEconomicInterests : Bool
  likelySeriousHarmToConstituencyEconomicInterests : Bool

/-- Section 21 permits either withholding the information or refusing to confirm its existence. -/
def mayRefuseReleaseOrConfirmation21 (publicBody disclosureWouldRevealMatter : Bool)
    (matter : EconomicMatter) (harm : DisclosureHarm21) : Bool :=
  publicBody && disclosureWouldRevealMatter && matter != .other &&
    (harm.likelyUndueBenefitToPerson || harm.likelySeriousHarmToPerson ||
      harm.likelySeriousHarmToPublicBodyEconomicInterests ||
      harm.likelySeriousHarmToConstituencyEconomicInterests)

inductive OwnedInformationKind where
  | industrialSecret
  | otherIndustrial
  | financial
  | commercial
  | scientific
  | technical
  | other

structure DisclosureEffects22 where
  likelyHamperContractNegotiations : Bool
  likelyLossForBody : Bool
  likelyConsiderableBenefitToAnotherPerson : Bool
  likelySubstantiallyReduceCompetitiveness : Bool
  likelyRevealBorrowingInvestmentDebtOrFundProposalOrStrategy : Bool

def mayRefuseRelease22 (publicBody ownsInformation industrialCommercialOrFinancialManagementPurpose :
    Bool) (kind : OwnedInformationKind) (effects : DisclosureEffects22) : Bool :=
  publicBody && ownsInformation &&
    match kind with
    | .industrialSecret => true
    | .other => false
    | _ =>
      effects.likelyHamperContractNegotiations || effects.likelyLossForBody ||
        effects.likelyConsiderableBenefitToAnotherPerson ||
        (industrialCommercialOrFinancialManagementPurpose &&
          (effects.likelySubstantiallyReduceCompetitiveness ||
            effects.likelyRevealBorrowingInvestmentDebtOrFundProposalOrStrategy))

end QuebecLaw.AccessAndPrivacy.IntergovernmentalAndEconomicRecords

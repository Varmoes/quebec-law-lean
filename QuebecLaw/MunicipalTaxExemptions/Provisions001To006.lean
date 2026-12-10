namespace QuebecLaw.MunicipalTaxExemptions.Provisions001To006

/-- An ordered YYYYMMDD date key and independent verification of the applicable
historical edition are required. Post-repeal savings are outside this model. -/
def historicallyApplicable (dateKey : Nat) (applicableEditionVerified : Prop) : Prop :=
  dateKey < 19791221 ∧ applicableEditionVerified

/-- E-20, s. 1. Prohibition for qualifying wholesale operations. -/
def wholesaleTaxOrLicenceProhibited (dateKey : Nat)
    (editionVerified noLocalPlaceOfBusiness exclusivelyOrdinaryBusinessTransactions : Prop) : Prop :=
  historicallyApplicable dateKey editionVerified ∧
    noLocalPlaceOfBusiness ∧ exclusivelyOrdinaryBusinessTransactions

/-- E-20, s. 2. Prohibition for agents or representatives of covered entities. -/
def insuranceAgentTaxProhibited (dateKey : Nat)
    (editionVerified agentOrRepresentative insurerOrMutualBenefitAssociation : Prop) : Prop :=
  historicallyApplicable dateKey editionVerified ∧
    agentOrRepresentative ∧ insurerOrMutualBenefitAssociation

/-- The two source editions phrase the qualification in s. 3 differently. -/
inductive SourceEdition where
  | french
  | english

/-- E-20, s. 3. Edition-specific reading of the exemption's entity qualifications. -/
def associationLicenceOrBusinessTaxProhibited (dateKey : Nat) (edition : SourceEdition)
    (editionVerified taxedAsSuch mutualBenefitAssociation charitableAssociation
      superintendentPermit registrationUnderInsuranceAct : Prop) : Prop :=
  historicallyApplicable dateKey editionVerified ∧ taxedAsSuch ∧
    match edition with
    | .french => (mutualBenefitAssociation ∧ superintendentPermit) ∨ charitableAssociation
    | .english => (mutualBenefitAssociation ∨ charitableAssociation) ∧ registrationUnderInsuranceAct

/-- E-20, s. 4. Prohibition where nonresidence or nondomicile is the sole reason. -/
def workerNonresidenceLevyProhibited (dateKey population : Nat)
    (editionVerified workingInTerritory solelyNonresidentOrNondomiciled : Prop) : Prop :=
  historicallyApplicable dateKey editionVerified ∧ 5000 ≤ population ∧
    workingInTerritory ∧ solelyNonresidentOrNondomiciled

/-- E-20, s. 5(1). Both per-establishment ceilings, in annual cents. -/
def similarEstablishmentsRateWithinCaps (dateKey : Nat)
    (editionVerified operatesMultipleSimilarLocalEstablishments : Prop)
    (annualBaseCents annualProposedCents : Nat) : Prop :=
  historicallyApplicable dateKey editionVerified ∧ operatesMultipleSimilarLocalEstablishments ∧
    2 * annualProposedCents ≤ 3 * annualBaseCents ∧ annualProposedCents ≤ annualBaseCents + 10000

/-- E-20, s. 5(2). Both per-establishment ceilings, in annual cents. -/
def outsidePrincipalPlaceRateWithinCaps (dateKey : Nat)
    (editionVerified principalPlaceOutsideMunicipality operatesLocalEstablishment : Prop)
    (annualBaseCents annualProposedCents : Nat) : Prop :=
  historicallyApplicable dateKey editionVerified ∧
    principalPlaceOutsideMunicipality ∧ operatesLocalEstablishment ∧
    annualProposedCents ≤ 2 * annualBaseCents ∧ annualProposedCents ≤ annualBaseCents + 20000

/-- E-20, s. 6. Conditions for a discretionary cancellation order. -/
def paperEnterpriseExemptionCancellationAvailable (dateKey : Nat)
    (editionVerified coveredPaperEnterprise enjoysExemptionOrCommutation
      governmentFindsPrejudiceToQuebecAndForestConservation : Prop) : Prop :=
  historicallyApplicable dateKey editionVerified ∧ coveredPaperEnterprise ∧
    enjoysExemptionOrCommutation ∧ governmentFindsPrejudiceToQuebecAndForestConservation

end QuebecLaw.MunicipalTaxExemptions.Provisions001To006

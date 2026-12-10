namespace QuebecLaw.MunicipalHospitalTaxes.Provisions001To007

/-- The instrument-level archive identifies repeal effective 21 December 1979. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 19791221

/-- M-41, s. 1. -/
def coveredPublicCentreDefinition
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (publicEstablishmentWithinS5 hospitalOrReceptionCentre : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (publicEstablishmentWithinS5 ∧ hospitalOrReceptionCentre)

/-- M-41, s. 2. -/
def hospitalBedLevyBaseCents (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (beds amountCents : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (amountCents = 4500 * beds)

/-- M-41, s. 3. -/
def receptionBedLevyBaseCents (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (beds amountCents : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (amountCents = 2500 * beds)

/-- M-41, s. 4. -/
def centreLevyWithinRevenueCap (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (levyCents eligibleRevenueCents : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (10 * levyCents ≤ eligibleRevenueCents)

/-- M-41, s. 5. -/
def levyUsesMinisterialCentreAndBedInformation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (centreIdentifiedByMinister bedCountFromMinister : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (centreIdentifiedByMinister ∧ bedCountFromMinister)

/-- M-41, s. 6. -/
def levyAssimilatedForCollection (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (leviedUnderAct forCollectionPurposes : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (leviedUnderAct ∧ forCollectionPurposes)

/-- M-41, s. 7. -/
def statutoryPriorityOverInconsistentRule
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (inconsistentRule governsMunicipalityOrHospitalOrReceptionCentre : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (inconsistentRule ∧ governsMunicipalityOrHospitalOrReceptionCentre)

end QuebecLaw.MunicipalHospitalTaxes.Provisions001To007

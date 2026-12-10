namespace QuebecLaw.MunicipalContracts.InvitationAndDirectAwards2026

inductive AwardProcedure where
  | writtenInvitation
  | mutualAgreement
  deriving DecidableEq, Repr

/-- §1. The regulation applies to classified municipal bodies and derogates
from the rules in Act §§29–30. -/
def treatedAsLocalMunicipalityForAgreement (municipalBody outsideAgreement : Prop) : Prop :=
  municipalBody ∧ outsideAgreement

/-- §2. The contract is classified against the Gazette's incorporated
Canada-European Union Agreement reference. -/
def servicesContractCoveredByCanadaEuropeanUnionAgreement
    (servicesContract coveredUnderReferencedInstrument : Prop) : Prop :=
  servicesContract ∧ coveredUnderReferencedInstrument

/-- §3. Either procedure may be used for a covered supply contract under
one of these two routes. -/
def supplyContractAlternativeProcedure
    (nonprofit belowCanadaEuropeanUnionThreshold culturalSector : Prop) : Prop :=
  (nonprofit ∧ belowCanadaEuropeanUnionThreshold) ∨ culturalSector

/-- §4. Construction or service contracts under the infrastructure or
railway route require fair market value. -/
def infrastructureContractAlternativeProcedure
    (installationWork eligibleOwnerOrUtility railwayRightOfWayWork eligibleRailwayOwnerOrOperator
      fairMarketPrice : Prop) : Prop :=
  ((installationWork ∧ eligibleOwnerOrUtility) ∨
    (railwayRightOfWayWork ∧ eligibleRailwayOwnerOrOperator)) ∧ fairMarketPrice

/-- §5. The enumerated service-contract grounds. The public-transit
ground applies only to the classified insurance contract and awarding body. -/
structure ServiceContractGrounds where
  nonprofit : Prop
  coveredByCanadaEuropeanUnionAgreement : Prop
  belowCanadaEuropeanUnionThreshold : Prop
  designatedSolidarityCooperativeWithRequiredArticles : Prop
  culturalSector : Prop
  publicityOrPromotionalMediaSpace : Prop
  bulkTruckingThroughAuthorizedBroker : Prop
  financialServiceOtherThanInsurance : Prop
  professionalServiceNecessaryForProceeding : Prop
  reservedHealthOrSocialService : Prop
  insuranceContractAwardedBySpecifiedTransitBody : Prop

def serviceContractAlternativeProcedure (facts : ServiceContractGrounds) : Prop :=
  (facts.nonprofit ∧
    (¬ facts.coveredByCanadaEuropeanUnionAgreement ∨ facts.belowCanadaEuropeanUnionThreshold)) ∨
  facts.designatedSolidarityCooperativeWithRequiredArticles ∨
  facts.culturalSector ∨ facts.publicityOrPromotionalMediaSpace ∨
  facts.bulkTruckingThroughAuthorizedBroker ∨ facts.financialServiceOtherThanInsurance ∨
  facts.professionalServiceNecessaryForProceeding ∨ facts.reservedHealthOrSocialService ∨
  facts.insuranceContractAwardedBySpecifiedTransitBody

/-- §6. Direct award of covered supply or cloud services under a classified
framework agreement. The term is represented in months including renewals. -/
def frameworkMutualAgreementAvailable
    (enterprisePartyToFramework objectCovered mostAdvantageousTender frameworkCriteriaMet : Prop)
    (monthsIncludingRenewals : Nat) : Prop :=
  enterprisePartyToFramework ∧ objectCovered ∧ monthsIncludingRenewals ≤ 36 ∧
    mostAdvantageousTender ∧ frameworkCriteriaMet

/-- §7. Procedure for professional services reserved to advocates or notaries. -/
def reservedLegalServicesProcedure (expenditureDollars section29Threshold : Nat) : AwardProcedure :=
  if section29Threshold ≤ expenditureDollars then .writtenInvitation else .mutualAgreement

/-- §8. Direct award to the original plans and specifications provider. -/
def plansAndSpecificationsMutualAgreementAvailable
    (sameEnterprise preparedPlansUnderOpenOrInvitedContract adaptationOrModification
      supervisionOfRelatedWork extensionOfWorkDuration : Prop) : Prop :=
  sameEnterprise ∧ preparedPlansUnderOpenOrInvitedContract ∧
    (adaptationOrModification ∨ supervisionOfRelatedWork ∨ extensionOfWorkDuration)

/-- §9. Direct award to an eligible solidarity cooperative for a covered
procurement amount. The articles condition is classified separately. -/
def solidarityCooperativeMutualAgreementAvailable
    (supplyOrServiceContract cooperativeWithRequiredArticles : Prop)
    (expenditureDollars section29Threshold : Nat) : Prop :=
  supplyOrServiceContract ∧ cooperativeWithRequiredArticles ∧
    expenditureDollars < section29Threshold

/-- §10. The two ministerial orders revoked by the regulation, as date triples. -/
def formerMinisterialOrderDates : List (Nat × Nat × Nat) :=
  [(1999, 12, 10), (2004, 9, 1)]

/-- §11. Statutory commencement date as year, month and day. -/
def commencementDate : Nat × Nat × Nat := (2026, 4, 1)

end QuebecLaw.MunicipalContracts.InvitationAndDirectAwards2026

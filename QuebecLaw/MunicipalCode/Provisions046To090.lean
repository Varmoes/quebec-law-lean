namespace QuebecLaw.MunicipalCode.Provisions046To090

/-- C-27.1 art. 14.12. General implementation power. -/
def stateLandAgreementImplementationPower (agreementUnder1411 necessaryForAgreement : Prop) : Prop :=
  agreementUnder1411 ∧ necessaryForAgreement

/-- C-27.1 art. 14.12.1. Territorial and agreement gates to institute proceedings. -/
def municipalStateLandPenalProceedingAuthorized
    (agreementUnder1411 proceedingWithinAgreement offenceInMunicipalTerritory
    provisionCoveredByAgreement : Prop) : Prop :=
  agreementUnder1411 ∧ proceedingWithinAgreement ∧ offenceInMunicipalTerritory ∧ provisionCoveredByAgreement

/-- C-27.1 art. 14.12.2. Agreement bounds listed ministerial powers. -/
def ministerialLandPowerDelegated
    (agreementAuthorizes powerUnderStateLands60Through66 powerUnderForestAct68 : Prop) : Prop :=
  agreementAuthorizes ∧ (powerUnderStateLands60Through66 ∨ powerUnderForestAct68)

/-- C-27.1 art. 14.13. Includes qualifying property on the land for articles 14.11–14.16.. -/
def stateLandIncludesAttachedProperty
    (buildingImprovementOrMovable locatedOnLand partOfStateDomain : Prop) : Prop :=
  buildingImprovementOrMovable ∧ locatedOnLand ∧ partOfStateDomain

/-- C-27.1 art. 14.14. Protected acquisition and modes of appropriation. -/
def appropriationBarForMunicipalStateLand
    (acquiredFromState municipalityStillOwns occupationPrescriptionOrAccession : Prop) : Prop :=
  acquiredFromState ∧ municipalityStillOwns ∧ occupationPrescriptionOrAccession

/-- C-27.1 art. 14.15. Agreement and market-value rule for alienation. -/
def acquiredStateLandSalePriceComplies
    (agreementAllowsSale agreementAltersPricing priceAtMarketValue : Prop) : Prop :=
  agreementAllowsSale ∧ (agreementAltersPricing ∨ priceAtMarketValue)

/-- C-27.1 art. 14.16. Eligible deduction and forest management exclusion. -/
def stateLandFundDeductionAllowed (qualifyingCost expenditureOnForestManagement : Prop) : Prop :=
  qualifyingCost ∧ ¬ expenditureOnForestManagement

/-- C-27.1 art. 14.16.1. Unconditional or conditional occupation rules. -/
def publicDomainOccupationPermitted
    (purposeAuthorizedUnconditionally purposeConditionallyEligible conditionsMet
    authorizedInRequiredForm : Prop) : Prop :=
  purposeAuthorizedUnconditionally ∨ (purposeConditionallyEligible ∧ conditionsMet ∧
    authorizedInRequiredForm)

/-- C-27.1 art. 14.16.2. Removal trigger. -/
def publicDomainRemovalRequired
    (bylawInForce structureOrInstallationInPublicDomain inAccordanceWithAuthorization : Prop) : Prop
    :=
  bylawInForce ∧ structureOrInstallationInPublicDomain ∧ ¬ inAccordanceWithAuthorization

/-- C-27.1 art. 14.16.3. Occupation-based liability. -/
def authorizedOccupantLiable (occupiesUnderBylawAuthorization harmFromOccupation : Prop) : Prop :=
  occupiesUnderBylawAuthorization ∧ harmFromOccupation

/-- C-27.1 art. 14.16.4. Legal hypothec secures the charge on the benefited immovable. -/
def occupationChargeSecured
    (amountPayableUnder14161Para1Subpara2 immovableBenefitedByOccupation : Prop) : Prop :=
  amountPayableUnder14161Para1Subpara2 ∧ immovableBenefitedByOccupation

/-- C-27.1 art. 14.18. Conditions for subdelegation. -/
def municipalSubdelegationAllowed
    (jurisdictionDelegated originalDelegatorAuthorized conditionsMet eligibleRecipient : Prop) :
    Prop :=
  jurisdictionDelegated ∧ originalDelegatorAuthorized ∧ conditionsMet ∧ eligibleRecipient

/-- C-27.1 art. 15. Oath receiver and special location rule for municipal officials. -/
def codeOathReceiverAuthorized
    (listedReceiver withinTerritorialJurisdiction councilMemberOrClerkTreasurer
    localityContainsCouncilHallOrOffice : Prop) : Prop :=
  (listedReceiver ∧ withinTerritorialJurisdiction) ∨ (councilMemberOrClerkTreasurer ∧
    localityContainsCouncilHallOrOffice)

/-- C-27.1 art. 16. Duty to administer and deliver certificate without charge.. -/
def oathAdministrationDutyTriggered (authorizedReceiver calledToAdminister : Prop) : Prop :=
  authorizedReceiver ∧ calledToAdminister

/-- C-27.1 art. 17. Permission to give sworn deposition or information for municipality.. -/
def municipalSwornDepositionAuthorized
    (municipalCouncilMemberOrOfficer councilResolutionAuthorizes : Prop) : Prop :=
  municipalCouncilMemberOrOfficer ∧ councilResolutionAuthorizes

/-- C-27.1 art. 18. Default fine trigger and range. -/
def municipalDefaultFineApplies
    (failureToPerformRequiredAct reasonableCause otherwiseProvided : Prop) : Prop :=
  failureToPerformRequiredAct ∧ ¬ reasonableCause ∧ ¬ otherwiseProvided

/-- C-27.1 art. 19. Gate to the specified civil recourse. -/
def attorneyGeneralDisqualificationRecourse
    (eligibleMunicipalOrSupramunicipalOfficeholderOrEmployee disqualified : Prop) : Prop :=
  eligibleMunicipalOrSupramunicipalOfficeholderOrEmployee ∧ disqualified

/-- C-27.1 art. 20. Revocation authority by order in council. -/
def municipalOrderRevocable (madeByLieutenantGovernor municipalOrderOrProclamation : Prop) : Prop :=
  madeByLieutenantGovernor ∧ municipalOrderOrProclamation

/-- C-27.1 art. 22. Protection against nullity on specified designation defects alone.. -/
def municipalActProtectedFromDesignationNullity (onlyListedDefect surprise injustice : Prop) : Prop :=
  onlyListedDefect ∧ ¬ surprise ∧ ¬ injustice

/-- C-27.1 art. 23. Two exceptions for form objections. -/
def municipalFormalObjectionCanPrevail
    (rejectionWouldCauseSubstantialInjustice statutoryNullityForOmission : Prop) : Prop :=
  rejectionWouldCauseSubstantialInjustice ∨ statutoryNullityForOmission

/-- C-27.1 art. 24. Applies when the source versions differ in a covered article. Version-selection criteria for founding and amending provisions. -/
def conflictingCodeVersionPrevails
    (amendsExistingLaw : Bool) (moreConsistentWithPriorLaw moreConsistentWithArticleIntent : Prop) :
    Prop :=
  if amendsExistingLaw then moreConsistentWithArticleIntent else moreConsistentWithPriorLaw

/-- C-27.1 art. 25. Selected definition of absent and contextual override. -/
def deemedPresentForMunicipalDefinition
    (businessEstablishmentInMunicipality contraryContext : Prop) : Prop :=
  businessEstablishmentInMunicipality ∧ ¬ contraryContext

/-- C-27.1 art. 27. Deadline extension trigger to first following non-holiday and non-Sunday. -/
def municipalDeadlineExtended (expiresSundayOrLegalHoliday : Prop) : Prop :=
  expiresSundayOrLegalHoliday

/-- C-27.1 art. 28. Ordinary and cadastral land-description routes. -/
def municipalLandDescriptionComplies
    (cadastralPlanAndReferenceRulesApply : Bool) (cadastralNumberUnderCivilCode
    numberAndRangeOrStreet boundariesAndAbuttals : Prop) : Prop :=
  if cadastralPlanAndReferenceRulesApply then cadastralNumberUnderCivilCode else
    numberAndRangeOrStreet ∨ boundariesAndAbuttals

/-- C-27.1 art. 14.14. Qualifying fixtures and movables are protected on the same terms. -/
def appropriationBarForPropertyOnAcquiredLand
    (landBarApplies article1413PropertyAtAcquisition : Prop) : Prop :=
  landBarApplies ∧ article1413PropertyAtAcquisition

/-- C-27.1 art. 14.16.3. Defence and indemnity duties for authorized occupants. -/
def authorizedOccupantDefenceAndIndemnityRequired
    (occupiesUnderBylawAuthorization damagesClaimAgainstMunicipality : Prop) : Prop :=
  occupiesUnderBylawAuthorization ∧ damagesClaimAgainstMunicipality

/-- C-27.1 art. 18. The ordinary fine range is expressed in dollars. -/
def municipalDefaultFineInRange (dollars : Nat) : Prop :=
  20 ≤ dollars ∧ dollars ≤ 50

end QuebecLaw.MunicipalCode.Provisions046To090

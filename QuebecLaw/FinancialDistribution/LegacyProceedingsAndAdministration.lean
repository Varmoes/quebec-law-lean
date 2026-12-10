namespace QuebecLaw.FinancialDistribution.LegacyProceedingsAndAdministration

inductive LegacyReference where
  | marketIntermediariesAct | insuranceIntermediary | damageInsuranceIntermediary
  | insuranceOfPersonsIntermediary

inductive ReplacementReference where
  | distributionAct | insuranceRepresentative | damageAgentBrokerOrClaimsAdjuster
  | representativeInInsuranceOfPersons

/-- Section 578. Mapping is displaced by a contrary context. -/
def mappedReference (reference : LegacyReference) (contextIndicatesOtherwise : Bool) :
    Option ReplacementReference :=
  if contextIndicatesOtherwise then none else some (match reference with
    | .marketIntermediariesAct => .distributionAct
    | .insuranceIntermediary => .insuranceRepresentative
    | .damageInsuranceIntermediary => .damageAgentBrokerOrClaimsAdjuster
    | .insuranceOfPersonsIntermediary => .representativeInInsuranceOfPersons)

/-- Section 562. Continuation and disposition of qualifying pre-October 1 proceedings. -/
def legacyHearingMayContinue
    (startedDate : Nat) (verifiedHistoricalApplicability inspectorGeneralHearingForOwnCertificateHolder commissionHearingForCoveredRestrictedBrokerOrRepresentativeOffence : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ startedDate < 19991001 ∧ (inspectorGeneralHearingForOwnCertificateHolder ∨ commissionHearingForCoveredRestrictedBrokerOrRepresentativeOffence)

/-- Section 564. Section 352 committee hears qualifying complaints filed strictly before September 30, 1999. -/
def legacyDisciplineCommitteeJurisdiction
    (filingDate : Nat) (verifiedHistoricalApplicability filedWithSection148Committee : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ filedWithSection148Committee ∧ filingDate < 19990930

/-- Section 565. Syndic or co-syndic complaint and committee jurisdiction across two predecessor routes. -/
def legacyDisciplineComplaintAllowed
    (verifiedHistoricalApplicability syndicFiles intermediaryOffenceUnderFormerActOrRegulation cosyndicFiles restrictedBrokerRepresentativeSecuritiesOffence : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((syndicFiles ∧ intermediaryOffenceUnderFormerActOrRegulation) ∨ (cosyndicFiles ∧ restrictedBrokerRepresentativeSecuritiesOffence))

/-- Section 566. Legacy registration cancellation/suspension, restrictions or conditions for specified pre-cutoff infringements. -/
def authorityLegacyRegistrationMeasureAvailable
    (infringementDate : Nat) (verifiedHistoricalApplicability authorityConsidersFirmInfringedListedFormerLawOrRegulation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ infringementDate < 19990930 ∧ authorityConsidersFirmInfringedListedFormerLawOrRegulation

/-- Section 567. Authority may institute or continue legacy penal proceedings. -/
def legacyPenalProceedingAvailable
    (verifiedHistoricalApplicability penalOffenceUnderFormerActChapterTen : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ penalOffenceUnderFormerActChapterTen

/-- Section 568. Ministerial appointment for two and a half years and designation of both chambers’ leadership. -/
def firstChamberBoardAppointmentCompliant
    (verifiedFirstBoard appointedByMinister designatedRequiredLeadershipRoles : Prop) (termMonths : Nat) : Prop :=
  verifiedFirstBoard ∧ appointedByMinister ∧ designatedRequiredLeadershipRoles ∧ termMonths = 30

/-- Section 569. First dues payable to Bureau for chamber until section 320 replacement. -/
def initialChamberDuesApply
    (coveredPayer ministerSetAmount payableToBureauForChamber section320ReplacementAmountApplicable : Prop) : Prop :=
  coveredPayer ∧ ministerSetAmount ∧ payableToBureauForChamber ∧ ¬ section320ReplacementAmountApplicable

/-- Section 570. Historical annual $100 campaign contribution and remittance. -/
def specialBrokerContributionScope
    (withinTwoYearsFollowing20June1998 damageInsuranceBroker financesBrokerIdentificationCampaign : Prop) (annualDollars : Nat) : Prop :=
  withinTwoYearsFollowing20June1998 ∧ damageInsuranceBroker ∧ financesBrokerIdentificationCampaign ∧ annualDollars = 100

/-- Section 571. First compensation fund contribution until section 278 replacement. -/
def initialCompensationContributionApplies
    (coveredPayer ministerSetAmount payableToBureauForCompensationFund section278ReplacementAmountApplicable : Prop) : Prop :=
  coveredPayer ∧ ministerSetAmount ∧ payableToBureauForCompensationFund ∧ ¬ section278ReplacementAmountApplicable

/-- Section 572. Early Bureau board appointments despite section 177. -/
def preBylawPersonnelAppointmentAllowed
    (verifiedHistoricalApplicability boardOfBureau actsBeforeSection177Bylaw : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ boardOfBureau ∧ actsBeforeSection177Bylaw

/-- Section 573. Grandfathered credit-union distribution of specified products. -/
def creditUnionLegacyDistributionAllowed
    (creditUnion distributedProductOn20June1998 compliesWithTitleEight productIdentifiedByGovernmentOrder : Prop) : Prop :=
  creditUnion ∧ distributedProductOn20June1998 ∧ compliesWithTitleEight ∧ productIdentifiedByGovernmentOrder

/-- Section 574. Adapted Chapter III of Title II rules for covered firms during transitional year. -/
def initialFirmRulesApply
    (withinYearFollowing1October1999 firmActsThroughPersonsOrGroupInsuranceRepresentative : Prop) : Prop :=
  withinYearFollowing1October1999 ∧ firmActsThroughPersonsOrGroupInsuranceRepresentative

/-- Section 575. Continuation of section 574(1) while approved regulation remains in force. -/
def adaptedRulesContinue
    (regulationUnder574SecondParagraphApproved remainsInForce firmActsThroughPersonsOrGroupInsuranceRepresentative : Prop) : Prop :=
  regulationUnder574SecondParagraphApproved ∧ remainsInForce ∧ firmActsThroughPersonsOrGroupInsuranceRepresentative

/-- Section 576. Commission may claim from Bureau share of qualifying surplus, additional to section 250. -/
def commissionMayClaimSurplusShare
    (verifiedHistoricalApplicability fromBureau claimRepresentsShareOfQualifyingSurplusPaidToFund : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ fromBureau ∧ claimRepresentsShareOfQualifyingSurplusPaidToFund

/-- Section 577. Government may supply deficiency by regulation before July 1, 1999, with Regulations Act section 8 publication exception. -/
def transitionalRegulationAllowed
    (madeDate : Nat) (governmentRegulation suppliesDeficiencyAndEnsuresApplicationOfAct : Prop) : Prop :=
  madeDate < 19990701 ∧ governmentRegulation ∧ suppliesDeficiencyAndEnsuresApplicationOfAct

/-- Section 578. Default mapping for four legacy statutory and occupational references. -/
def defaultPredecessorReference
    (reference : LegacyReference) (contextIndicatesOtherwise : Bool) : Prop :=
  mappedReference reference contextIndicatesOtherwise ≠ none

/-- Section 579. Guarantee of Bureau loan in 1998–1999 or 1999–2000, with Minister information duty and fund source. -/
def legacyBureauLoanGuaranteeAvailable
    (contractedByBureau eligibleFiscalYear meetsGovernmentConditionsAndExtent : Prop) : Prop :=
  contractedByBureau ∧ eligibleFiscalYear ∧ meetsGovernmentConditionsAndExtent

/-- Section 580.1. AMF responsible for administration. -/
def authorityAdministrationResponsibility
    (administrationOfDistributionAct : Prop) : Prop :=
  administrationOfDistributionAct

/-- Section 581. Minister of Finance charged with application of Act. -/
def ministerApplicationResponsibility
    (applicationOfDistributionAct : Prop) : Prop :=
  applicationOfDistributionAct

inductive InitialChamber where
  | financialSecurity | damageInsurance

/-- Section 568. Each chamber has distinct first-board leadership designations. -/
def initialLeadershipCompliant (chamber : InitialChamber)
    (president vicePresidentInsurance vicePresidentSecurities vicePresident : Prop) : Prop :=
  president ∧ (match chamber with
    | .financialSecurity => vicePresidentInsurance ∧ vicePresidentSecurities
    | .damageInsurance => vicePresident)

inductive ContributionEdition where
  | french | english

inductive CollectionDirection where
  | mandatory | discretionary

/-- Section 570. The archived French and English impose different collection modalities. -/
def collectionDirection : ContributionEdition → CollectionDirection
  | .french => .mandatory
  | .english => .discretionary

def specialContributionRemittanceCompliant (specialContributionCollected
    remitteeHeadOfficeInQuebec authorizedByCampaignManager remitted : Prop) : Prop :=
  specialContributionCollected →
    remitteeHeadOfficeInQuebec ∧ authorizedByCampaignManager ∧ remitted

/-- Section 572. Necessary employment adjustments are made at by-law adoption. -/
def preBylawEmploymentRevisionCompliant (bylawAdopted revisionsNecessary revisedOnAdoption :
    Prop) : Prop :=
  (bylawAdopted ∧ revisionsNecessary) → revisedOnAdoption

/-- Section 574. The Bureau can create agent and broker classes, subject to submission. -/
def initialClassesRulemakingAllowed (withinYearFollowing1October1999 madeByBureau
    concernsAgentOrBrokerClassesInPersonsOrGroupInsurance : Prop) : Prop :=
  withinYearFollowing1October1999 ∧ madeByBureau ∧
    concernsAgentOrBrokerClassesInPersonsOrGroupInsurance

def initialClassesRuleSubmissionCompliant (regulationMade submittedToGovernment : Prop) : Prop :=
  regulationMade → submittedToGovernment

/-- Section 577. Authorized transitional regulations are exempt from section 8 publication. -/
def transitionalRegulationSectionEightExempt (regulationUnder577 : Prop) : Prop :=
  regulationUnder577

/-- Section 579. Financial-information requests for guaranteed loans may be met directly or via institutions. -/
def guaranteedLoanInformationCompliant (guaranteeIssued ministerRequests
    suppliedDirectlyOrViaInstitutions conformsToMannerAndTime : Prop) : Prop :=
  (guaranteeIssued ∧ ministerRequests) →
    suppliedDirectlyOrViaInstitutions ∧ conformsToMannerAndTime

def bureauLoanGuaranteeSumsFromFund (sumsRequiredForSection579 : Prop) : Prop :=
  sumsRequiredForSection579

end QuebecLaw.FinancialDistribution.LegacyProceedingsAndAdministration

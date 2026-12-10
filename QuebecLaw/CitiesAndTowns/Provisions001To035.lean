namespace QuebecLaw.CitiesAndTowns.Provisions001To035


/-- Section 1. Six application routes, historical date windows and special charter savings. -/
def citiesAndTownsActApplies
    (pre1979SpecialActAndGeneralClauses pre1979ConstitutionAndPriorCitiesAct laterLegislativeCharter laterLettersPatent constitutingActAppliesCitiesAct ministerialSwitchFromMunicipalCode : Prop) : Prop :=
  pre1979SpecialActAndGeneralClauses ∨ pre1979ConstitutionAndPriorCitiesAct ∨ laterLegislativeCharter ∨ laterLettersPatent ∨ constitutingActAppliesCitiesAct ∨ ministerialSwitchFromMunicipalCode

/-- Section 3. Government repeal on admissible municipal petition after dual notices. -/
def charterRepealPetitionAdmissible
    (councilOfGovernedMunicipalityPetition charterProvisionOrExclusiveActProvision gazetteSummaryAtLeastOneMonthAhead localNoticeUnder345OnTime : Prop) : Prop :=
  councilOfGovernedMunicipalityPetition ∧ charterProvisionOrExclusiveActProvision ∧ gazetteSummaryAtLeastOneMonthAhead ∧ localNoticeUnder345OnTime

/-- Section 5. Default incorporation into charter unless express numbered exclusion. -/
def provisionFormsPartOfCharter
    (actProvision expresslyExcludedByNumber : Prop) : Prop :=
  actProvision ∧ ¬ expresslyExcludedByNumber

/-- Section 6. Selected interpretation rules for charter, next day and municipal actors. -/
def defaultCharterDefinitionApplies
    (municipalityConstitutedByActLettersPatentOrOrder contraryContext : Prop) : Prop :=
  municipalityConstitutedByActLettersPatentOrOrder ∧ ¬ contraryContext

/-- Section 6.1. Grandfathered population rules, five-year declining-population exit and re-entry threshold, with election statute excluded from extension. -/
def largeMunicipalityRuleAppliesUnderSixOne
    (populationThresholdProvision electionsActProvision priorThresholdCoverage qualifyingFiveYearExitAlreadyOccurred : Prop) (population : Nat) : Prop :=
  populationThresholdProvision ∧ ¬ electionsActProvision ∧ (100000 ≤ population ∨ (priorThresholdCoverage ∧ ¬ qualifyingFiveYearExitAlreadyOccurred))

/-- Section 7.1. Dimension-based tax rules do not apply to separately assessed buildings. -/
def dimensionTaxRuleExcluded
    (dimensionBasedTaxRule appliesToBuilding separateAssessmentUnitFromLand : Prop) : Prop :=
  dimensionBasedTaxRule ∧ appliesToBuilding ∧ separateAssessmentUnitFromLand

/-- Section 8. Required signature by witnessed mark when person unable to sign. -/
def alternateSignatureCompliant
    (signatureRequired cannotSign markAffixedInWitnessPresence witnessSigned : Prop) : Prop :=
  signatureRequired ∧ cannotSign → markAffixedInWitnessPresence ∧ witnessSigned

/-- Section 9. Intelligible municipal provision unaffected by unnecessary wording. -/
def unnecessaryWordingDoesNotInvalidate
    (unnecessaryWording municipalProvision sufficientlyIntelligibleAsWhole : Prop) : Prop :=
  unnecessaryWording ∧ municipalProvision ∧ sufficientlyIntelligibleAsWhole

/-- Section 10. Harmless municipal designation or capacity errors do not invalidate. -/
def designationErrorDoesNotInvalidate
    (municipalDocument qualifiedDesignationOrCapacityDefect surprise injustice : Prop) : Prop :=
  municipalDocument ∧ qualifiedDesignationOrCapacityDefect ∧ ¬ surprise ∧ ¬ injustice

/-- Section 11. Actual prejudice or nullity threshold for formality challenge. -/
def omittedFormalityCanGroundChallenge
    (coveredCouncilOfficerOrEmployeeAct omittedFormality actualPrejudice legalNullityForOmission : Prop) : Prop :=
  coveredCouncilOfficerOrEmployeeAct ∧ omittedFormality ∧ (actualPrejudice ∨ legalNullityForOmission)

/-- Section 12. Oath authority and duty to give free certificate, with enumerated roles. -/
def oathAdministrationCompliant
    (listedOathAdministrator calledUpon underActOrCharter administeredOath deliveredCertificateWithoutFee : Prop) : Prop :=
  listedOathAdministrator ∧ calledUpon ∧ underActOrCharter → administeredOath ∧ deliveredCertificateWithoutFee

/-- Section 13. Municipal member, officer or employee may furnish required sworn information. -/
def municipalSwornInformationMayBeGiven
    (swornDepositionOrInformationRequired onBehalfOfMunicipality municipalMemberOfficerOrEmployee : Prop) : Prop :=
  swornDepositionOrInformationRequired ∧ onBehalfOfMunicipality ∧ municipalMemberOfficerOrEmployee

/-- Section 14. Twenty-to-fifty dollar default penalty where no reasonable cause or specific provision. -/
def defaultDutyPenaltyGate
    (dutyUnderActOrCharter refusalOrNeglect reasonableCause specialRule : Prop) (penaltyCents : Nat) : Prop :=
  dutyUnderActOrCharter ∧ refusalOrNeglect ∧ ¬ reasonableCause ∧ ¬ specialRule ∧ 2000 ≤ penaltyCents ∧ penaltyCents ≤ 5000

/-- Section 14.1. Two Attorney General application routes. -/
def attorneyGeneralMaySeekRelief
    (coveredMunicipalInstrumentChallenge disqualifiedMunicipalOrSupramunicipalOfficeholderReview : Prop) : Prop :=
  coveredMunicipalInstrumentChallenge ∨ disqualifiedMunicipalOrSupramunicipalOfficeholderReview

/-- Section 28. Minister authorization above 20 percent and separate seal, recipient and voter approval rules. -/
def municipalSuretyMinisterApprovalGate
    (municipalityGrantsSuretyAssistance ministerAuthorized : Prop) (totalPotentialObligationsCents operatingAppropriationsCents : Nat) : Prop :=
  municipalityGrantsSuretyAssistance ∧ operatingAppropriationsCents < 5 * totalPotentialObligationsCents → ministerAuthorized

/-- Section 1(c) and (d). Dates are valid civil dates encoded YYYYMMDD. -/
def post1979Pre1996ConstitutionWindow (constitutedOn : Nat) : Prop :=
  19790831 < constitutedOn ∧ constitutedOn < 19960508

/-- Section 1(a)–(c). Special constituting provisions may displace this Act. -/
def savedSpecialCharterProvisionApplies (qualifyingApplicationRoute
    applicableInconsistentSpecialCharterProvision : Prop) : Prop :=
  qualifyingApplicationRoute ∧ applicableInconsistentSpecialCharterProvision

/-- Section 6(6). A holiday does not count as the following day unless the act may
be done on a holiday. -/
def dayFollowingMayBeHoliday (actMayBeDoneOnHoliday : Prop) : Prop :=
  actMayBeDoneOnHoliday

/-- Section 6.1. Verified consecutive annual facts give the five-year exit. Apply
each condition over the whole five-year interval and notify both ministers upon exit. -/
def fiveYearPopulationExit (belowThresholdAndDecreasingYears : Nat) : Prop :=
  5 ≤ belowThresholdAndDecreasingYears

def populationExitNoticeCompliant (exitedUnderSectionSixOne notifiedMunicipalAffairsMinister
    notifiedPublicSecurityMinister : Prop) : Prop :=
  exitedUnderSectionSixOne → notifiedMunicipalAffairsMinister ∧ notifiedPublicSecurityMinister

inductive OathAdministrator where
  | mayor | clerk | justiceOfPeace | commissionerForOaths | notary
  deriving DecidableEq

/-- Section 28(1). A municipality may have a seal. -/
def municipalSealAllowed (municipality : Prop) : Prop :=
  municipality

/-- Section 28(1.1). Gratuitous transfers or loans for use of processes or licences
have statutorily specified recipient classes. -/
def municipalProcessTransferRecipientEligible (governmentMinisterOrBody municipality
    metropolitanCommunity schoolServiceCentreOrSchoolBoard nonprofit : Prop) : Prop :=
  governmentMinisterOrBody ∨ municipality ∨ metropolitanCommunity ∨
    schoolServiceCentreOrSchoolBoard ∨ nonprofit

/-- Section 28(3). Assistance may be in the form of suretyship when this form
is expressly permitted or the assistance power prescribes no form. -/
def municipalSuretyFormAllowed (expresslyPermitted assistancePowerHasNoPrescribedForm :
    Prop) : Prop :=
  expresslyPermitted ∨ assistancePowerHasNoPrescribedForm

def suretyVoterApprovalCompliant (ministerRequiresApproval qualifiedVoterApprovalObtained :
    Prop) : Prop :=
  ministerRequiresApproval → qualifiedVoterApprovalObtained

end QuebecLaw.CitiesAndTowns.Provisions001To035

namespace QuebecLaw.CollectiveAgreementDecrees

/-- D-2, s. 7. Commencement follows publication or an expressly fixed later date. -/
def decreeCommencementDay (gazettePublicationDay : Nat) (fixedLaterDay : Option Nat) : Nat :=
  max gazettePublicationDay (fixedLaterDay.getD gazettePublicationDay)

/-- D-2, s. 8. -/
def governmentMayExtendDecreeTerm : Bool := true

def decreeExtensionCommencementDay (issueDay : Nat) : Nat := issueDay

def decreeExtensionPublicationRequired : Bool := true

def regulationsActDivisionsIIIAndIVApplyToExtension : Bool := false

inductive DecreeGovernmentChange where
  | repeal | amendment (conformsToSection6 : Bool)

/-- D-2, s. 8. Consultation and notice apply to repeal or amendment. -/
def governmentDecreeChangeAuthorized
    (consultedContractingPartiesOrCommittee noticePublishedUnder5 : Bool)
    (change : DecreeGovernmentChange) : Bool :=
  consultedContractingPartiesOrCommittee && noticePublishedUnder5 &&
    match change with
    | .repeal => true
    | .amendment conforms => conforms

inductive DecreeCommitteeParticipationSubject where
  | industrialStrategies | workforceSkillsDevelopment | other
  deriving DecidableEq, Repr

/-- D-2, s. 9. The field of activity must be within the decree's scope. -/
def decreeCommitteeParticipationProvisionAuthorized
    (fieldWithinDecreeScope : Bool) (subject : DecreeCommitteeParticipationSubject) : Bool :=
  fieldWithinDecreeScope && subject != .other

inductive DecreeForbiddenMandatoryTerm where
  | associationActivitiesAdministrationOrFunding
  | increaseToEffectiveWageAboveDecreeRate
  | requireWageRateAboveDecreeRate
  | minimumPublicServicePrices
  | other
  deriving DecidableEq, Repr

/-- D-2, s. 9.1. These prohibitions govern terms made mandatory by decree. -/
def decreeMandatoryTermProhibited (term : DecreeForbiddenMandatoryTerm) : Bool :=
  term != .other

/-- D-2, s. 9.2. The increase uses actual hourly wages exclusive of hourly premiums. -/
def decreeOvertimeWageIncreaseRequired (workBeyondNormalDay workBeyondNormalWeek : Bool) : Bool :=
  workBeyondNormalDay || workBeyondNormalWeek

def decreeOvertimeWageBase (actualHourlyPayIncludingHourlyPremiums hourlyPremiums : Nat) : Nat :=
  actualHourlyPayIncludingHourlyPremiums - hourlyPremiums

/-- D-2, s. 10. Deemed-party designation does not change the union party requirement. -/
def decreeMayDeemContractingParty (personOrAssociation : Bool) : Bool :=
  personOrAssociation

def decreeUnionContractingPartyEligible
    (certifiedAssociationOrGroupOfCertifiedAssociations : Bool) : Bool :=
  certifiedAssociationOrGroupOfCertifiedAssociations

/-- D-2, s. 11. -/
def decreeProvisionIsPublicPolicy (provisionOfDecree : Bool) : Bool := provisionOfDecree

/-- D-2, s. 11.1. Both rules concern the same employees of a professional employer. -/
def decreeDoubleCoverage
    (moreThanOneDecreeCouldApplyToSameEmployees alternatelyOnContinuingBasis : Bool) : Bool :=
  moreThanOneDecreeCouldApplyToSameEmployees && alternatelyOnContinuingBasis

def decreeFieldOverlap
    (moreThanOneDecreeCouldApplyToSameEmployees simultaneously : Bool) : Bool :=
  moreThanOneDecreeCouldApplyToSameEmployees && simultaneously

def decreeCoverageAgreementAvailable
    (doubleCoverageOrFieldOverlap betweenCommitteesAndProfessionalEmployer : Bool) : Bool :=
  doubleCoverageOrFieldOverlap && betweenCommitteesAndProfessionalEmployer

/-- D-2, s. 11.2. Additional provisions resolving difficulties are optional. -/
def decreeCoverageAgreementIdentifiesApplicableDecree (identifiesDecreeForConcernedEmployees : Bool) :
    Bool :=
  identifiesDecreeForConcernedEmployees

def decreeCoverageAgreementCopyTimely
    (sentByCommitteeResponsibleForChosenDecreeToMinister : Bool)
    (daysAfterAgreement : Nat) : Bool :=
  sentByCommitteeResponsibleForChosenDecreeToMinister && (daysAfterAgreement ≤ 30)

/-- D-2, s. 11.3. Any concerned party may refer an unresolved conflict to one arbitrator. -/
def decreeCoverageReferralToSingleArbitratorAuthorized
    (doubleCoverageOrFieldOverlap noAgreement concernedPartyReferred : Bool) : Bool :=
  doubleCoverageOrFieldOverlap && noAgreement && concernedPartyReferred

/-- D-2, s. 11.4. The section 77 list limits the Minister's appointment route. -/
def decreeCoverageArbitratorSelectionCompliant
    (committeesAndProfessionalEmployerAgreed chosenByParties
      ministerAppointedFromLabourCodeSection77List : Bool) : Bool :=
  if committeesAndProfessionalEmployerAgreed then chosenByParties
  else ministerAppointedFromLabourCodeSection77List

/-- D-2, s. 11.5. Prior agreements and awards cannot displace the required
principal-activity basis for double coverage. -/
def decreeCoverageAwardRequirementsMet
    (identifiedApplicableDecree doubleCoverage usesMainActivityInTwelveMonthsBeforeApplication :
      Bool) : Bool :=
  identifiedApplicableDecree && (!doubleCoverage || usesMainActivityInTwelveMonthsBeforeApplication)

inductive DecreeMainActivityFactor where
  | numberOfEmployees | volumeOfProductsOrServices | businessTurnover
  deriving DecidableEq, Repr

inductive DecreeCoverageArbitratorPower where
  | interpretActRegulationOrDecree (neededForReferredIssue : Bool)
  | awardInterest (amountOwedToEmployeeUnderAward usesTaxAdministrationActSection28Rate : Bool)
  | correctError (clericalWritingOrCalculationError : Bool)
  | protectPartiesRights
  | resolveDifficultyFromCoverageOrOverlap

/-- D-2, s. 11.6. -/
def decreeCoverageArbitratorPowerAuthorized : DecreeCoverageArbitratorPower → Bool
  | .interpretActRegulationOrDecree needed => needed
  | .awardInterest amountOwed correctRate => amountOwed && correctRate
  | .correctError clerical => clerical
  | .protectPartiesRights | .resolveDifficultyFromCoverageOrOverlap => true

/-- D-2, s. 11.7. The range input is determined by the Labour Code's numbering. -/
def adaptedLabourCodeProvisionAppliesToDecreeArbitration
    (arbitrationUnder11_3 withinSection100_0_2To101_10 : Bool) (sectionLabel : String) : Bool :=
  arbitrationUnder11_3 &&
    ((withinSection100_0_2To101_10 &&
      !(["100.1.1", "100.2.1", "100.10", "100.12"].contains sectionLabel)) ||
      ["139", "139.1", "140"].contains sectionLabel)

/-- D-2, s. 11.8. This covers both a s. 11.1 agreement and an award. -/
def decreeCoverageResolutionBindsParties
    (agreementUnder11_1OrArbitrationAward decreeUnexpired employeesStillWithinDecreeScope : Bool) :
    Bool :=
  agreementUnder11_1OrArbitrationAward && decreeUnexpired && employeesStillWithinDecreeScope

/-- D-2, s. 11.9. The remuneration regulation applies subject to the statutory split. -/
def decreeCoverageRemunerationRegulationApplies (arbitrationUnder11_3 : Bool) : Bool :=
  arbitrationUnder11_3

/-- Express each side's half as a numerator over two to preserve exact costs. -/
def decreeCoverageArbitrationCostShares (totalFeesExpensesAndAllowances : Nat) :
    (Nat × Nat) × (Nat × Nat) :=
  ((totalFeesExpensesAndAllowances, 2), (totalFeesExpensesAndAllowances, 2))

end QuebecLaw.CollectiveAgreementDecrees

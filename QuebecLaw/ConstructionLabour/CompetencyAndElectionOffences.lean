namespace QuebecLaw.ConstructionLabour

/-- Amounts are Canadian dollars. Months in suspension ranges are calendar months. -/
structure ConstructionPenaltyRange where
  minimum : Nat
  maximum : Nat
  deriving DecidableEq, Repr

def ConstructionPenaltyRange.includes (range : ConstructionPenaltyRange) (amount : Nat) : Prop :=
  range.minimum ≤ amount ∧ amount ≤ range.maximum

def constructionSection119Fine : ConstructionPenaltyRange := ⟨2500, 25000⟩

def constructionSection119Offence (contravenesSection101To102 : Prop) : Prop :=
  contravenesSection101To102

/-- Sections 119.0.1–119.0.3. The regulated-service exception concerns participating
associations and the specified representatives. -/
inductive ReferralActor where
  | section107_1Association
  | representativeOfSuchAssociation
  | other
  deriving DecidableEq, Repr

def unauthorizedLabourReferral (actor : ReferralActor)
    (refersLabour offersOrProvidesConstructionReferral participatesInIndustryService : Prop) :
    Prop :=
  match actor with
  | .section107_1Association | .representativeOfSuchAssociation =>
      (refersLabour ∨ offersOrProvidesConstructionReferral) ∧ ¬ participatesInIndustryService
  | .other => offersOrProvidesConstructionReferral

def referralOffenceFine (naturalPerson : Bool) : ConstructionPenaltyRange :=
  if naturalPerson then ⟨2500, 12500⟩ else ⟨7500, 37500⟩

def employerReferralOffence (employer violatesSection107_8Paragraph1 violatesSection107_9
    violatesSection107_10FirstParagraph violatesSection107_11 : Prop) : Prop :=
  employer ∧ (violatesSection107_8Paragraph1 ∨ violatesSection107_9 ∨
    violatesSection107_10FirstParagraph ∨ violatesSection107_11)

def employerReferralOffenceFine : ConstructionPenaltyRange := ⟨2500, 25000⟩

def labourReferralInterference (hindersService
    unduePressureIntimidationOrThreatAgainstCoveredStaff : Prop) : Prop :=
  hindersService ∨ unduePressureIntimidationOrThreatAgainstCoveredStaff

def referralInterferenceFine (naturalPerson : Bool) : ConstructionPenaltyRange :=
  if naturalPerson then ⟨5000, 25000⟩ else ⟨15000, 75000⟩

/-- Section 119.0.5. A section 123.7 contravention is a separate route. -/
def informationCommunicationOffence (communicatedUnderSection123_5 knownFalseOrMisleading
    contravenesSection123_7 : Prop) : Prop :=
  (communicatedUnderSection123_5 ∧ knownFalseOrMisleading) ∨ contravenesSection123_7

def informationCommunicationFine (naturalPerson : Bool) : ConstructionPenaltyRange :=
  if naturalPerson then ⟨5000, 25000⟩ else ⟨15000, 300000⟩

/-- Section 119.1. The same credential test applies to personal work and to the worker
whose services are hired or who is assigned to work. -/
inductive ConstructionWorkCredentialScope where
  | generalConstruction
  | specifiedTrade
  deriving DecidableEq, Repr

def workCredentialSatisfied (scope : ConstructionWorkCredentialScope)
    (commissionJourneymanOrApprenticeCertificate commissionOccupationCertificate
      recipientOfExemption possessesApplicableCertificateOrExemptionProof : Prop) : Prop :=
  possessesApplicableCertificateOrExemptionProof ∧
    match scope with
    | .generalConstruction => commissionJourneymanOrApprenticeCertificate ∨
        commissionOccupationCertificate ∨ recipientOfExemption
    | .specifiedTrade => commissionJourneymanOrApprenticeCertificate ∨ recipientOfExemption

def personallyWorkingWithoutCredential (personallyPerformsCoveredWork credentialSatisfied :
    Prop) : Prop :=
  personallyPerformsCoveredWork ∧ ¬ credentialSatisfied

def hiringOrAssigningWithoutCredential (hiresOrAssignsEmployeeForCoveredWork credentialSatisfied :
    Prop) : Prop :=
  hiresOrAssignsEmployeeForCoveredWork ∧ ¬ credentialSatisfied

def credentialProductionOffence (personallyPerformsConstructionWork commissionAuthorizedRequest
    failsToShowCredentialOrProof : Prop) : Prop :=
  personallyPerformsConstructionWork ∧ commissionAuthorizedRequest ∧ failsToShowCredentialOrProof

inductive CompetencyOffenceParagraph where
  | personalWithoutGeneralCredential
  | personalWithoutTradeCredential
  | hiresOrAssignsWithoutGeneralCredential
  | hiresOrAssignsWithoutTradeCredential
  | failsToShowCredential
  | usesOthersCredential
  | altersOrFalsifiesCredential
  | falsehoodToObtainCredentialOrCard
  | worksContraryToSection19_2
  deriving DecidableEq, Repr

/-- Section 119.1.1. The statute specifies individuals and legal persons here. -/
inductive CompetencyOffender where
  | individual
  | legalPerson
  deriving DecidableEq, Repr

def competencyOffenceFine (paragraph : CompetencyOffenceParagraph)
    (offender : CompetencyOffender) : ConstructionPenaltyRange :=
  match paragraph, offender with
  | .personalWithoutTradeCredential, .individual
  | .hiresOrAssignsWithoutTradeCredential, .individual
  | .failsToShowCredential, .individual => ⟨500, 1500⟩
  | .personalWithoutTradeCredential, .legalPerson
  | .hiresOrAssignsWithoutTradeCredential, .legalPerson
  | .failsToShowCredential, .legalPerson => ⟨1500, 9000⟩
  | _, .individual => ⟨1000, 5000⟩
  | _, .legalPerson => ⟨3000, 30000⟩

def competencyRepeatSuspensionParagraph (paragraph : CompetencyOffenceParagraph) : Bool :=
  match paragraph with
  | .personalWithoutGeneralCredential | .failsToShowCredential | .usesOthersCredential
  | .altersOrFalsifiesCredential | .falsehoodToObtainCredentialOrCard
  | .worksContraryToSection19_2 => true
  | _ => false

/-- Section 119.2. Both prior events must be tested against the two preceding years
under the applicable calendar rules. -/
def repeatCompetencySuspension (qualifyingCurrentConviction priorQualifyingConvictionWithinTwoYears
    priorQualifyingSuspensionWithinTwoYears : Bool) : Option ConstructionPenaltyRange :=
  if qualifyingCurrentConviction && priorQualifyingConvictionWithinTwoYears then
    if priorQualifyingSuspensionWithinTwoYears then some ⟨3, 6⟩ else some ⟨1, 3⟩
  else none

/-- Sections 119.3–119.5. Working during suspension carries both a fine and additional
suspension. Hiring or assigning a suspended worker carries its own fine. -/
def constructionWorkDuringSuspension (performsWork ownCredentialOrCredentialRightSuspended :
    Prop) : Prop :=
  performsWork ∧ ownCredentialOrCredentialRightSuspended

def constructionWorkDuringSuspensionFine : ConstructionPenaltyRange := ⟨2500, 12500⟩
def additionalCompetencySuspensionMonths : ConstructionPenaltyRange := ⟨6, 12⟩

def employingSuspendedConstructionWorker (hiresOrAssigns employeeCredentialOrRightSuspended :
    Prop) : Prop :=
  hiresOrAssigns ∧ employeeCredentialOrRightSuspended

def employingSuspendedConstructionWorkerFine (individual : Bool) : ConstructionPenaltyRange :=
  referralOffenceFine individual

def competencySuspensionSentenceComplies (section119_2Or119_3Applies determinedDuration
    confiscationAndReturnApplicable orderedConfiscationAndReturn suspendedPassingThatPart :
    Prop) : Prop :=
  section119_2Or119_3Applies →
    determinedDuration ∧ (confiscationAndReturnApplicable → orderedConfiscationAndReturn) ∧
    ¬ suspendedPassingThatPart

/-- Section 119.7. Only the enumerated regulation-making purposes are covered. -/
def constructionRegulationOffence (contravened madeForSection82FirstParagraphBOrH : Prop) :
    Prop :=
  contravened ∧ madeForSection82FirstParagraphBOrH

def constructionRegulationOffenceFine (individual : Bool) : ConstructionPenaltyRange :=
  if individual then ⟨500, 2500⟩ else ⟨1500, 7500⟩

/-- Sections 119.8–119.10 distinguish ballot misconduct, interference and inducement. -/
structure BallotMisconduct where
  falsifiesCountReport : Prop
  prematurelyDestroysBallot : Prop
  counterfeitsCommissionBallotDocument : Prop
  obstructsPollingStaff : Prop
  usesPrintsAltersOrCounterfeitsBallot : Prop
  fraudulentDeclarationDocumentOrIdentityForVotingOrChoice : Prop

def BallotMisconduct.isOffence (b : BallotMisconduct) : Prop :=
  b.falsifiesCountReport ∨ b.prematurelyDestroysBallot ∨ b.counterfeitsCommissionBallotDocument ∨
    b.obstructsPollingStaff ∨ b.usesPrintsAltersOrCounterfeitsBallot ∨
    b.fraudulentDeclarationDocumentOrIdentityForVotingOrChoice

def ballotMisconductFine : ConstructionPenaltyRange := ⟨1000, 5000⟩

def associationVotingInterference (violatesSection29AssociationChoice restrictsFreedomOfVoteOrChoice
    preventsVotingOrChoiceProceeding changesResults : Prop) : Prop :=
  violatesSection29AssociationChoice ∨ restrictsFreedomOfVoteOrChoice ∨
    preventsVotingOrChoiceProceeding ∨ changesResults

def associationVotingInterferenceFine (offender : CompetencyOffender) :
    ConstructionPenaltyRange :=
  match offender with
  | .individual => ⟨2500, 12500⟩
  | .legalPerson => ⟨7500, 37500⟩

def associationVoteInducement (associationDirectlyOrThroughAnother intentToInfluenceEmployeeVote
    obtainsQualifyingVoteOrChoiceOrIncitesAbstention promisesOrGrantsBenefit : Prop) : Prop :=
  associationDirectlyOrThroughAnother ∧ intentToInfluenceEmployeeVote ∧
    obtainsQualifyingVoteOrChoiceOrIncitesAbstention ∧ promisesOrGrantsBenefit

def agreeingToAbstainForBenefit (agreesToAbstainFromQualifyingVoteOrChoice
    toObtainOrBecauseReceivedBenefit : Prop) : Prop :=
  agreesToAbstainFromQualifyingVoteOrChoice ∧ toObtainOrBecauseReceivedBenefit

def voteInducementOffenceFine : ConstructionPenaltyRange := ⟨2500, 12500⟩

/-- Section 119.11. The five-year period starts at sentencing, subject to the final
judgment and qualifying offence requirements. Dates share a common timeline. -/
inductive LeadershipDisqualificationOffence where
  | section113_1
  | section113_2
  | section115
  | section119
  | section119_0_1
  | section119_0_3
  | section119_0_5
  | section119_8
  | section119_9
  | section119_10
  deriving DecidableEq, Repr

def leadershipDisqualification (sentencingDay fifthAnniversary day : Nat)
    (naturalPerson qualifyingFinalConviction coveredAssociationOrCommissionOrStatutoryRole :
      Prop) : Prop :=
  naturalPerson ∧ qualifyingFinalConviction ∧ coveredAssociationOrCommissionOrStatutoryRole ∧
    sentencingDay ≤ day ∧ day < fifthAnniversary

end QuebecLaw.ConstructionLabour

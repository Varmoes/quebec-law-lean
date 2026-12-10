/-! Historical French text of M-30.01, r. 2.1. -/
namespace QuebecLaw.HistoricalEconomicDevelopmentMinistry.ResearchFundSignature

inductive Office where
  | chiefScientist
  | scientificDirector
  | administrationDirector
  | programsDirector
  | serviceDirector
  | financialAndMaterialResourcesDirector
  deriving DecidableEq

/-- Section 1. Staff authority extends only to the instrument and conditions of the delegation. -/
def signingCapacity (applies : Prop) (office : Office) (staffDelegationVerified : Prop) : Prop :=
  applies ∧ (office = .chiefScientist ∨ office = .scientificDirector ∨ staffDelegationVerified)

/-- Section 2. A delegated expenditure signature must respect the approved budget and both sets of conditions. -/
def delegatedExpenditureSignatureEffective (applies delegationCoversDocument withinApprovedBudget
    publicAdministrationConditions regulationConditions : Prop) : Prop :=
  applies ∧ delegationCoversDocument ∧ withinApprovedBudget ∧
    publicAdministrationConditions ∧ regulationConditions

/-- Section 3(a). Amounts are in cents. -/
def administrationDirectorPurchaseSignature (applies goodsOrServicesContract : Prop)
    (amountInCents : Nat) : Prop :=
  applies ∧ goodsOrServicesContract ∧ amountInCents ≤ 10000000

/-- Sections 3(b), 3(e), 4(a), 5 and 6. The signer-specific claimant and substitution conditions
    are verified separately. -/
def travelClaimSignature (applies qualifyingSignerAndClaimant : Prop) (amountInCents : Nat) :
    Prop :=
  applies ∧ qualifyingSignerAndClaimant ∧ amountInCents ≤ 300000

/-- Section 3(c). -/
def accountOpeningSignature (applies boardResolutionAuthorizesOpening : Prop) : Prop :=
  applies ∧ boardResolutionAuthorizesOpening

/-- Section 3(d). The administration director's authority covers banking instruments
    and term-deposit documents within the statutory term limit. -/
def administrationDirectorBankingSignature (applies : Prop)
    (billOfExchangeOrOtherBankingInstrument : Prop)
    (termDepositDocument termDoesNotExceedOneYear : Prop) : Prop :=
  applies ∧ (billOfExchangeOrOtherBankingInstrument ∨
    (termDepositDocument ∧ termDoesNotExceedOneYear))

/-- Section 4(b). -/
def financialAssistanceDecisionSignature (applies bothSeniorOfficialsUnavailable
    boardDecisionUnderFundProgram jointSignatureOfProgramsAndAdministrationDirectors : Prop) :
    Prop :=
  applies ∧ bothSeniorOfficialsUnavailable ∧ boardDecisionUnderFundProgram ∧
    jointSignatureOfProgramsAndAdministrationDirectors

/-- Section 7. -/
def boardSecretaryCertification (applies boardSecretary qualifyingMinutesOrFundDocument : Prop) :
    Prop :=
  applies ∧ boardSecretary ∧ qualifyingMinutesOrFundDocument

def jointSigningOffice : Office → Prop
  | .chiefScientist | .scientificDirector | .administrationDirector
  | .financialAndMaterialResourcesDirector => True
  | .programsDirector | .serviceDirector => False

/-- Section 8 and the signer condition reused in sections 9–11. -/
def jointSignature (applies signedJointly : Prop) (first second : Office) : Prop :=
  applies ∧ signedJointly ∧ first ≠ second ∧ jointSigningOffice first ∧ jointSigningOffice second

/-- Section 9. Purchases above $100,000. -/
def jointPurchaseSignature (applies signedJointly goodsOrServicesContract : Prop)
    (first second : Office) (amountInCents : Nat) : Prop :=
  jointSignature applies signedJointly first second ∧ goodsOrServicesContract ∧
    10000000 < amountInCents

/-- Sections 10 and 11. The lender and board terms apply to the relevant document. -/
def jointBorrowingSignature (applies signedJointly eligibleLender boardAuthorization
    withinApplicableResolutionLimits : Prop) (first second : Office) : Prop :=
  jointSignature applies signedJointly first second ∧ eligibleLender ∧
    boardAuthorization ∧ withinApplicableResolutionLimits

/-- Section 12. Facsimile equivalence requires countersignature by a listed official. -/
def facsimileSignatureEquivalent (applies authorizedFacsimile signerUnavailable countersigned : Prop)
    (countersigner : Office) : Prop :=
  applies ∧ authorizedFacsimile ∧ signerUnavailable ∧ countersigned ∧
    (countersigner = .chiefScientist ∨ countersigner = .scientificDirector ∨
      countersigner = .administrationDirector)

/-- Section 13. The historical replacement of former r. 2 depends on verified commencement. -/
def predecessorRegulationReplaced (verifiedReplacementInEffect : Prop) : Prop :=
  verifiedReplacementInEffect

end QuebecLaw.HistoricalEconomicDevelopmentMinistry.ResearchFundSignature

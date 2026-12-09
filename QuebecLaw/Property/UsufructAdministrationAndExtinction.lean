namespace QuebecLaw.Property

def article1147MayApplyToRetainMovables
    (sequestratedMovablesNecessaryForUse undertakesReturnAtEndOfUsufruct : Bool) : Bool :=
  sequestratedMovablesNecessaryForUse && undertakesReturnAtEndOfUsufruct

def article1148MustInsureAndPayPremiums
    (usufructContinues premiumTooHighRelativeToOrdinaryRisks : Bool) : Bool :=
  usufructContinues && !premiumTooHighRelativeToOrdinaryRisks

inductive UsufructInsuranceIndemnityUse where
  | repairProperty
  | enjoymentAllowedOnTotalLoss
  deriving Repr, DecidableEq

/-- The indemnity is paid to the usufructuary against acquittance under this article. -/
def article1149IndemnityUse (totalLoss : Bool) : UsufructInsuranceIndemnityUse :=
  if totalLoss then .enjoymentAllowedOnTotalLoss else .repairProperty

inductive UsufructRightHolder where
  | usufructuary
  | bareOwner
  deriving Repr, DecidableEq

/-- For insurance taken out on the specified party's own account to secure that party's rights. -/
def article1150OwnAccountIndemnityRecipient (insuredAs : UsufructRightHolder) : UsufructRightHolder :=
  insuredAs

def article1151UsufructuaryResponsibleForRepairs
    (maintenance majorRepairCausedByUsufructuaryActOrOmission : Bool) : Bool :=
  maintenance || majorRepairCausedByUsufructuaryActOrOmission

def article1152IsMajorRepair (affectsSubstantialPart requiresExtraordinaryOutlay : Bool) : Bool :=
  affectsSubstantialPart && requiresExtraordinaryOutlay

def article1153NotifyBareOwner (majorRepairsNecessary : Bool) : Bool :=
  majorRepairsNecessary

inductive UsufructMajorRepairEffect where
  | usufructuaryBearsInconvenience
  | usufructuaryMayRepairAndRecoverCostAtEnd
  deriving Repr, DecidableEq

/-- Applies to necessary major repairs after any notice due to the bare owner.
Article 1151 governs repairs resulting from the usufructuary's act or omission. -/
def article1153MajorRepairEffect (bareOwnerMakesNecessaryMajorRepairs : Bool) :
    UsufructMajorRepairEffect :=
  if bareOwnerMakesNecessaryMajorRepairs then .usufructuaryBearsInconvenience
  else .usufructuaryMayRepairAndRecoverCostAtEnd

inductive UsufructPropertyCharge where
  | ordinaryChargeOnProperty
  | chargeOrdinarilyPaidFromRevenues
  | extraordinary (periodicInstalmentsOverSeveralYears : Bool)
  | other
  deriving Repr, DecidableEq

def article1154UsufructuaryBearsProportionateCharge : UsufructPropertyCharge → Bool
  | .ordinaryChargeOnProperty | .chargeOrdinarilyPaidFromRevenues => true
  | .extraordinary periodic => periodic
  | .other => false

inductive ParticularUsufructReimbursementRoute where
  | fromDebtorImmediately
  | fromBareOwnerAtEnd
  deriving Repr, DecidableEq

def article1155ReimbursementRoutes
    (particularTitleUsufructuaryCompelledToPaySuccessionDebtToRetainProperty : Bool) :
    List ParticularUsufructReimbursementRoute :=
  if particularTitleUsufructuaryCompelledToPaySuccessionDebtToRetainProperty then
    [.fromDebtorImmediately, .fromBareOwnerAtEnd]
  else []

inductive SuccessionDebtComponent where
  | capital
  | interest
  deriving Repr, DecidableEq

/-- Internal allocation between the general-title usufructuary and bare owner,
according to their succession shares. Creditor-facing liability is addressed elsewhere. -/
def article1156SuccessionDebtComponentBearer : SuccessionDebtComponent → UsufructRightHolder
  | .capital => .bareOwner
  | .interest => .usufructuary

inductive GeneralUsufructSuccessionDebtPayment where
  | usufructuaryPays
  | bareOwnerSellsChargedPropertyAfterUsufructuaryDeclines (debtAmount : Nat)
  | bareOwnerPaysAfterUsufructuaryDeclines (amountPaid : Nat)
  deriving Repr, DecidableEq

inductive GeneralUsufructSuccessionDebtConsequence where
  | bareOwnerAccountsAtEnd
  | salePermittedUpTo (debtAmount : Nat)
  | usufructuaryOwesInterestDuringUsufruct (principal : Nat)
  deriving Repr, DecidableEq

def article1157PaymentConsequence :
    GeneralUsufructSuccessionDebtPayment → GeneralUsufructSuccessionDebtConsequence
  | .usufructuaryPays => .bareOwnerAccountsAtEnd
  | .bareOwnerSellsChargedPropertyAfterUsufructuaryDeclines debt => .salePermittedUpTo debt
  | .bareOwnerPaysAfterUsufructuaryDeclines paid => .usufructuaryOwesInterestDuringUsufruct paid

inductive UsufructLitigationCostAllocation where
  | borneByUsufructuary
  | asForSuccessionDebts
  | divideEqually
  deriving Repr, DecidableEq

/-- Assumes litigation concerning at least the usufructuary's rights. -/
def article1158CostAllocation
    (alsoConcernsBareOwnersRights judgmentTerminatesUsufruct : Bool) :
    UsufructLitigationCostAllocation :=
  if !alsoConcernsBareOwnersRights then .borneByUsufructuary
  else if judgmentTerminatesUsufruct then .divideEqually
  else .asForSuccessionDebts

def article1159NoticeRequired (thirdPersonEncroachesOrInfringesDuringUsufruct : Bool) : Bool :=
  thirdPersonEncroachesOrInfringesDuringUsufruct

def article1159LiableAsIfCommittedWaste
    (thirdPersonEncroachesOrInfringesDuringUsufruct bareOwnerNotified resultingDamage : Bool) :
    Bool :=
  thirdPersonEncroachesOrInfringesDuringUsufruct && !bareOwnerNotified && resultingDamage

def article1160NoReplacementRequiredForDecay (thingFellIntoDecay : Bool) : Bool :=
  thingFellIntoDecay

def article1160UsufructuaryNotBoundToReplaceOrPayValue
    (usufructuaryExemptFromInsurance perishedBySuperiorForce : Bool) : Bool :=
  usufructuaryExemptFromInsurance && perishedBySuperiorForce

def article1161MustAccountForSkinsOrValue
    (entireHerdOrFlockPerishedBySuperiorForce exemptFromInsuring : Bool) : Bool :=
  entireHerdOrFlockPerishedBySuperiorForce && exemptFromInsuring

/-- For a herd or flock whose loss was partial. -/
def article1161PartialLossReplacementCount (animalsPerished herdOrFlockIncrease : Nat) : Nat :=
  min animalsPerished herdOrFlockIncrease

inductive UsufructExtinctionEvent where
  | termExpired
  | usufructuaryDiedOrLegalPersonDissolved
  | qualitiesUnited (thirdPartyRightsPreventExtinction : Bool)
  | forfeiture
  | renunciation
  | conversionIntoAnnuity
  | nonUse (tenYearsElapsed : Bool)
  | other
  deriving Repr, DecidableEq

/-- General rule, subject to special continuation rules such as article 1166. -/
def article1162Extinguished : UsufructExtinctionEvent → Bool
  | .qualitiesUnited rightsPreventExtinction => !rightsPreventExtinction
  | .nonUse tenYearsElapsed => tenYearsElapsed
  | .other => false
  | _ => true

inductive UsufructPropertyLossTreatment where
  | extinguished
  | totalLossInsuranceException
  | remainsOnRemainder
  deriving Repr, DecidableEq

def article1163LossTreatment (totalLoss insuredByUsufructuary : Bool) : UsufructPropertyLossTreatment :=
  if !totalLoss then .remainsOnRemainder
  else if insuredByUsufructuary then .totalLossInsuranceException
  else .extinguished

/-- Expropriation does not end the usufruct; the usufructuary receives indemnity
on condition of accounting at the end. -/
def article1164ExpropriationIndemnityAccountRequired (usufructPropertyExpropriated : Bool) :
    Bool :=
  usufructPropertyExpropriated

/-- The age-based term does not end early merely because the third person died. -/
def article1165AgeBasedTermEnds (dateThirdPersonWouldReachSpecifiedAgeArrived : Bool) : Bool :=
  dateThirdPersonWouldReachSpecifiedAgeArrived

def article1166SuccessiveUsufructExtinguished
    (lastUsufructuaryDiedOrLastLegalPersonDissolved : Bool) : Bool :=
  lastUsufructuaryDiedOrLastLegalPersonDissolved

def article1166JointExtinctionBenefitsBareOwner (oneJointUsufructuarysRightExtinguished : Bool) :
    Bool :=
  oneJointUsufructuarysRightExtinguished

/-- Return is in the condition of the property at the end of the usufruct. -/
def article1167ReturnToBareOwnerRequired (usufructEnded : Bool) : Bool :=
  usufructEnded

def article1167UsufructuaryLiableForLoss (lossDueToFault lossOutsideNormalUse : Bool) : Bool :=
  lossDueToFault || lossOutsideNormalUse

inductive UsufructAbuseJudicialOption where
  | absoluteExtinctionWithoutIndemnity
  | absoluteExtinctionWithImmediateIndemnity
  | absoluteExtinctionWithIndemnityByInstalments
  | forfeitureInFavourOfJointOrSuccessiveUsufructuary
  | conditionsForContinuance
  deriving Repr, DecidableEq

/-- Identifies the range of judicial options. The particular order depends on severity. -/
def article1168JudicialOptions (abuseWasteDeclineOrEndangermentOfBareOwnersRights : Bool) :
    List UsufructAbuseJudicialOption :=
  if abuseWasteDeclineOrEndangermentOfBareOwnersRights then
    [.absoluteExtinctionWithoutIndemnity, .absoluteExtinctionWithImmediateIndemnity,
      .absoluteExtinctionWithIndemnityByInstalments,
      .forfeitureInFavourOfJointOrSuccessiveUsufructuary, .conditionsForContinuance]
  else []

/-- Intervening creditors may offer to repair waste and provide security. -/
def article1168CreditorsMayInterveneToPreserveRights
    (creditorOfUsufructuary proceedingsUnderThisArticle : Bool) : Bool :=
  creditorOfUsufructuary && proceedingsUnderThisArticle

end QuebecLaw.Property

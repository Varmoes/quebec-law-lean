namespace QuebecLaw.Cooperatives.MemberBusinessAndRegulatoryFees

/-- Whether this archived regulation has been verified as applicable to the matter. -/
def archivedVersionApplies (verifiedApplicability : Prop) : Prop :=
  verifiedApplicability

/-- C-67.2, r. 1, s. 16. At least one half of total covered business is with members. -/
def memberBusinessThresholdMet (memberBusiness totalBusiness : Nat) : Prop :=
  memberBusiness ≤ totalBusiness ∧ totalBusiness ≤ 2 * memberBusiness

/-- Business classes enumerated by C-67.2, r. 1, s. 17. -/
inductive BusinessClass where
  | producerSupply
  | producerProcessingOrMarketing
  | ordinaryConsumer
  | funeralService
  | housing
  | work
  | shareholdingWorkers
  | shareholdingWorkersOneEstablishment
  | solidarityPersonalUse
  | solidarityProfessionalOrEnterpriseUse
  | solidarityProcessingOrMarketing
  | solidarityWorkers

/-- Metrics assigned to the listed business classes. -/
inductive BusinessMetric where
  | salesAndServiceRevenue
  | qualifyingPurchasesAndConsignments
  | funeralCount
  | dwellingsInUse
  | remuneration
  | companyRemuneration
  | companyEstablishmentRemuneration
  deriving DecidableEq

/-- C-67.2, r. 1, s. 17. Metric before any statutory inclusions or exclusions. -/
def businessMetric : BusinessClass → BusinessMetric
  | .producerSupply | .ordinaryConsumer | .solidarityPersonalUse |
      .solidarityProfessionalOrEnterpriseUse => .salesAndServiceRevenue
  | .producerProcessingOrMarketing | .solidarityProcessingOrMarketing =>
      .qualifyingPurchasesAndConsignments
  | .funeralService => .funeralCount
  | .housing => .dwellingsInUse
  | .work | .solidarityWorkers => .remuneration
  | .shareholdingWorkers => .companyRemuneration
  | .shareholdingWorkersOneEstablishment => .companyEstablishmentRemuneration

/-- C-67.2, r. 1, s. 17. Two alternative subsidiary tests for applying section 128.1. -/
def isSubsidiary (heldVotingStock issuedVotingStock : Nat) (mayElectBoardMajority : Prop) : Prop :=
  (heldVotingStock ≤ issuedVotingStock ∧ issuedVotingStock < 2 * heldVotingStock) ∨
    mayElectBoardMajority

/-- C-67.2, r. 1, s. 18. Ministerial application fees in the April 2026 snapshot. -/
def april2026ApplicationFeeDollars (articleAmendment : Bool) : Nat :=
  if articleAmendment then 80 else 295

/-- C-67.2, r. 1, s. 19. Retroactive dissolution revocation fee in the April 2026 snapshot. -/
def april2026RetroactiveRevocationFeeDollars : Nat :=
  330

/-- C-67.2, r. 1, s. 20. Round nonnegative adjusted fees to the nearest five dollars, ties up.
The input and result are both in cents. -/
def roundIndexedFeeCents (adjustedFeeCents : Nat) : Nat :=
  500 * ((adjustedFeeCents + 250) / 500)

/-- C-67.2, r. 1, s. 21. Filing and required registration inscription. -/
def documentRegistrationComplies
    (filedInEntityFile inscriptionRequired includesWordsDateAndAuthorizedSignature : Prop) :
    Prop :=
  filedInEntityFile ∧ (inscriptionRequired → includesWordsDateAndAuthorizedSignature)

/-- C-67.2, r. 1, s. 22. Identification of the predecessor instrument replaced. -/
def replacesOrder (orderNumber : String) : Prop :=
  orderNumber = "2560-83"

end QuebecLaw.Cooperatives.MemberBusinessAndRegulatoryFees

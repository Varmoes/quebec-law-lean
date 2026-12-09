namespace QuebecLaw.CivilProcedure

inductive SeizedSecurityForm where
  | issuedCertificate
  | requiredCertificateNotIssued
  | uncertificatedSecurity
  | securityEntitlement
  deriving DecidableEq, Repr

inductive SecuritiesSeizureRoute where
  | serveHolderAndIssuerOrQuebecTransferAgent
  | issuerMustIssueAndDeliverCertificate
  | serveIssuer
  | serveIntermediaryMaintainingDebtorAccount
  deriving DecidableEq, Repr

def article723SecuritiesSeizureRoute : SeizedSecurityForm → SecuritiesSeizureRoute
  | .issuedCertificate => .serveHolderAndIssuerOrQuebecTransferAgent
  | .requiredCertificateNotIssued => .issuerMustIssueAndDeliverCertificate
  | .uncertificatedSecurity => .serveIssuer
  | .securityEntitlement => .serveIntermediaryMaintainingDebtorAccount

inductive SecuredCreditorConnection where
  | possessesCertificate
  | namedInIssuerRegisterForUncertificatedSecurity
  | namedInDebtorAccountForSecurityEntitlement
  | other
  deriving DecidableEq, Repr

def article724MayServeSecuredCreditor
    (holdsSecurityOnAsset : Bool) (connection : SecuredCreditorConnection) : Bool :=
  holdsSecurityOnAsset && connection != .other

/-- Article 725. These rights are included when attached to the seized asset. -/
inductive AttachedSecuritiesRight where
  | interest
  | dividend
  | distribution
  | otherAttachedRight
  deriving DecidableEq, Repr

def article725SeizureExtendsToAttachedRight
    (securityOrEntitlementSeized : Bool) (_right : AttachedSecuritiesRight) : Bool :=
  securityOrEntitlementSeized

structure SecuritiesIssuerDeclaration where
  debtorHoldingCountDeclared : Bool
  extentPaidUpDeclared : Bool
  declaredUnpaidReturnsReported : Bool

def article726IssuerDeclarationCompliant (declaration : SecuritiesIssuerDeclaration) : Bool :=
  declaration.debtorHoldingCountDeclared && declaration.extentPaidUpDeclared &&
    declaration.declaredUnpaidReturnsReported

def article727TransferIntentionNoticeRequirementMet
    (thirdPersonHasCustody notifiedBailiffOfIntention : Bool) (daysAfterSeizure : Nat) : Bool :=
  !thirdPersonHasCustody || (notifiedBailiffOfIntention && decide (daysAfterSeizure ≤ 15))

inductive MediumSeizureOpposition where
  | noneFiled
  | dismissed
  | unresolvedOrUpheld
  deriving DecidableEq, Repr

def article728PreSaleDestructionAndMinutesRequired (opposition : MediumSeizureOpposition) : Bool :=
  opposition != .unresolvedOrUpheld

def article728ProfessionalOrderRepresentativeRequired
    (opposition : MediumSeizureOpposition) (documentsCoveredByProfessionalSecrecy : Bool) :
    Bool :=
  article728PreSaleDestructionAndMinutesRequired opposition && documentsCoveredByProfessionalSecrecy

end QuebecLaw.CivilProcedure

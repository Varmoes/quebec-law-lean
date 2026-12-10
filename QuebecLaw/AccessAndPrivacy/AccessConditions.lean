/-! Partial model of A-2.1, sections 11–17. -/
namespace QuebecLaw.AccessAndPrivacy.AccessConditions

structure FeeNotice where
  approximationGivenBeforeWork : Prop
  multipleDocuments : Prop
  transcriptionOrReproductionFeesItemized : Prop

/-- Section 11. A nonzero fee must fit the cost cap and the regulation, and the
public body must provide the required advance estimate. -/
def accessFeeCompliant (fee eligibleProductionOrTransmissionCost : Nat)
    (prescribedAndApplicantNotExempt : Prop) (notice : FeeNotice) : Prop :=
  fee = 0 ∨
    (fee ≤ eligibleProductionOrTransmissionCost ∧ prescribedAndApplicantNotExempt ∧
      notice.approximationGivenBeforeWork ∧
      (notice.multipleDocuments → notice.transcriptionOrReproductionFeesItemized))

/-- Section 12. This is a condition on exercising a right otherwise available. -/
def accessRespectsIntellectualProperty
    (otherwiseAvailable respectsIntellectualProperty : Prop) : Prop :=
  otherwiseAvailable ∧ respectsIntellectualProperty

inductive PublicationStatus where
  | alreadyPublishedOrDistributed
  | forthcomingWithinSixMonths
  | other

inductive AccessMethod where
  | onSite (duringRegularHours : Prop)
  | remote
  | sufficientInformation
  | loan (doesNotCompromisePublicationOrDistribution : Prop)

/-- Section 13. Sufficient information means information allowing the applicant
to consult or obtain the document as specified for the publication status. -/
def section13ProvidesAccessBy
    (producedByOrForPublicBody : Prop)
    (status : PublicationStatus) (method : AccessMethod) : Prop :=
  producedByOrForPublicBody ∧
    match status, method with
    | .other, _ => False
    | _, .onSite duringRegularHours => duringRegularHours
    | _, .remote | _, .sufficientInformation => True
    | .forthcomingWithinSixMonths, .loan preservesPublication => preservesPublication
    | .alreadyPublishedOrDistributed, .loan _ => False

/-- The section 13 modes leave section 16.1 access intact. -/
def section16Point1AccessPreserved (distributedUnder16Point1 : Prop) : Prop :=
  distributedUnder16Point1

/-- Section 14. Full refusal on the ground of restricted information alone is
permitted only when that information forms the substance of the document. -/
def fullRefusalOnRestrictedInformationAllowed
    (containsInformationThatMustOrMayBeWithheld restrictedInformationFormsSubstance : Prop) :
    Prop :=
  containsInformationThatMustOrMayBeWithheld ∧ restrictedInformationFormsSubstance

def partialDisclosureCompliant
    (containsInformationThatMustOrMayBeWithheld restrictedInformationFormsSubstance
      gaveAccessToDocument removedOnlyUnauthorizedInformation : Prop) : Prop :=
  (containsInformationThatMustOrMayBeWithheld ∧ ¬ restrictedInformationFormsSubstance) →
    gaveAccessToDocument ∧ removedOnlyUnauthorizedInformation

/-- Section 15. The document must be releasable without either operation. -/
def withinExistingDocumentScope (computationRequired comparisonRequired : Prop) : Prop :=
  ¬ computationRequired ∧ ¬ comparisonRequired

inductive ClassificationInstrument where
  | list | archivesActPlan
  deriving DecidableEq

/-- Section 16. The Archives Act plan substitutes for the ordinary list. -/
def requiredClassificationInstrument (archivesActScheduleParagraphOne : Bool) :
    ClassificationInstrument :=
  if archivesActScheduleParagraphOne then .archivesActPlan else .list

def classificationCompliant (archivesActScheduleParagraphOne : Bool)
    (instrument : ClassificationInstrument)
    (documentsRetrievable current sufficientlyPrecise : Prop) : Prop :=
  instrument = requiredClassificationInstrument archivesActScheduleParagraphOne ∧
    documentsRetrievable ∧ current ∧ sufficientlyPrecise

def classificationInformationAccessible (requested existenceConfirmationMayBeRefused : Prop) :
    Prop :=
  requested ∧ ¬ existenceConfirmationMayBeRefused

inductive WebDistributionBody where
  | lieutenantGovernor | nationalAssembly | designatedAssemblyOfficeholder | otherPublicBody

/-- Section 16.1. The measures duty applies independently of the presence of
documents or information identified by regulation. -/
def webDistributionCompliant (body : WebDistributionBody)
    (accessibleAndIdentified publishedThroughWebsite measuresImplemented : Prop) : Prop :=
  match body with
  | .otherPublicBody =>
    measuresImplemented ∧ (accessibleAndIdentified → publishedThroughWebsite)
  | _ => True

/-- Section 17. The index must include title, address and telephone for both
responsible persons for each public body. -/
def commissionIndexCompliant
    (distributed current accessOfficerDetailsForEachBody privacyOfficerDetailsForEachBody :
      Prop) : Prop :=
  distributed ∧ current ∧ accessOfficerDetailsForEachBody ∧ privacyOfficerDetailsForEachBody

end QuebecLaw.AccessAndPrivacy.AccessConditions

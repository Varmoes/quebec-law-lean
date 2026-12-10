namespace QuebecLaw.FarmLandAcquisition.RegistrationAndSchedules

def originalRepealApplies (sectionNumber : Nat)
    (inForceNovember1_1980 revisedChapterCommenced : Prop) : Prop :=
  sectionNumber ≠ 37 ∧ inForceNovember1_1980 ∧ revisedChapterCommenced

def declarationClauseComplies (section21InformationTogether requiredHeadingUsed : Prop) : Prop :=
  section21InformationTogether ∧ requiredHeadingUsed

structure AuthorizationDocuments where
  completedCommissionForm : Prop
  promiseCopyWhenApplicable : Prop
  datedSignedScalePlanWithRequiredDetails : Prop
  affidavitWithPurposeAndApplicableSettlementIntention : Prop
  writtenCertificationOfFormInformation : Prop
  incorporatingDocumentWhenApplicable : Prop

def submissionPackageComplies (documents : AuthorizationDocuments)
    (paidOnline certifiedChequeForPrescribedAmount : Prop) : Prop :=
  documents.completedCommissionForm ∧ documents.promiseCopyWhenApplicable ∧
    documents.datedSignedScalePlanWithRequiredDetails ∧
    (¬ paidOnline → certifiedChequeForPrescribedAmount) ∧
    documents.affidavitWithPurposeAndApplicableSettlementIntention ∧
    documents.writtenCertificationOfFormInformation ∧
    documents.incorporatingDocumentWhenApplicable

inductive ApplicantKind where
  | naturalPerson
  | corporationWithShareCapital
  | corporationWithoutShareCapital

def applicantInformationComplete (kind : ApplicantKind)
    (personalInformationAndPresenceDays corporateIdentityAndContactAndRepresentative
      nonresidentShareAndDirectorDetails nonresidentMembershipDetails : Prop) : Prop :=
  match kind with
  | .naturalPerson => personalInformationAndPresenceDays
  | .corporationWithShareCapital =>
      corporateIdentityAndContactAndRepresentative ∧ nonresidentShareAndDirectorDetails
  | .corporationWithoutShareCapital =>
      corporateIdentityAndContactAndRepresentative ∧ nonresidentMembershipDetails

def landInformationComplete
    (ownerIdentity lotDescriptionsAndAreas presentAndFutureUses permanentStructures
      productionInformationWhenApplicable priorAcquisitionAndAgreedCost
      landSuitabilityOpinionWhenApplicable : Prop) : Prop :=
  ownerIdentity ∧ lotDescriptionsAndAreas ∧ presentAndFutureUses ∧ permanentStructures ∧
    productionInformationWhenApplicable ∧ priorAcquisitionAndAgreedCost ∧
    landSuitabilityOpinionWhenApplicable

end QuebecLaw.FarmLandAcquisition.RegistrationAndSchedules

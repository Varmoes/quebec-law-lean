namespace QuebecLaw.FinancialDistribution.OriginalAlternativeDistributionForms

/-- Original Schedule 2 identifies the insurer, distributor and product and states these disclosures. -/
structure FactSheetFields where
  identifiesInsurerDistributorAndProduct : Prop
  explainsFreeChoice : Prop
  directsClientToProductSummary : Prop
  explainsDistributorRemuneration : Prop
  explainsRescissionAndFinancingEffects : Prop
  providesAuthorityContact : Prop
  preservesPrescribedText : Prop

/-- Original Schedule 2. Core form content. -/
def factSheetComplies (sheet : FactSheetFields) : Prop :=
  sheet.identifiesInsurerDistributorAndProduct ∧ sheet.explainsFreeChoice ∧
    sheet.directsClientToProductSummary ∧ sheet.explainsDistributorRemuneration ∧
    sheet.explainsRescissionAndFinancingEffects ∧ sheet.providesAuthorityContact ∧
    sheet.preservesPrescribedText

/-- Original Schedule 2. The stated disclosure threshold is strictly above thirty percent. -/
def remunerationAmountDisclosureRequired (remuneration insuranceAmount : Nat) : Prop :=
  30 * insuranceAmount < 100 * remuneration

/-- Original Schedule 3. Match each requested information category with a specific purpose. -/
def consentCategoryEntryComplies (descriptionOnReverse identifiesProductsAndServices
    oneSpecificPurpose separateEntryForEachPurpose allowsYesOrNo : Prop) : Prop :=
  descriptionOnReverse ∧ identifiesProductsAndServices ∧ oneSpecificPurpose ∧
    separateEntryForEachPurpose ∧ allowsYesOrNo

/-- Original Schedule 3. Telephone identification, script and completed form transmission. -/
def telephoneConsentFormComplies (daysAfterConsent : Nat)
    (mutualIdentification usesFormAsScript readsCategoryDescriptions completedFormSent : Prop) :
    Prop :=
  mutualIdentification ∧ usesFormAsScript ∧ readsCategoryDescriptions ∧
    completedFormSent ∧ daysAfterConsent ≤ 10

/-- Original Schedule 3. The electronic form may use a confirmation window instead of initials. -/
def electronicConsentFormComplies (initials confirmationWindow clientCanReadOrPrint : Prop) : Prop :=
  (initials ∨ confirmationWindow) ∧ clientCanReadOrPrint

/-- Original Schedule 3. The consent portion allows a duration chosen by the client. -/
def specificConsentFieldsComply (clientNamed durationSelected signedAndDated
    identifyingDetails instructionsForRevocation : Prop) : Prop :=
  clientNamed ∧ durationSelected ∧ signedAndDated ∧ identifyingDetails ∧ instructionsForRevocation

/-- Original Schedule 3. Fields in the optional model revocation notice. -/
def modelRevocationFieldsPresent (distributorNameAndAddress noticeDate originalConsentDate
    clientNameAndSignature caseIdentification : Prop) : Prop :=
  distributorNameAndAddress ∧ noticeDate ∧ originalConsentDate ∧ clientNameAndSignature ∧
    caseIdentification

end QuebecLaw.FinancialDistribution.OriginalAlternativeDistributionForms

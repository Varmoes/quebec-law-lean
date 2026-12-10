namespace QuebecLaw.PrivateEducation.Provisions184To243

inductive PersonKind where
  | natural
  | legal
  deriving DecidableEq, Repr

private def fineWithinRange (kind : PersonKind) (dollars naturalMin naturalMax legalMin legalMax : Nat) :
    Prop :=
  match kind with
  | .natural => naturalMin ≤ dollars ∧ dollars ≤ naturalMax
  | .legal => legalMin ≤ dollars ∧ dollars ≤ legalMax

/-- Date inputs are verified and encoded as YYYYMMDD. -/
def earliestLegacyExpiry : List Nat → Nat
  | [] => 19940630
  | first :: rest => rest.foldl min first

/-- E-9.1 s. 125. Discretionary withholding or cancellation grounds. -/
def ordinarySubsidyWithholdingAvailable (institutionSubsidy otherThanStudentTransport
    refusalOrNeglectOfInstitutionCondition
    failedToUseAvailableMeansAgainstReasonablyThreateningBehaviour : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (institutionSubsidy ∧ otherThanStudentTransport ∧
    (refusalOrNeglectOfInstitutionCondition ∨
    failedToUseAvailableMeansAgainstReasonablyThreateningBehaviour))

/-- E-9.1 s. 126. Eligibility bar tied to language-law noncompliance, level and school year. -/
def accreditedInstitutionIneligibleForLevelSubsidy (accreditedInstitution
    frenchCharterOrListedRegulationNoncompliance concernedLevelAndYear : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (accreditedInstitution ∧
    frenchCharterOrListedRegulationNoncompliance ∧ concernedLevelAndYear)

/-- E-9.1 s. 127. Transport subsidy withholding or cancellation authority. -/
def transportSubsidyWithholdingAvailable (studentTransportationSubsidy
    contraventionOfSection62Or92OrReferencedProvision : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (studentTransportationSubsidy ∧
    contraventionOfSection62Or92OrReferencedProvision)

/-- E-9.1 s. 128. Fine ranges for contravention of sections 10, 11 or 55. -/
def listedPermitOrContractOffenceFine (kind : PersonKind) (dollars : Nat)
    (contravenedSection10_11Or55 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (contravenedSection10_11Or55 ∧ fineWithinRange kind dollars 500
    5000 1000 10000)

/-- E-9.1 s. 129. Unpermitted representation about operating a covered private institution. -/
def unpermittedRepresentationFine (kind : PersonKind) (dollars : Nat) (noMatchingMinisterialPermit
    representedOperationOrAuthorityForCoveredEducation : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (noMatchingMinisterialPermit ∧
    representedOperationOrAuthorityForCoveredEducation ∧ fineWithinRange kind dollars 500 5000 1000
    10000)

/-- E-9.1 s. 129.1. Distinguishes the obstruction and misrepresentation branch from the section 115
    refusal branch. -/
def designatedPersonInterferenceFine (kind : PersonKind) (dollars : Nat)
    (hinderedOrMisledCoveredDesignate refusedMaterialsSection115DesignateMayRequire : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((hinderedOrMisledCoveredDesignate ∨
    refusedMaterialsSection115DesignateMayRequire) ∧ fineWithinRange kind dollars 500 5000 1000
    10000)

/-- E-9.1 s. 130. Fine ranges for an unauthorized permit transfer. -/
def unauthorizedPermitTransferFine (kind : PersonKind) (dollars : Nat) (transferredOwnPermit
    ministerAuthorized : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (transferredOwnPermit ∧ ¬ ministerAuthorized ∧ fineWithinRange
    kind dollars 100 500 200 1000)

/-- E-9.1 s. 131. Fine ranges for an institution's contravention. -/
def section56ContraventionFine (kind : PersonKind) (dollars : Nat) (institutionContravenedSection56
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (institutionContravenedSection56 ∧ fineWithinRange kind dollars
    100 500 200 1000)

/-- E-9.1 s. 132. Fine ranges for either enumerated provision. -/
def section22Or63ContraventionFine (kind : PersonKind) (dollars : Nat) (contravenedSection22Or63 :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (contravenedSection22Or63 ∧ fineWithinRange kind dollars 100
    2000 200 4000)

/-- E-9.1 s. 133. Fine ranges for the listed administrative provisions. -/
def administrativeContraventionFine (kind : PersonKind) (dollars : Nat)
    (contravenedSection59_67_68_70Or93 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (contravenedSection59_67_68_70Or93 ∧ fineWithinRange kind
    dollars 100 2000 200 4000)

/-- E-9.1 s. 134. Fine ranges for the knowing false-information branches. -/
def knowingFalseInformationFine (kind : PersonKind) (dollars : Nat)
    (knewInformationFalseOrMisleading suppliedUnderListedProvision
    allowedEntryInListedRecordOrSubmission : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (knewInformationFalseOrMisleading ∧
    (suppliedUnderListedProvision ∨ allowedEntryInListedRecordOrSubmission) ∧ fineWithinRange kind
    dollars 500 5000 1000 10000)

/-- E-9.1 s. 135. Fine ranges for an offence designated under a covered regulation. -/
def regulatoryContraventionFine (kind : PersonKind) (dollars : Nat)
    (institutionContravenedRegulationUnder111_5Or6 provisionDesignatedOffence : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (institutionContravenedRegulationUnder111_5Or6 ∧
    provisionDesignatedOffence ∧ fineWithinRange kind dollars 100 2000 200 4000)

/-- E-9.1 s. 135.1. Fine ranges for a covered offence, including the express subsequent-offence
    multiplier and all non-natural persons. -/
def prohibitedReprisalFine (dollars : Nat) (naturalPerson subsequentOffence : Bool)
    (coveredThreatIntimidationOrReprisalOrAttempt : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (coveredThreatIntimidationOrReprisalOrAttempt ∧ (let factor :=
    if subsequentOffence then 2 else 1; if naturalPerson then factor * 2000 ≤ dollars ∧ dollars ≤
    factor * 20000 else factor * 10000 ≤ dollars ∧ dollars ≤ factor * 250000))

/-- E-9.1 s. 136. Second-offence multiplier. -/
def secondOffenceFineDoubled (base doubled : Nat) (secondOffence : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (secondOffence ∧ doubled = 2 * base)

/-- E-9.1 s. 137. Deemed participation based on personal link to the constitutive act or omission.
    -/
def corporateOffenceParticipation (legalPersonCommittedActOffence directorOfficerOrRepresentative
    prescribedAuthorizedOrConsentedToActOrOmission : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (legalPersonCommittedActOffence ∧
    directorOfficerOrRepresentative ∧ prescribedAuthorizedOrConsentedToActOrOmission)

/-- E-9.1 s. 156. Transition for E-9 references, subject to context. -/
def predecessorReferenceRedirects (coveredDocument referenceToE9OrItsProvision
    contextIndicatesOtherwise : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredDocument ∧ referenceToE9OrItsProvision ∧ ¬
    contextIndicatesOtherwise)

/-- E-9.1 s. 157.1. Special duty basis, using the greater form of consideration. -/
def specialTransferDutyBasis (furnished stipulated basis : Nat)
    (transferorReligiousCommunityOrEducationNonProfit nonProfitPrivateEducationTransferee
    transferEnablesPrivateEducationUse : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (transferorReligiousCommunityOrEducationNonProfit ∧
    nonProfitPrivateEducationTransferee ∧ transferEnablesPrivateEducationUse ∧ basis = max
    furnished stipulated)

/-- E-9.1 s. 158. Deemed permit limited to covered services, with alternative dates or prior
    provision. -/
def predecessorDocumentDeemedPermit (listedLegacyPermitDeclarationOrRecognition
    servicesCoveredByNewAct validityBeginsOnOrAfterJuly1_1993 servicesDispensed1992_93 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (listedLegacyPermitDeclarationOrRecognition ∧
    servicesCoveredByNewAct ∧ (validityBeginsOnOrAfterJuly1_1993 ∨ servicesDispensed1992_93))

/-- E-9.1 s. 159. Earliest stated date, with June 30, 1994 fallback if none specified. -/
def transitionalPermitExpiryMatches (statedExpiryDates : List Nat) (expiryDate : Nat)
    (deemedPermitUnder158 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (deemedPermitUnder158 ∧ expiryDate = earliestLegacyExpiry
    statedExpiryDates)

/-- E-9.1 s. 160. Renewal under current Act and required rectification of permit mentions. -/
def transitionalPermitRenewalDutyComplies (coveredPermit renewalFollowsNewAct
    permitMentionsRectifiedForServicesAndTerminology subjectToStatutoryModifications : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredPermit ∧ renewalFollowsNewAct ∧
    permitMentionsRectifiedForServicesAndTerminology ∧ subjectToStatutoryModifications)

/-- E-9.1 s. 161. Deemed subsidy accreditation. -/
def legacySubsidyAccreditationDeemed (declarationOfPublicInterestOrGrantRecognitionMadeUnderE9 :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (declarationOfPublicInterestOrGrantRecognitionMadeUnderE9)

/-- E-9.1 s. 162. Double treatment of covered applications. -/
def legacyApplicationTreatedAsPermitAndAccreditation (legacyDeclarationOrRecognitionApplication
    intendedValidityAfterJune30_1993 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (legacyDeclarationOrRecognitionApplication ∧
    intendedValidityAfterJune30_1993)

/-- E-9.1 s. 163. Exact 1.25% increase for 1993–94. -/
def preschoolElementarySubsidyBase1993 (base1992 replacementBase : Nat)
    (coveredSection87PreschoolOrElementaryCalculation : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSection87PreschoolOrElementaryCalculation ∧ 80 *
    replacementBase = 81 * base1992)

/-- E-9.1 s. 164. Exact 1.25% increase for 1993–94. -/
def secondarySubsidyBase1993 (base1992 replacementBase : Nat) (coveredSection87SecondaryCalculation
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSection87SecondaryCalculation ∧ 80 * replacementBase =
    81 * base1992)

/-- E-9.1 s. 165. Half of qualifying 1992–93 base per term in 1993–94. -/
def collegeSubsidyBasePerTerm1993 (base1992 replacementBase : Nat)
    (coveredSection87FullTimeCollegeCalculation : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSection87FullTimeCollegeCalculation ∧ 2 *
    replacementBase = base1992)

/-- E-9.1 s. 166. Deemed authorization under s. -/
def legacySpecialEducationAuthorizationDeemed (qualifyingE9Section36DeclarationOrRecognition
    underSection88Calculation : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingE9Section36DeclarationOrRecognition ∧
    underSection88Calculation)

/-- E-9.1 s. 167. Transitional holdover. -/
def legacyCommissionMemberMayRemain (coveredFormerCommissionMember afterJune30_1993
    appointmentNotYetReplacedOrRenewed : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredFormerCommissionMember ∧ afterJune30_1993 ∧
    appointmentNotYetReplacedOrRenewed)

/-- E-9.1 s. 168. Limited advance implementation authority. -/
def advanceImplementationPowersAvailable (governmentMinisterOrPrivateInstitution
    coveredFunctionOrPower beforeJuly1_1993 toGiveActEffectFromJuly1_1993 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentMinisterOrPrivateInstitution ∧ coveredFunctionOrPower
    ∧ beforeJuly1_1993 ∧ toGiveActEffectFromJuly1_1993)

/-- E-9.1 s. 169. Continuity and termination of compatible instruments. -/
def compatiblePredecessorInstrumentContinues (coveredRegulationOrDecision
    appliesToPersonOrInstitutionGovernedByNewAct compatibleWithNewAct replacedOrRepealedUnderNewAct
    objectAchieved : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredRegulationOrDecision ∧
    appliesToPersonOrInstitutionGovernedByNewAct ∧ compatibleWithNewAct ∧ ¬
    replacedOrRepealedUnderNewAct ∧ ¬ objectAchieved)

/-- E-9.1 s. 170. Continuation of recognized program until permit expiry. -/
def legacyStudiesProgramMayContinue (privateInstitutionAuthorizedOnJune30_1993
    recognizedProgramUnderOldSection43Or44 permitStillInForce : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (privateInstitutionAuthorizedOnJune30_1993 ∧
    recognizedProgramUnderOldSection43Or44 ∧ permitStillInForce)

/-- E-9.1 s. 171. First sentence replacement, with exact nested 1993-07-01 commencement marker in
    both XMLs. -/
def predecessorPrivateEducationActReplaced (predecessorIsE9 onOrAfterJuly1_1993 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (predecessorIsE9 ∧ onOrAfterJuly1_1993)

/-- E-9.1 s. 172. Consumer Protection Act routing and regulatory exception. -/
def selfImprovementContractGovernedByConsumerDivision (successivePerformanceContract
    madeAfterDecember31_1992 providesSelfImprovementEducation
    qualifyingLaterRegulationProvidesContraryRule : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (successivePerformanceContract ∧ madeAfterDecember31_1992 ∧
    providesSelfImprovementEducation ∧ ¬ qualifyingLaterRegulationProvidesContraryRule)

/-- E-9.1 s. 173. Continued application of E-9 ss. -/
def legacyEducationalContractProtectionsContinue (coveredSection66EducationalContract
    madeBeforeJuly1_1993 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSection66EducationalContract ∧ madeBeforeJuly1_1993)

/-- E-9.1 s. 174. Statutory administrative allocation by ministerial jurisdiction. -/
def ministerAdministersWithinJurisdiction (educationMinisterOrHigherEducationMinister
    withinMinistersRespectiveJurisdiction : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (educationMinisterOrHigherEducationMinister ∧
    withinMinistersRespectiveJurisdiction)

/-- E-9.1 s. 175. No accommodation, derogation or adaptation in application of the specified
    section. -/
def accommodationOrDerogationProhibited (accommodationDerogationOrAdaptation concernsSection54_11_6
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (accommodationDerogationOrAdaptation ∧ concernsSection54_11_6)

/-- E-9.1 s. 175.1. Transition for continuing contracts and deemed s. -/
def continuingContractDeemedToIncludeSection68_1Obligation
    (coveredSection1_1To5EducationalServiceContract concludedBeforeOctober30_2025
    performanceContinuesAfterThatDate : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSection1_1To5EducationalServiceContract ∧
    concludedBeforeOctober30_2025 ∧ performanceContinuesAfterThatDate)

/-- E-9.1 s. 175.2. Statutory scope of the express Québec Charter override. -/
def quebecCharterOverrideSpecified (listedProvisionInSection175_2
    protectedSectionWithinC12Sections1Through38 : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (listedProvisionInSection175_2 ∧
    protectedSectionWithinC12Sections1Through38)

/-- E-9.1 s. 175.3. Express notwithstanding declaration and verified time applicability. -/
def constitutionalOverrideSpecified (listedProvisionInSection175_3
    constitutionalSection2Or7Through15 declarationHasVerifiedTemporalEffect : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (listedProvisionInSection175_3 ∧
    constitutionalSection2Or7Through15 ∧ declarationHasVerifiedTemporalEffect)

/-- E-9.1 s. 177. Separate fiscal-year and retroactive timing rules. -/
def integratedAmendmentTimingApplies (municipalFiscalYear : Nat) (sections139Through141
    onOrAfterJuly1_1993 section154 onOrAfterDecember17_1987 : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((sections139Through141 ∧ onOrAfterJuly1_1993 ∧ 1994 ≤
    municipalFiscalYear) ∨ (section154 ∧ onOrAfterDecember17_1987))

end QuebecLaw.PrivateEducation.Provisions184To243

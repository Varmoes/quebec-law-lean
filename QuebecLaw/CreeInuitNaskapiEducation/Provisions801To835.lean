namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions801To835

/-- Applicability of the archived rule to the facts is supplied separately. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- I-14, s. 687. Minister takes measures to provide education in the Naskapi school or another school for resident children whose parents are not beneficiaries. -/
def educationMeasuresForOtherResidentChildren (childResidesOnCategoryIAN parentsNotBeneficiaries : Prop) : Prop :=
  childResidesOnCategoryIAN ∧ parentsNotBeneficiaries

/-- I-14, s. 688. Government may designate a different school board to assume Naskapi school administration responsibilities. -/
def alternateBoardMayAdminister (governmentDesignatedBoard : Prop) : Prop :=
  governmentDesignatedBoard

/-- I-14, s. 689. This Part governs the responsible board's relevant functions. -/
def partAppliesToBoardFunctions (responsibleBoard pertainsToNaskapiSchoolOrBeneficiaries : Prop) : Prop :=
  responsibleBoard ∧ pertainsToNaskapiSchoolOrBeneficiaries

/-- I-14, s. 690. This Part prevails where a generally applicable law is inconsistent. -/
def partPrevailsOverGeneralLaw (beneficiarySubjectToGeneralLaw inconsistentWithPart : Prop) : Prop :=
  beneficiarySubjectToGeneralLaw ∧ inconsistentWithPart

/-- I-14, s. 691. Statutory French name and authorized Naskapi and English names. -/
def committeeDesignation (name : String) : Prop :=
  name ∈ ["Comité naskapi de l’éducation", "NASKAPI SKUDIMATUUN KAMAMOWIITONANOOCH", "Naskapi Education Committee"]

/-- I-14, s. 692. Five members, four elected and one appointed by the Naskapi party. -/
def committeeComposition (elected appointedByNaskapiParty members : Nat) : Prop :=
  elected = 4 ∧ appointedByNaskapiParty = 1 ∧ members = elected + appointedByNaskapiParty

/-- I-14, s. 693. Shared age, residence, capacity and beneficiary qualifications for voting and office. -/
def qualifiedVoterOrMember (residentOfCategoryIAN legallyCapable isNaskapiBeneficiary : Prop) (ageYears : Nat) : Prop :=
  residentOfCategoryIAN ∧ 18 ≤ ageYears ∧ legallyCapable ∧ isNaskapiBeneficiary

/-- I-14, s. 694. Ordinary two-year term and one-year first-term exception. -/
def committeeMemberTerm (firstMemberSelectedByLot : Bool) : Nat :=
  if firstMemberSelectedByLot then 1 else 2

/-- I-14, s. 695. Loss of qualification creates a vacancy to fill for remainder of term. -/
def qualificationLossCreatesVacancy (incumbent losesSection693Qualification : Prop) : Prop :=
  incumbent ∧ losesSection693Qualification

/-- I-14, s. 696. Ministerial fallback authority beyond committee's 60-day replacement period for an elected vacancy. -/
def electedVacancyMinisterMayAppoint (electedOfficeVacant : Prop) (daysSinceVacancy : Nat) : Prop :=
  electedOfficeVacant ∧ 60 < daysSinceVacancy

/-- I-14, s. 697. Naskapi customs and usages and Naskapi party supervision for committee elections. -/
def electionProcess (followsNaskapiCustomAndUsage supervisedByNaskapiParty : Prop) : Prop :=
  followsNaskapiCustomAndUsage ∧ supervisedByNaskapiParty

/-- I-14, s. 698. Committee appoints coordinator with ministerial approval of professional qualifications. -/
def coordinatorAppointment (appointedByCommittee ministerApprovesProfessionalQualifications : Prop) : Prop :=
  appointedByCommittee ∧ ministerApprovesProfessionalQualifications

/-- I-14, s. 699. Coordinator holds principal role. -/
def coordinatorIsPrincipal (isNaskapiEducationCoordinator : Prop) : Prop :=
  isNaskapiEducationCoordinator

/-- I-14, s. 700. Coordinator holds secretary and administrative officer roles. -/
def coordinatorCommitteeRoles (isNaskapiEducationCoordinator : Prop) : Prop :=
  isNaskapiEducationCoordinator

/-- I-14, s. 701. Committee chair entitled to sit on school board parents' committee. -/
def committeeChairCanSit (isNaskapiEducationCommitteeChair : Prop) : Prop :=
  isNaskapiEducationCommitteeChair

/-- I-14, s. 702. Budget constraint and written ministerial approval for instruction beyond Secondary II. -/
def secondaryLevelGate (withinBudget writtenMinisterApproval : Prop) (secondaryLevel : Nat) : Prop :=
  withinBudget ∧ (secondaryLevel ≤ 2 ∨ writtenMinisterApproval)

/-- I-14, s. 703. Approval and school board consultation gate for additional committee powers. -/
def additionalCommitteePower (oneOfEnumeratedPowers ministerApproves consultedBoard : Prop) : Prop :=
  oneOfEnumeratedPowers ∧ ministerApproves ∧ consultedBoard

/-- I-14, s. 704. Budget, location, local-authority proposal and ministerial acceptability for school site. -/
def schoolSiteCriteria (withinBudget onCategoryIAN proposedByNaskapiLocalAuthority acceptableToMinister : Prop) : Prop :=
  withinBudget ∧ onCategoryIAN ∧ proposedByNaskapiLocalAuthority ∧ acceptableToMinister

/-- I-14, s. 705. Both permanent-residence and population determinations required before construction. -/
def constructionPreconditions (permanentResidenceDeterminedUnderAgreement prospectiveResidentCountSatisfiesMinister : Prop) : Prop :=
  permanentResidenceDeterminedUnderAgreement ∧ prospectiveResidentCountSatisfiesMinister

/-- I-14, s. 706. Budget approval and §702(c) conditions for secondary programs serving children of resident beneficiaries. -/
def secondaryProgramPrerequisites (ministerBudgetApproval conformsToSection702c forChildrenOfResidentBeneficiaries : Prop) : Prop :=
  ministerBudgetApproval ∧ conformsToSection702c ∧ forChildrenOfResidentBeneficiaries

/-- I-14, s. 707. Need and Ministry policy for special adult courses or remedial programs for children. -/
def specialCourseOrRemedialProgram (required followsMinistryPolicy eligibleAdultOrChild : Prop) : Prop :=
  required ∧ followsMinistryPolicy ∧ eligibleAdultOrChild

/-- I-14, s. 708. Ministerial authority to allow qualifying exception to standard teacher credentials. -/
def ministerMayAuthorizeTeacherException (qualifiedNaskapiBeneficiariesUnavailable candidateIsNaskapiBeneficiary appointmentAtNaskapiSchool : Prop) : Prop :=
  qualifiedNaskapiBeneficiariesUnavailable ∧ candidateIsNaskapiBeneficiary ∧ appointmentAtNaskapiSchool

/-- I-14, s. 709. Committee consultation before the Minister makes training available. -/
def teacherTrainingConsultation (ministerConsultedCommittee : Prop) : Prop :=
  ministerConsultedCommittee

/-- I-14, s. 710. Textual rule for Naskapi and other community instruction languages used January 31, 1978. -/
def historicalInstructionLanguage (languageIsNaskapi usedForInstructionInCommunityOn1978Jan31 : Prop) : Prop :=
  languageIsNaskapi ∨ usedForInstructionInCommunityOn1978Jan31

/-- I-14, s. 711. Discretionary school attendance exemption after committee certification of family support. -/
def committeeMayExemptAttendance (childIsNaskapi committeeCertifiesFamilySupport : Prop) : Prop :=
  childIsNaskapi ∧ committeeCertifiesFamilySupport

/-- I-14, s. 712. Exemption from moral or religious instruction on parents' conscience-based request. -/
def conscienceBasedInstructionExemption (childAttendsSchool parentalRequestForConscience : Prop) : Prop :=
  childAttendsSchool ∧ parentalRequestForConscience

/-- I-14, s. 713. Committee prepares annual budget and submits it for approval before incorporation. -/
def budgetSubmissionBeforeIncorporation (annualBudgetPreparedByCommittee submittedForMinisterApprovalBeforeIncorporation : Prop) : Prop :=
  annualBudgetPreparedByCommittee ∧ submittedForMinisterApprovalBeforeIncorporation

/-- I-14, s. 714. Residence for qualifying coordinator and teachers recruited outside Schefferville area. -/
def residenceMustBeProvided (coordinatorOrNaskapiSchoolTeacher recruitedOutsideScheffervilleArea : Prop) : Prop :=
  coordinatorOrNaskapiSchoolTeacher ∧ recruitedOutsideScheffervilleArea

/-- I-14, s. 715. Continue services and programs under Agreement subsections 11.20 and 11.20A. -/
def legacyProgramsContinue (availableToNaskapiBeneficiariesOn1978Jan31 continuationUnderAgreement : Prop) : Prop :=
  availableToNaskapiBeneficiariesOn1978Jan31 ∧ continuationUnderAgreement

/-- I-14, s. 716. Operating and capital budgets plus school construction capital funded under Agreement subsection 11.24. -/
def agreementFunding (annualSchoolCapitalOrOperatingBudget schoolConstructionCapital : Prop) : Prop :=
  annualSchoolCapitalOrOperatingBudget ∨ schoolConstructionCapital

/-- I-14, s. 717. Default ten clear days before event for notice receipt by committee. -/
def schoolNoticeTiming (naskapiSchoolNotice contraryLawOrRegulation : Prop) (clearDays : Nat) : Prop :=
  naskapiSchoolNotice ∧ ¬ contraryLawOrRegulation ∧ 10 ≤ clearDays

/-- I-14, s. 718. School board cannot levy taxes within Category IA-N. -/
def taxLevyProhibited (schoolBoardLevy insideCategoryIAN : Prop) : Prop :=
  schoolBoardLevy ∧ insideCategoryIAN

/-- I-14, s. 719. Agreement provisional measures until §§687–703 and 706–718 commence. -/
def provisionalAgreementMeasures (beforeSpecifiedSectionsComeIntoForce : Prop) : Prop :=
  beforeSpecifiedSectionsComeIntoForce

end QuebecLaw.CreeInuitNaskapiEducation.Provisions801To835

namespace QuebecLaw.MedicalAct.Provisions001To051

/-- Verify the legal edition, legal applicability and applicable statutory or transitional rules. -/
def inApplicableEdition (editionVerified legalApplicabilityVerified scopedRule : Prop) : Prop :=
  editionVerified ∧ legalApplicabilityVerified ∧ scopedRule

/-- M-9, s. 1. Statutory meaning of Order under the Act. -/
def section1 (orderName : String) : Prop :=
  orderName = "Ordre des médecins du Québec"

/-- M-9, s. 2. Physicians qualified to practise in Québec constitute the professional order. -/
def section2 (qualifiedToPractiseMedicineInQuebec : Prop) : Prop :=
  qualifiedToPractiseMedicineInQuebec

/-- M-9, s. 3. Professional Code governance subject to this Act. -/
def section3 (coveredOrderOrMember ruleUnderProfessionalCode inconsistentMedicalActProvision : Prop) : Prop :=
  coveredOrderOrMember ∧ ruleUnderProfessionalCode ∧ ¬ inconsistentMedicalActProvision

/-- M-9, s. 4. Montréal default or another Québec location designated by valid regulation. -/
def section4 (officeInMontreal otherQuebecLocationDesignatedByRegulation : Prop) : Prop :=
  officeInMontreal ∨ otherQuebecLocationDesignatedByRegulation

/-- M-9, s. 5. Proceeding against Order served on secretary or assistant at head office. -/
def section5 (servedAtHeadOffice servedOnSecretaryOrAssistant : Prop) : Prop :=
  servedAtHeadOffice ∧ servedOnSecretaryOrAssistant

/-- M-9, s. 6. Board consists of president and 14 other directors. -/
def section6 (presidents otherDirectors : Nat) : Prop :=
  presidents = 1 ∧ otherDirectors = 14

/-- M-9, s. 7. Eleven elected and four Office-appointed directors. -/
def section7 (elected officeAppointed : Nat) : Prop :=
  elected = 11 ∧ officeAppointed = 4

/-- M-9, s. 9. President chosen by secret ballot from elected directors. -/
def section9 (candidateIsElectedDirector secretBallot : Prop) : Prop :=
  candidateIsElectedDirector ∧ secretBallot

/-- M-9, s. 10. Biennial elections on first Wednesday in October. -/
def section10 (intervalYears : Nat) (heldFirstWednesdayOctober : Prop) : Prop :=
  intervalYears = 2 ∧ heldFirstWednesdayOctober

/-- M-9, s. 11. Office’s appointment selection synchronized with elected director elections. -/
def section11 (selectionCoincidesWithElectedDirectorElection : Prop) : Prop :=
  selectionCoincidesWithElectedDirectorElection

/-- M-9, s. 12. Four-year term for elected and appointed directors. -/
def section12 (termYears : Nat) : Prop :=
  termYears = 4

/-- M-9, s. 13. Biennial vice-presidential designation by secret ballot at first eligible meeting. -/
def section13 (intervalYears : Nat) (firstEligibleBoardMeeting secretBallot : Prop) : Prop :=
  intervalYears = 2 ∧ firstEligibleBoardMeeting ∧ secretBallot

/-- M-9, s. 14. Vice-president substitutes when president absent or unable to act. -/
def section14 (presidentAbsent presidentUnableToAct : Prop) : Prop :=
  presidentAbsent ∨ presidentUnableToAct

/-- M-9, s. 14.1. Discretionary disclosure to Minister or Santé Québec on request for necessary information. -/
def section14_1 (presidentOrDelegate requestedByAuthorizedRecipient informationConsideredNecessary : Prop) : Prop :=
  presidentOrDelegate ∧ requestedByAuthorizedRecipient ∧ informationConsideredNecessary

/-- M-9, s. 15. Board advisory duty to statutory recipient. -/
def section15 (adviceOnCoveredMatter directedToMinisterOrSanteQuebec : Prop) : Prop :=
  adviceOnCoveredMatter ∧ directedToMinisterOrSanteQuebec

/-- M-9, s. 16. Board’s medical care quality inquiry authority under enumerated duties. -/
def section16 (withinEnumeratedSection15Duties inquiryConcernsQualityInCoveredCentre : Prop) : Prop :=
  withinEnumeratedSection15Duties ∧ inquiryConcernsQualityInCoveredCentre

/-- M-9, s. 17. Prohibition on obstructing or misleading committee member acting in role. -/
def section17 (section16CommitteeMember performingDuties hinderedOrMisled : Prop) : Prop :=
  section16CommitteeMember ∧ performingDuties ∧ hinderedOrMisled

/-- M-9, s. 18. Three categories of permissible board inquiry. -/
def section18 (medicalDeontology memberDiscipline professionalDignity : Prop) : Prop :=
  medicalDeontology ∨ memberDiscipline ∨ professionalDignity

/-- M-9, s. 18.1. Relevant inquiry, inspection or syndic information sent to the appropriate institution council. -/
def section18_1 (authorizedSource physicianAttachedToInstitution boardConsidersUsefulToCouncil : Prop) : Prop :=
  authorizedSource ∧ physicianAttachedToInstitution ∧ boardConsidersUsefulToCouncil

/-- M-9, s. 18.2. Board quality oversight for activities conducted under regulatory authorization. -/
def section18_2 (activityWithinSecondParagraphOf31 personAuthorizedUnderBoardRegulation : Prop) : Prop :=
  activityWithinSecondParagraphOf31 ∧ personAuthorizedUnderBoardRegulation

/-- M-9, s. 19. Regulation may authorize specified non-physician classes for reserved activities. -/
def section19 (activityWithinSecondParagraphOf31 nonPhysicianClass permittedUnderRegulation : Prop) : Prop :=
  activityWithinSecondParagraphOf31 ∧ nonPhysicianClass ∧ permittedUnderRegulation

/-- M-9, s. 20. Regulatory power over required training for physician acupuncture practice. -/
def section20 (boardRegulation trainingForPhysiciansSeekingAcupuncturePractice : Prop) : Prop :=
  boardRegulation ∧ trainingForPhysiciansSeekingAcupuncturePractice

/-- M-9, s. 25. Board selects secretary from Order membership. -/
def section25 (boardChoosesSecretary candidateIsMember : Prop) : Prop :=
  boardChoosesSecretary ∧ candidateIsMember

/-- M-9, s. 26. Secretary is depositary of Order records. -/
def section26 (secretaryIsDepositaryOfOrderRecords : Prop) : Prop :=
  secretaryIsDepositaryOfOrderRecords

/-- M-9, s. 27. Authenticity of certificate signed by secretary or assistant. -/
def section27 (certificateSignedBySecretary certificateSignedByAssistantSecretary : Prop) : Prop :=
  certificateSignedBySecretary ∨ certificateSignedByAssistantSecretary

/-- M-9, s. 28. Secretary certificate establishes registration for covered persons. -/
def section28 (coveredStudentTraineeOrSpecializedStudy certificateIssuedBySecretary : Prop) : Prop :=
  coveredStudentTraineeOrSpecializedStudy ∧ certificateIssuedBySecretary

/-- M-9, s. 29. Student qualification via either education pathway plus registration conditions. -/
def section29 (qualifiedBachelorsDegree qualifiedCollegeDiploma registrationFormalitiesMet : Prop) : Prop :=
  (qualifiedBachelorsDegree ∨ qualifiedCollegeDiploma) ∧ registrationFormalitiesMet

/-- M-9, s. 30. Board may revoke registration certificate in accordance with regulations. -/
def section30 (revocationByBoard inAccordanceWithSection19Regulations : Prop) : Prop :=
  revocationByBoard ∧ inAccordanceWithSection19Regulations

/-- M-9, s. 31. Two parts of the legal definition of medical practice. -/
def section31 (assessesOrDiagnosesHealthDeficiency preventsOrTreatsIllness : Prop) : Prop :=
  assessesOrDiagnosesHealthDeficiency ∨ preventsOrTreatsIllness

/-- M-9, s. 33. Ordinary permit application, registration or exception, and Professional Code requirements. -/
def section33 (applies holdsRegistrationCertificate registrationException professionalCodeRequirements : Prop) : Prop :=
  applies ∧ (holdsRegistrationCertificate ∨ registrationException) ∧ professionalCodeRequirements

/-- M-9, s. 34. Temporary permit for eligible health sciences professor limited to engagement. -/
def section34 (doesNotMeetSection33 healthSciencesProfessorAtQuebecUniversity boardConditions metDuringEngagement : Prop) : Prop :=
  doesNotMeetSection33 ∧ healthSciencesProfessorAtQuebecUniversity ∧ boardConditions ∧ metDuringEngagement

/-- M-9, s. 35. Annual restrictive permit on board conditions for applicant outside §33. -/
def section35 (termYears : Nat) (doesNotMeetSection33 boardConditions : Prop) : Prop :=
  termYears = 1 ∧ doesNotMeetSection33 ∧ boardConditions

/-- M-9, s. 37. Specialist certificate application requires permit, registration or exception, and Code compliance. -/
def section37 (holdsPermit applies holdsRegistrationCertificate registrationException professionalCodeRequirements : Prop) : Prop :=
  holdsPermit ∧ applies ∧ (holdsRegistrationCertificate ∨ registrationException) ∧ professionalCodeRequirements

/-- M-9, s. 38. Physician authority to issue attestations concerning provision of medication. -/
def section38 (physician attestationConcernsProvisionOfMedication : Prop) : Prop :=
  physician ∧ attestationConcernsProvisionOfMedication

/-- M-9, s. 39. Prosthesis sales prohibited except contact lenses. -/
def section39 (physician sellsProsthesis saleIsContactLenses : Prop) : Prop :=
  physician ∧ sellsProsthesis → saleIsContactLenses

/-- M-9, s. 40. Prohibition tied to refusal of composition disclosure or submission of sample. -/
def section40 (physician proposesCoveredMedication refusesCompositionOrSampleDisclosure : Prop) : Prop :=
  physician ∧ proposesCoveredMedication ∧ refusesCompositionOrSampleDisclosure

/-- M-9, s. 40.1. Acupuncturist titles limited to physicians with prescribed training. -/
def section40_1 (physician claimsAcupuncturistStatus receivedTrainingUnderSection20 : Prop) : Prop :=
  physician ∧ claimsAcupuncturistStatus → receivedTrainingUnderSection20

/-- M-9, s. 41. Practice under own name or recognized partnership name. -/
def section41 (usesOwnName usesPhysicianPartnersName : Prop) : Prop :=
  usesOwnName ∨ usesPhysicianPartnersName

/-- M-9, s. 42. Protection from compelled disclosure of professionally revealed information. -/
def section42 (physician informationRevealedInProfessionalCapacity : Prop) : Prop :=
  physician ∧ informationRevealedInProfessionalCapacity

/-- M-9, s. 42.1. Working physician submits proposed local conditions for authorized activities outside covered institutions. -/
def section42_1 (memberAuthorizedUnder19b activityOutsideCoveredInstitution workingPhysicianSubmitsProposedLocalConditions : Prop) : Prop :=
  memberAuthorizedUnder19b ∧ activityOutsideCoveredInstitution → workingPhysicianSubmitsProposedLocalConditions

/-- M-9, s. 43. Medical activity reservation subject to rights and statutory exceptions. -/
def section43 (reservedActivity isPhysician expresslyAuthorizedOtherProfessional statutoryException : Prop) : Prop :=
  reservedActivity → isPhysician ∨ expresslyAuthorizedOtherProfessional ∨ statutoryException

/-- M-9, s. 45. Professional Code §188 liability for each contravention of §43. -/
def section45 (contravenesSection43 : Prop) : Prop :=
  contravenesSection43

end QuebecLaw.MedicalAct.Provisions001To051

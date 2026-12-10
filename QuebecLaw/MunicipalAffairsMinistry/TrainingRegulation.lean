namespace QuebecLaw.MunicipalAffairsMinistry.TrainingRegulation

def ordinaryDeadlineMonths : Nat := 9

def extensionAuthorized (justified : Prop) (additionalMonths : Nat) : Prop :=
  justified ∧ additionalMonths ≤ 6

def extensionNoticeRequired (decisionToExtend : Prop) : Prop :=
  decisionToExtend

def ministerialTrainingEligible (recognizedInstructor approvedContent : Prop) : Prop :=
  recognizedInstructor ∧ approvedContent

def electiveTrainingEligible (councilApproved criteriaEvaluated relevantSubject : Prop) : Prop :=
  councilApproved ∧ criteriaEvaluated ∧ relevantSubject

def initialTermTrainingSatisfied
    (participatedInEligibleScheduleOneTraining : Prop) (elapsedMonths : Nat) : Prop :=
  participatedInEligibleScheduleOneTraining ∧ elapsedMonths ≤ ordinaryDeadlineMonths

def subsequentTermTrainingSatisfied
    (participatedInEligibleScheduleTwoTraining participatedInEligibleElective : Prop)
    (compulsoryElapsedMonths electiveElapsedMonths electiveMinutes : Nat) : Prop :=
  participatedInEligibleScheduleTwoTraining ∧ participatedInEligibleElective ∧
    compulsoryElapsedMonths ≤ ordinaryDeadlineMonths ∧ electiveElapsedMonths ≤ ordinaryDeadlineMonths ∧
    60 ≤ electiveMinutes

def ministerMayWithdrawApproval
    (updateRequested instructorNotified reasonableTimeGranted expired noResponse : Prop) : Prop :=
  updateRequested ∧ instructorNotified ∧ reasonableTimeGranted ∧ expired ∧ noResponse

def municipalityPaysEligibleTrainingCosts (eligibleParticipation : Prop) : Prop :=
  eligibleParticipation

def instructorOwesCertificate (eligibleParticipation : Prop) : Prop :=
  eligibleParticipation

def initialTrainingRequirementApplies (atOrAfter2025GeneralElection : Prop) : Prop :=
  atOrAfter2025GeneralElection

def scheduleOneDurationSatisfied
    (municipalOperation institutionalRelations finances planning : Nat) : Prop :=
  90 ≤ municipalOperation ∧ 120 ≤ institutionalRelations ∧ 120 ≤ finances ∧ 120 ≤ planning

def scheduleTwoDurationSatisfied (institutionalRelations legalDevelopments : Nat) : Prop :=
  60 ≤ institutionalRelations ∧ 60 ≤ legalDevelopments

end QuebecLaw.MunicipalAffairsMinistry.TrainingRegulation

namespace QuebecLaw.CivilProcedure

/-- Applies to updates necessitated by replacement of concepts predating the new Code. -/
structure CompilationUpdateConsultation where
  consultationPublishedOnOfficialPublishersWebsite : Prop
  publicationAtLeastSixMonthsBeforePlannedUpdate : Prop
  natureAndScopeOfPlannedUpdatesExplained : Prop
  consultationTabledInNationalAssembly : Prop
  submittedCommentsReceived : Prop
  statutoryInformationNotePublishedBeforeUpdate : Prop

def article783_compilationUpdateConsultationRequirements
    (consultation : CompilationUpdateConsultation) : Prop :=
  consultation.consultationPublishedOnOfficialPublishersWebsite ∧
    consultation.publicationAtLeastSixMonthsBeforePlannedUpdate ∧
    consultation.natureAndScopeOfPlannedUpdatesExplained ∧
    consultation.consultationTabledInNationalAssembly ∧
    consultation.submittedCommentsReceived ∧
    consultation.statutoryInformationNotePublishedBeforeUpdate

end QuebecLaw.CivilProcedure

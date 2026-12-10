import QuebecLaw.Referendum.Appendix2SupplementEarly

namespace QuebecLaw.Referendum.Appendix2SupplementEarly

example : amendmentInstructions .french 1 =
    [.replace (.subparagraph 5) "Loi sur la consultation populaire (chapitre C-64.1)"
      "Loi électorale (chapitre E-3.3)"] := by decide

example : amendmentInstructions .english 1 =
    [.replace (.subparagraphIn 1 5) "Referendum Act (chapter C-64.1)" "Election Act (chapter E-3.3)"] :=
  by decide

example : (amendmentInstructions .french 134).length = 2 := by decide

example : (amendmentInstructions .english 147).length = 2 := by decide

example :
    (amendmentInstructions .english 135).head?.bind
      (fun amendment => replaceUniqueInFragment amendment "particulars that will be contained in the writ") =
    some "question that will appear on the writ" := by native_decide

example :
    (amendmentInstructions .french 97).head?.bind
      (fun amendment => replaceUniqueInFragment amendment "Avis de l’entité autorisée") =
    some "Avis du comité national" := by native_decide

example :
    replaceUniqueInFragment (.replace (.paragraph 2) "an election period" "a referendum period")
      "an election period or an election period" = none := by native_decide

example :
    (amendmentInstructions .english 87).head?.bind
      (fun amendment => deleteListedParagraph amendment ["first", "second", "third"]) =
    some ["first", "third"] := by decide

example :
    (amendmentInstructions .french 186).head?.bind
      (fun amendment => deleteListedParagraph amendment ["first", "second", "third"]) =
    some ["second", "third"] := by decide

example : deleteListedParagraph (.deleteParagraph 2) ["first"] = none := by decide

example : ¬ verifiedInstruction ⟨False⟩ .english 87 (.deleteParagraph 2) True := by
  simp [verifiedInstruction]

example : verifiedInstruction ⟨True⟩ .english 87 (.deleteParagraph 2) True := by
  simp [verifiedInstruction, amendmentInstructions]

end QuebecLaw.Referendum.Appendix2SupplementEarly

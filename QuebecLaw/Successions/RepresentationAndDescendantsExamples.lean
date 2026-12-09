import QuebecLaw.Successions.RepresentationAndDescendants

namespace QuebecLaw.Successions

example : article661RepresentationPermitted .allChildrenPredeceasedOrUnworthy 20 = true := rfl
example : article661RepresentationPermitted .descendantsOfRepresentedChildCompeteWithChildren 2 =
    true := rfl
example : article662RepresentationForAscendantPermitted = false := rfl
example : article662NearerAscendantExcludes true 1 2 = true := rfl
example : article662NearerAscendantExcludes false 1 2 = false := rfl
example : article663RepresentationDepthQualifies .privileged 1 = true := rfl
example : article663RepresentationDepthQualifies .privileged 2 = false := rfl
example : article663RepresentationDepthQualifies .ordinary 2 = true := rfl
example : article664RenunciationAllowsRepresentation true false = false := rfl
example : article664RenunciationAllowsRepresentation false true = true := rfl
example : article665ShareAlongRootPath [2, 3] 2 = some ⟨1, 12⟩ := rfl
example : article665ShareAlongRootPath [2, 0] 2 = none := rfl
example : article666Shares true = some ⟨⟨1, 3⟩, ⟨2, 3⟩⟩ := rfl
example : article667DescendantsShare true true = some ⟨1, 1⟩ := rfl
example : article668PartitionMethod false true = some .perHead := rfl
example : article668PartitionMethod true false = some .byRoots := rfl
example : article669CloserDescendantExcludes false 1 2 = true := rfl
example : article669CloserDescendantExcludes true 1 2 = false := rfl
example : article670PrivilegedClass .parent = some .privilegedAscendant := rfl
example : article670PrivilegedClass (.descendantOfSibling 1) = some .privilegedCollateral := rfl
example : article670PrivilegedClass (.descendantOfSibling 2) = none := rfl

end QuebecLaw.Successions

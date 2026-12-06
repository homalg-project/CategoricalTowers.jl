
```jldoctest NerveTruncatedInDegree2.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> Delta2 = SimplicialCategoryTruncatedInDegree( 2 )
PathCategory( FinQuiver(
  "Delta(C0,C1,C2)[id:C1→C0,s:C0→C1,t:C0→C1,
                   is:C2→C1,it:C2→C1,
                   ps:C1→C2,pt:C1→C2,mu:C1→C2]" ) )
/ [ s⋅id == id(C0), t⋅id == id(C0), ps⋅is == id(C1), ... ]

julia> ViewObj( DefiningRelations( Delta2 ) )
[ [ s⋅id:(C0) → (C0), id(C0):(C0) → (C0) ],
  [ t⋅id:(C0) → (C0), id(C0):(C0) → (C0) ],
  [ ps⋅is:(C1) → (C1), id(C1):(C1) → (C1) ],
  [ pt⋅it:(C1) → (C1), id(C1):(C1) → (C1) ],
  [ is⋅id:(C2) → (C0), it⋅id:(C2) → (C0) ],
  [ pt⋅is:(C1) → (C1), id⋅t:(C1) → (C1) ],
  [ ps⋅it:(C1) → (C1), id⋅s:(C1) → (C1) ],
  [ s⋅pt:(C0) → (C2), t⋅ps:(C0) → (C2) ],
  [ s⋅mu:(C0) → (C2), s⋅ps:(C0) → (C2) ],
  [ t⋅mu:(C0) → (C2), t⋅pt:(C0) → (C2) ],
  [ mu⋅is:(C1) → (C1), id(C1):(C1) → (C1) ],
  [ mu⋅it:(C1) → (C1), id(C1):(C1) → (C1) ] ]

julia> Size( Delta2 )
31

julia> N = NerveTruncatedInDegree2( Delta2 )
<An object in PreSheaves( PathCategory( FinQuiver(
  "Delta(C0,C1,C2)[id:C1→C0,s:C0→C1,t:C0→C1,
                   is:C2→C1,it:C2→C1,
                   ps:C1→C2,pt:C1→C2,mu:C1→C2]" ) )
/ [ s⋅id == id(C0), t⋅id == id(C0), ps⋅is == id(C1), ... ],
 SkeletalFinSets )>

julia> IsWellDefined( N )
true

julia> N.C0
|3|

julia> Display( N.C0 )
{ 0, 1, 2 }

julia> N.C1
|31|

julia> Display( N.C1 )
{ 0,..., 30 }

julia> N.C2
|393|

julia> Display( N.C2 )
{ 0,..., 392 }

julia> N.id
|3| → |31|

julia> Display( N.id )
{ 0, 1, 2 } ⱶ[ 0, 5, 21 ]→ { 0,..., 30 }

julia> PSh = CapCategory( N )
PreSheaves( PathCategory( FinQuiver( "Delta(C0,C1,C2)[id:C1→C0,
s:C0→C1,t:C0→C1,is:C2→C1,it:C2→C1,ps:C1→C2,pt:C1→C2,
mu:C1→C2]" ) ) / [ s⋅id == id(C0), t⋅id == id(C0), ps⋅is == id(C1), ... ],
SkeletalFinSets )

julia> IntCat = CategoryOfInternalCategories( PSh,
                          RangeCategoryOfHomomorphismStructure( Delta2 ) )
FullSubcategoryByObjectMembershipFunction(
PreSheaves( PathCategory( FinQuiver(
  "Delta(C0,C1,C2)[id:C1→C0,s:C0→C1,t:C0→C1,
                   is:C2→C1,it:C2→C1,
                   ps:C1→C2,pt:C1→C2,mu:C1→C2]" ) )
/ [ s⋅id == id(C0), t⋅id == id(C0), ps⋅is == id(C1), ... ],
SkeletalFinSets ), ObjectMembershipFunction )

julia> IsWellDefined( N / IntCat )
true

```


```jldoctest CategoryFromNerveData.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> C = SimplicialCategoryTruncatedInDegree( 2 )
PathCategory( FinQuiver( "Delta(C0,C1,C2)[id:C1→C0,
s:C0→C1,t:C0→C1,is:C2→C1,it:C2→C1,ps:C1→C2,pt:C1→C2,
mu:C1→C2]" ) ) / [ s⋅id == id(C0), t⋅id == id(C0),
ps⋅is == id(C1), ... ]

julia> Delta2 = CategoryFromNerveData( C )
PathCategory( FinQuiver(
  "Delta(C0,C1,C2)[id:C1→C0,s:C0→C1,t:C0→C1,
                   is:C2→C1,it:C2→C1,
                   ps:C1→C2,pt:C1→C2,mu:C1→C2]" ) )
/ [ s⋅id == id(C0), t⋅id == id(C0), ps⋅is == id(C1), ... ]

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

```

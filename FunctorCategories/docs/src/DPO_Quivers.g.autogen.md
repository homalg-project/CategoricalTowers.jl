
```jldoctest DPO_Quivers.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> true
true

julia> L = CreateQuiver( 3, [ 1,0,  2,0,  2,2 ] )
<An object in FinQuivers>

julia> R = CreateQuiver( 4, [ 0,1,  2,0,  0,3 ] )
<An object in FinQuivers>

julia> l = Subobject( L, [ 0, 1 ], [ ] )
<A morphism in FinQuivers>

julia> r = Subobject( R, [ 0, 1 ], [ ] )
<A morphism in FinQuivers>

julia> G = CreateQuiver( 4, [ 1,0,  3,0,  3,3,  2,0,  2,1 ] )
<An object in FinQuivers>

julia> m = Subobject( G, [ 3, 1, 2 ] )
<A morphism in FinQuivers>

julia> Source( m ) == L
true

julia> p = DPO( m, l, r );

julia> p[2]
<A morphism in FinQuivers>

julia> Display( p[2] )
Image of <(V)>:
{ 0,..., 3 } ⱶ[ 0, 2, 3, 4 ]→ { 0,..., 4 }

Image of <(A)>:
{ 0, 1, 2 } ⱶ[ 2, 3, 4 ]→ { 0,..., 4 }

A morphism in FinQuivers
given by the above data

```

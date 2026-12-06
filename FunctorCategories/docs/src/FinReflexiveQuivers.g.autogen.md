
```jldoctest FinReflexiveQuivers.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> true
true

julia> FinReflexiveQuivers
FinReflexiveQuivers

julia> V = FinReflexiveQuivers.V
<An object in FinReflexiveQuivers>

julia> Display( V )
( { 0 }, { 0 = [ 0 ] } )

julia> A = FinReflexiveQuivers.A
<An object in FinReflexiveQuivers>

julia> Display( A )
( { 0, 1 }, { 0 = [ 0, 1 ], 1 = [ 0 ], 2 = [ 1 ] } )

julia> T = TerminalObject( FinReflexiveQuivers )
<An object in FinReflexiveQuivers>

julia> Display( T )
( { 0 }, { 0 = [ 0 ] } )

julia> T == V
true

julia> G = CreateReflexiveQuiver( 2,
                     [ 1, 4 ],
                     [ 0,1, 0,0, 0,0, 1,0, 1,1 ] )
<An object in FinReflexiveQuivers>

julia> IsWellDefined( G )
true

julia> Display( G )
( { 0, 1 },
  { 0 = [ 0, 1 ], 1 = [ 0 ], 2 = [ 0, 0 ], 3 = [ 1, 0 ], 4 = [ 1 ] } )

julia> global_G = HomStructure( T, G )
|2|

julia> Display( global_G )
{ 0, 1 }

julia> DirectProduct( G, V ) == G
true

julia> iso = CartesianLeftEvaluationMorphism( T, G )
<A morphism in FinReflexiveQuivers>

julia> IsIsomorphism( iso )
true

julia> Display( iso )
Image of <(C0)>:
{ 0, 1 } ⱶ[ 0, 1 ]→ { 0, 1 }

Image of <(C1)>:
{ 0,..., 4 } ⱶ[ 1, 2, 3, 0, 4 ]→ { 0,..., 4 }

A morphism in FinReflexiveQuivers
given by the above data

julia> s = FinReflexiveQuivers.s;

julia> IsSplitMonomorphism( s )
true

julia> Display( s )
Image of <(C0)>:
{ 0 } ⱶ[ 0 ]→ { 0, 1 }

Image of <(C1)>:
{ 0 } ⱶ[ 1 ]→ { 0, 1, 2 }

A morphism in FinReflexiveQuivers
given by the above data

julia> t = FinReflexiveQuivers.t;

julia> IsSplitMonomorphism( t )
true

julia> Display( t )
Image of <(C0)>:
{ 0 } ⱶ[ 1 ]→ { 0, 1 }

Image of <(C1)>:
{ 0 } ⱶ[ 2 ]→ { 0, 1, 2 }

A morphism in FinReflexiveQuivers
given by the above data

julia> l = FinReflexiveQuivers.l;

julia> IsSplitEpimorphism( l )
true

julia> Display( l )
Image of <(C0)>:
{ 0, 1 } ⱶ[ 0, 0 ]→ { 0 }

Image of <(C1)>:
{ 0, 1, 2 } ⱶ[ 0, 0, 0 ]→ { 0 }

A morphism in FinReflexiveQuivers
given by the above data

julia> omega = SubobjectClassifier( FinReflexiveQuivers )
<An object in FinReflexiveQuivers>

julia> Display( omega )
( { 0, 1 },
  { 0 = [ 0 ], 1 = [ 1, 0 ], 2 = [ 0, 1 ],
    3 = [ 1, 1 ], 4 = [ 1 ] } )

julia> HomStructure( A, omega )
|5|

julia> subsA = ListOfSubobjects( A );

julia> Length( subsA )
5

julia> Perform( subsA, Display )
Image of <(C0)>:
∅ ⱶ[  ]→ { 0, 1 }

Image of <(C1)>:
∅ ⱶ[  ]→ { 0, 1, 2 }

A morphism in FinReflexiveQuivers
given by the above data
Image of <(C0)>:
{ 0 } ⱶ[ 0 ]→ { 0, 1 }

Image of <(C1)>:
{ 0 } ⱶ[ 1 ]→ { 0, 1, 2 }

A morphism in FinReflexiveQuivers
given by the above data
Image of <(C0)>:
{ 0 } ⱶ[ 1 ]→ { 0, 1 }

Image of <(C1)>:
{ 0 } ⱶ[ 2 ]→ { 0, 1, 2 }

A morphism in FinReflexiveQuivers
given by the above data
Image of <(C0)>:
{ 0, 1 } ⱶ[ 0, 1 ]→ { 0, 1 }

Image of <(C1)>:
{ 0, 1 } ⱶ[ 1, 2 ]→ { 0, 1, 2 }

A morphism in FinReflexiveQuivers
given by the above data
Image of <(C0)>:
{ 0, 1 } ⱶ[ 0, 1 ]→ { 0, 1 }

Image of <(C1)>:
{ 0, 1, 2 } ⱶ[ 0, 1, 2 ]→ { 0, 1, 2 }

A morphism in FinReflexiveQuivers
given by the above data

```

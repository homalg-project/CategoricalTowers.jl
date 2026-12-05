
```jldoctest DPO.g
julia> using CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, LocalesForCAP, FpCategories, FreydCategoriesForCAP, FinSetsForCAP, Singular, MatricesForHomalg, AdditiveClosuresForCAP, SliceCategories

julia> true
true

julia> omega = SubobjectClassifier( SkeletalFinSets )
|2|

julia> S = SliceCategory( omega )
A slice category of SkeletalFinSets

julia> k = omega
|2|

julia> K = MapOfFinSets( k, [ 1, 0 ], omega ) / S
An object in the slice category given by: |2| → |2|

julia> l = FinSet( 6 )
|6|

julia> L = MapOfFinSets( l, [ 1, 0, 1, 0, 0, 1 ], omega ) / S
An object in the slice category given by: |6| → |2|

julia> r = FinSet( 7 )
|7|

julia> R = MapOfFinSets( r, [ 1, 0, 0, 1, 1, 0, 0 ], omega ) / S
An object in the slice category given by: |7| → |2|

julia> lambda = AsSliceCategoryCell( K, MapOfFinSets( k, [ 0, 1 ], l ), L )
A morphism in the slice category given by: |2| → |6|

julia> rho = AsSliceCategoryCell( K, MapOfFinSets( k, [ 0, 1 ], r ), R )
A morphism in the slice category given by: |2| → |7|

julia> g = FinSet( 8 )
|8|

julia> G = MapOfFinSets( g, [ 1, 0, 1, 0, 0, 1, 1, 1 ], omega ) / S
An object in the slice category given by: |8| → |2|

julia> mu = AsSliceCategoryCell( L, MapOfFinSets( l, [ 0, 1, 2, 3, 4, 5 ], g ), G )
A morphism in the slice category given by: |6| → |8|

julia> poc = PushoutComplement( lambda, mu )
A morphism in the slice category given by: |4| → |8|

julia> Display( poc )
{ 0,..., 3 } ⱶ[ 0, 1, 6, 7 ]→ { 0,..., 7 }

A morphism in the slice category given by the above data

julia> Display( Source( poc ) )
{ 0,..., 3 } ⱶ[ 1, 0, 1, 1 ]→ { 0, 1 }

An object in the slice category given by the above data

julia> dpo = DPO( mu, lambda, rho );

julia> Display( dpo[1] )
{ 0,..., 3 } ⱶ[ 0, 1, 2, 3 ]→ { 0,..., 8 }

A morphism in the slice category given by the above data

julia> Display( dpo[2] )
{ 0,..., 6 } ⱶ[ 0, 1, 4, 5, 6, 7, 8 ]→ { 0,..., 8 }

A morphism in the slice category given by the above data

julia> Display( Target( dpo[1] ) )
{ 0,..., 8 } ⱶ[ 1, 0, 1, 1, 0, 1, 1, 0, 0 ]→ { 0, 1 }

An object in the slice category given by the above data

julia> Display( dpo[3] )
{ 0,..., 3 } ⱶ[ 0, 1, 6, 7 ]→ { 0,..., 7 }

A morphism in the slice category given by the above data

julia> Display( dpo[4] )
{ 0, 1 } ⱶ[ 0, 1 ]→ { 0,..., 3 }

A morphism in the slice category given by the above data

```

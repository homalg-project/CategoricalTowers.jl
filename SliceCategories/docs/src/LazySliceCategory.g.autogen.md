
```jldoctest LazySliceCategory.g
julia> using CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, LocalesForCAP, FpCategories, FreydCategoriesForCAP, FinSetsForCAP, Singular, MatricesForHomalg, AdditiveClosuresForCAP, SliceCategories

julia> true
true

julia> true
true

julia> B = FinSet( 2 )
|2|

julia> o0 = AsSliceCategoryCell( [ MapOfFinSets( B, [ 1, 1 ], B  ) ] )
An object in the lazy slice category given by: |2| → |2|

julia> o1 = AsSliceCategoryCell( [ MapOfFinSets( FinSet( 3 ), [ 0, 1, 0 ], B ) ] )
An object in the lazy slice category given by: |3| → |2|

julia> o2 = AsSliceCategoryCell( [ MapOfFinSets( FinSet( 4 ), [ 1, 0, 1, 0 ], B ) ] )
An object in the lazy slice category given by: |4| → |2|

julia> IsWellDefined( o0 )
true

julia> IsWellDefined( o1 )
true

julia> IsWellDefined( o2 )
true

julia> IsHomSetInhabited( o1, o0 )
false

julia> IsHomSetInhabited( o0, o1 )
true

julia> IsHomSetInhabited( o1, o2 )
true

julia> IsHomSetInhabited( o2, o1 )
true

julia> iota = UniversalMorphismFromInitialObject( o1 )
A morphism in the lazy slice category given by: |0| → |3|

julia> Display( iota )
∅ ⱶ[  ]→ { 0, 1, 2 }

A morphism in the lazy slice category given by the above data

julia> IsInitial( Source( iota ) )
true

julia> tau = UniversalMorphismIntoTerminalObject( o2 )
A morphism in the lazy slice category given by: |4| → |2|

julia> Display( tau )
{ 0,..., 3 } ⱶ[ 1, 0, 1, 0 ]→ { 0, 1 }

A morphism in the lazy slice category given by the above data

julia> IsTerminal( Target( tau ) )
true

julia> n = MapOfFinSets( FinSet( 3 ), [ 2, 0, 3 ], FinSet( 4 ) )
|3| → |4|

julia> IsWellDefined( n )
true

julia> n = AsSliceCategoryCell( o1, n, o2 )
A morphism in the lazy slice category given by: |3| → |4|

julia> IsWellDefined( n )
false

julia> m1 = MapOfFinSets( FinSet( 3 ), [ 1, 0, 3 ], FinSet( 4 ) )
|3| → |4|

julia> m1 = AsSliceCategoryCell( o1, m1, o2 )
A morphism in the lazy slice category given by: |3| → |4|

julia> IsWellDefined( m1 )
true

julia> IsSplitEpimorphism( m1 )
false

julia> m2 = MapOfFinSets( FinSet( 4 ), [ 1, 2, 1, 0 ], FinSet( 3 ) )
|4| → |3|

julia> m2 = AsSliceCategoryCell( o2, m2, o1 )
A morphism in the lazy slice category given by: |4| → |3|

julia> IsWellDefined( m2 )
true

julia> IsSplitEpimorphism( m2 )
true

julia> m3 = PreCompose( m1, m2 )
A morphism in the lazy slice category given by: |3| → |3|

julia> IsWellDefined( m3 )
true

julia> IsEqualToIdentityMorphism( m3 )
false

julia> m4 = Inverse( m3 )
A morphism in the lazy slice category given by: |3| → |3|

julia> IsWellDefined( m4 )
true

julia> m5 = PreCompose( m2, m1 )
A morphism in the lazy slice category given by: |4| → |4|

julia> IsWellDefined( m5 )
true

julia> IsEqualToIdentityMorphism( m5 )
false

```

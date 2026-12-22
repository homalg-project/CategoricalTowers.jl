
```jldoctest SetOfDefiningLinearRelationsOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> true
true

julia> C = PathCategory( FinQuiver( "q(X,Y)[a:X->Y,b:X->Y,e:Y->Y]" ) )
PathCategory( FinQuiver( "q(X,Y)[a:X→Y,b:X→Y,e:Y→Y]" ) )

julia> quo_C = C / [ [ PreCompose( C.e, C.e ), C.e ] ]
PathCategory( FinQuiver( "q(X,Y)[a:X→Y,b:X→Y,e:Y→Y]" ) ) / [ e^2 == e ]

julia> ViewObj( SetOfDefiningRelationsOfCategory( quo_C ) )
[ [ 1, 1, [ 2, 2 ], [ 2 ] ] ]

julia> k = HomalgFieldOfRationals( );

julia> kC = k[C]
Q-LinearClosure( PathCategory( FinQuiver(
"q(X,Y)[a:X→Y,b:X→Y,e:Y→Y]" ) ) )

julia> ViewObj( SetOfDefiningLinearRelationsOfLinearCategory( kC ) )
[  ]

julia> k_quo_C = k[quo_C]
Q-LinearClosure( PathCategory( FinQuiver(
"q(X,Y)[a:X→Y,b:X→Y,e:Y→Y]" ) ) / [ e^2 == e ] )

julia> ViewObj( SetOfDefiningLinearRelationsOfLinearCategory( k_quo_C ) )
[ [ 1, 1, [ 1, -1 ], [ [ 2, 2 ], [ 2 ] ] ] ]

```

```jldoctest SetOfDefiningLinearRelationsOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> quo_kC = kC / [ PreCompose( kC.e, kC.e ) - kC.e,
                         PreCompose( kC.a, kC.e ) - 3 * PreCompose( kC.b, kC.e ) ]
Q-LinearClosure( PathCategory( FinQuiver(
"q(X,Y)[a:X→Y,b:X→Y,e:Y→Y]" ) ) ) / [ 1*e^2 + (-1)*e, 1*a⋅e + (-3)*b⋅e ]

julia> relations = SetOfDefiningLinearRelationsOfLinearCategory( quo_kC );

julia> ViewObj( relations )
[ [ 1, 1, [ 1, -1 ], [ [ 2, 2 ], [ 2 ] ] ],
  [ 0, 1, [ 1, -3 ], [ [ 0, 2 ], [ 1, 2 ] ] ] ]

julia> quo_k_quo_C = k_quo_C / [ PreCompose( k_quo_C.a, k_quo_C.e ) - 3 * PreCompose( k_quo_C.b, k_quo_C.e ) ]
Q-LinearClosure( PathCategory( FinQuiver(
"q(X,Y)[a:X→Y,b:X→Y,e:Y→Y]" ) ) / [ e^2 == e ] ) / [ 1*[a⋅e] + (-3)*[b⋅e] ]

julia> SetOfDefiningLinearRelationsOfLinearCategory( quo_k_quo_C ) == relations
true

```

```jldoctest SetOfDefiningLinearRelationsOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> value = ( cat, relation ) ->
                   LinearCombinationOfMorphisms( cat,
                           SetOfObjects( cat )[1 + relation[1]],
                           relation[3],
                           List( relation[4], w -> PreComposeList( cat,
                                   SetOfObjects( cat )[1 + relation[1]],
                                   SetOfGeneratingMorphisms( cat )[1 + w],
                                   SetOfObjects( cat )[1 + relation[2]] ) ),
                           SetOfObjects( cat )[1 + relation[2]] );

julia> ViewObj( List( relations, relation -> value( kC, relation ) ) )
[ 1*e^2 + (-1)*e:(Y) → (Y), 1*a⋅e + (-3)*b⋅e:(X) → (Y) ]

julia> ForAll( relations, relation ->
                IsZeroForMorphisms( value( quo_kC, relation ) ) )
true

julia> ForAll( relations, relation ->
                IsZeroForMorphisms( value( quo_k_quo_C, relation ) ) )
true

```

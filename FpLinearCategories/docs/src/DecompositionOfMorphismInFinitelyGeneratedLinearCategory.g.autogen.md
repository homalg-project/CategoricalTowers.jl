
```jldoctest DecompositionOfMorphismInFinitelyGeneratedLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> true
true

julia> C = PathCategory( FinQuiver( "q(X,Y,Z)[a:X->Y,b:Y->Z,c:X->Z]" ) )
PathCategory( FinQuiver( "q(X,Y,Z)[a:X→Y,b:Y→Z,c:X→Z]" ) )

julia> k = HomalgFieldOfRationals( );

julia> kC = k[C]
Q-LinearClosure( PathCategory( FinQuiver(
"q(X,Y,Z)[a:X→Y,b:Y→Z,c:X→Z]" ) ) )

julia> ViewObj( SetOfGeneratingMorphisms( kC ) )
[ 1*a:(X) → (Y), 1*b:(Y) → (Z), 1*c:(X) → (Z) ]

julia> f = 2 * PreCompose( kC.a, kC.b ) + 3 * kC.c
2*a⋅b + 3*c:(X) → (Z)

julia> L = DecompositionOfMorphismInFinitelyGeneratedLinearCategory( f );

julia> ViewObj( L )
[ [ 2, 3 ], [ [ 0, 1 ], [ 2 ] ] ]

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> evaluate = ( cat, S, L, T ) ->
                      LinearCombinationOfMorphisms( cat,
                              S,
                              L[1],
                              List( L[2], w -> PreComposeList( cat,
                                      S, SetOfGeneratingMorphisms( cat )[1 + w], T ) ),
                              T );

julia> IsCongruentForMorphisms( f, evaluate( kC, Source( f ), L, Target( f ) ) )
true

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> id = IdentityMorphism( kC, kC.X )
1*id(X):(X) → (X)

julia> ViewObj( DecompositionOfMorphismInFinitelyGeneratedLinearCategory( id ) )
[ [ 1 ], [ [  ] ] ]

julia> IsCongruentForMorphisms( id, evaluate( kC, kC.X, [ [ 1 ], [ [ ] ] ], kC.X ) )
true

julia> z = ZeroMorphism( kC, kC.X, kC.Z )
0:(X) → (Z)

julia> ViewObj( DecompositionOfMorphismInFinitelyGeneratedLinearCategory( z ) )
[ [  ], [  ] ]

julia> IsCongruentForMorphisms( z, evaluate( kC, kC.X, [ [ ], [ ] ], kC.Z ) )
true

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> CanCompute( kC, "DecompositionOfMorphismInFinitelyGeneratedCategory" )
false

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> quo = kC / [ PreCompose( kC.a, kC.b ) - kC.c ]
Q-LinearClosure( PathCategory( FinQuiver(
"q(X,Y,Z)[a:X→Y,b:Y→Z,c:X→Z]" ) ) ) / [ 1*a⋅b + (-1)*c ]

julia> g = 2 * PreCompose( quo.a, quo.b ) + 3 * quo.c
[5*c]:(X) → (Z)

julia> M = DecompositionOfMorphismInFinitelyGeneratedLinearCategory( g );

julia> ViewObj( M )
[ [ 5 ], [ [ 2 ] ] ]

julia> IsCongruentForMorphisms( g, evaluate( quo, Source( g ), M, Target( g ) ) )
true

julia> N = [ [ 2 * One( k ), 3 * One( k ) ], [ [ 0, 1 ], [ 2 ] ] ];

julia> IsCongruentForMorphisms( g, evaluate( quo, Source( g ), N, Target( g ) ) )
true

julia> h = PreCompose( quo.a, quo.b ) - quo.c
[0]:(X) → (Z)

julia> IsZeroForMorphisms( h )
true

julia> ViewObj( DecompositionOfMorphismInFinitelyGeneratedLinearCategory( h ) )
[ [  ], [  ] ]

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> A = AlgebroidFromDataTables( kC )
Q-algebroid( {X,Y,Z}[a:X→Y,b:Y→Z,c:X→Z] ) defined by
3 objects and 3 generating morphisms

julia> alpha = 2 * PreCompose( A.a, A.b ) + 3 * A.c
<3*c + 2*a⋅b:(X) → (Z)>

julia> K = DecompositionOfMorphismInFinitelyGeneratedLinearCategory( alpha );

julia> ViewObj( K )
[ [ 3, 2 ], [ [ 2 ], [ 0, 1 ] ] ]

julia> IsCongruentForMorphisms( alpha,
                evaluate( A, Source( alpha ), K, Target( alpha ) ) )
true

julia> ab = PreCompose( kC.a, kC.b )
1*a⋅b:(X) → (Z)

julia> F = CreateFunctor( A, SetOfObjects( kC ), [ kC.a, kC.b, ab ], kC );

julia> IsCongruentForMorphisms( ApplyFunctor( F, alpha ), 5 * ab )
true

julia> G = CreateFunctor( A,
                     SetOfObjects( kC ), SetOfGeneratingMorphisms( kC ), kC );

julia> IsCongruentForMorphisms( ApplyFunctor( G, alpha ), f )
true

julia> IsEqualToIdentityMorphism( ApplyFunctor( G, IdentityMorphism( A, A.X ) ) )
true

julia> IsZeroForMorphisms( ApplyFunctor( G, ZeroMorphism( A, A.X, A.Z ) ) )
true

```

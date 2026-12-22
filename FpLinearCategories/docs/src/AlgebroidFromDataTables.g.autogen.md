
```jldoctest AlgebroidFromDataTables.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> true
true

julia> q = FinQuiver( "q(0,1,2,3)[a:0->1,b:1->3,c:0->2,d:2->3,e:3->3]" )
FinQuiver( "q(0,1,2,3)[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3]" )

julia> F = PathCategory( q )
PathCategory( FinQuiver( "q(0,1,2,3)[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3]" ) )

julia> k = HomalgFieldOfRationals( );

julia> kF = k[F]
Q-LinearClosure( PathCategory( FinQuiver( "q(0,1,2,3)[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3]" ) ) )

julia> B = kF / [ kF.e^3 ]
Q-LinearClosure( PathCategory( FinQuiver( "q(0,1,2,3)[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3]" ) ) ) / [ 1*e^3 ]

julia> data_tables = DataTablesOfLinearCategory( B );

julia> IsIdenticalObj( data_tables[1], CommutativeSemiringOfLinearCategory( B ) )
true

julia> data_tables[2]
FinQuiver( "q(0,1,2,3)[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3]" )

julia> Perform( data_tables[3], Display )
[ [ [  ] ], [ [ 1 ] ], [ [ 3 ] ], [ [ 1, 2 ], [ 3, 4 ], [ 1, 2, 5 ], [ 3, 4, 5 ], [ 1, 2, 5, 5 ], [ 3, 4, 5, 5 ] ] ]
[ [  ], [ [  ] ], [  ], [ [ 2 ], [ 2, 5 ], [ 2, 5, 5 ] ] ]
[ [  ], [  ], [ [  ] ], [ [ 4 ], [ 4, 5 ], [ 4, 5, 5 ] ] ]
[ [  ], [  ], [  ], [ [  ], [ 5 ], [ 5, 5 ] ] ]

julia> Perform( data_tables[4], Display )
[ [ [ 1 ] ], [ [ 1, 0, 0, 0, 0, 0 ] ], [ [ 1 ] ], [ [ 0, 1, 0, 0, 0, 0 ] ],
  [ [ 0, 0, 1, 0, 0, 0 ], [ 0, 0, 0, 1, 0, 0 ],
    [ 0, 0, 0, 0, 1, 0 ], [ 0, 0, 0, 0, 0, 1 ], [ 0, 0, 0, 0, 0, 0 ], [ 0, 0, 0, 0, 0, 0 ] ] ]
[ [  ], [ [ 1, 0, 0 ] ], [  ], [  ], [ [ 0, 1, 0 ], [ 0, 0, 1 ], [ 0, 0, 0 ] ] ]
[ [  ], [  ], [  ], [ [ 1, 0, 0 ] ], [ [ 0, 1, 0 ], [ 0, 0, 1 ], [ 0, 0, 0 ] ] ]
[ [  ], [  ], [  ], [  ], [ [ 0, 1, 0 ], [ 0, 0, 1 ], [ 0, 0, 0 ] ] ]

julia> data_tables[6]
fail

julia> data_tables[7] == SetOfDefiningLinearRelationsOfLinearCategory( B )
true

julia> ViewObj( data_tables[7] )
[ [ 3, 3, [ 1 ], [ [ 4, 4, 4 ] ] ] ]

julia> A = AlgebroidFromDataTables( data_tables )
Q-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3] ) defined by
4 objects and 5 generating morphisms

julia> Perform( SetOfObjects( A ), Display )
<(0)>
<(1)>
<(2)>
<(3)>

julia> A["0"]
<(0)>

julia> ObjectConstructor( A, 1 ) == A["0"]
true

julia> Perform( SetOfGeneratingMorphisms( A ), Display )
<1*a:(0) → (1)>
<1*b:(1) → (3)>
<1*c:(0) → (2)>
<1*d:(2) → (3)>
<1*e:(3) → (3)>

julia> Display( data_tables[3][4][4] )
[ [  ], [ 5 ], [ 5, 5 ] ]

julia> Display( data_tables[4][4][5] )
[ [ 0, 1, 0 ], [ 0, 0, 1 ], [ 0, 0, 0 ] ]

julia> CoefficientsList( A["e"] ) == data_tables[4][4][5][1]
true

julia> HomStructure( A["0"], A["3"] )
<A row module over Q of rank 6>

julia> hom_03 = BasisOfExternalHom( A["0"], A["3"] );

julia> Perform( hom_03, Display )
<1*a⋅b:(0) → (3)>
<1*c⋅d:(0) → (3)>
<1*a⋅b⋅e:(0) → (3)>
<1*c⋅d⋅e:(0) → (3)>
<1*a⋅b⋅e^2:(0) → (3)>
<1*c⋅d⋅e^2:(0) → (3)>

julia> alpha = 2*hom_03[1] + 3*hom_03[6]
<2*a⋅b + 3*c⋅d⋅e^2:(0) → (3)>

julia> alpha == MorphismConstructor( A, A["0"], [ 2, 0, 0, 0, 0, 3 ], A["3"] )
true

julia> Display( CoefficientsList( alpha ) )
[ 2, 0, 0, 0, 0, 3 ]

julia> Display( IndicesOfSupportMorphisms( alpha ) )
[ 1, 6 ]

julia> Display( CoefficientsOfSupportMorphisms( alpha ) )
[ 2, 3 ]

julia> Perform( SupportMorphisms( alpha ), Display )
<1*a⋅b:(0) → (3)>
<1*c⋅d⋅e^2:(0) → (3)>

julia> d = DecompositionOfMorphismInFinitelyGeneratedLinearCategory( alpha );

julia> Display( d )
[ [ 2, 3 ], [ [ 0, 1 ], [ 2, 3, 4, 4 ] ] ]

julia> d[1][1]
2

julia> Perform( SetOfGeneratingMorphisms( A )[1 + d[2][1]], Display )
<1*a:(0) → (1)>
<1*b:(1) → (3)>

julia> d[1][2]
3

julia> Perform( SetOfGeneratingMorphisms( A )[1 + d[2][2]], Display )
<1*c:(0) → (2)>
<1*d:(2) → (3)>
<1*e:(3) → (3)>
<1*e:(3) → (3)>

julia> A["a⋅b⋅e"]
<1*a⋅b⋅e:(0) → (3)>

julia> A["abe"]
<1*a⋅b⋅e:(0) → (3)>

julia> PreCompose( A["a"], A["b"] ) == A["ab"]
true

julia> add_A = AdditiveClosure( A )
AdditiveClosure( Q-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3] )
defined by 4 objects and 5 generating morphisms )

julia> o1 =  RandomObject( add_A, [ [ 5 ], [ 1 ] ] );

julia> o2 =  RandomObject( add_A, [ [ 5 ], [ 1 ] ] );

julia> f = RandomMorphism( o1, o2, 20 );

julia> HomStructure( o1, o2, HomStructure( f ) ) == f
true

julia> g = RandomMorphism( o2, o1, 20 );

julia> PreCompose( 2*f, PreCompose( 3*g, 4*f ) ) == PreCompose( PreCompose( 12*f, g ), 2*f )
true

julia> IsZeroForMorphisms( PreCompose( f, WeakCokernelProjection( f ) ) )
true

julia> IsZeroForMorphisms( PreCompose( WeakKernelEmbedding( f ), f ) )
true

julia> freyd_B = FreydCategory( add_A )
Freyd( AdditiveClosure( Q-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,
e:3→3] ) defined by 4 objects and 5 generating morphisms ) )

julia> IsAbelianCategory( freyd_B )
true

julia> A_op = OppositeOfObjectFiniteCategory( A )
Q-algebroid( {0,1,2,3}[a:1→0,b:3→1,c:2→0,d:3→2,e:3→3] ) defined by
4 objects and 5 generating morphisms

julia> A_op["ba"]
<1*b⋅a:(3) → (0)>

julia> T = DirectSum( List( SetOfObjects( A ), o -> o / add_A ) )
<An object in AdditiveClosure( Q-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,
d:2→3,e:3→3] ) defined by 4 objects and 5 generating morphisms ) defined
by 4 underlying objects>

julia> u = RandomMorphism( T, T, 5 );

julia> v = RandomMorphism( T, T, 5 );

julia> w = RandomMorphism( T, T, 5 );

julia> HomStructure( PreCompose( [ u, v, w ] ) ) == PreCompose( HomStructure( v ), HomStructure( u, w ) )
true

julia> ViewObj( SetOfDefiningLinearRelations( A ) )
[ [ 3, 3, [ 1 ], [ [ 4, 4, 4 ] ] ] ]

julia> A_fail = AlgebroidFromDataTables(
                          @Concatenation( data_tables[(1):(6)], [ fail ] ) );

julia> Perform( SetOfDefiningLinearRelations( A_fail ), Display )
[ 0, 3, [ 1 ], [ [ 0, 1, 4, 4, 4 ] ] ]
[ 0, 3, [ 1 ], [ [ 2, 3, 4, 4, 4 ] ] ]
[ 1, 3, [ 1 ], [ [ 1, 4, 4, 4 ] ] ]
[ 2, 3, [ 1 ], [ [ 3, 4, 4, 4 ] ] ]
[ 3, 3, [ 1 ], [ [ 4, 4, 4 ] ] ]

julia> ViewObj( SetOfDefiningLinearRelations( OppositeOfObjectFiniteCategory( A ) ) )
[ [ 3, 3, [ 1 ], [ [ 4, 4, 4 ] ] ] ]

julia> A_5 = AlgebroidFromDataTables( data_tables[(1):(5)] );

julia> CategoryDatum( A_5 )[[ 6, 7 ]] == [ fail, fail ]
true

julia> OppositeOfObjectFiniteCategory( A_5 )
Q-algebroid( {0,1,2,3}[a:1→0,b:3→1,c:2→0,d:3→2,e:3→3] ) defined by
4 objects and 5 generating morphisms

julia> AA = TensorProductOfAlgebroids( A, A )
Q-algebroid( {0⊗0,0⊗1,0⊗2,..,3⊗1,3⊗2,3⊗3}[0⊗a:0⊗0→0⊗1,0⊗b:0⊗1→0⊗3,
0⊗c:0⊗0→0⊗2,..,e⊗1:3⊗1→3⊗1,e⊗2:3⊗2→3⊗2,e⊗3:3⊗3→3⊗3] ) defined
by 16 objects and 40 generating morphisms

julia> ElementaryTensor( A["0"], A["1"] )
<(0⊗1)>

julia> ElementaryTensor( A["a"], A["b"] )
<1*a⊗b:(0⊗1) → (1⊗3)>

julia> ElementaryTensor( A["0"], A["b"] )
<1*id(0)⊗b:(0⊗1) → (0⊗3)>

julia> ElementaryTensor( A["a"], A["1"] )
<1*a⊗id(1):(0⊗1) → (1⊗1)>

julia> o = AA["3⊗3"]
<(3⊗3)>

julia> AA["e⊗1"]
<1*e⊗id(1):(3⊗1) → (3⊗1)>

julia> u = RandomMorphism( o, o, 15 );

julia> v = RandomMorphism( o, o, 15 );

julia> w = RandomMorphism( o, o, 15 );

julia> HomStructure( PreCompose( [ u, v, w ] ) ) == PreCompose( HomStructure( v ), HomStructure( u, w ) )
true

julia> kC = k[PathCategory( FinQuiver( "q(u,v)[a:u->v,b:u->v]" ) )];

julia> A_ab = AlgebroidFromDataTables( kC / [ kC.a - 3 * kC.b ] )
Q-algebroid( {u,v}[a:u→v,b:u→v] ) defined by
2 objects and 2 generating morphisms

julia> Display( DecompositionIndicesOfBasesElements( A_ab ) )
[ [ [ [  ] ], [ [ 2 ] ] ], [ [  ], [ [  ] ] ] ]

julia> Perform( SetOfGeneratingMorphisms( A_ab ), Display )
<3*b:(u) → (v)>
<1*b:(u) → (v)>

julia> A_ab["a"] == 3 * A_ab["b"]
true

julia> ViewObj( SetOfDefiningLinearRelations( A_ab ) )
[ [ 0, 1, [ 1, -3 ], [ [ 0 ], [ 1 ] ] ] ]

```

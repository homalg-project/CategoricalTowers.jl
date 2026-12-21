
```jldoctest QuotientsOfAlgebroidFromDataTablesUsingPreSheaves.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> true
true

julia> q = FinQuiver( "q(0,1,2,3)[a:0->1,b:1->3,c:0->2,d:2->3,e:3->3]" )
FinQuiver( "q(0,1,2,3)[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3]" )

julia> k = HomalgFieldOfRationals();

julia> C = PathCategory( q )
PathCategory( FinQuiver( "q(0,1,2,3)[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3]" ) )

julia> kC = k[C]
Q-LinearClosure( PathCategory( FinQuiver( "q(0,1,2,3)[a:0→1,b:1→3,c:0→2,
d:2→3,e:3→3]" ) ) )

julia> quo_kC = kC / [ kC.e^3 ]
Q-LinearClosure( PathCategory( FinQuiver( "q(0,1,2,3)[a:0→1,b:1→3,c:0→2,
d:2→3,e:3→3]" ) ) ) / [ 1*e^3 ]

julia> A = AlgebroidFromDataTables( quo_kC )
Q-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3] ) defined by
4 objects and 5 generating morphisms

julia> e = AssociatedMorphismIntoAlgebroidAsObjectInPreSheavesCategory( A.e )
<(0⊗0)->0x1, (0⊗1)->0x0, (0⊗2)->0x0, (0⊗3)->0x0, (1⊗0)->0x1, (1⊗1)->0x1,
(1⊗2)->0x0, (1⊗3)->0x0, (2⊗0)->0x1, (2⊗1)->0x0, (2⊗2)->0x1, (2⊗3)->0x0,
(3⊗0)->18x6, (3⊗1)->9x3, (3⊗2)->9x3, (3⊗3)->9x3>

julia> IsWellDefined( e )
true

julia> qA = QuotientCategory( A, [ A.ab - A.cd, 2*A.be ] )
QuotientCategory( Q-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3] )
defined by 4 objects and 5 generating morphisms, 2-sided ideal generated
by 2 morphisms )

julia> qA["0"]
<(0)>

julia> RangeCategoryOfHomomorphismStructure( qA )
Rows( Q )

julia> IsZeroForMorphisms( qA.cde )
true

julia> f = RandomMorphism( qA, 20 );

julia> 2 * HomStructure( Source( f ), Target( f ), 3 * HomStructure( f ) ) == 6 * f
true

julia> qA = QuotientCategory( A, [ A.id_0, A.id_1, A.id_2 ] )
QuotientCategory( Q-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3] )
defined by 4 objects and 5 generating morphisms, 2-sided ideal generated
by 3 morphisms )

julia> ForAll( [ qA["0"], qA["1"], qA["2"] ], IsZeroForObjects )
true

julia> IsZeroForObjects( qA["3"] )
false

julia> D = AlgebroidFromDataTables( qA )
Q-algebroid( {3}[e:3→3] ) defined by 1 object and 1 generating morphism

julia> Perform( BasisOfExternalHom( D["3"], D["3"] ), Display )
<1*id(3):(3) → (3)>
<1*e:(3) → (3)>
<1*e^2:(3) → (3)>

julia> D_0 = AlgebroidFromDataTables( qA; keep_zero_objects = true )
Q-algebroid( {0,1,2,3}[e:3→3] ) defined by 4 objects and 1 generating morphism

julia> List( SetOfObjects( D_0 ), IsZeroForObjects ) == [ true, true, true, false ]
true

julia> D_0 = AlgebroidFromDataTables( qA,
                        keep_zero_objects = true,
                        keep_zero_generating_morphisms = true )
Q-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3] ) defined by
4 objects and 5 generating morphisms

julia> List( SetOfGeneratingMorphisms( D_0 ), IsZeroForMorphisms ) == [ true, true, true, true, false ]
true

julia> Perform( SetOfDefiningLinearRelations( D_0 ), Display )
[ 3, 3, [ 1 ], [ [ 4, 4, 4 ] ] ]
[ 0, 0, [ 1 ], [ [  ] ] ]
[ 1, 1, [ 1 ], [ [  ] ] ]
[ 2, 2, [ 1 ], [ [  ] ] ]

julia> PSh_0 = PreSheaves( D_0 );

julia> ViewObj( List( SetOfObjects( D_0 ), o -> RankOfObject( PSh_0["3"]( o ) ) ) )
[ 0, 0, 0, 3 ]

julia> IsWellDefined( PSh_0["3"] )
true

julia> IsAdmissibleAlgebroid( D_0 )
false

julia> qA_a = QuotientCategory( A, [ A.a ] );

julia> AlgebroidFromDataTables( qA_a )
Q-algebroid( {0,1,2,3}[b:1→3,c:0→2,d:2→3,e:3→3] ) defined by
4 objects and 4 generating morphisms

julia> D_a = AlgebroidFromDataTables( qA_a; keep_zero_generating_morphisms = true )
Q-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3] ) defined by
4 objects and 5 generating morphisms

julia> D_a.a
<0:(0) → (1)>

julia> ViewObj( SetOfDefiningLinearRelations( D_a ) )
[ [ 3, 3, [ 1 ], [ [ 4, 4, 4 ] ] ], [ 0, 1, [ 1 ], [ [ 0 ] ] ] ]

julia> data_tables = DataTablesOfLinearCategory( quo_kC );

julia> data_tables_Z = ShallowCopy( data_tables );

julia> data_tables_Z[1] = HomalgRingOfIntegers();

julia> data_tables_Z[4] = List( data_tables[4], matrices -> List( matrices,
            mat -> List( mat, row -> List( row, c -> c / data_tables_Z[1] ) ) ) );

julia> data_tables_Z[5] = List( data_tables[5], matrices -> List( matrices,
            mat -> List( mat, row -> List( row, c -> c / data_tables_Z[1] ) ) ) );

julia> data_tables_Z[7] = List( data_tables[7],
            r -> [ r[1], r[2], List( r[3], c -> c / data_tables_Z[1] ), r[4] ] );

julia> B = AlgebroidFromDataTables( data_tables_Z )
Z-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3] ) defined by
4 objects and 5 generating morphisms

julia> RangeCategoryOfHomomorphismStructure( B )
Rows( Z )

julia> qB = QuotientCategory( B, [ B.ab - B.cd, 2*B.be ] )
QuotientCategory( Z-algebroid( {0,1,2,3}[a:0→1,b:1→3,c:0→2,d:2→3,e:3→3] )
defined by 4 objects and 5 generating morphisms, 2-sided ideal generated by
2 morphisms )

julia> RangeCategoryOfHomomorphismStructure( qB )
Freyd( Rows( Z ) )

julia> IsZeroForMorphisms( qB.cde )
false

julia> IsZeroForMorphisms( 2 * qB.cde )
true

julia> add_qB = AdditiveClosure( qB )
AdditiveClosure( QuotientCategory( Z-algebroid( {0,1,2,3}[a:0→1,b:1→3,
c:0→2,d:2→3,e:3→3] ) defined by 4 objects and 5 generating morphisms,
2-sided ideal generated by 2 morphisms ) )

julia> T = RandomObject( add_qB, [[5],[1]] );

julia> u = RandomMorphism( T, T, 2 );

julia> v = RandomMorphism( T, T, 2 );

julia> w = RandomMorphism( T, T, 2 );

julia> HomStructure( PreCompose( [ u, v, w ] ) ) == PreCompose( HomStructure( v ), HomStructure( u, w ) )
true

julia> HomStructure( T, T, 2 * HomStructure( 3 * u ) ) == 6 * u
true

```

```jldoctest QuotientsOfAlgebroidFromDataTablesUsingPreSheaves.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> true
true

julia> q = FinQuiver( "q(0,1,2)[x:0->1,y:1->2,z:0->2]" )
FinQuiver( "q(0,1,2)[x:0→1,y:1→2,z:0→2]" )

julia> C = PathCategory( q )
PathCategory( FinQuiver( "q(0,1,2)[x:0→1,y:1→2,z:0→2]" ) )

julia> k = HomalgFieldOfRationals( );

julia> kC = k[C]
Q-LinearClosure( PathCategory( FinQuiver( "q(0,1,2)[x:0→1,
y:1→2,z:0→2]" ) ) )

julia> A = kC / [ kC.xy - kC.z ]
Q-LinearClosure( PathCategory( FinQuiver( "q(0,1,2)[x:0→1,
y:1→2,z:0→2]" ) ) ) / [ 1*x⋅y + (-1)*z ]

julia> B = AlgebroidFromDataTables( A )
Q-algebroid( {0,1,2}[x:0→1,y:1→2,z:0→2] ) defined by 3 objects
and 3 generating morphisms

julia> IsAdmissibleAlgebroid( B )
false

julia> q = FinQuiver( "q(o)[x:o->o,y:o->o]" )
FinQuiver( "q(o)[x:o→o,y:o→o]" )

julia> C = PathCategory( q )
PathCategory( FinQuiver( "q(o)[x:o→o,y:o→o]" ) )

julia> kC = k[C]
Q-LinearClosure( PathCategory( FinQuiver( "q(o)[x:o→o,y:o→o]" ) ) )

julia> A = kC / [ kC.xy - kC.yx, kC.x^3, kC.y^3 ]
Q-LinearClosure( PathCategory( FinQuiver( "q(o)[x:o→o,y:o→o]" ) ) )
/ [ (-1)*y⋅x + 1*x⋅y, 1*x^3, 1*y^3 ]

julia> B = AlgebroidFromDataTables( A )
Q-algebroid( {o}[x:o→o,y:o→o] ) defined by 1 object and 2 generating morphisms

julia> IsAdmissibleAlgebroid( B )
true

julia> A = kC / [ kC.xy - kC.yx, kC.x^3 - kC.x, kC.y^3 ]
Q-LinearClosure( PathCategory( FinQuiver( "q(o)[x:o→o,y:o→o]" ) ) )
/ [ (-1)*y⋅x + 1*x⋅y, 1*x^3 + (-1)*x, 1*y^3 ]

julia> B = AlgebroidFromDataTables( A )
Q-algebroid( {o}[x:o→o,y:o→o] ) defined by 1 object and 2 generating morphisms

julia> IsAdmissibleAlgebroid( B )
false

```

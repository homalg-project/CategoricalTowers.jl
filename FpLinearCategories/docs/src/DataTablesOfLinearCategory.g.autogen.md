
```jldoctest DataTablesOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> true
true

julia> k = HomalgFieldOfRationals( );

julia> q = FinQuiver( "q(u,v,w)[a:u->v,b:u->v,c:v->w,d:w->w]" );

julia> kC = k[PathCategory( q )];

julia> B = kC / [ kC.a, kC.d^2 ];

julia> ViewObj( List( SetOfGeneratingMorphisms( B ), IsZeroForMorphisms ) )
[ true, false, false, false ]

julia> data_tables = DataTablesOfLinearCategory( B );

julia> data_tables[2]
FinQuiver( "q(u,v,w)[b:u→v,c:v→w,d:w→w]" )

julia> ViewObj( data_tables[7] )
[ [ 2, 2, [ 1 ], [ [ 2, 2 ] ] ] ]

```

```jldoctest DataTablesOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> data_tables =
          DataTablesOfLinearCategory( B; keep_zero_generating_morphisms = true );

julia> data_tables[2]
FinQuiver( "q(u,v,w)[a:u→v,b:u→v,c:v→w,d:w→w]" )

julia> data_tables[7] == SetOfDefiningLinearRelationsOfLinearCategory( B )
true

julia> ViewObj( data_tables[7] )
[ [ 0, 1, [ 1 ], [ [ 0 ] ] ], [ 2, 2, [ 1 ], [ [ 3, 3 ] ] ] ]

julia> Display( data_tables[4][1] )
[ [ [ 0 ] ], [ [ 1 ] ], [ [ 1, 0 ] ], [ [ 0, 1 ], [ 0, 0 ] ] ]

julia> DataTablesOfLinearCategory( B )[2]
FinQuiver( "q(u,v,w)[b:u→v,c:v→w,d:w→w]" )

```

```jldoctest DataTablesOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> A = AlgebroidFromDataTables( B; keep_zero_generating_morphisms = true )
Q-algebroid( {u,v,w}[a:u→v,b:u→v,c:v→w,d:w→w] ) defined by
3 objects and 4 generating morphisms

julia> Perform( SetOfGeneratingMorphisms( A ), Display )
<0:(u) → (v)>
<1*b:(u) → (v)>
<1*c:(v) → (w)>
<1*d:(w) → (w)>

julia> PreCompose( A.a, A.c )
<0:(u) → (w)>

julia> PreCompose( A.b, A.c )
<1*b⋅c:(u) → (w)>

julia> HomomorphismStructureOnObjectsRanks( A ) == HomomorphismStructureOnObjectsRanks( AlgebroidFromDataTables( B ) )
true

julia> SetOfDefiningLinearRelations( A ) == SetOfDefiningLinearRelationsOfLinearCategory( B )
true

julia> A_fail = AlgebroidFromDataTables(
                          @Concatenation( data_tables[(1):(6)], [ fail ] ) );

julia> Perform( SetOfDefiningLinearRelations( A_fail ), Display )
[ 0, 1, [ 1 ], [ [ 0 ] ] ]
[ 0, 2, [ 1 ], [ [ 1, 2, 3, 3 ] ] ]
[ 1, 2, [ 1 ], [ [ 2, 3, 3 ] ] ]
[ 2, 2, [ 1 ], [ [ 3, 3 ] ] ]

```

```jldoctest DataTablesOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> B = kC / [ kC.a, kC.id_w ];

julia> ViewObj( List( SetOfObjects( B ), IsZeroForObjects ) )
[ false, false, true ]

julia> ViewObj( List( SetOfGeneratingMorphisms( B ), IsZeroForMorphisms ) )
[ true, false, true, true ]

julia> DataTablesOfLinearCategory( B )[2]
FinQuiver( "q(u,v)[b:u→v]" )

julia> data_tables =
          DataTablesOfLinearCategory( B; keep_zero_generating_morphisms = true );

julia> data_tables[2]
FinQuiver( "q(u,v)[a:u→v,b:u→v]" )

julia> ViewObj( data_tables[7] )
[ [ 0, 1, [ 1 ], [ [ 0 ] ] ] ]

```

```jldoctest DataTablesOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> data_tables = DataTablesOfLinearCategory( B; keep_zero_objects = true );

julia> data_tables[2]
FinQuiver( "q(u,v,w)[b:u→v]" )

julia> Display( data_tables[3] )
[ [ [ [  ] ], [ [ 1 ] ], [  ] ], [ [  ], [ [  ] ], [  ] ], [ [  ], [  ], [  ] ] ]

julia> ViewObj( data_tables[7] )
[ [ 2, 2, [ 1 ], [ [  ] ] ] ]

```

```jldoctest DataTablesOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> data_tables = DataTablesOfLinearCategory( B,
                               keep_zero_objects = true,
                               keep_zero_generating_morphisms = true );

julia> data_tables[2]
FinQuiver( "q(u,v,w)[a:u→v,b:u→v,c:v→w,d:w→w]" )

julia> data_tables[7] == SetOfDefiningLinearRelationsOfLinearCategory( B )
true

julia> ViewObj( data_tables[7] )
[ [ 0, 1, [ 1 ], [ [ 0 ] ] ], [ 2, 2, [ 1 ], [ [  ] ] ] ]

julia> A = AlgebroidFromDataTables( B,
                      keep_zero_objects = true,
                      keep_zero_generating_morphisms = true )
Q-algebroid( {u,v,w}[a:u→v,b:u→v,c:v→w,d:w→w] ) defined by
3 objects and 4 generating morphisms

julia> ViewObj( List( SetOfObjects( A ), IsZeroForObjects ) )
[ false, false, true ]

julia> IdentityMorphism( A.w )
<0:(w) → (w)>

julia> Perform( SetOfGeneratingMorphisms( A ), Display )
<0:(u) → (v)>
<1*b:(u) → (v)>
<0:(v) → (w)>
<0:(w) → (w)>

julia> Display( HomomorphismStructureOnObjectsRanks( A ) )
[ [ 1, 1, 0 ], [ 0, 1, 0 ], [ 0, 0, 0 ] ]

julia> data_tables[6]
fail

julia> HasIsAdmissibleAlgebroid( A )
true

julia> IsAdmissibleAlgebroid( A )
false

julia> add_A = AdditiveClosure( A );

julia> IsZeroForObjects( A.w / add_A )
true

julia> IsZeroForObjects( DirectSum( A.u / add_A, A.w / add_A ) )
false

julia> A_op = OppositeOfObjectFiniteCategory( A );

julia> ViewObj( List( SetOfObjects( A_op ), IsZeroForObjects ) )
[ false, false, true ]

julia> ViewObj( SetOfDefiningLinearRelations( A_op ) )
[ [ 1, 0, [ 1 ], [ [ 0 ] ] ], [ 2, 2, [ 1 ], [ [  ] ] ] ]

```

```jldoctest DataTablesOfLinearCategory.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> A_fail = AlgebroidFromDataTables(
                          @Concatenation( data_tables[(1):(6)], [ fail ] ) );

julia> Perform( SetOfDefiningLinearRelations( A_fail ), Display )
[ 2, 2, [ 1 ], [ [  ] ] ]
[ 0, 1, [ 1 ], [ [ 0 ] ] ]
[ 0, 2, [ 1 ], [ [ 1, 2 ] ] ]
[ 1, 2, [ 1 ], [ [ 2 ] ] ]

```

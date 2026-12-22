
julia> true
true

```jldoctest
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> k = HomalgFieldOfRationals( );

julia> q = FinQuiver( "q(u,v)[a:u->v,b:u->v]" );

julia> L = k[PathCategory( q )];

julia> B = L / [ L.a ];

julia> t = DataTablesOfLinearCategory( B; keep_zero_generating_morphisms = true );

julia> LabelsOfMorphisms( t[2] ) == [ "a", "b" ]
true

julia> t = DataTablesOfLinearCategory( B; keep_zero_generating_morphisms = false );

julia> LabelsOfMorphisms( t[2] ) == [ "b" ]
true

julia> t = DataTablesOfLinearCategory( B; keep_zero_generating_morphisms = true );

julia> LabelsOfMorphisms( t[2] ) == [ "a", "b" ]
true

julia> q = FinQuiver( "q(u,v)[a:u->v,b:u->v,c:u->v]" );

julia> L = k[PathCategory( q )];

julia> B = L / [ L.a, L.b ];

julia> A = AlgebroidFromDataTables( B; keep_zero_generating_morphisms = true );

julia> List( SetOfGeneratingMorphisms( A ), IsZeroForMorphisms ) == [ true, true, false ]
true

julia> SetOfGeneratingMorphisms( A ) == [ A.a, A.b, A.c ]
true

julia> q = FinQuiver( "q(u,v)[a:u->v,b:u->v]" );

julia> L = k[PathCategory( q )];

julia> B = L / [ L.a - 2 * L.b ];

julia> A = AlgebroidFromDataTables( B );

julia> A.a == 2 * A.b && @not IsZeroForMorphisms( A.b )
true

julia> Length( BasisOfExternalHom( A.u, A.v ) )
1

julia> q = FinQuiver( "q(u,v,w)[a:u->v,b:v->w]" );

julia> L = k[PathCategory( q )];

julia> B = L / [ L.a, L.b ];

julia> A = AlgebroidFromDataTables( B );

julia> IsEmpty( SetOfGeneratingMorphisms( A ) )
true

julia> HomomorphismStructureOnObjectsRanks( A ) == [ [ 1, 0, 0 ], [ 0, 1, 0 ], [ 0, 0, 1 ] ]
true

julia> A = AlgebroidFromDataTables( B; keep_zero_generating_morphisms = true );

julia> List( SetOfGeneratingMorphisms( A ), IsZeroForMorphisms ) == [ true, true ]
true

julia> q = FinQuiver( "q(u,v)[a:u->v]" );

julia> L = k[PathCategory( q )];

julia> B = L / [ L.id_u, L.id_v ];

julia> A = AlgebroidFromDataTables( B );

julia> IsEmpty( SetOfObjects( A ) )
true

julia> A = AlgebroidFromDataTables( B; keep_zero_generating_morphisms = true );

julia> IsEmpty( SetOfObjects( A ) )
true

julia> IsEmpty( SetOfGeneratingMorphisms( A ) )
true

julia> q = FinQuiver( "q(u,z,v)[x:u->z,y:z->v,a:u->v]" );

julia> L = k[PathCategory( q )];

julia> B = L / [ L.id_z, L.a ];

julia> t = DataTablesOfLinearCategory( B; keep_zero_generating_morphisms = true );

julia> LabelsOfObjects( t[2] ) == [ "u", "v" ]
true

julia> LabelsOfMorphisms( t[2] ) == [ "a" ]
true

julia> t[7] == [ [ 0, 1, [ 1 ], [ [ 0 ] ] ] ]
true

julia> q = FinQuiver( "q(u,z,v,w)[x:u->z,y:z->v,b:u->v,c:v->w,d:u->w]" );

julia> L = k[PathCategory( q )];

julia> B = L / [ L.id_z, L.d - PreCompose( L.b, L.c ) ];

julia> A = AlgebroidFromDataTables( B );

julia> A.d == PreCompose( A.b, A.c ) && @not IsZeroForMorphisms( A.d )
true

julia> Length( BasisOfExternalHom( A.u, A.w ) )
1

```

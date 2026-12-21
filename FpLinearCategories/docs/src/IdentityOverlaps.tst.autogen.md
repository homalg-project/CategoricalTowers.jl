
julia> true
true

```jldoctest
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, QuotientCategories, FpCategories, LinearClosuresForCAP, AdditiveClosuresForCAP, LinearAlgebraForCAP, FreydCategoriesForCAP, FpLinearCategories

julia> k = HomalgFieldOfRationals( );

julia> C = PathCategory( FinQuiver( "q(u,z,v)[a:u->v,b:u->v]" ) );

julia> L = k[C];

julia> B = L / [ L.id_z, L.a - L.b ];

julia> B.a == B.b && @not IsZeroForMorphisms( B.a )
true

julia> Length( BasisOfExternalHom( B.u, B.v ) ) == 1
true

julia> C = PathCategory( FinQuiver( "q(u,z,v,w)[x:u->z,y:z->v,b:u->v,c:v->w,d:u->w]" ) );

julia> L = k[C];

julia> IsZeroForMorphisms( ReductionOfMorphism( L, L.x, [ L.id_z ] ) )
true

julia> IsZeroForMorphisms( ReductionOfMorphism( L, L.y, [ L.id_z ] ) )
true

julia> IsZeroForMorphisms( ReductionOfMorphism( L, PreCompose( L.x, L.y ), [ L.id_z ] ) )
true

julia> IsEqualForMorphisms( ReductionOfMorphism( L, L.b, [ L.id_z ] ), L.b )
true

julia> B = L / [ L.id_z, L.d - PreCompose( L.b, L.c ) ];

julia> IsZeroForMorphisms( B.x ) && IsZeroForMorphisms( B.y )
true

julia> A = AlgebroidFromDataTables( B );

julia> A.d == PreCompose( A.b, A.c ) && @not IsZeroForMorphisms( A.d )
true

julia> Length( BasisOfExternalHom( A.u, A.w ) )
1

```

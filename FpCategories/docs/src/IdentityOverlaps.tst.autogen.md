
julia> true
true

```jldoctest
julia> using CAP, QuotientCategories, FpCategories

julia> C = PathCategory( FinQuiver( "q(u,z,v,w)[x:u->z,y:z->v]" ) );

julia> p = PreCompose( C.x, C.y );

julia> OverlappingCoefficients( C, C.id_w, p ) == [ ]
true

julia> OverlappingCoefficients( C, p, C.id_w ) == [ ]
true

julia> OverlappingCoefficients( C, C.id_z, p ) == [ [ [ C.x, C.y ], [ C.id_u, C.id_v ] ] ]
true

julia> OverlappingCoefficients( C, p, C.id_z ) == [ [ [ C.id_u, C.id_v ], [ C.x, C.y ] ] ]
true

```

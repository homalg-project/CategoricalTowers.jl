
```jldoctest Freyd_ZZ.g
julia> using CAP, ToolsForCategoricalTowers, LocalesForCAP, MatricesForHomalg, AdditiveClosuresForCAP, FreydCategoriesForCAP, SubcategoriesForCAP

julia> true
true

julia> true
true

julia> zz = HomalgRingOfIntegers( );

julia> rows = CategoryOfRows( zz )
Rows( Z )

julia> A = FreydCategory( rows )
Freyd( Rows( Z ) )

julia> Proj_A = FullSubcategoryOfProjectiveObjects( A )
FullSubcategoryOfProjectiveObjects( Freyd( Rows( Z ) ) )

julia> M1 = HomalgMatrix( [ [ 1, 0 ], [ 0, 0 ] ], 2, 2, zz ) / rows / A / Proj_A;

julia> M2 = HomalgMatrix( [ [ 2, 0 ], [ 0, 0 ] ], 2, 2, zz ) / rows / A / Proj_A;

julia> IsWellDefinedForObjects( M1 )
true

julia> IsWellDefinedForObjects( M2 )
false

```

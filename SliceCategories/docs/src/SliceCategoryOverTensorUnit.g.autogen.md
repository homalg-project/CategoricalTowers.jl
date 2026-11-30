
```jldoctest SliceCategoryOverTensorUnit.g
julia> using CAP, MonoidalCategories, CartesianCategories, ToolsForCategoricalTowers, Toposes, LocalesForCAP, FpCategories, FreydCategoriesForCAP, FinSetsForCAP, Singular, MatricesForHomalg, AdditiveClosuresForCAP, SliceCategories

julia> true
true

julia> Q = HomalgFieldOfRationalsInSingular( );

julia> R = Q["x,y"];

julia> x = Indeterminates( R )[1]
x

julia> y = Indeterminates( R )[2]
y

julia> P = CategoryOfRows( R )
Rows( Q[x,y] )

julia> S = SliceCategoryOverTensorUnit( P )
SliceCategoryOverTensorUnit( Rows( Q[x,y] ) )

julia> I = HomalgMatrix( [ [ x^2 ], [ x*y ] ], 2, 1, R ) / P / S
An object in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> J = HomalgMatrix( [ [ x ] ], 1, 1, R ) / P / S
An object in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> phi = HomalgMatrix( [ [ x ], [ y ] ], 2, 1, R ) / P
<A morphism in Rows( Q[x,y] )>

julia> phi = MorphismConstructor( S, I, phi, J )
A morphism in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> IsWellDefined( phi )
true

julia> Ip = HomalgMatrix( [ [ x*y ], [ x*y^2 ] ], 2, 1, R ) / P / S
An object in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> Jp = HomalgMatrix( [ [ x ] ], 1, 1, R ) / P / S
An object in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> psi = HomalgMatrix( [ [ y ], [ y^2 ] ], 2, 1, R ) / P
<A morphism in Rows( Q[x,y] )>

julia> psi = MorphismConstructor( S, Ip, psi, Jp )
A morphism in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> IsWellDefined( psi )
true

julia> TensorProductOnObjects( I, J )
An object in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> TensorProductOnMorphisms( phi, psi )
A morphism in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> LeftUnitor( I )
A morphism in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> RightUnitor( I )
A morphism in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> AssociatorLeftToRight( I, J, Ip )
A morphism in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> AssociatorRightToLeft( I, J, Ip )
A morphism in the slice category given by:
<A morphism in Rows( Q[x,y] )>

julia> Braiding( I, J )
A morphism in the slice category given by:
<A morphism in Rows( Q[x,y] )>

```

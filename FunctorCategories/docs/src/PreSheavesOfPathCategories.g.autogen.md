
```jldoctest PreSheavesOfPathCategories.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> true
true

julia> C = PathCategory( FinQuiver( "q(u,v)[a:u->v,e:u->u,f:u->u]" ) )
PathCategory( FinQuiver( "q(u,v)[a:u→v,e:u→u,f:u→u]" ) )

julia> PSh = PreSheaves( C, SkeletalFinSets );

julia> u = FinSet( SkeletalFinSets, 3 )
|3|

julia> v = FinSet( SkeletalFinSets, 1 )
|1|

julia> a = MapOfFinSets( SkeletalFinSets, v, [ 2 ], u )
|1| → |3|

julia> e = MapOfFinSets( SkeletalFinSets, u, [ 1, 2, 0 ], u )
|3| → |3|

julia> f = MapOfFinSets( SkeletalFinSets, u, [ 1, 0, 2 ], u )
|3| → |3|

julia> F = CreatePreSheafByValues( PSh, [ u, v ], [ a, e, f ] );

julia> IsWellDefined( F )
true

julia> Display( F( PreComposeList( [ C.e, C.f, C.a ] ) ) )
{ 0 } ⱶ[ 0 ]→ { 0, 1, 2 }

julia> Display( F( PreComposeList( [ C.f, C.e, C.a ] ) ) )
{ 0 } ⱶ[ 1 ]→ { 0, 1, 2 }

julia> Display( F( IdentityMorphism( C.u ) ) )
{ 0, 1, 2 } ⱶ[ 0 .. 2 ]→ { 0, 1, 2 }

julia> qC = C / [ [ PreCompose( C.e, C.f ), PreCompose( C.f, C.e ) ] ]
PathCategory( FinQuiver( "q(u,v)[a:u→v,e:u→u,f:u→u]" ) ) / [ e⋅f == f⋅e ]

julia> PSh = PreSheaves( qC, SkeletalFinSets );

julia> F = CreatePreSheafByValues( PSh, [ u, v ], [ a, e, f ] );

julia> IsWellDefined( F )
false

julia> G = CreatePreSheafByValues( PSh, [ u, v ], [ a, e, PreCompose( e, e ) ] );

julia> IsWellDefined( G )
true

julia> Display( G( PreComposeList( [ qC.f, qC.e, qC.a ] ) ) )
{ 0 } ⱶ[ 2 ]→ { 0, 1, 2 }

julia> k = HomalgFieldOfRationals( );

julia> kqC = k[qC]
Q-LinearClosure( PathCategory( FinQuiver( "q(u,v)[a:u→v,e:u→u,f:u→u]" ) )
/ [ e⋅f == f⋅e ] )

julia> rows = CategoryOfRows( k )
Rows( Q )

julia> PSh = PreSheaves( kqC, rows );

julia> a = HomalgMatrix( [ [ 1, 0 ] ], 1, 2, k ) / rows
<A morphism in Rows( Q )>

julia> e = HomalgMatrix( [ [ 0, 1 ], [ 1, 1 ] ], 2, 2, k ) / rows
<A morphism in Rows( Q )>

julia> f = HomalgMatrix( [ [ 0, 1 ], [ 0, 0 ] ], 2, 2, k ) / rows
<A morphism in Rows( Q )>

julia> F = CreatePreSheafByValues( PSh, [ 2 / rows, 1 / rows ], [ a, e, f ] );

julia> IsWellDefined( F )
false

julia> G = CreatePreSheafByValues( PSh,
                     [ 2 / rows, 1 / rows ], [ a, e, PreCompose( e, e ) ] );

julia> IsWellDefined( G )
true

julia> m = 2 * PreCompose( kqC.e, kqC.a ) - 3 * PreCompose( kqC.f, kqC.a )
2*[e⋅a] + (-3)*[f⋅a]:(u) → (v)

julia> IsEqualForMorphisms( G( m ), HomalgMatrix( [ [ -3, -1 ] ], 1, 2, k ) / rows )
true

julia> IsZeroForMorphisms( G( ZeroMorphism( kqC.u, kqC.v ) ) )
true

julia> A = kqC / [ PreCompose( kqC.e, kqC.e ) - kqC.e - IdentityMorphism( kqC.u ),
                     kqC.f - kqC.e - IdentityMorphism( kqC.u ) ];

julia> PSh = PreSheaves( A, rows );

julia> G = CreatePreSheafByValues( PSh,
                     [ 2 / rows, 1 / rows ], [ a, e, PreCompose( e, e ) ] );

julia> IsWellDefined( G )
true

julia> H = CreatePreSheafByValues( PSh, [ 2 / rows, 1 / rows ], [ a, e, e ] );

julia> IsWellDefined( H )
false

```

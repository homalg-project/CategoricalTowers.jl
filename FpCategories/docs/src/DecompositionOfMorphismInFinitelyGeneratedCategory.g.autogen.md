
```jldoctest DecompositionOfMorphismInFinitelyGeneratedCategory.g
julia> using CAP, QuotientCategories, FpCategories

julia> true
true

julia> q = FinQuiver( "q(o)[x:o->o,y:o->o]" )
FinQuiver( "q(o)[x:o→o,y:o→o]" )

julia> C = PathCategory( q )
PathCategory( FinQuiver( "q(o)[x:o→o,y:o→o]" ) )

julia> ViewObj( SetOfGeneratingMorphisms( C ) )
[ x:(o) → (o), y:(o) → (o) ]

julia> m = PreComposeList( C, C.o, [ C.x, C.x, C.y ], C.o )
x^2⋅y:(o) → (o)

julia> w = DecompositionOfMorphismInFinitelyGeneratedCategory( m );

julia> w == [ 0, 0, 1 ]
true

julia> gmors = SetOfGeneratingMorphisms( C );

julia> IsEqualForMorphisms( m,
                PreComposeList( C, Source( m ), gmors[1 + w], Target( m ) ) )
true

julia> IsEqualForMorphisms( m,
                PreComposeList( C,
                        Source( m ), gmors[1 + Reversed( w )], Target( m ) ) )
false

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedCategory.g
julia> using CAP, QuotientCategories, FpCategories

julia> ViewObj( LabelsOfMorphisms( q )[1 + w] )
[ "x", "x", "y" ]

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedCategory.g
julia> using CAP, QuotientCategories, FpCategories

julia> id = IdentityMorphism( C, C.o )
id(o):(o) → (o)

julia> DecompositionOfMorphismInFinitelyGeneratedCategory( id ) == [ ]
true

julia> IsEqualForMorphisms( id, PreComposeList( C, C.o, [ ], C.o ) )
true

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedCategory.g
julia> using CAP, QuotientCategories, FpCategories

julia> CanCompute( C, "DecompositionOfMorphismInFinitelyGeneratedLinearCategory" )
false

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedCategory.g
julia> using CAP, QuotientCategories, FpCategories

julia> qC = C / [ [ PreCompose( C.x, C.y ), PreCompose( C.y, C.x ) ],
                    [ PreCompose( C.x, C.x ), C.x ],
                    [ PreCompose( C.y, C.y ), C.y ] ]
PathCategory( FinQuiver( "q(o)[x:o→o,y:o→o]" ) )
/ [ x⋅y == y⋅x, x^2 == x, y^2 == y ]

julia> Size( qC )
4

julia> n = PreComposeList( qC, qC.o, [ qC.y, qC.x, qC.x ], qC.o )
[x⋅y]:(o) → (o)

julia> v = DecompositionOfMorphismInFinitelyGeneratedCategory( n );

julia> ViewObj( v )
[ 1, 0, 0 ]

julia> gmors = SetOfGeneratingMorphisms( qC );

julia> ViewObj( gmors )
[ [x]:(o) → (o), [y]:(o) → (o) ]

julia> IsCongruentForMorphisms( n,
                PreComposeList( qC, Source( n ), gmors[1 + v], Target( n ) ) )
true

julia> r = PreComposeList( qC, Source( n ), [ qC.x, qC.y ], Target( n ) )
[x⋅y]:(o) → (o)

julia> IsEqualForMorphisms( n, r )
false

julia> IsCongruentForMorphisms( n, r )
true

julia> DecompositionOfMorphismInFinitelyGeneratedCategory( IdentityMorphism( qC, qC.o ) ) == [ ]
true

```

```jldoctest DecompositionOfMorphismInFinitelyGeneratedCategory.g
julia> using CAP, QuotientCategories, FpCategories

julia> P = PathCategory( FinQuiver( "q(u,v,w)[a:u->v,b:u->v,c:v->w]" ) )
PathCategory( FinQuiver( "q(u,v,w)[a:u→v,b:u→v,c:v→w]" ) )

julia> D = CategoryFromDataTables( P )
PathCategory( FinQuiver( "q(u,v,w)[a:u→v,b:u→v,c:v→w]" ) )

julia> ForAll( SetOfMorphisms( D ), mor ->
                IsEqualForMorphisms( mor,
                        PreComposeList( D,
                                Source( mor ),
                                SetOfGeneratingMorphisms( D )[1 +
                                        DecompositionOfMorphismInFinitelyGeneratedCategory( mor )],
                                Target( mor ) ) ) )
true

julia> ViewObj( SetOfGeneratingMorphisms( D ) )
[ (u)-[(a)]->(v), (u)-[(b)]->(v), (v)-[(c)]->(w) ]

julia> ac = PreCompose( D.a, D.c )
(u)-[(a*c)]->(w)

julia> DecompositionOfMorphismInFinitelyGeneratedCategory( ac ) == [ 0, 2 ]
true

julia> F = CreateFunctor( D, SetOfObjects( P ), [ P.b, P.a, P.c ], P );

julia> IsEqualForMorphisms( ApplyFunctor( F, ac ), PreCompose( P.b, P.c ) )
true

julia> IsEqualForMorphisms(
                ApplyFunctor( F, PreCompose( D.b, D.c ) ), PreCompose( P.a, P.c ) )
true

julia> IsEqualToIdentityMorphism( ApplyFunctor( F, IdentityMorphism( D, D.u ) ) )
true

```

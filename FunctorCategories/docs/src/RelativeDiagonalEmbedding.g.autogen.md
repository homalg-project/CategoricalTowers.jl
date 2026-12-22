
```jldoctest RelativeDiagonalEmbedding.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> true
true

julia> q = FinQuiver( "q(S,T)[f:S->T]" )
FinQuiver( "q(S,T)[f:S→T]" )

julia> C = PathCategory( q )
PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) )

julia> coPSh = FiniteCompletion( C )
FiniteCompletion( PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) ) )

julia> S = coPSh.S
<An object in FiniteCompletion( PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) ) )>

julia> T = coPSh.T
<An object in FiniteCompletion( PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) ) )>

julia> f = coPSh.f
<A morphism in FiniteCompletion( PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) ) )>

julia> pi1 = ProjectionInFactorOfFiberProduct( [ f, f ], 1 )
<A morphism in FiniteCompletion( PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) ) )>

julia> IsEpimorphism( pi1 )
true

julia> pi2 = ProjectionInFactorOfFiberProduct( [ f, f ], 2 )
<A morphism in FiniteCompletion( PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) ) )>

julia> IsEpimorphism( pi2 )
true

julia> id_S = IdentityMorphism( S )
<A morphism in FiniteCompletion( PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) ) )>

julia> delta_f = UniversalMorphismIntoFiberProduct( [ f, f ], [ id_S, id_S ] )
<A morphism in FiniteCompletion( PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) ) )>

julia> IsMonomorphism( delta_f )
true

julia> delta_f
<A morphism in FiniteCompletion( PathCategory( FinQuiver( "q(S,T)[f:S→T]" ) ) )>

```

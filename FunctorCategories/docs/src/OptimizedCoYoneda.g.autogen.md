
```jldoctest OptimizedCoYoneda.g
julia> using MatricesForHomalg, CAP, MonoidalCategories, CartesianCategories, QuotientCategories, LinearAlgebraForCAP, LinearClosuresForCAP, AdditiveClosuresForCAP, FreydCategoriesForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, FpCategories, FpLinearCategories, LocalesForCAP, FiniteCocompletions, PresheafCategories, SubcategoriesForCAP, SliceCategories, GeneralizedMorphismsForCAP, FunctorCategories

julia> true
true

julia> q = FinQuiver( "q(a,l,r,i,c,b)[ac:a->c,lc:l->c,ri:r->i,ic:i->c,cb:c->b]" )
FinQuiver( "q(a,l,r,i,c,b)[ac:a→c,lc:l→c,ri:r→i,ic:i→c,cb:c→b]" )

julia> F = PathCategory( q )
PathCategory(
FinQuiver( "q(a,l,r,i,c,b)[ac:a→c,lc:l→c,ri:r→i,ic:i→c,cb:c→b]" ) )

julia> Size( F )
16

julia> P = PosetOfCategory( F )
PosetOfCategory( PathCategory(
FinQuiver( "q(a,l,r,i,c,b)[ac:a→c,lc:l→c,ri:r→i,ic:i→c,cb:c→b]" ) ) )

julia> Size( P )
16

julia> PSh = PreSheaves( P )
PreSheaves( PosetOfCategory( PathCategory(
FinQuiver( "q(a,l,r,i,c,b)[ac:a→c,lc:l→c,ri:r→i,ic:i→c,cb:c→b]" ) ) ),
IntervalCategory )

julia> c = PSh.c
<An object in PreSheaves( PosetOfCategory( PathCategory(
 FinQuiver( "q(a,l,r,i,c,b)[ac:a→c,lc:l→c,ri:r→i,ic:i→c,cb:c→b]" ) ) ),
 IntervalCategory )>

julia> section =
          SectionFromOptimizedCoYonedaProjectiveObjectIntoCoYonedaProjectiveObject( c )
<A morphism in FiniteStrictCoproductCompletion(
 PosetOfCategory( PathCategory(
 FinQuiver( "q(a,l,r,i,c,b)[ac:a→c,lc:l→c,ri:r→i,ic:i→c,cb:c→b]" ) ) ) )>

julia> IsWellDefined( section )
true

julia> IsIsomorphism( section )
true

julia> Display( Source( section ) )
[ 1, [ An object in the poset given by: (c) ] ]

An object in FiniteStrictCoproductCompletion( PosetOfCategory( PathCategory(
FinQuiver( "q(a,l,r,i,c,b)[ac:a→c,lc:l→c,ri:r→i,ic:i→c,cb:c→b]" ) ) ) )
given by the above data

julia> Display( Target( section ) )
[ 5, [ An object in the poset given by: (a),
       An object in the poset given by: (l),
       An object in the poset given by: (r),
       An object in the poset given by: (i),
       An object in the poset given by: (c) ] ]

An object in FiniteStrictCoproductCompletion( PosetOfCategory( PathCategory(
FinQuiver( "q(a,l,r,i,c,b)[ac:a→c,lc:l→c,ri:r→i,ic:i→c,cb:c→b]" ) ) ) )
given by the above data

```

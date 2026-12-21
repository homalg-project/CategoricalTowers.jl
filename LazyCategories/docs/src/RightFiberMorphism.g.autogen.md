
```jldoctest RightFiberMorphism.g
julia> using CAP, CartesianCategories, MonoidalCategories, AdditiveClosuresForCAP, ToolsForCategoricalTowers, Toposes, FinSetsForCAP, LazyCategories

julia> true
true

julia> a = FinSet( 3 )
|3|

julia> b = FinSet( 2 )
|2|

julia> right = RightFiberMorphism( a, b )
|128| → |8|

julia> true
true

julia> L = LazyCategory( SkeletalFinSets; primitive_operations = true )
LazyCategory( SkeletalFinSets )

julia> lazy_right = RightFiberMorphism( a / L, b / L )
<A morphism in LazyCategory( SkeletalFinSets )>

```

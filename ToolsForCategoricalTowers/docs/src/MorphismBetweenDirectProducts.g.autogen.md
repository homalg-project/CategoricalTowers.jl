
```jldoctest MorphismBetweenDirectProducts.g
julia> using CAP, MonoidalCategories, CartesianCategories, Toposes, FinSetsForCAP, MatricesForHomalg, FreydCategoriesForCAP, ToolsForCategoricalTowers

julia> true
true

julia> true
true

julia> true
true

julia> sFinSets = SkeletalCategoryOfFiniteSets( )
SkeletalFinSets

julia> Display( sFinSets )
A CAP category with name SkeletalFinSets:

68 primitive operations were used to derive 399 operations for this category which algorithmically
* IsLocallyFiniteCategory
* IsCategoryWithDecidableColifts
* IsCategoryWithDecidableLifts
* IsEquippedWithHomomorphismStructure
* IsSymmetricMonoidalCategory
* IsElementaryTopos
and furthermore mathematically
* IsSkeletalCategory
* IsStrictCartesianCategory
* IsStrictCocartesianCategory
* IsSymmetricMonoidalCategoryStructureGivenByDirectProduct

julia> a = FinSet( sFinSets, 2 )
|2|

julia> b = FinSet( sFinSets, 3 )
|3|

julia> beta = CartesianBraiding( a, b )
|6| → |6|

julia> Display( beta )
{ 0,..., 5 } ⱶ[ 0, 3, 1, 4, 2, 5 ]→ { 0,..., 5 }

julia> id_a = IdentityMorphism( a )
|2| → |2|

julia> id_b = IdentityMorphism( b )
|3| → |3|

julia> f = PairGAP( [ 1, 0 ], [ id_b, id_a ] );

julia> beta2 = MorphismBetweenDirectProducts( [ a, b ], f, [ b, a ] )
|6| → |6|

julia> beta2 == beta
true

julia> W = WrapperCategory( sFinSets,
                     @rec( only_primitive_operations = false ) )
WrapperCategory( SkeletalFinSets )

julia> Display( W )
A CAP category with name WrapperCategory( SkeletalFinSets ):

370 primitive operations were used to derive 389 operations for this category which algorithmically
* IsLocallyFiniteCategory
* IsCategoryWithDecidableColifts
* IsCategoryWithDecidableLifts
* IsEquippedWithHomomorphismStructure
* IsSymmetricMonoidalCategory
* IsElementaryTopos
and furthermore mathematically
* IsSkeletalCategory
* IsStrictCartesianCategory
* IsStrictCocartesianCategory
* IsSymmetricMonoidalCategoryStructureGivenByDirectProduct

julia> W_a = a / W
<An object in WrapperCategory( SkeletalFinSets )>

julia> W_b = b / W
<An object in WrapperCategory( SkeletalFinSets )>

julia> W_beta = CartesianBraiding( W_a, W_b )
<A morphism in WrapperCategory( SkeletalFinSets )>

julia> MorphismDatum( W_beta ) == beta
true

julia> W_id_a = IdentityMorphism( W_a )
<A morphism in WrapperCategory( SkeletalFinSets )>

julia> W_id_b = IdentityMorphism( W_b )
<A morphism in WrapperCategory( SkeletalFinSets )>

julia> W_f = PairGAP( [ 1, 0 ], [ W_id_b, W_id_a ] );

julia> W_beta2 = MorphismBetweenDirectProducts( [ W_a, W_b ], W_f, [ W_b, W_a ] )
<A morphism in WrapperCategory( SkeletalFinSets )>

julia> W_beta2 == W_beta
true

julia> O = Opposite( sFinSets )
Opposite( SkeletalFinSets )

julia> Display( O )
A CAP category with name Opposite( SkeletalFinSets ):

294 primitive operations were used to derive 324 operations for this category which algorithmically
* IsLocallyFiniteCategory
* IsCategoryWithDecidableColifts
* IsCategoryWithDecidableLifts
* IsEquippedWithHomomorphismStructure
* IsSymmetricMonoidalCategory
* IsBicartesianCoclosedCategory
* IsFiniteBicompleteCategory
and furthermore mathematically
* IsSkeletalCategory
* IsStrictCartesianCategory
* IsStrictCocartesianCategory
* IsSymmetricMonoidalCategoryStructureGivenByCoproduct

julia> O_a = a / O
<An object in Opposite( SkeletalFinSets )>

julia> O_b = b / O
<An object in Opposite( SkeletalFinSets )>

julia> O_beta = CocartesianBraiding( O_b, O_a )
<A morphism in Opposite( SkeletalFinSets )>

julia> MorphismDatum( O_beta ) == beta
true

julia> O_id_a = IdentityMorphism( O_a )
<A morphism in Opposite( SkeletalFinSets )>

julia> O_id_b = IdentityMorphism( O_b )
<A morphism in Opposite( SkeletalFinSets )>

julia> O_f = PairGAP( [ 1, 0 ], [ O_id_b, O_id_a ] );

julia> O_beta2 = MorphismBetweenCoproducts( [ O_b, O_a ], O_f, [ O_a, O_b ] )
<A morphism in Opposite( SkeletalFinSets )>

julia> O_beta2 == O_beta
true

```
